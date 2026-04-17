using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;
using System.Configuration;
public partial class register : System.Web.UI.Page
{
    SqlConnection con;
    SqlCommand cmd;
    DateTime dat;
    SqlDataReader dr;
    protected void Page_Load(object sender, EventArgs e)
    {
        con = new SqlConnection(ConfigurationManager.ConnectionStrings["myCon"].ConnectionString);

        dat = DateTime.Now;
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
            cmd = new SqlCommand("select * from registration where email='" + txtemail.Text + "'", con);
            dr = cmd.ExecuteReader();
            if (dr.Read())
            {
                dr.Close();
                ScriptManager.RegisterStartupScript(this, this.GetType(), "alertmessage", "javascript:alert('User Id already registered')", true);
            }
            else
            {
                dr.Close();
               
                cmd = new SqlCommand("insert into registration(firstname,lastname,email,password,cpassword) values ('" + txtfname.Text + "','" + txtlname.Text + "','" + txtemail.Text + "','" + txtpwd.Text + "','" + txtcpwd.Text + "')");
                cmd.Connection = con;
                cmd.ExecuteNonQuery();
                con.Close();
             
                Session["userlogin"] = txtemail.Text;
                string message = "Registered Successfully";
                string url = "index.aspx";
                string script = "window.onload = function(){ alert('";
                script += message;
                script += "');";
                script += "window.location = '";
                script += url;
                script += "'; }";
                ClientScript.RegisterStartupScript(this.GetType(), "Redirect", script, true);
            }

    }
}