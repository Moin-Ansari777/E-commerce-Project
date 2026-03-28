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
    public partial class AddQuantity : System.Web.UI.Page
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
                bindGridView();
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
                SqlDataAdapter sda = new SqlDataAdapter("select Id, IName from ItmMst", conn);
                DataTable dataTable = new DataTable();
                sda.Fill(dataTable);
                if (dataTable.Rows.Count > 0)
                {
                    DropDownList1.DataSource = dataTable;
                    DropDownList1.DataTextField = "IName";
                    DropDownList1.DataValueField = "Id";
                    DropDownList1.DataBind();
                }
                else
                {
                    DropDownList1.DataSource = null;
                    DropDownList1.DataBind();
                }
                ListItem l1 = new ListItem("select Item");
                DropDownList1.Items.Insert(0, l1);
            }
        }

        protected void Button1_Click(object sender, EventArgs e)
        {
            using (SqlConnection conn = new SqlConnection(GetConnection()))
            {
                if (DropDownList1.SelectedIndex == 0)
                {
                    Label1.Visible = true;
                    Label1.Text = "Plz Select Item";
                    Label1.ForeColor = System.Drawing.Color.Red;
                    return;
                }
                if (!int.TryParse(qntTxt.Text, out int qntNumber))
                {
                    Label1.Visible = true;
                    Label1.Text = "Plz Enter Valid Number";
                    Label1.ForeColor = System.Drawing.Color.Red;
                    return;
                }
                SqlCommand cmd = new SqlCommand("update ItmMst set Qnt=Qnt+@Qnt where id = @id", conn);
                cmd.Parameters.AddWithValue("@Qnt", qntTxt.Text);
                cmd.Parameters.AddWithValue("@id", DropDownList1.SelectedItem.Value);
                conn.Open();
                int a = cmd.ExecuteNonQuery();
                if (a > 0)
                {
                    Label1.Visible = true;
                    Label1.Text = "Qunatity Added";
                    Label1.ForeColor = System.Drawing.Color.Green;
                    qntTxt.Text = string.Empty;
                    bindGridView();
                }
                else
                {
                    Label1.Visible = true;
                    Label1.Text = "Failed To add Qunatity";
                    Label1.ForeColor = System.Drawing.Color.Red;
                }
            }
        }

        void bindGridView()
        {
            using (SqlConnection conn = new SqlConnection(GetConnection()))
            {
                SqlDataAdapter sda = new SqlDataAdapter("select Id, IName,Qnt from ItmMst", conn);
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
    }
}