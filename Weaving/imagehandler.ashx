<%@ WebHandler Language="C#" Class="imagehandler" %>

using System;
using System.Web;
using System.Data.SqlClient;
using System.Configuration;

public class imagehandler : IHttpHandler {
    SqlConnection con;
    
    public void ProcessRequest (HttpContext context) {

        string imageid = context.Request.QueryString["ImID"].Trim();
        con = new SqlConnection(ConfigurationManager.ConnectionStrings["myCon"].ConnectionString);

        con.Open();
        SqlCommand command = new SqlCommand("select categoryimage from productadd where productid='"+imageid+"'" , con);
        SqlDataReader dr = command.ExecuteReader();
        if (dr.Read())
        {
            context.Response.BinaryWrite((Byte[])dr[0]);
        }
            con.Close();
            context.Response.End();
       
    }
 
    public bool IsReusable {
        get {
            return false;
        }
    }

}