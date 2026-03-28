using System;
using System.Collections.Generic;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace miniSite.Admin
{
    public partial class ForgotPassword : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["username"] == null)
            {
                Response.Redirect("~/User/Login.aspx");
            }
        }
        private string GetConnection()
        {
            return System.Configuration.ConfigurationManager.ConnectionStrings["productCs"].ConnectionString;
        }

        protected void Button1_Click(object sender, EventArgs e)
        {
            using (SqlConnection conn = new SqlConnection(GetConnection()))
            {
                string user = Session["username"].ToString();
                string query = "UPDATE [userData] SET [Password] = @pass WHERE Username = @user and Password = @Oldpass";
                SqlCommand cmd = new SqlCommand(query, conn);
                cmd.Parameters.AddWithValue("@Oldpass", OldPassTxt.Text);
                cmd.Parameters.AddWithValue("@pass",NewPassTxt.Text);
                cmd.Parameters.AddWithValue("@user", user);
                conn.Open();
                int a = cmd.ExecuteNonQuery();
                if (a > 0)
                {
                    Label1.Text = "Password Updated";
                    Label1.Visible = true;
                    Label1.ForeColor = System.Drawing.Color.Green;
                }
                else
                {
                    Label1.Text = "Cannot Updated Password";
                    Label1.Visible = true;
                    Label1.ForeColor = System.Drawing.Color.Red;
                }
                conn.Close();
            }
        }
    }
}