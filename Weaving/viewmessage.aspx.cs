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

public partial class viewmessage : System.Web.UI.Page
{
    SqlConnection con;
    SqlDataAdapter adp;
    DataSet ds;
    protected void Page_Load(object sender, EventArgs e)
    {
        HttpContext.Current.Response.Cache.SetCacheability(HttpCacheability.NoCache);
        HttpContext.Current.Response.Cache.SetNoServerCaching();
        HttpContext.Current.Response.Cache.SetNoStore();
        if (Session["userlogin"] == null)
        {
            Response.Redirect("userlogin.aspx");
        }
        con = new SqlConnection(ConfigurationManager.ConnectionStrings["myCon"].ConnectionString);
        con.Open();
        adp = new SqlDataAdapter("select * from quality where touser='"+Session["userlogin"].ToString()+"'", con);
        ds = new DataSet();
        adp.Fill(ds, "quality");
        GridView1.DataSource = ds.Tables["quality"];
        GridView1.DataBind();
        con.Close();
        if (Session["userlogin"] != null)
        {
            Linklogin.Text = "Logout";
        }
        else
        {
            Linklogin.Text = "Login";
        }
    }
    protected void Linklogin_Click(object sender, EventArgs e)
    {
        if (Linklogin.Text == "Logout")
        {
            Session.Abandon();
            Session.RemoveAll();
            Response.Redirect("index.aspx");
        }
        else
        {
            Response.Redirect("userlogin.aspx");
        }
    }
}