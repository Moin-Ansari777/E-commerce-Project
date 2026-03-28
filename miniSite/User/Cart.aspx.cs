using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace miniSite.User
{
    public partial class Cart : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["username"] == null)
            {
                Response.Redirect("~/User/Login.aspx");
                return;
            }
            if (!IsPostBack)
            {
                rptBindCart();
            }
        }
        private string GetConnection()
        {
            return System.Configuration.ConfigurationManager.ConnectionStrings["productCs"].ConnectionString;
        }

        private decimal GetCartTotal(int userId)
        {
            decimal total = 0;
            using (SqlConnection conn = new SqlConnection(GetConnection()))
            {

                string query = @"SELECT SUM(i.price * c.Quantity) 
                         FROM Cart c 
                         INNER JOIN ItmMst i ON c.ProductID = i.id 
                         WHERE c.UserID = @uid";

                SqlCommand cmd = new SqlCommand(query, conn);
                cmd.Parameters.AddWithValue("@uid", userId);

                conn.Open();
                object result = cmd.ExecuteScalar();


                if (result != null && result != DBNull.Value)
                {
                    total = Convert.ToDecimal(result);
                }
            }
            return total;
        }

        void rptBindCart()
        {
            using (SqlConnection conn = new SqlConnection(GetConnection()))
            {
                int uid = Convert.ToInt32(Session["UserID"]);
                string query = @"SELECT c.CartID, c.Quantity, i.IName, i.price, i.itmimg 
                     FROM Cart c 
                     INNER JOIN ItmMst i ON c.ProductID = i.id 
                     WHERE c.UserID = @uid";

                SqlCommand cmd = new SqlCommand(query, conn);
                cmd.Parameters.AddWithValue("@uid", uid);

                SqlDataAdapter sda = new SqlDataAdapter(cmd);
                DataTable dataTable = new DataTable();
                sda.Fill(dataTable);
                rptCart.DataSource = dataTable;
                rptCart.DataBind();
                if (dataTable.Rows.Count == 0)
                {
                    rptCart.DataSource = null;

                }
                decimal grandTotal = GetCartTotal(uid);

                Control footer = rptCart.Controls[rptCart.Controls.Count - 1];
                Label lblTotal = (Label)footer.FindControl("lblGrandTotal");
                Session["Total"] = "$" + lblTotal;
                if (lblTotal != null)
                {
                    lblTotal.Text = "₹" + grandTotal.ToString("N2");
                }
            }
        }

        protected void btnRemove_Click(object sender, EventArgs e)
        {
            LinkButton btn = (LinkButton)sender;
            string cartId = btn.CommandArgument;
            using (SqlConnection conn = new SqlConnection(GetConnection()))
            {
                string query = "DELETE FROM Cart WHERE CartID = @cid";
                SqlCommand cmd = new SqlCommand(query, conn);
                cmd.Parameters.AddWithValue("@cid", cartId);
                conn.Open();
                int rowsAffected = cmd.ExecuteNonQuery();

                if (rowsAffected > 0)
                {

                    rptBindCart();
                }
            }
        }



        protected void btnCheckout_Click(object sender, EventArgs e)
        {
            int userId = Convert.ToInt32(Session["UserID"]);
            decimal grandTotal = GetCartTotal(userId);
            if (grandTotal <= 0)
            {
                // Try to find the label, but check for null first to prevent the crash
                if (rptCart.Items.Count > 0)
                {
                    var footer = rptCart.Controls[rptCart.Controls.Count - 1];
                    Label lblTotal = (Label)footer.FindControl("lblTotalAmount");
                    if (lblTotal != null) lblTotal.Text = "Cart is Empty!";
                }
                else
                {
                    // If the repeater is totally empty, use a main page label
                    lblMainMessage.Text = "Your cart is empty. Please add items before checking out.";
                    lblMainMessage.Visible = true;
                }
                return; // EXIT the function so no order is created
            }
            using (SqlConnection conn = new SqlConnection(GetConnection()))
            {
                conn.Open();
                SqlTransaction trans = conn.BeginTransaction(); // Start transaction

                try
                {
                    // STEP 1: Insert into Orders and get the new OrderID
                    string orderQuery = "INSERT INTO Orders (UserID, TotalAmount) VALUES (@uid, @total); SELECT SCOPE_IDENTITY();";
                    SqlCommand cmdOrder = new SqlCommand(orderQuery, conn, trans);
                    cmdOrder.Parameters.AddWithValue("@uid", userId);
                    cmdOrder.Parameters.AddWithValue("@total", grandTotal);
                    int newOrderId = Convert.ToInt32(cmdOrder.ExecuteScalar());

                    // STEP 2: Move items from Cart to OrderItems using an INSERT-SELECT query
                    // This is much faster than a loop in C#
                    string moveQuery = @"
                INSERT INTO OrderItems (OrderID, ProductID, Quantity, PriceAtPurchase)
                SELECT @oid, c.ProductID, c.Quantity, i.price
                FROM Cart c
                INNER JOIN ItmMst i ON c.ProductID = i.id
                WHERE c.UserID = @uid";

                    SqlCommand cmdMove = new SqlCommand(moveQuery, conn, trans);
                    cmdMove.Parameters.AddWithValue("@oid", newOrderId);
                    cmdMove.Parameters.AddWithValue("@uid", userId);
                    cmdMove.ExecuteNonQuery();

                    // STEP 3: Clear the User's Cart
                    string clearQuery = "DELETE FROM Cart WHERE UserID = @uid";
                    SqlCommand cmdClear = new SqlCommand(clearQuery, conn, trans);
                    cmdClear.Parameters.AddWithValue("@uid", userId);
                    cmdClear.ExecuteNonQuery();

                    trans.Commit(); // Success! Save everything

                    Session["LatestOrderID"] = newOrderId;
                   
                }
                catch (Exception ex)
                {
                    trans.Rollback();
                    Response.Write("Error: " + ex.Message);
                }
            }
            Response.Redirect("Order.aspx");
        }

    }
}
