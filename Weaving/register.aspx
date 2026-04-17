<%@ Page Language="C#" AutoEventWireup="true" CodeFile="register.aspx.cs" Inherits="register" %>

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
         <center><h1>User Registration</h1></center>
    <table class="style1">
            <tr>
                <td class="style2">
                    First Name</td>
                <td class="style3">
                    Last Name</td>
                <td>
                    &nbsp;</td>
                <td>
                    &nbsp;</td>
            </tr>
            <tr>
                <td class="style2">
                    <asp:TextBox ID="txtfname" runat="server" Width="170px"></asp:TextBox>
                </td>
                <td class="style3">
                    <asp:TextBox ID="txtlname" runat="server" Width="170px"></asp:TextBox>
                </td>
                <td>
                    &nbsp;</td>
                <td>
                    &nbsp;</td>
            </tr>
            <tr>
                <td class="style2">
                    <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" 
                        ControlToValidate="txtfname" ErrorMessage="Enter First Name"></asp:RequiredFieldValidator>
                </td>
                <td class="style3">
                    <asp:RequiredFieldValidator ID="RequiredFieldValidator2" runat="server" 
                        ControlToValidate="txtlname" ErrorMessage="Enter Last Name"></asp:RequiredFieldValidator>
                </td>
                <td>
                    &nbsp;</td>
                <td>
                    &nbsp;</td>
            </tr>
            <tr>
                <td class="style2">
                    Email Address (User Id)</td>
                <td class="style3">
                    &nbsp;</td>
                <td>
                    &nbsp;</td>
                <td>
                    &nbsp;</td>
            </tr>
            <tr>
                <td class="style2">
                    <asp:TextBox ID="txtemail" runat="server" Width="170px"></asp:TextBox>
                </td>
                <td class="style3">
                    &nbsp;</td>
                <td>
                    &nbsp;</td>
                <td>
                    &nbsp;</td>
            </tr>
            <tr>
                <td class="style2">
                    <asp:RequiredFieldValidator ID="RequiredFieldValidator3" runat="server" 
                        ControlToValidate="txtemail" ErrorMessage="Enter Email Address"></asp:RequiredFieldValidator>
                    <asp:RegularExpressionValidator ID="RegularExpressionValidator1" runat="server" 
                        ControlToValidate="txtemail" ErrorMessage="Enter Valid Email Address" 
                        ValidationExpression="\w+([-+.']\w+)*@\w+([-.]\w+)*\.\w+([-.]\w+)*"></asp:RegularExpressionValidator>
                </td>
                <td class="style3">
                    &nbsp;</td>
                <td>
                    &nbsp;</td>
                <td>
                    &nbsp;</td>
            </tr>
            <tr>
                <td class="style2">
                    Password</td>
                <td class="style3">
                    Confirm Password</td>
                <td>
                    &nbsp;</td>
                <td>
                    &nbsp;</td>
            </tr>
            <tr>
                <td class="style2">
                    <asp:TextBox ID="txtpwd" runat="server" TextMode="Password" Width="170px"></asp:TextBox>
                </td>
                <td class="style3">
                    <asp:TextBox ID="txtcpwd" runat="server" TextMode="Password" Width="170px"></asp:TextBox>
                </td>
                <td>
                    &nbsp;</td>
                <td>
                    &nbsp;</td>
            </tr>
            <tr>
                <td class="style2">
                    <asp:RequiredFieldValidator ID="RequiredFieldValidator4" runat="server" 
                        ControlToValidate="txtpwd" ErrorMessage="Enter Password"></asp:RequiredFieldValidator>
                </td>
                <td class="style3">
                    <asp:CompareValidator ID="CompareValidator1" runat="server" 
                        ControlToCompare="txtpwd" ControlToValidate="txtcpwd" 
                        ErrorMessage="Password Not Match"></asp:CompareValidator>
                </td>
                <td>
                    &nbsp;</td>
                <td>
                    &nbsp;</td>
            </tr>
            <tr>
                <td class="style2">
                       
                </td>
                <td class="style3">
                    <asp:Button ID="Button1" runat="server" onclick="Button1_Click" Text="Submit" />
                </td>
                <td>
                    &nbsp;</td>
                <td>
                    &nbsp;</td>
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
