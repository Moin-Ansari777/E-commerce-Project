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
    public partial class Shop : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

            if (!IsPostBack)
            {
                
                if (Request.QueryString["cid"] != null && int.TryParse(Request.QueryString["cid"], out int cid))
                {
                    bindRpt(cid);
                }
                else
                {
                    bindRpt();    // Bind all data (default)
                }

                // Always bind the dropdown on first load
                bindDropDownList();
            }
        }



        private int pageSize = 8;

        public int CurrentPage
        {
            get { return ViewState["CurrentPage"] != null ? (int)ViewState["CurrentPage"] : 0; }
            set { ViewState["CurrentPage"] = value; }
        }
        private string GetConnection()
        {
            return System.Configuration.ConfigurationManager.ConnectionStrings["productCs"].ConnectionString;
        }

        void bindDropDownList()
        {
            using (SqlConnection conn = new SqlConnection(GetConnection()))
            {
                string ddlQuery = "Select *from CategoryMst";
                SqlDataAdapter sda = new SqlDataAdapter(ddlQuery, conn);
                DataTable dt = new DataTable();
                sda.Fill(dt);
                ddlCategory.DataSource = dt;
                ddlCategory.DataTextField = "CategoryName";
                ddlCategory.DataValueField = "Cid";
                ddlCategory.DataBind();

                ddlCategory.Items.Insert(0, new ListItem("Select All", "0"));
            }
        }


        void bindRpt(int cid = 0)
        {

            using (SqlConnection conn = new SqlConnection(GetConnection()))
            {
                string query = (cid == 0) ? "SELECT * FROM ItmMst" : "SELECT * FROM ItmMst WHERE CName = @cid";
                SqlCommand cmd = new SqlCommand(query, conn);
                if (cid != 0) cmd.Parameters.AddWithValue("@cid", cid.ToString());

                SqlDataAdapter sda = new SqlDataAdapter(cmd);
                DataTable dt = new DataTable();
                sda.Fill(dt);

               
                PagedDataSource pds = new PagedDataSource();
                pds.DataSource = dt.DefaultView;
                pds.AllowPaging = true;
                pds.PageSize = pageSize;
                pds.CurrentPageIndex = CurrentPage;

                // 2. Control Navigation Button Visibility
                btnPrev.Enabled = !pds.IsFirstPage;
                btnNext.Enabled = !pds.IsLastPage;
                lblPageInfo.Text = $"Page {CurrentPage + 1} of {pds.PageCount}";

                rptProduct.DataSource = pds;
                rptProduct.DataBind();
            }
        }


        protected void btnPrev_Click(object sender, EventArgs e)
        {
            CurrentPage -= 1;
            bindRpt(Convert.ToInt32(ddlCategory.SelectedValue));
        }

        protected void btnNext_Click(object sender, EventArgs e)
        {
            CurrentPage += 1;
            bindRpt(Convert.ToInt32(ddlCategory.SelectedValue));
        }

        protected void btnFilter_Click(object sender, EventArgs e)
        {
            CurrentPage = 0; // Reset to page 1 on new filter
            bindRpt(Convert.ToInt32(ddlCategory.SelectedValue));
        }
    }
}