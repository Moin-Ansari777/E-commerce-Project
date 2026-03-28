using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;
using System.Configuration;
using System.Data;

namespace miniSite
{
    public partial class Signup : System.Web.UI.Page
    {
        string cs = ConfigurationManager.ConnectionStrings["productCs"].ConnectionString;
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void SignUpBtn_Click(object sender, EventArgs e)
        {
            registration();

        }

        private void registration()
        {
            using (SqlConnection conn = new SqlConnection(cs))
            {
                string query = "insert into userData(name,email,Username,Password) values(@name,@email,@userid,@password)";
                SqlCommand cmd = new SqlCommand(query, conn);
                cmd.Parameters.AddWithValue("@name", UserTextBox.Text);
                cmd.Parameters.AddWithValue("@email", EmailTextBox.Text);
                cmd.Parameters.AddWithValue("@userid", UserIDTextBox.Text);
                cmd.Parameters.AddWithValue("@password", PassTextBox.Text);

                conn.Open();
                int a = cmd.ExecuteNonQuery();
                if (a > 0)
                {
                    empty();
                    Response.Write("<script>alert('SignUp Successfull')</script>");
                }
                else
                {
                    PassTextBox.Text = string.Empty;
                    UserIDTextBox.Text = string.Empty;
                    Response.Write("<script>alert('SignUp Failed')</script>");
                }
                conn.Close();
            }
        }

        private void empty()
        {
            UserTextBox.Text = PassTextBox.Text = EmailTextBox.Text = UserIDTextBox.Text = string.Empty;
            UserTextBox.Focus();
        }
    }
}