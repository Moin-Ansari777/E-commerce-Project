using System;
using System.Collections.Generic;
using System.Data.SqlClient;
using System.Linq;
using System.Security.Cryptography;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace miniSite.User
{
    public partial class Order : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

            if (Session["LatestOrderId"] == null)
            {
                Response.Redirect("Cart.aspx");
                return;
            }
            else
            {
                int orderId = Convert.ToInt32(Session["LatestOrderID"]);
                loadOrderPage(orderId);
               
            }
           
        }

        private string GetConnection()
        {
            return System.Configuration.ConfigurationManager.ConnectionStrings["productCs"].ConnectionString;
        }

        void loadOrderPage(int orderId)
        {
              using (SqlConnection conn = new SqlConnection(GetConnection())) {
                string orderQuery = "select OrderID ,TotalAmount from Orders where OrderID = @oid ";
                SqlCommand cmdOrder = new SqlCommand(orderQuery, conn);
                cmdOrder.Parameters.AddWithValue("@oid", orderId);
                conn.Open();
                SqlDataReader reader =  cmdOrder.ExecuteReader();
                if(reader.Read())
                {
                    lblOrderID.Text = reader["OrderID"].ToString();
                    lblTotalPrice.Text = Convert.ToDecimal(reader["TotalAmount"]).ToString("C");
                }
                reader.Close();

                string itemsQuery = @"
            SELECT i.IName AS ProductName, oi.Quantity, oi.PriceAtPurchase, 
                   (oi.Quantity * oi.PriceAtPurchase) AS Subtotal
            FROM OrderItems oi
            INNER JOIN ItmMst i ON oi.ProductID = i.id
            WHERE oi.OrderID = @oid";

                SqlCommand cmdItems = new SqlCommand(itemsQuery, conn);
                cmdItems.Parameters.AddWithValue("@oid", orderId);

                SqlDataReader itemReader = cmdItems.ExecuteReader();
                gvOrderDetails.DataSource = itemReader;
                gvOrderDetails.DataBind();
            }
        }
    }
}