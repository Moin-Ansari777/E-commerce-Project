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
    public partial class Order : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                if (Session["role"]?.ToString() != "Admin") Response.Redirect("../User/Login.aspx");
                bindGridView();
            }
        }
        private string GetConnection()
        {
            return System.Configuration.ConfigurationManager.ConnectionStrings["productCs"].ConnectionString;
        }

        void bindGridView()
        {
            using(SqlConnection conn = new SqlConnection(GetConnection()))
            {
                string query = @"SELECT o.OrderID, u.name as UserName, o.OrderDate, o.TotalAmount 
                         FROM Orders o 
                         INNER JOIN userData u ON o.UserID = u.id 
                         ORDER BY o.OrderDate DESC";
                SqlDataAdapter sda = new SqlDataAdapter(query, conn);
                DataTable dataTable = new DataTable();
                sda.Fill(dataTable);
                gvAdminOrders.DataSource = dataTable;
                gvAdminOrders.DataBind();
            }
        }
    }
}