<%@ Page Language="C#" AutoEventWireup="true" CodeFile="productadd.aspx.cs" Inherits="productadd" %>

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
         <center><h1>Create Product</h1></center>
<table class="style1">
            <tr>
                <td class="style2">
                    Product Id <font color="red">*</font></td>
                <td>
                    <asp:TextBox ID="txtproid" runat="server" Width="200px"></asp:TextBox>
                    <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" 
                        ErrorMessage="Enter Product Id" ControlToValidate="txtproid">*</asp:RequiredFieldValidator>
                </td>
            </tr>
            <tr>
                <td class="style2">
                    Product Name <font color="red">*</font>
                </td>
                <td>
                    <asp:TextBox ID="txtproductname" runat="server" Width="200px"></asp:TextBox>
                    <asp:RequiredFieldValidator ID="RequiredFieldValidator2" runat="server" 
                        ErrorMessage="Enter Product Name" ControlToValidate="txtproductname">*</asp:RequiredFieldValidator>
                </td>
            </tr>
            <tr>
                <td class="style2">
                    <asp:Label ID="Label1" runat="server" Text="Rate"></asp:Label><font color="red"><asp:Label
                        ID="Label2" runat="server" Text="*"></asp:Label></font></td>
                <td>
                    <asp:TextBox ID="txtrate" onkeypress="return onlyNos(event,this);" runat="server" Width="200px"></asp:TextBox>
                    <asp:RequiredFieldValidator ID="RequiredFieldValidator3" runat="server" 
                        ErrorMessage="Enter Rate" ControlToValidate="txtrate">*</asp:RequiredFieldValidator>
                </td>
            </tr>
            <tr>
                <td class="style2">
                    Quantity <font color="red">*</font></td>
                <td>
                    <asp:TextBox ID="txtquantity" onkeypress="return onlyNos(event,this);" runat="server" Width="200px"></asp:TextBox>
                    <asp:RequiredFieldValidator ID="RequiredFieldValidator4" runat="server" 
                        ErrorMessage="Enter Quantity" ControlToValidate="txtquantity">*</asp:RequiredFieldValidator>
                </td>
            </tr>
            <tr>
                <td class="style2" style="font-weight: 600; font-size: medium; color: #0099FF">
                    Upload Image</td>
                <td>
                    &nbsp;</td>
            </tr>
            <tr>
                <td class="style2">
                    Category Image(size:208,271) <font color="red">*</font></td>
                <td>
                    <asp:FileUpload ID="FileUpload1" runat="server" />
                    <asp:RegularExpressionValidator ID="RegularExpressionValidator1" runat="server"
                   ControlToValidate="fileupload1"
                   ErrorMessage="Only .jpg,.png,.jpeg,.gif Files are allowed" Font-Bold="False"
                   
                   ValidationExpression="(.*?)\.(jpg|jpeg|png|gif|JPG|JPEG|PNG|GIF)$"></asp:RegularExpressionValidator>
                    <br />
                    <asp:RequiredFieldValidator ID="RequiredFieldValidator5" runat="server" 
                        ControlToValidate="FileUpload1" ErrorMessage="Upload Category Image"></asp:RequiredFieldValidator>
                </td>
            </tr>
            <tr>
                <td class="style2">
                    &nbsp;</td>
                <td>
                    &nbsp;</td>
            </tr>
            <tr>
                <td class="style2">
                    &nbsp;</td>
                <td>
                    <asp:Button ID="Button1" runat="server" Text="Save" onclick="Button1_Click" />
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