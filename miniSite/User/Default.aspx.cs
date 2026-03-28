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
    public partial class Default : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                rptDataBind();
                rpt1DataBind();
                rptCarsoulBind();
                rptMenFashionBind();
            }
        }
        private string GetConnection()
        {
            return System.Configuration.ConfigurationManager.ConnectionStrings["productCs"].ConnectionString;
        }
        void rptDataBind()
        {
            using (SqlConnection conn = new SqlConnection(GetConnection()))
            {
                string query = "SELECT TOP 8 id, IName, price, Itmimg FROM itmMst ORDER BY id DESC";
                SqlCommand cmd = new SqlCommand(query,conn);
                SqlDataAdapter sda= new SqlDataAdapter(cmd);
                DataTable dt = new DataTable();
                sda.Fill(dt);
                rptFeaturedProduct.DataSource = dt;
                rptFeaturedProduct.DataBind();
                
            }
        }

        void rpt1DataBind()
        {
            using (SqlConnection conn = new SqlConnection(GetConnection()))
            {
                string query = "SELECT TOP 8 Cid, CategoryName FROM CategoryMst ORDER BY Cid DESC";
                SqlCommand cmd = new SqlCommand(query, conn);
                SqlDataAdapter sda = new SqlDataAdapter(cmd);
                DataTable dt = new DataTable();
                sda.Fill(dt);
                Repeater1.DataSource = dt;
                Repeater1.DataBind();
            }
        }
        void rptCarsoulBind()
        {
            using (SqlConnection conn = new SqlConnection(GetConnection()))
            {
                string query = "select id,IName,Detail,itmimg from ItmMst where type = @type";
                SqlCommand cmd = new SqlCommand(query, conn);
                cmd.Parameters.AddWithValue("@type", "cars");
                SqlDataAdapter sda = new SqlDataAdapter(cmd);
                DataTable dt = new DataTable();
                sda.Fill(dt);
                rptCarousel.DataSource = dt;
                rptCarousel.DataBind();

            }
        }

        void rptMenFashionBind()
        {
            using (SqlConnection conn = new SqlConnection(GetConnection()))
            {
                string menQuery = "select id,IName,Detail,price,itmimg from ItmMst where CName = '9'";
                SqlCommand cmd = new SqlCommand(menQuery, conn);
                
                SqlDataAdapter sda = new SqlDataAdapter(cmd);
                DataTable dt = new DataTable();
                sda.Fill(dt);
                rptMenFashion.DataSource = dt;
                rptMenFashion.DataBind();

            }
        }
    }
}