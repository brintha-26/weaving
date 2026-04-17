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

public partial class product : System.Web.UI.Page
{
    SqlConnection con;
    SqlCommand cmd;
    SqlDataReader dr;
    SqlDataAdapter adp;
    DataSet ds;
    int total = 0, subtot = 0;
    DataTable cart = null;
    protected void Page_Load(object sender, EventArgs e)
    {
        if (Session["productid"] == null)
        {
            Response.Redirect("index.aspx");
        }
        con = new SqlConnection(ConfigurationManager.ConnectionStrings["myCon"].ConnectionString);

        if (!IsPostBack)
        {
            con.Open();
            cmd = new SqlCommand("select * from productadd where productid='" + Session["productid"].ToString() + "'", con);
            dr = cmd.ExecuteReader();
            if (dr.Read())
            {
                            
                    TextBox1.Text = "1";
                    Label1.Text = dr["rate"].ToString().Trim();               
              

                Label2.Text = dr["productname"].ToString().Trim();              
              
            }
            dr.Close();
            con.Close();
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
    protected void ImageButton1_Click(object sender, ImageClickEventArgs e)
    {
        if (Session["cart"] != null)
            ///read Basket_DataTable from session if exist
            cart = (DataTable)Session["cart"];
        else
        {
            //create an empty DataTable and Add some columns to it
            cart = new DataTable();
            cart.Columns.Add("productid");
            cart.Columns.Add("name");
            cart.Columns.Add("quantity");
            cart.Columns.Add("rate");
            cart.Columns.Add("subtotal");
            cart.Columns.Add("custom");
            cart.Columns.Add("notes");
            cart.Columns.Add("areas");
        }
        string areas = string.Empty;
        if (CheckBox1.Checked == true)
        {
            areas = areas + CheckBox1.Text + ",";
        }
        if (CheckBox2.Checked == true)
        {
            areas = areas + CheckBox2.Text + ",";
        }
        if (CheckBox3.Checked == true)
        {
            areas = areas + CheckBox3.Text + ",";
        }
        if (CheckBox4.Checked == true)
        {
            areas = areas + CheckBox4.Text + ",";
        }
        if (CheckBox5.Checked == true)
        {
            areas = areas + CheckBox5.Text + ",";
        }
        //if (CheckBox6.Checked == true)
        //{
        //    areas = areas + CheckBox6.Text + ",";
        //}
        bool Found = false;
        for (int i = 0; i < cart.Rows.Count; i++)
            if (cart.Rows[i][0].ToString() == Session["productid"].ToString())
                Found = true;

        //add to basket
        if (Found == false)
        {
            subtot = (Convert.ToInt32(TextBox1.Text)) * (Convert.ToInt32(Label1.Text));
            string s = @"~\img1\" + FileUpload1.FileName;
            FileUpload1.PostedFile.SaveAs(Server.MapPath(s));
            cart.Rows.Add(new object[] { Session["productid"].ToString().Trim(), Label2.Text, TextBox1.Text, Label1.Text, subtot,s,TextBox2.Text,areas });

        }

        Session["cart"] = cart;
        Response.Redirect("cart.aspx");
    }
}