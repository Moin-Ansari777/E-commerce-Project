using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace miniSite.User
{
    public partial class Site1 : System.Web.UI.MasterPage
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["username"] != null)
            {
                pnlGuest.Visible = false;
                Li1.Visible = false;
                pnlUser.Visible = true;
                lblUser.Text = Session["username"].ToString();

                if (string.Equals(Session["role"].ToString(), "Admin", StringComparison.OrdinalIgnoreCase))
                {
                    phAdminLink.Visible = true;

                }
                else
                {
                    phAdminLink.Visible = false;
                }
            }
            //if (string.Equals(userRole,"Admin",StringComparison.OrdinalIgnoreCase))
            //{
            //    Response.Redirect("~/Admin/Home.aspx");
            //}

            else
            {
                Li1.Visible = true;
                pnlGuest.Visible = true;
                pnlUser.Visible = false;
            }
        }

        protected void lnkLogout_Click(object sender, EventArgs e)
        {
            Session.Abandon();
            Session.Clear();
            Response.Redirect("Default.aspx");
        }

    }
}