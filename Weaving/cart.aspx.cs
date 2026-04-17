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

public partial class cart1 : System.Web.UI.Page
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
        }
        if (Session["cart"] != null)
            ///read Basket_DataTable from session if exist
            cart = (DataTable)Session["cart"];
        if (Request["ID"] != null)
        {
            for (int i = 0; i < cart.Rows.Count; i++)
            {


                if (cart.Rows[i][0].ToString() == Request["ID"].ToString())
                    cart.Rows.Remove(cart.Rows[i]);
                GridView1.DataSource = cart;
                GridView1.DataBind();
            }
           
            Session["cart"] = cart;
           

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
        }
    }
    protected void Button1_Click(object sender, EventArgs e)
    {
        if (Session["userlogin"] != null)
        {
            Response.Redirect("checkout.aspx");
        }
        else
        {
            Response.Redirect("userlogin.aspx");
        }
    }
}