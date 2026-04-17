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

public partial class checkout : System.Web.UI.Page
{
    SqlConnection con;
    SqlCommand cmd;
    SqlDataReader dr;


    DataTable cart = null;
    int total = 0;
    int cartid;
    DateTime dat;
    protected void Page_Load(object sender, EventArgs e)
    {
        con = new SqlConnection(ConfigurationManager.ConnectionStrings["myCon"].ConnectionString);
        if (!IsPostBack)
        {
            if (Session["cart"] != null)
            {
                cart = (DataTable)Session["cart"];
                GridView1.DataSource = cart;
                GridView1.DataBind();
            }
            else
            {
                Response.Redirect("index.aspx");
            }
            if (Session["userlogin"] != null)
            {
                con.Open();
                cmd = new SqlCommand("select * from registration where email='" + Session["userlogin"].ToString() + "'", con);
                dr = cmd.ExecuteReader();
                if (dr.Read())
                {
                    txtfirstname.Text = dr["firstname"].ToString().Trim();
                    txtlastname.Text = dr["lastname"].ToString().Trim();
                    txtemail.Text = dr["email"].ToString().Trim();
                                           
                }
                dr.Close();
                con.Close();
            }
            
        }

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
    protected void GridView1_RowDataBound(object sender, GridViewRowEventArgs e)
    {

        if (e.Row.RowType == DataControlRowType.DataRow)
        {
            total += Convert.ToInt32(DataBinder.Eval(e.Row.DataItem, "subtotal"));
        }
        if (e.Row.RowType == DataControlRowType.Footer)
        {
            Label lblamount = (Label)e.Row.FindControl("labeltotal");
            lblamount.Text = total.ToString();
            labtotal.Text = total.ToString();
        }
    }

    protected void Button1_Click(object sender, EventArgs e)
    {
        Random ran = new Random();
        cartid = ran.Next(1000000);
        dat = DateTime.Now;
     string   useremail = Session["userlogin"].ToString().Trim();
        con.Open();
        cmd = new SqlCommand("insert into checkout values('" + txtfirstname.Text + "','" + txtlastname.Text + "','" + txtemail.Text + "','" + txtaddr.Text + "','" + txtaddr1.Text + "','" + txtcity.Text + "','" + txtstate.Text + "','" + txtzip.Text + "','" + countrydd.SelectedItem.Text + "','" + txtphone.Text + "','" + useremail + "','" + cartid.ToString() + "','" + labtotal.Text + "','" + dat.ToString("dd/MM/yyyy") + "')");
        cmd.Connection = con;
        cmd.ExecuteNonQuery();

        for (int i = 0; i < GridView1.Rows.Count; i++)
        {
            string proid = ((Label)GridView1.Rows[i].FindControl("Labelproductid")).Text.Trim();
            string name = ((Label)GridView1.Rows[i].FindControl("Labelname")).Text.Trim();
            string quan = ((Label)GridView1.Rows[i].FindControl("Labelquantity")).Text.Trim();
            string rate = ((Label)GridView1.Rows[i].FindControl("Labelrate")).Text.Trim();
            string subtot = ((Label)GridView1.Rows[i].FindControl("Labelsubtotal")).Text.Trim();
            string custom = ((Label)GridView1.Rows[i].FindControl("Labelcustom")).Text;
            string notes = ((Label)GridView1.Rows[i].FindControl("Label1")).Text;
            string areas = ((Label)GridView1.Rows[i].FindControl("Label2")).Text;
            cmd = new SqlCommand("insert into cartitems values('" + cartid.ToString() + "','" + useremail + "','" + name.ToString().Trim() + "','" + quan.ToString() + "','" + rate.ToString() + "','" + subtot.ToString() + "','" + labtotal.Text + "','"+custom+"','"+notes+"','" + dat.ToString("dd/MM/yyyy") + "','" + proid + "','"+areas+"')");
            cmd.Connection = con;
            cmd.ExecuteNonQuery();
        }     

        con.Close();       
        Session["cart"] = null;
        string message = "Your Order Id is  " + cartid + " . ";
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