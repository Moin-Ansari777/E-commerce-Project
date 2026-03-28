using System;
using System.Collections.Generic;
using System.Data.SqlClient;
using System.Linq;
using System.Reflection.Emit;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace miniSite
{
    public partial class Login : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            Session.RemoveAll();
        }
        private string GetConnection()
        {
            return System.Configuration.ConfigurationManager.ConnectionStrings["productCs"].ConnectionString;
        }

        protected void CancelBtn_Click(object sender, EventArgs e)
        {
            Response.Redirect("Default.aspx");
        }

        protected void loginBtn_Click(object sender, EventArgs e)
        {
            using (SqlConnection conn = new SqlConnection(GetConnection()))
            {

                SqlCommand cmd = new SqlCommand("select Id, Username, Password, Role from userData where Username =@username and Password = @password", conn);
                cmd.Parameters.AddWithValue("@username", UserTextBox.Text.Trim());
                cmd.Parameters.AddWithValue("@password", PassTextBox.Text.Trim());
                conn.Open();
                SqlDataReader dr = cmd.ExecuteReader();

                if (dr.Read())
                {
                    Session["UserID"] = dr["Id"].ToString();
                    Session["username"] = dr["Username"].ToString();
                    Session["role"] = dr["Role"].ToString();

                    

                    //For caseSensitive Bugs It ignore  Admin || admin case
                    
                    //else
                    //{
                    //    Response.Redirect("Default.aspx");
                    //}
                    Response.Redirect("Default.aspx");
                }
                else
                {
                    Label1.Text = "Login Failed || Incorrect Password or Username";
                    Label1.ForeColor = System.Drawing.Color.Red;
                    Label1.Visible = true;


                }
                conn.Close();

            }
        }

      
    }
}