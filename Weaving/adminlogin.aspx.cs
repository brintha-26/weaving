using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;
using System.Configuration;
public partial class adminlogin : System.Web.UI.Page
{
    SqlConnection con;
    SqlCommand cmd;
    SqlDataReader dr;
    protected void Page_Load(object sender, EventArgs e)
    {
        con = new SqlConnection(ConfigurationManager.ConnectionStrings["myCon"].ConnectionString);

    }
    protected void Button1_Click(object sender, EventArgs e)
    {
        con.Open();
        cmd = new SqlCommand("select * from adminlogin where loginname=@name and password=@password", con);
        cmd.Parameters.AddWithValue("@name", TextBox1.Text);
        cmd.Parameters.AddWithValue("@password", TextBox2.Text);
        dr = cmd.ExecuteReader();
        if (dr.Read())
        {
            Session["adminlogin"] = TextBox1.Text;
            Response.Redirect("productadd.aspx");
        }
        else
        {
            Label1.Visible = true;
            Label1.Text = "Invalid User Id or Password";
        }
        dr.Close();
        con.Close();
    }
    protected void Linklogin_Click(object sender, EventArgs e)
    {      
            Session.Abandon();
            Session.RemoveAll();
            Response.Redirect("index.aspx");      
    }
}
