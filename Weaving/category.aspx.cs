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
public partial class category : System.Web.UI.Page
{
    SqlConnection con;
    SqlCommand cmd;
    SqlDataAdapter adp;
    DataTable dt;
    #region Private Properties
    private int CurrentPage
    {
        get
        {
            object objPage = ViewState["_CurrentPage"];
            int _CurrentPage = 0;
            if (objPage == null)
            {
                _CurrentPage = 0;
            }
            else
            {
                _CurrentPage = (int)objPage;
            }
            return _CurrentPage;
        }
        set { ViewState["_CurrentPage"] = value; }
    }
    private int fistIndex
    {
        get
        {

            int _FirstIndex = 0;
            if (ViewState["_FirstIndex"] == null)
            {
                _FirstIndex = 0;
            }
            else
            {
                _FirstIndex = Convert.ToInt32(ViewState["_FirstIndex"]);
            }
            return _FirstIndex;
        }
        set { ViewState["_FirstIndex"] = value; }
    }
    private int lastIndex
    {
        get
        {

            int _LastIndex = 0;
            if (ViewState["_LastIndex"] == null)
            {
                _LastIndex = 0;
            }
            else
            {
                _LastIndex = Convert.ToInt32(ViewState["_LastIndex"]);
            }
            return _LastIndex;
        }
        set { ViewState["_LastIndex"] = value; }
    }
    #endregion

    #region PagedDataSource
    PagedDataSource _PageDataSource = new PagedDataSource();
    #endregion
    #region Private Methods
    private DataTable GetDataTable()
    {
        //DataTable dtItems = new DataTable();

        //DataColumn dcName = new DataColumn();
        //dcName.ColumnName = "title";
        //dcName.DataType = System.Type.GetType("System.String");
        //dtItems.Columns.Add(dcName);

        //DataRow row;
        //for (int i = 1; i <= 100; i++)
        //{
        //    row = dtItems.NewRow();
        //    row["title"] = "Sample Row:&nbsp;I am putting here sample text for row " + i;
        //    dtItems.Rows.Add(row);

        //}
        //return dtItems;

        con.Open();
        adp = new SqlDataAdapter("select * from productadd", con);
        dt = new DataTable();
        adp.Fill(dt);

        //_PageDataSource = new PagedDataSource();
        //_PageDataSource.DataSource = dt.DefaultView;

        //_PageDataSource.AllowPaging = true;
        //_PageDataSource.PageSize = 4;

        //Binding pg to datalist

        //DataList1.DataSource = _PageDataSource;
        //DataList1.DataBind();
        //GridView1.DataSource = ds;
        //GridView1.DataBind();
        con.Close();
        return dt;

    }

    private void BindItemsList()
    {

        DataTable dataTable = this.GetDataTable();
        _PageDataSource.DataSource = dataTable.DefaultView;
        _PageDataSource.AllowPaging = true;
        _PageDataSource.PageSize = 999;
        _PageDataSource.CurrentPageIndex = CurrentPage;
        ViewState["TotalPages"] = _PageDataSource.PageCount;

      
        this.DataList1.DataSource = _PageDataSource;
        this.DataList1.DataBind();
        this.doPaging();
    }
    private void doPaging()
    {
        DataTable dt = new DataTable();
        dt.Columns.Add("PageIndex");
        dt.Columns.Add("PageText");

        fistIndex = CurrentPage - 5;


        if (CurrentPage > 5)
        {
            lastIndex = CurrentPage + 5;
        }
        else
        {
            lastIndex = 10;
        }
        if (lastIndex > Convert.ToInt32(ViewState["TotalPages"]))
        {
            lastIndex = Convert.ToInt32(ViewState["TotalPages"]);
            fistIndex = lastIndex - 10;
        }

        if (fistIndex < 0)
        {
            fistIndex = 0;
        }

        for (int i = fistIndex; i < lastIndex; i++)
        {
            DataRow dr = dt.NewRow();
            dr[0] = i;
            dr[1] = i + 1;
            dt.Rows.Add(dr);
        }

       
    }
    #endregion
    protected void Page_Load(object sender, EventArgs e)
    {
        //HttpContext.Current.Response.Cache.SetCacheability(HttpCacheability.NoCache);
        //HttpContext.Current.Response.Cache.SetNoServerCaching();
        //HttpContext.Current.Response.Cache.SetNoStore();

        //if (Session["name"] == null)
        //{
        //    Response.Redirect("login.aspx");
        //}
        con = new SqlConnection(ConfigurationManager.ConnectionStrings["myCon"].ConnectionString);

        if (!IsPostBack)
        {
            this.BindItemsList();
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

   
  
  
    protected void DataList1_ItemCommand(object source, DataListCommandEventArgs e)
    {
        if (e.CommandName == "redirect")
        {
            Session["productid"] = Convert.ToString(e.CommandArgument);
            string s = Convert.ToString(e.CommandArgument);
            Response.Redirect("product.aspx");
        }
    }
}
