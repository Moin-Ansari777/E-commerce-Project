using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Configuration;
using System.Data.SqlClient;
using System.IO;

namespace miniSite.Admin
{
    public partial class WebForm1 : System.Web.UI.Page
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

        protected void addItem_Click(object sender, EventArgs e)
        {
            if (IsFormValid())
            {
                Savedata();
            }
            else
            {
                Response.Write("<script>alert('Plz Fill All Field')</script>");
            }
        }
        bool IsFormValid()
        {
            if (txtItemName.Text == string.Empty)
            {
                return false;
            }
            if (desciptItem.Text == string.Empty)
            {
                return false;
            }
            if (itemPrice.Text == string.Empty)
            {
                return false;
            }
            if (itemQntyt.Text == string.Empty)
            {
                return false;
            }

            return true;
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
                    itemDdlCatgry.DataSource = dataTable;
                    itemDdlCatgry.DataTextField = "CategoryName";
                    itemDdlCatgry.DataValueField = "Cid";
                    itemDdlCatgry.DataBind();
                }
                else
                {
                    itemDdlCatgry.DataSource = null;
                    itemDdlCatgry.DataBind();
                }
                ListItem l1 = new ListItem("select Category");
                itemDdlCatgry.Items.Insert(0, l1);
            }
        }
        void ClearInput()
        {
            txtItemName.Text =itemPrice.Text=desciptItem.Text= itemQntyt.Text= string.Empty;
            itemDdlCatgry.ClearSelection();
        }
        void Savedata()
        {
            if (FileUpload1.HasFile)
            {
                string filename = FileUpload1.FileName;
                string extension = Path.GetExtension(filename).ToLower();
                int size = FileUpload1.PostedFile.ContentLength;
                if (extension == ".jpg" || extension == ".jpeg" || extension == ".png" || extension ==".jfif")
                {
                    if (size > 4000000)
                    {
                        Response.Write("<script>alert('file size exceed')</script>");
                    }
                    else
                    {
                        string savePath = Server.MapPath("~/images/") + filename;
                        FileUpload1.SaveAs(savePath);

                        string dbPath = "~/images/" + filename;

                        using (SqlConnection conn = new SqlConnection(GetConnection()))
                        {
                            string query = "INSERT INTO ItmMst (IName, Detail, price, Itmimg, Qnt,CName ) " +
                                 "VALUES (@itmname, @itmDtl, @itmPrice, @itmImg, @itmQnt, @Catgry)";

                            SqlCommand cmd = new SqlCommand(query, conn);
                            cmd.Parameters.AddWithValue("@itmname", txtItemName.Text.Trim());
                            cmd.Parameters.AddWithValue("@itmDtl", desciptItem.Text.Trim());
                            cmd.Parameters.AddWithValue("@itmPrice", itemPrice.Text.Trim());
                            cmd.Parameters.AddWithValue("@itmImg", dbPath);
                            cmd.Parameters.AddWithValue("@itmQnt", itemQntyt.Text);
                            cmd.Parameters.AddWithValue("@Catgry", itemDdlCatgry.SelectedItem.Value.ToString());
                            conn.Open();
                            int a = cmd.ExecuteNonQuery();
                            if (a > 0)
                            {
                                Response.Write("<script>alert('Item added successfully!')</script>");
                                ClearInput();
                            }
                            else
                            {
                                Response.Write("<script>alert('Item added failed!')</script>");
                            }
                            conn.Close();
                        }

                    }
                }
                else
                {
                    Response.Write("<script>alert('unsupported format')</script>");
                }

            }
        }
    }
}