<%@ Page Language="C#" AutoEventWireup="true" CodeFile="userlogin.aspx.cs" Inherits="index" %>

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
            <li><a href="inquiry.aspx">Quality</a></li>
            <li><a href="viewmessage.aspx">Message</a></li>
			<li>
                <asp:LinkButton ID="Linklogin" runat="server" OnClick="Linklogin_Click" CausesValidation="False">Login</asp:LinkButton></li>
		</ul>
	</div>

    <div id="main">
		<div class="ic"></div>
		<div id="content"> 
         <center><h1>User login</h1></center>
         <table class="style1">
                                <tr>
                                    <td class="style2">
                                        Email Id</td>
                                            <td>
                                                <asp:TextBox ID="TextBox1" CssClass="txt" runat="server"></asp:TextBox>
                                            </td>
                                        </tr>
                                       
                                <tr>
                                            <td class="style2">
                                             
                                                </td>
                                            <td>
                                                &nbsp;</td>
                                        </tr>
                                                                    
                               
                                        <tr>
                                            <td class="style2">
                                                Password</td>
                                            <td>
                                                <asp:TextBox ID="TextBox2" CssClass="txt" runat="server" TextMode="Password"></asp:TextBox>
                                            </td>
                                        </tr>
                                        <tr>
                                            <td class="style2">
                                                &nbsp;</td>
                                            <td>
                                                <asp:Label ID="Label1" runat="server" ForeColor="#CC0000" Visible="False"></asp:Label>
                                            </td>
                                        </tr>
                                       
                                        <tr>
                                            <td class="style2">
                                                &nbsp;</td>
                                            <td>
                                                
                                                <table class="style1">
                                                    <tr>
                                                        <td>
                                                           <asp:Button ID="Button1" runat="server" Text="Login" onclick="Button1_Click" /></td>
                                                        <td>
                                                            <asp:Button ID="Button2" runat="server" onclick="Button2_Click" 
                                                                Text="Registration" />
                                                        </td>
                                                    </tr>
                                                    <tr>
                                                        <td>
                                                            &nbsp;</td>
                                                        <td>
                                                            &nbsp;</td>
                                                    </tr>
                                                </table>
                                            </td>
                                        </tr>
                                    </table>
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