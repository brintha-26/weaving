<%@ Page Language="C#" AutoEventWireup="true" CodeFile="cart.aspx.cs" Inherits="cart1" %>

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
         <center><h1>Cart Details</h1></center>
        <asp:GridView ID="GridView1" DataKeyNames="name" runat="server" Width="700px" 
            AutoGenerateColumns="False"  onrowdatabound="GridView1_RowDataBound" 
            BackColor="White" GridLines=None  
            CellPadding="3" HorizontalAlign="Left" ShowFooter=true>
                           <FooterStyle BackColor="White" ForeColor="Black"  />
                            <RowStyle ForeColor="#000066" HorizontalAlign="Center" />
                            <Columns>
                            
                                <asp:TemplateField HeaderText="Product Name">
                                <ItemTemplate>
                                    <asp:Label ID="Labelname" Width="150" runat="server" Text='<%#Eval("name") %>'></asp:Label>
                                </ItemTemplate>
                                
                                </asp:TemplateField>
                                 <asp:TemplateField HeaderText="Quantity">
                                <ItemTemplate>
                                    <asp:Label ID="Labelquantity" Width="100" runat="server" Text='<%#Eval("quantity") %>'></asp:Label>
<%--                                    <asp:TextBox ID="TextBox2" runat="server" Text='<%#Eval("quantity") %>'></asp:TextBox>
--%>                                </ItemTemplate>
                                 
                                </asp:TemplateField>
                                 <asp:TemplateField HeaderText="Rate">
                                <ItemTemplate>
<%--                                    <asp:LinkButton ID="LinkButton1" OnClientClick="return RemoveRow(this)" runat="server">Remove</asp:LinkButton>
--%>                                    <asp:Label ID="Labelrate" Width="100" runat="server" Text='<%#Eval("rate") %>'></asp:Label>
                                     
                                </ItemTemplate>
                                 <FooterTemplate>
                                  <div align=right>
                                    <asp:Label ID="labeln" Font-Bold=true ForeColor="#FF0066" runat="server" Text="Total"></asp:Label>
                                    </div>
                                </FooterTemplate>
                               
                                </asp:TemplateField>
                                <asp:TemplateField HeaderText="SubTotal">
                                <ItemTemplate>
<%--                                    <asp:LinkButton ID="LinkButton1" OnClientClick="return RemoveRow(this)" runat="server">Remove</asp:LinkButton>
--%>                                    <asp:Label ID="Labelsubtotal" Width="100" runat="server" Text='<%#Eval("subtotal") %>'></asp:Label>
                                     
                                </ItemTemplate>
                                <FooterTemplate>
                                <div align=center>
                                    <asp:Label ID="labeltotal" Font-Bold=true ForeColor="#FF0066" runat="server"></asp:Label></div>
                                </FooterTemplate>
                                </asp:TemplateField>
                                  <asp:TemplateField HeaderText="Custom Image">
                                <ItemTemplate>
                                    <asp:Image ID="Image1" Width="50px" Height="50px" ImageUrl='<%#Eval("custom") %>' runat="server" />
                                </ItemTemplate></asp:TemplateField>
                                 <asp:TemplateField HeaderText="Custom Image">
                                <ItemTemplate>
                                    <asp:Label ID="Label1" runat="server" Text='<%#Eval("notes") %>'></asp:Label>
                                  
                                </ItemTemplate></asp:TemplateField>
                                  <asp:HyperLinkField ControlStyle-ForeColor="Red" DataNavigateUrlFields="productid"
                DataNavigateUrlFormatString="?ID={0}" HeaderText="Remove" 
                Text="Remove" />
                            </Columns>
                            <PagerStyle BackColor="White" ForeColor="#000066" HorizontalAlign="Left" />
                            <SelectedRowStyle BackColor="#669999" Font-Bold="True" ForeColor="White" />
                            <HeaderStyle BackColor="#006699" Font-Bold="True" ForeColor="White" />
                      </asp:GridView>
                      <br /> <br />
        <asp:Button ID="Button1" runat="server" Text="Checkout" 
            onclick="Button1_Click" />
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
