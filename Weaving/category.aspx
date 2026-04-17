<%@ Page Language="C#" AutoEventWireup="true" CodeFile="category.aspx.cs" Inherits="category" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
   <title>CUSTOMIZED WEAVING FABRIC DESIGN WEBSITE DEVELOPMENT</title>
    
    	<style type="text/css" media="all">
		@import "global.css";
	</style>
</head>
<body>
    <form id="form1" runat="server">
    <div>
    <div id="wrapper">
	<div id="header">
		<h1> <span class="black">CUSTOMIZED WEAVING FABRIC DESIGN WEBSITE DEVELOPMENT</span></h1>
		
	</div>
	<div id="navi">
		<ul>
			<li><a href="index.aspx">Home</a></li>
            <li><a href="category.aspx">Product</a></li>
            <li><a href="inquiry.aspx">Feedback</a></li>
            <li><a href="viewmessage.aspx">Message</a></li>
			<li>
                <asp:LinkButton ID="Linklogin" runat="server" OnClick="Linklogin_Click" CausesValidation="False">Login</asp:LinkButton></li>
		</ul>
	</div>

    <div id="main">
		<div class="ic"></div>
		<div id="content">
         <center><h1>Product</h1></center>
    	<asp:DataList ID="DataList1" DataKeyField="productid" RepeatColumns="3" 
                        RepeatDirection="Horizontal" runat="server" 
                        onitemcommand="DataList1_ItemCommand">
  
    
    <ItemTemplate>
 <table><tr><td>
    
      <asp:ImageButton ID="ImageButton1"  Width="208" Height="271" CommandName="redirect" CommandArgument='<%# Eval("productid") %>' ImageUrl='<%# "imagehandler.ashx?ImID="+ Eval("productid") %>' runat="server" />
    </td></tr></table>
       <p> <table><tr><td align="left"><div class="colname"><asp:Label ID="Label1" runat="server" Text='<%# Eval("productname") %>'></asp:Label></div></td></tr>
         <tr> <td align="right"> <div class="colrs">Rs <asp:Label ID="Label2" runat="server" Text='<%# Eval("rate") %>'></asp:Label></div></td></tr></table></p>
    </ItemTemplate>
   
    </asp:DataList>
    </div>
		
	</div>
   
<div id="footer">
		<p> CUSTOMIZED WEAVING FABRIC DESIGN WEBSITE DEVELOPMENT  </p>
	</div>
	<div class="cleaner"></div>
</div>
   </div>
    </form>
</body>
</html>
