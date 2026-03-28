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
    public partial class Product : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            string productId = Request.QueryString["id"];
            if (!string.IsNullOrEmpty(productId))
            {
                loadProductPage(productId);
            }
        }
        private string GetConnection()
        {
            return System.Configuration.ConfigurationManager.ConnectionStrings["productCs"].ConnectionString;
        }
        void loadProductPage(string productId = "1")
        {
            using (SqlConnection conn = new SqlConnection(GetConnection()))
            {
                string query = "SELECT IName, price, itmimg, Detail from itmMst where id = @id";
                SqlCommand cmd = new SqlCommand(query, conn);
                cmd.Parameters.AddWithValue("@id", productId);
                conn.Open();
                SqlDataReader rdr = cmd.ExecuteReader();

                if (rdr.Read())
                {
                    lblTitle.Text = rdr["IName"].ToString();
                    lblPrice.Text = rdr["price"].ToString();
                    lblDescription.Text = rdr["Detail"].ToString();


                    imgProduct.ImageUrl = ResolveUrl(rdr["itmimg"].ToString());
                }
                else
                {
                    Response.Redirect("Default.aspx");
                }
            }
        }

        protected void btnAddToCart_Click(object sender, EventArgs e)
        {
            if (Session["UserID"] == null)
            {
                Response.Redirect("~/User/Login.aspx");
                return;
            }
            int UserId = Convert.ToInt32(Session["UserID"].ToString());
            int ProductId = Convert.ToInt32(Request.QueryString["id"]);
            using (SqlConnection conn = new SqlConnection(GetConnection()))
            {

                string query = "select 1 from Cart where UserID = @UserID and ProductID = @PiD";
                SqlCommand cmd = new SqlCommand(query, conn);
                cmd.Parameters.AddWithValue("@UserID", UserId);
                cmd.Parameters.AddWithValue("@PiD", ProductId);

                conn.Open();
                object cmdCheck = cmd.ExecuteScalar();
                if (cmdCheck != null)
                {
                    string updateQuery = "Update Cart SET Quantity = Quantity +1 where UserID = @UserID and ProductID = @PiD";
                    SqlCommand cmdUpdate = new SqlCommand(updateQuery, conn);
                    cmdUpdate.Parameters.AddWithValue("@UserID", UserId);
                    cmdUpdate.Parameters.AddWithValue("@PiD", ProductId);
                    int a = cmdUpdate.ExecuteNonQuery();
                    if (a > 0)
                    {
                        Label1.Visible = true;
                        Label1.Text = "Quantity Updated!";
                        Label1.ForeColor = System.Drawing.Color.Green;
                    }
                }
                else
                {
                    string insertQuery = "insert into Cart (UserID, ProductID, Quantity) values (@UserID, @PiD,1)";
                    SqlCommand cmdInsert = new SqlCommand(insertQuery, conn);
                    cmdInsert.Parameters.AddWithValue("@UserID", UserId);
                    cmdInsert.Parameters.AddWithValue("@PiD", ProductId);
                    int a = cmdInsert.ExecuteNonQuery();
                    {
                        if (a > 0)
                        {
                            Label1.Visible = true;
                            Label1.Text = "Item added to your cart successfully!";
                            Label1.ForeColor = System.Drawing.Color.Green;
                        }
                        else
                        {
                            Label1.Visible = true;
                            Label1.Text = "Failed to Add to cart!";
                            Label1.ForeColor = System.Drawing.Color.Red;
                        }
                    }
                }
            }
        }

        protected void btnBuyNow_Click(object sender, EventArgs e)
        {
            if (Session["UserID"] == null)
            {
                Response.Redirect("~/User/Login.aspx");
                return;
            }
            int uid = Convert.ToInt32(Session["UserID"].ToString());
            int pid = Convert.ToInt32(Request.QueryString["id"]);
            using(SqlConnection conn = new SqlConnection(GetConnection()))
            {
                string query = "insert into Cart (UserID,ProductID,Quantity) values (@uid,@pid,1)";
                SqlCommand cmd = new SqlCommand(query, conn);
                cmd.Parameters.AddWithValue("@uid", uid);
                cmd.Parameters.AddWithValue("@pid", pid);
                conn.Open();
                int a = cmd.ExecuteNonQuery();
                if (a > 0) {
                    Response.Redirect("~/User/Cart.aspx");
                }
                else
                {
                    Label1.Visible = true;
                    Label1.Text = "Something Went Error";
                    Label1.ForeColor = System.Drawing.Color.Red;
                    
                }
            }
        }
    }
}