<%@ Page Language="C#" AutoEventWireup="true" CodeFile="viewuser.aspx.cs" Inherits="viewuser" %>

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
         <center><h1>View User</h1></center>
         <asp:GridView ID="GridView1" Width="944px"  runat="server" AutoGenerateColumns="False" 
            BackColor="White" BorderColor="#CCCCCC" BorderStyle="None" BorderWidth="1px" 
            CellPadding="3" AllowPaging="True" 
            onpageindexchanging="GridView1_PageIndexChanging" onrowdatabound="GridView1_RowDataBound">
            <FooterStyle BackColor="White" ForeColor="#000066" />
            <RowStyle ForeColor="#000066" VerticalAlign=Top />
        <Columns>
          <asp:TemplateField HeaderText="Sno">
                 <ItemTemplate>   
                     <asp:Label Width="100" ID="lblSerial" runat="server" ></asp:Label>
   </ItemTemplate>
                </asp:TemplateField>
        <asp:TemplateField HeaderText="User Name">
        <ItemTemplate>
            <asp:Label Width="200" ID="labname" runat="server" Text='<%#Eval("firstname")+ " " + Eval("lastname")%>'></asp:Label>
        </ItemTemplate>
        </asp:TemplateField>
         <asp:TemplateField HeaderText="User Id">
        <ItemTemplate>
            <asp:Label Width="200" ID="labid" runat="server" Text='<%#Eval("email")%>'></asp:Label>
        </ItemTemplate>
        </asp:TemplateField>      
        </Columns>
            <PagerStyle BackColor="White" ForeColor="#000066" HorizontalAlign="Left" />
            <SelectedRowStyle BackColor="#669999" Font-Bold="True" ForeColor="White" />
            <HeaderStyle BackColor="#006699" Font-Bold="True" HorizontalAlign="Left" ForeColor="White" />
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
