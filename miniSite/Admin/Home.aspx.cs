using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace miniSite.Admin
{
    public partial class Home : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["username"] != null)
            {
                string role = Session["role"].ToString().Trim();
                if(string.Equals(role, "Admin", StringComparison.OrdinalIgnoreCase)){
                    lblAdminName.Text = Session["username"].ToString();
                }
                else
                {
                    Response.Redirect("~/User/Default.aspx");
                }
            }
            else
            {
                Response.Redirect("~/User/Login.aspx");   
            }
        }
    }
}