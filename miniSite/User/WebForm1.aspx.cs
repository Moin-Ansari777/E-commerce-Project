using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.IO;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace miniSite.User
{
    public partial class WebForm1 : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }
        private string GetConnection()
        {
            return System.Configuration.ConfigurationManager.ConnectionStrings["productCs"].ConnectionString;
        }
        protected void Button1_Click(object sender, EventArgs e)
        {

            if (FileUpload1.HasFile)
            {
                string filename = FileUpload1.FileName;
                string extension = Path.GetExtension(filename).ToLower();
                int size = FileUpload1.PostedFile.ContentLength;
                if (extension == ".jpg" || extension == ".jpeg" || extension == ".png")
                {
                    if (size > 4000000)
                    {
                        Response.Write("<script>alert('file size exceed')</script>");
                    }
                    else
                    {
                        string savePath = Server.MapPath("~/images/Assest/") + filename;
                        FileUpload1.SaveAs(savePath);

                        string dbPath = "~/images/Assest/" + filename;

                        using (SqlConnection conn = new SqlConnection(GetConnection()))
                        {
                            string query = "INSERT INTO [SiteAssest] (AssestName, ImagePath, AltText) values (@imgName,@imgPath,@imgAlt)";
                            SqlCommand cmd = new SqlCommand(query, conn);
                            cmd.Parameters.AddWithValue("@imgName",TextBox1.Text);
                            cmd.Parameters.AddWithValue("@imgPath",dbPath);
                            cmd.Parameters.AddWithValue("@imgAlt",TextBox2.Text);
                            conn.Open();
                            int a = cmd.ExecuteNonQuery();
                            if (a > 0)
                            {
                                Response.Write("<script>alert('Item added successfully!')</script>");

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
