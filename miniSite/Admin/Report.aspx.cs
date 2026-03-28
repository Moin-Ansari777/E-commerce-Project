using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace miniSite.Admin
{
    public partial class Report : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["username"] == null)
            {
                Response.Redirect("~/User/Login.aspx");
            }
            if (!IsPostBack)
            {
                bindCategory();
            }
        }
        private string GetConnection()
        {
            return System.Configuration.ConfigurationManager.ConnectionStrings["productCs"].ConnectionString;
        }

        private void bindCategory()
        {
            using (SqlConnection conn = new SqlConnection(GetConnection()))
            {
                SqlDataAdapter sda = new SqlDataAdapter("select *from CategoryMst", conn);
                DataTable dataTable = new DataTable();
                sda.Fill(dataTable);
                if (dataTable.Rows.Count > 0)
                {
                    CategoryDdl.DataSource = dataTable;
                    CategoryDdl.DataTextField = "CategoryName";
                    CategoryDdl.DataValueField = "Cid";
                    CategoryDdl.DataBind();
                }
                else
                {
                    CategoryDdl.DataSource = null;
                    CategoryDdl.DataBind();
                }
                ListItem l1 = new ListItem("select Item");
                CategoryDdl.Items.Insert(0, l1);
            }
        }
        void bindGridView()
        {
            using (SqlConnection conn = new SqlConnection(GetConnection()))
            {
                SqlDataAdapter sda = new SqlDataAdapter("select Itmimg, IName,price,Qnt,AQnt,SQnt from ItmMst where CName = @Cname", conn);
                sda.SelectCommand.Parameters.AddWithValue("@cname", CategoryDdl.SelectedItem.Value);
                DataTable dataTable = new DataTable();
                sda.Fill(dataTable);
                if (dataTable.Rows.Count > 0)
                {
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

        protected void BtnSrch_Click(object sender, EventArgs e)
        {
            bindGridView();
        }
    }
}