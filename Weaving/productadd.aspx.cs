using System;
using System.Collections;
using System.Configuration;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.Security;
using System.Web.UI;
using System.Web.UI.HtmlControls;
using System.Web.UI.WebControls;
using System.Web.UI.WebControls.WebParts;
using System.Xml.Linq;
using System.Data.SqlClient;

public partial class productadd : System.Web.UI.Page
{
    SqlConnection con;
    SqlCommand cmd;
    SqlDataAdapter adp;    
    SqlDataReader dr;
    DateTime dat;
   
    protected void Page_Load(object sender, EventArgs e)
    {
        if (Session["adminlogin"] == null)
        {
            Response.Redirect("adminlogin.aspx");
        }
        con = new SqlConnection(ConfigurationManager.ConnectionStrings["myCon"].ConnectionString);

    }
   
    protected void Button1_Click(object sender, EventArgs e)
    {
        con.Open();
        cmd = new SqlCommand("insert into productadd values('" + txtproid.Text + "','" + txtproductname.Text + "','" + txtrate.Text + "','" + txtquantity.Text + "',null)");
        cmd.Connection = con;
        cmd.ExecuteNonQuery();
        con.Close();
        if (FileUpload1.HasFile)
        {
            //getting length of uploaded file
            int length = FileUpload1.PostedFile.ContentLength;
            //create a byte array to store the binary image data
            byte[] imgbyte = new byte[length];
            //store the currently selected file in memeory
            HttpPostedFile img = FileUpload1.PostedFile;
            //set the binary data
            img.InputStream.Read(imgbyte, 0, length);
            //string imagename = txtImageName.Text;
            //use the web.config to store the connection string
            // SqlConnection con = new SqlConnection(strcon);
            con.Open();
            cmd = new SqlCommand("update productadd set categoryimage=@imagedata where productid='" + txtproid.Text + "'", con);
            // cmd.Parameters.Add("@imagename", SqlDbType.VarChar, 50).Value = imagename;
            cmd.Parameters.Add("@imagedata", SqlDbType.Image).Value = imgbyte;
            int count = cmd.ExecuteNonQuery();
            con.Close();
            //if (count == 1)
            //{
            //   // BindGridData();
            //   // txtImageName.Text = string.Empty;
            //   // ScriptManager.RegisterStartupScript(this, this.GetType(), "alertmessage", "javascript:alert('" + imagename + " image inserted successfully')", true);
            //}
        }
        ScriptManager.RegisterStartupScript(this, this.GetType(), "alertmessage", "javascript:alert('" + txtproid.Text + "  inserted successfully')", true);
        txtproid.Text = "";
        txtproductname.Text = "";
        txtquantity.Text = "";
        txtrate.Text = "";

    }
    protected void Linklogin_Click(object sender, EventArgs e)
    {
        Session.Abandon();
        Session.RemoveAll();
        Response.Redirect("index.aspx");
    }
}