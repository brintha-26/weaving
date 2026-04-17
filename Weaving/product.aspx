<%@ Page Language="C#" AutoEventWireup="true" CodeFile="product.aspx.cs" Inherits="product" %>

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
         <center><h1>Product Details</h1></center>
        <table><tr><td valign="top">
					<div id="sidebar1">
					

                        <img  Width="208" Height="271" src="imagehandler.ashx?ImID=<%=Session["productid"] %>" alt="" />
					</div>	
					</td>
					
					<td valign="top">
					<div id="cols1">
					  <h2>
                          <asp:Label ID="Label2" runat="server" ></asp:Label>

                        </h2>
					<div class="col1">
                        <asp:Panel ID="Panel1" runat="server">
                          <table class="style1">
					    
                            <tr>
                          
                                <td class="style2" style="font-size: medium">
                                <table><tr>
                                    <td style="width:100px;">Quantity</td>
                                                    <td style="width:100px;">
                                                        <asp:TextBox ID="TextBox1" runat="server" onkeypress="return onlyNos(event,this);" Height="26px" Width="50px"></asp:TextBox>
                                                    </td>
                                                     <td class="style2" style="width:100px;font-size: medium">
                                                         Rate</td>
                                                    <td style="color: #FF0066;width:100px; font-weight: 600;">
                                                        Rs <asp:Label ID="Label1" runat="server" Font-Bold="True" Font-Size="12pt" 
                                                            Text=""></asp:Label>
                                                    </td>
                                                  
                                               </tr>
                                    <tr>
                                        <td style="width:100px;">
                                            Customize Image</td>
                                        <td style="width:100px;">
                                            <asp:FileUpload ID="FileUpload1" runat="server" />
                                        </td>
                                        <td class="style2" style="width:100px;font-size: medium">
                                            &nbsp;</td>
                                        <td style="color: #FF0066;width:100px; font-weight: 600;">
                                            &nbsp;</td>
                                    </tr>
                                    <tr>
                                        <td style="width:100px;">
                                            Areas</td>
                                        <td style="width:100px;">
                                            <asp:CheckBox ID="CheckBox1" runat="server" Text="Left Arms" /> <br />
                                            <asp:CheckBox ID="CheckBox2" runat="server" Text="Right Arms" /><br />
                                            <asp:CheckBox ID="CheckBox3" runat="server" Text="Front" /><br />
                                            <asp:CheckBox ID="CheckBox4" runat="server" Text="Back" /><br />
                                            <asp:CheckBox ID="CheckBox5" runat="server" Text="Pocket" /><br />
                                           <%-- <asp:CheckBox ID="CheckBox6" runat="server" Text="Colore" />--%>
                                        </td>
                                        <td class="style2" style="width:100px;font-size: medium">
                                            &nbsp;</td>
                                        <td style="color: #FF0066;width:100px; font-weight: 600;">
                                            &nbsp;</td>
                                    </tr>
                                    <tr>
                                        <td style="width:100px;">
                                            Quotes</td>
                                        <td style="width:100px;">
                                            <asp:TextBox ID="TextBox2" runat="server" Height="66px" TextMode="MultiLine"></asp:TextBox>
                                        </td>
                                        <td class="style2" style="width:100px;font-size: medium">
                                            &nbsp;</td>
                                        <td style="color: #FF0066;width:100px; font-weight: 600;">
                                            &nbsp;</td>
                                    </tr>
                                    </table></td></tr>
                                              
                                                <tr>
                                                    
                                                    <td class="style3">
                                                        <asp:ImageButton ID="ImageButton1" runat="server" 
                                                            ImageUrl="add-to-cart-button1.png" 
                                                            onclick="ImageButton1_Click" /></td>
                                                
                                                </tr>
                                               
                                            </table>
                        </asp:Panel>
                       
					</div><br />
				
					</div>
					</td></tr></table>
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