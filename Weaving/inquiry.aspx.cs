using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;
using System.Configuration;
public partial class inquiry : System.Web.UI.Page
{
    SqlConnection con;
    SqlCommand cmd;
    protected void Page_Load(object sender, EventArgs e)
    {
        if (Session["userlogin"] == null)
        {
            Response.Redirect("userlogin.aspx");
        }
        con = new SqlConnection(ConfigurationManager.ConnectionStrings["myCon"].ConnectionString);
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
    protected void Button1_Click(object sender, EventArgs e)
    {
        con.Open();
        cmd = new SqlCommand("insert into quality values('" + TextBox1.Text + "','" + TextBox2.Text + "','"+Session["userlogin"].ToString()+"','admin')");
        cmd.Connection = con;
        cmd.ExecuteNonQuery();
        con.Close();
    }
}