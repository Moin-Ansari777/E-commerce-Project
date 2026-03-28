using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Configuration;
using System.Data.SqlClient;

namespace miniSite.Admin
{
      public partial class AddCategory : System.Web.UI.Page
    {
        string cs = ConfigurationManager.ConnectionStrings["productCs"].ConnectionString;
        protected void Page_Load(object sender, EventArgs e)
        {
            
            if (Session["username"] == null)
            {
                Response.Redirect("~/User/Login.aspx");
            }
           
        }

        protected void btnAdd_Click(object sender, EventArgs e)
        {
            using (SqlConnection conn = new SqlConnection(cs))
            {
                SqlCommand cmd = new SqlCommand("insert into CategoryMst (CategoryName) values(@cname)", conn);
                cmd.Parameters.AddWithValue("@cname", txtCategory.Text.Trim());
                conn.Open();
                int a = cmd.ExecuteNonQuery();
                if (a > 0)
                {               
                    txtCategory.Text = string.Empty;
                    bindGridView();
                }
                else
                {
                    Response.Write("<script>alert(' Failed to Add Category')</script>");
                }
            }
        }

        private void bindGridView()
        {
            using (SqlConnection conn = new SqlConnection(cs))
            {
                SqlDataAdapter sda = new SqlDataAdapter("select *from CategoryMst", conn);
                DataTable dataTable = new DataTable();
                sda.Fill(dataTable);
                if (dataTable.Rows.Count > 0) {
                    GridView1.DataSource = dataTable;
                   
                    GridView1.DataBind();
                }
                else
                {
                    GridView1.DataSource = null;
                    GridView1.DataBind();
                }
            }
        }
    }
}