<%@ Page Language="C#" AutoEventWireup="true" CodeFile="vieworder.aspx.cs" Inherits="vieworder" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
   
    <script src="js/jquery-1.6.2.min.js" type="text/javascript" charset="utf-8"></script>
	<script src="js/jquery.jcarousel.min.js" type="text/javascript" charset="utf-8"></script>
	<script src="js/cufon-yui.js" type="text/javascript"></script>
	<script src="js/Verdana_400-Verdana_700.font.js" type="text/javascript"></script>
	<!--[if IE 6]>
		<script src="js/DD_belatedPNG-min.js" type="text/javascript" charset="utf-8"></script>
	<![endif]-->
	<script src="js/functions.js" type="text/javascript" charset="utf-8"></script>
     <script type="text/javascript">
         $("[src*=plus]").live("click", function () {
             $(this).closest("tr").after("<tr><td></td><td colspan = '999'>" + $(this).next().html() + "</td></tr>")
             $(this).attr("src", "minus.png");
         });
         $("[src*=minus]").live("click", function () {
             $(this).attr("src", "plus.png");
             $(this).closest("tr").next().remove();
         });
</script>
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
         <center><h1>View Orders</h1></center>
          <asp:GridView ID="GridView1" DataKeyNames="cartid" runat="server" AutoGenerateColumns="False" 
            onrowdatabound="GridView1_RowDataBound" GridLines="None" CssClass="Grid" AllowPaging="True" 
                                onpageindexchanging="GridView1_PageIndexChanging" 
                                 >
            <RowStyle VerticalAlign="Top" HorizontalAlign="Justify" />
            <Columns>
            
                <asp:TemplateField>
                <ItemTemplate>
                    <img alt = "" style="cursor: pointer" src="plus.png" />
                    <asp:Panel ID="pnlOrders"  runat="server" Style="display: none">
                        <asp:GridView ID="gvOrders" runat="server" GridLines="None" CssClass="ChildGrid" AutoGenerateColumns="false" >
                           <RowStyle VerticalAlign="Top" HorizontalAlign="Center" />
                            <Columns>
                                <asp:BoundField DataField="name" HeaderText="Product Name" />
                                <asp:BoundField  DataField="quantity" HeaderText="Quantity" />
                                 <asp:BoundField  DataField="rate" HeaderText="Rate" />
                                <asp:BoundField  DataField="subtotal" HeaderText="Sub Total" />
                                  <asp:TemplateField HeaderText="Custom Image">
            <ItemTemplate>
                              <asp:Image ID="Image1" Width="50px" Height="50px" ImageUrl='<%#Eval("custom")%>' runat="server" />
            </ItemTemplate>
            </asp:TemplateField>
             <asp:BoundField  DataField="areas" HeaderText="Areas" />
                                
                               <asp:BoundField  DataField="notes" HeaderText="Notes" />
                                
                            </Columns>
                        </asp:GridView>
                    </asp:Panel>
                </ItemTemplate>
            </asp:TemplateField>
             <asp:TemplateField HeaderText="Sno">
                 <ItemTemplate>   
                     <asp:Label  ID="lblSerial" runat="server" ></asp:Label>
   </ItemTemplate>
                </asp:TemplateField>

            <asp:TemplateField HeaderText="User Id">
            <ItemTemplate>
                <asp:Label  ID="Labeluser" runat="server" Text='<%#Eval("userid")%>'></asp:Label>
            </ItemTemplate>
            </asp:TemplateField>
            <asp:TemplateField HeaderText="User Name">
            <ItemTemplate>
                <asp:Label  ID="Labelname" runat="server" Text='<%#Eval("firstname")+ " " + Eval("lastname")%>'></asp:Label>
            </ItemTemplate>
            </asp:TemplateField>
             <asp:TemplateField HeaderText="Address">
            <ItemTemplate>
                <asp:Label  ID="Labeladdr" runat="server" Text='<%#Eval("address1")+ "<br /> " + Eval("address2")+ "<br /> " + Eval("city")+ "<br /> " + Eval("state")+ "<br /> " + Eval("country")+ "<br /> " + Eval("phone")+ "<br /> " + Eval("zip")%>'></asp:Label>
            </ItemTemplate>
            </asp:TemplateField>
              
             <asp:TemplateField HeaderText="Amount">
            <ItemTemplate>
                <asp:Label  ID="Labelamt" runat="server" Text='<%#Eval("totalamount")%>'></asp:Label>
            </ItemTemplate>
            </asp:TemplateField>
              <asp:TemplateField HeaderText="Order Id">
            <ItemTemplate>
                <asp:Label  ID="Labelcartid" runat="server" Text='<%#Eval("cartid")%>'></asp:Label>
            </ItemTemplate>
            </asp:TemplateField>
            </Columns>
            <PagerStyle BackColor="White" ForeColor="#000066" HorizontalAlign="Left" />
            <SelectedRowStyle BackColor="#669999" Font-Bold="True" ForeColor="White" />
            <HeaderStyle BackColor="#006699" HorizontalAlign="Left" Font-Bold="True" ForeColor="White" />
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
