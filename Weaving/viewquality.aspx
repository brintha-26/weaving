<%@ Page Language="C#" AutoEventWireup="true" CodeFile="viewquality.aspx.cs" Inherits="viewquality" %>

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
			 <li><a href="productadd.aspx">Product</a></li>
            <li><a href="viewuser.aspx">View User</a></li>
            <li><a href="vieworder.aspx">View Order</a></li>
            <li><a href="viewquality.aspx">Feedback</a></li>
             <li><a href="sendmsg.aspx">Send Message</a></li>
			<li>
                <asp:LinkButton ID="Linklogin" runat="server" OnClick="Linklogin_Click" CausesValidation="False">Logout</asp:LinkButton></li>
		</ul>
	</div>

    <div id="main">
		<div class="ic"></div>
		<div id="content">  
         <center><h1>View Feedback</h1></center>
        <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False">
            <Columns>
                <asp:BoundField DataField="productname" HeaderText="Message" />
                <asp:BoundField DataField="message" HeaderText="Product Name" />
                <asp:BoundField DataField="username" HeaderText="User id" />
            </Columns>
        </asp:GridView>
    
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