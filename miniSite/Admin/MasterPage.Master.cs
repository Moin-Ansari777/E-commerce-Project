using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace miniSite.Admin
{
    public partial class MasterPage : System.Web.UI.MasterPage
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["username"]  == null || Session["role"]?.ToString() != "Admin")
            {
                Response.Redirect("~/User/Login.aspx");
            }
            else
            {
                // Show the logged-in admin's name on every page!
                lblAdmin.Text = Session["username"].ToString();
            }
        }

     

        protected void Button1_Click1(object sender, EventArgs e)
        {
            Session.Abandon();
            Session.Clear();
            Response.Redirect("~/User/Default.aspx");
        }
    }
}