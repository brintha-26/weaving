<%@ Page Language="C#" AutoEventWireup="true" CodeFile="checkout.aspx.cs" Inherits="checkout" %>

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
		<div id="content">      <asp:GridView ID="GridView1" DataKeyNames="name" runat="server" Width="700px" 
            AutoGenerateColumns="False"  onrowdatabound="GridView1_RowDataBound" 
            BackColor="White" GridLines=None  
            CellPadding="3" HorizontalAlign="Left" ShowFooter=true>
                           <FooterStyle BackColor="White" ForeColor="Black"  />
                            <RowStyle ForeColor="#000066" HorizontalAlign="Center" />
                            <Columns>
                            
                                <asp:TemplateField HeaderText="Product Name">
                                <ItemTemplate>
                                    <asp:Label ID="Labelname" Width="280" runat="server" Text='<%#Eval("name") %>'></asp:Label>
                                     <asp:Label ID="Labelproductid" Visible="false" runat="server" Text='<%#Eval("productid") %>'></asp:Label>
                              
                                </ItemTemplate>
                                
                                </asp:TemplateField>
                                 <asp:TemplateField HeaderText="Quantity">
                                <ItemTemplate>
                                    <asp:Label ID="Labelquantity" Width="140" runat="server" Text='<%#Eval("quantity") %>'></asp:Label>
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
                                    <asp:Label ID="Labelcustom" runat="server" Visible="false" Text='<%#Eval("custom") %>'></asp:Label>
                                </ItemTemplate></asp:TemplateField>
                                 <asp:TemplateField HeaderText="Notes">
                                <ItemTemplate>
                                    <asp:Label ID="Label1" runat="server" Text='<%#Eval("notes") %>'></asp:Label>
                                    <asp:Label ID="Label2" runat="server" Visible="false" Text='<%#Eval("areas") %>'></asp:Label>
                                  
                                </ItemTemplate></asp:TemplateField>
                               
                            </Columns>
                            <PagerStyle BackColor="White" ForeColor="#000066" HorizontalAlign="Left" />
                            <SelectedRowStyle BackColor="#669999" Font-Bold="True" ForeColor="White" />
                            <HeaderStyle BackColor="#006699" Font-Bold="True" ForeColor="White" />
                      </asp:GridView>
                      <br />
    <table class="style1" cellpadding=5px; cellspacing=5px;>
                            <tr>
                                <td style="font-size: medium; font-weight: 600; color: #0099FF">
                                   </td>
                                                <td>
                                                    &nbsp;</td>
                                            </tr>
                                            <tr>
                                                <td>
                                                    First Name <FONT color="Red">*</FONT>          </td>               
                                                      <td>
                                                          Last Name <FONT color="Red">*</FONT></td>
                                            </tr>
                                            <tr>
                                                <td>
                                                    <asp:TextBox ID="txtfirstname" runat="server" Width="190px"></asp:TextBox>
                                                </td>
                                                <td>
                                                    <asp:TextBox ID="txtlastname" runat="server" Width="190px"></asp:TextBox>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td>
                                                    <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" 
                                                        ControlToValidate="txtfirstname" ErrorMessage="Enter First Name" 
                                                        ValidationGroup="validate"></asp:RequiredFieldValidator>
                                                </td>
                                                <td>
                                                    <asp:RequiredFieldValidator ID="RequiredFieldValidator2" runat="server" 
                                                        ControlToValidate="txtlastname" ErrorMessage="Enter Last Name" 
                                                        ValidationGroup="validate"></asp:RequiredFieldValidator>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td>
                                                    Email Address <FONT color="Red">*</FONT></td>
                                                <td>
                                                    &nbsp;</td>
                                            </tr>
                                            <tr>
                                                <td>
                                                    <asp:TextBox ID="txtemail" runat="server" Width="190px"></asp:TextBox>
                                                </td>
                                                <td>
                                                    <asp:RegularExpressionValidator ID="RegularExpressionValidator3" runat="server" 
                                                        ControlToValidate="txtemail" ErrorMessage="Enter Email Address Correctly" 
                                                        ValidationExpression="\w+([-+.']\w+)*@\w+([-.]\w+)*\.\w+([-.]\w+)*" 
                                                        ValidationGroup="validate"></asp:RegularExpressionValidator>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td>
                                                    <asp:RequiredFieldValidator ID="RequiredFieldValidator3" runat="server" 
                                                        ControlToValidate="txtemail" ErrorMessage="Enter Email Address" 
                                                        ValidationGroup="validate"></asp:RequiredFieldValidator>
                                                </td>
                                                <td>
                                                    &nbsp;</td>
                                            </tr>
                                            <tr>
                                                <td>
                                                    Address <FONT color="Red">*</FONT>
                                                </td>
                                                <td>
                                                    City <FONT color="Red">*</FONT></td>
                                            </tr>
                                            <tr>
                                                <td>
                                                    <asp:TextBox ID="txtaddr" runat="server" Width="190px"></asp:TextBox>
                                                </td>
                                                <td>
                                                    <asp:TextBox ID="txtcity" runat="server" Width="190px"></asp:TextBox>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td>
                                                    <asp:RequiredFieldValidator ID="RequiredFieldValidator4" runat="server" 
                                                        ControlToValidate="txtaddr" ErrorMessage="Enter Address" 
                                                        ValidationGroup="validate"></asp:RequiredFieldValidator>
                                                </td>
                                                <td>
                                                    <asp:RequiredFieldValidator ID="RequiredFieldValidator5" runat="server" 
                                                        ControlToValidate="txtcity" ErrorMessage="Enter City" 
                                                        ValidationGroup="validate"></asp:RequiredFieldValidator>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td>
                                                    &nbsp;</td>
                                                <td>
                                                    State/Province <FONT color="Red">*</FONT></td>
                                            </tr>
                                            <tr>
                                                <td>
                                                    <asp:TextBox ID="txtaddr1" runat="server" Width="190px"></asp:TextBox>
                                                </td>
                                                <td>
                                                    <asp:TextBox ID="txtstate" runat="server" Width="190px"></asp:TextBox>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td>
                                                    &nbsp;</td>
                                                <td>
                                                    <asp:RequiredFieldValidator ID="RequiredFieldValidator6" runat="server" 
                                                        ControlToValidate="txtstate" ErrorMessage="Enter State" 
                                                        ValidationGroup="validate"></asp:RequiredFieldValidator>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td>
                                                    Zip/Postal Code <FONT color="Red">*</FONT></td>
                                                <td>
                                                    Country <FONT color="Red">*</FONT></td>
                                            </tr>
                                            <tr>
                                                <td>
                                                    <asp:TextBox ID="txtzip" runat="server" Width="190px"></asp:TextBox>
                                                </td>
                                                <td>
                                                    <asp:DropDownList ID="countrydd" runat="server">
                         <asp:ListItem  value="AF">Afghanistan</asp:ListItem>
                                <asp:ListItem value="AX">Aland Islands</asp:ListItem>
                                <asp:ListItem value="AL">Albania</asp:ListItem>
                                <asp:ListItem value="DZ">Algeria</asp:ListItem>
                                <asp:ListItem value="AS">American Samoa</asp:ListItem>
                                <asp:ListItem value="AD">Andorra</asp:ListItem>
                                <asp:ListItem value="AO">Angola</asp:ListItem>
                                <asp:ListItem value="AI">Anguilla</asp:ListItem>
                                <asp:ListItem value="AQ">Antarctica</asp:ListItem>
                                <asp:ListItem value="AG">Antigua and Barbuda</asp:ListItem>
                                <asp:ListItem value="AR">Argentina</asp:ListItem>
                                <asp:ListItem value="AM">Armenia</asp:ListItem>
                                <asp:ListItem value="AW">Aruba</asp:ListItem>
                                <asp:ListItem value="AU">Australia</asp:ListItem>
                                <asp:ListItem value="AT">Austria</asp:ListItem>
                                <asp:ListItem value="AZ">Azerbaijan</asp:ListItem>
                                <asp:ListItem value="BS">Bahamas</asp:ListItem>
                                <asp:ListItem value="BH">Bahrain</asp:ListItem>
                                <asp:ListItem value="BD">Bangladesh</asp:ListItem>
                                <asp:ListItem value="BB">Barbados</asp:ListItem>
                                <asp:ListItem value="BY">Belarus</asp:ListItem>
                                <asp:ListItem value="BE">Belgium</asp:ListItem>
                                <asp:ListItem value="BZ">Belize</asp:ListItem>
                                <asp:ListItem value="BJ">Benin</asp:ListItem>
                                <asp:ListItem value="BM">Bermuda</asp:ListItem>
                                <asp:ListItem value="BT">Bhutan</asp:ListItem>
                                <asp:ListItem value="BO">Bolivia</asp:ListItem>
                                <asp:ListItem value="BA">Bosnia</asp:ListItem>
                                <asp:ListItem value="BW">Botswana</asp:ListItem>
                                <asp:ListItem value="BV">Bouvet Island</asp:ListItem>
                                <asp:ListItem value="BR">Brazil</asp:ListItem>
                                <asp:ListItem value="BN">Brunei</asp:ListItem>
                                <asp:ListItem value="BG">Bulgaria</asp:ListItem>
                                <asp:ListItem value="BF">Burkina Faso</asp:ListItem>
                                <asp:ListItem value="BI">Burundi</asp:ListItem>
                                <asp:ListItem value="KH">Cambodia</asp:ListItem>
                                <asp:ListItem value="CM">Cameroon</asp:ListItem>
                                <asp:ListItem value="CA">Canada</asp:ListItem>
                                <asp:ListItem value="CV">Cape Verde</asp:ListItem>
                                <asp:ListItem value="KY">Cayman Islands</asp:ListItem>
                                <asp:ListItem value="CF">Central African</asp:ListItem>
                                <asp:ListItem value="TD">Chad</asp:ListItem>
                                <asp:ListItem value="CL">Chile</asp:ListItem>
                                <asp:ListItem value="CN">China</asp:ListItem>
                                <asp:ListItem value="CX">Christmas Island</asp:ListItem>
                                <asp:ListItem value="CC">Cocos Islands</asp:ListItem>
                                <asp:ListItem value="CO">Colombia</asp:ListItem>
                                <asp:ListItem value="KM">Comoros</asp:ListItem>
                                <asp:ListItem value="CG">Congo</asp:ListItem>
                                <asp:ListItem value="CD">Congo</asp:ListItem>
                                <asp:ListItem value="CK">Cook Islands</asp:ListItem>
                                <asp:ListItem value="CR">Costa Rica</asp:ListItem>
                                <asp:ListItem value="CI">Cote D&#39;ivoire</asp:ListItem>
                                <asp:ListItem value="HR">Croatia</asp:ListItem>
                                <asp:ListItem value="CU">Cuba</asp:ListItem>
                                <asp:ListItem value="CY">Cyprus</asp:ListItem>
                                <asp:ListItem value="CZ">Czech</asp:ListItem>
                                <asp:ListItem value="DK">Denmark</asp:ListItem>
                                <asp:ListItem value="DJ">Djibouti</asp:ListItem>
                                <asp:ListItem value="DM">Dominica</asp:ListItem>
                                <asp:ListItem value="EC">Ecuador</asp:ListItem>
                                <asp:ListItem value="EG">Egypt</asp:ListItem>
                                <asp:ListItem value="SV">El Salvador</asp:ListItem>
                                <asp:ListItem value="GQ">Equatorial Guinea</asp:ListItem>
                                <asp:ListItem value="ER">Eritrea</asp:ListItem>
                                <asp:ListItem value="EE">Estonia</asp:ListItem>
                                <asp:ListItem value="ET">Ethiopia</asp:ListItem>
                                <asp:ListItem value="FK">Falkland Islands</asp:ListItem>
                                <asp:ListItem value="FO">Faroe Islands</asp:ListItem>
                                <asp:ListItem value="FJ">Fiji</asp:ListItem>
                                <asp:ListItem value="FI">Finland</asp:ListItem>
                                <asp:ListItem value="FR">France</asp:ListItem>
                                <asp:ListItem value="GF">French Guiana</asp:ListItem>
                                <asp:ListItem value="TF">French Southern</asp:ListItem>
                                <asp:ListItem value="GA">Gabon</asp:ListItem>
                                <asp:ListItem value="GM">Gambia</asp:ListItem>
                                <asp:ListItem value="GE">Georgia</asp:ListItem>
                                <asp:ListItem value="DE">Germany</asp:ListItem>
                                <asp:ListItem value="GH">Ghana</asp:ListItem>
                                <asp:ListItem value="GI">Gibraltar</asp:ListItem>
                                <asp:ListItem value="GR">Greece</asp:ListItem>
                                <asp:ListItem value="GL">Greenland</asp:ListItem>
                                <asp:ListItem value="GD">Grenada</asp:ListItem>
                                <asp:ListItem value="GP">Guadeloupe</asp:ListItem>
                                <asp:ListItem value="GU">Guam</asp:ListItem>
                                <asp:ListItem value="GT">Guatemala</asp:ListItem>
                                <asp:ListItem value="GG">Guernsey</asp:ListItem>
                                <asp:ListItem value="GN">Guinea</asp:ListItem>
                                <asp:ListItem value="GW">Guinea-bissau</asp:ListItem>
                                <asp:ListItem value="GY">Guyana</asp:ListItem>
                                <asp:ListItem value="HT">Haiti</asp:ListItem>
                                <asp:ListItem value="HM">Mcdonald</asp:ListItem>
                                <asp:ListItem value="VA">Vatican</asp:ListItem>
                                <asp:ListItem value="HN">Honduras</asp:ListItem>
                                <asp:ListItem value="HK">Hong Kong</asp:ListItem>
                                <asp:ListItem value="HU">Hungary</asp:ListItem>
                                <asp:ListItem value="IS">Iceland</asp:ListItem>
                                <asp:ListItem Selected="True" value="IN">India</asp:ListItem>
                                <asp:ListItem value="ID">Indonesia</asp:ListItem>
                                <asp:ListItem value="IR">Iran</asp:ListItem>
                                <asp:ListItem value="IQ">Iraq</asp:ListItem>
                                <asp:ListItem value="IE">Ireland</asp:ListItem>
                                <asp:ListItem value="IM">Isle of Man</asp:ListItem>
                                <asp:ListItem value="IT">Italy</asp:ListItem>
                                <asp:ListItem value="JM">Jamaica</asp:ListItem>
                                <asp:ListItem value="JP">Japan</asp:ListItem>
                                <asp:ListItem value="JE">Jersey</asp:ListItem>
                                <asp:ListItem value="JO">Jordan</asp:ListItem>
                                <asp:ListItem value="KZ">Kazakhstan</asp:ListItem>
                                <asp:ListItem value="KE">Kenya</asp:ListItem>
                                <asp:ListItem value="KI">Kiribati</asp:ListItem>
                                <asp:ListItem value="KP">Korea North,</asp:ListItem>
                                <asp:ListItem value="KR">Korea South</asp:ListItem>
                                <asp:ListItem value="KW">Kuwait</asp:ListItem>
                                <asp:ListItem value="KG">Kyrgyzstan</asp:ListItem>
                                <asp:ListItem value="LA">Lao</asp:ListItem>
                                <asp:ListItem value="LV">Latvia</asp:ListItem>
                                <asp:ListItem value="LB">Lebanon</asp:ListItem>
                                <asp:ListItem value="LS">Lesotho</asp:ListItem>
                                <asp:ListItem value="LR">Liberia</asp:ListItem>
                                <asp:ListItem value="LY">Libyan</asp:ListItem>
                                <asp:ListItem value="LI">Liechtenstein</asp:ListItem>
                                <asp:ListItem value="LT">Lithuania</asp:ListItem>
                                <asp:ListItem value="LU">Luxembourg</asp:ListItem>
                                <asp:ListItem value="MO">Macao</asp:ListItem>
                                <asp:ListItem value="MK">Macedonia</asp:ListItem>
                                <asp:ListItem value="MG">Madagascar</asp:ListItem>
                                <asp:ListItem value="MW">Malawi</asp:ListItem>
                                <asp:ListItem value="MY">Malaysia</asp:ListItem>
                                <asp:ListItem value="MV">Maldives</asp:ListItem>
                                <asp:ListItem value="ML">Mali</asp:ListItem>
                                <asp:ListItem value="MT">Malta</asp:ListItem>
                                <asp:ListItem value="MH">Marshall Islands</asp:ListItem>
                                <asp:ListItem value="MQ">Martinique</asp:ListItem>
                                <asp:ListItem value="MR">Mauritania</asp:ListItem>
                                <asp:ListItem value="MU">Mauritius</asp:ListItem>
                                <asp:ListItem value="YT">Mayotte</asp:ListItem>
                                <asp:ListItem value="MX">Mexico</asp:ListItem>
                                <asp:ListItem value="FM">Micronesia</asp:ListItem>
                                <asp:ListItem value="MD">Moldova</asp:ListItem>
                                <asp:ListItem value="MC">Monaco</asp:ListItem>
                                <asp:ListItem value="MN">Mongolia</asp:ListItem>
                                <asp:ListItem value="ME">Montenegro</asp:ListItem>
                                <asp:ListItem value="MS">Montserrat</asp:ListItem>
                                <asp:ListItem value="MA">Morocco</asp:ListItem>
                                <asp:ListItem value="MZ">Mozambique</asp:ListItem>
                                <asp:ListItem value="MM">Myanmar</asp:ListItem>
                                <asp:ListItem value="NA">Namibia</asp:ListItem>
                                <asp:ListItem value="NR">Nauru</asp:ListItem>
                                <asp:ListItem value="NP">Nepal</asp:ListItem>
                                <asp:ListItem value="NL">Netherlands</asp:ListItem>
                                <asp:ListItem value="NC">New Caledonia</asp:ListItem>
                                <asp:ListItem value="NZ">New Zealand</asp:ListItem>
                                <asp:ListItem value="NI">Nicaragua</asp:ListItem>
                                <asp:ListItem value="NE">Niger</asp:ListItem>
                                <asp:ListItem value="NG">Nigeria</asp:ListItem>
                                <asp:ListItem value="NU">Niue</asp:ListItem>
                                <asp:ListItem value="NF">Norfolk Island</asp:ListItem>
                                <asp:ListItem value="MP">Northern Mariana</asp:ListItem>
                                <asp:ListItem value="NO">Norway</asp:ListItem>
                                <asp:ListItem value="OM">Oman</asp:ListItem>
                                <asp:ListItem value="PK">Pakistan</asp:ListItem>
                                <asp:ListItem value="PW">Palau</asp:ListItem>
                                <asp:ListItem value="PS">Palestin</asp:ListItem>
                                <asp:ListItem value="PA">Panama</asp:ListItem>
                                <asp:ListItem value="PG">Papua New Guinea</asp:ListItem>
                                <asp:ListItem value="PY">Paraguay</asp:ListItem>
                                <asp:ListItem value="PE">Peru</asp:ListItem>
                                <asp:ListItem value="PH">Philippines</asp:ListItem>
                                <asp:ListItem value="PN">Pitcairn</asp:ListItem>
                                <asp:ListItem value="PL">Poland</asp:ListItem>
                                <asp:ListItem value="PT">Portugal</asp:ListItem>
                                <asp:ListItem value="PR">Puerto Rico</asp:ListItem>
                                <asp:ListItem value="QA">Qatar</asp:ListItem>
                                <asp:ListItem value="RE">Reunion</asp:ListItem>
                                <asp:ListItem value="RO">Romania</asp:ListItem>
                                <asp:ListItem value="RU">Russian</asp:ListItem>
                                <asp:ListItem value="RW">Rwanda</asp:ListItem>
                                <asp:ListItem value="SH">Saint Helena</asp:ListItem>
                                <asp:ListItem value="KN">Saint Kitts</asp:ListItem>
                                <asp:ListItem value="LC">Saint Lucia</asp:ListItem>
                                <asp:ListItem value="PM">Saint Pierre</asp:ListItem>
                                <asp:ListItem value="VC">Saint Vincent</asp:ListItem>
                                <asp:ListItem value="WS">Samoa</asp:ListItem>
                                <asp:ListItem value="SM">San Marino</asp:ListItem>
                                <asp:ListItem value="ST">Sao Tome</asp:ListItem>
                                <asp:ListItem value="SA">Saudi Arabia</asp:ListItem>
                                <asp:ListItem value="SN">Senegal</asp:ListItem>
                                <asp:ListItem value="RS">Serbia</asp:ListItem>
                                <asp:ListItem value="SC">Seychelles</asp:ListItem>
                                <asp:ListItem value="SL">Sierra Leone</asp:ListItem>
                                <asp:ListItem value="SG">Singapore</asp:ListItem>
                                <asp:ListItem value="SK">Slovakia</asp:ListItem>
                                <asp:ListItem value="SI">Slovenia</asp:ListItem>
                                <asp:ListItem value="SB">Solomon Islands</asp:ListItem>
                                <asp:ListItem value="SO">Somalia</asp:ListItem>
                                <asp:ListItem value="ZA">South Africa</asp:ListItem>
                                <asp:ListItem value="GS">South Georgia</asp:ListItem>
                                <asp:ListItem value="ES">Spain</asp:ListItem>
                                <asp:ListItem value="LK">Sri Lanka</asp:ListItem>
                                <asp:ListItem value="SD">Sudan</asp:ListItem>
                                <asp:ListItem value="SR">Suriname</asp:ListItem>
                                <asp:ListItem value="SJ">Svalbard</asp:ListItem>
                                <asp:ListItem value="SZ">Swaziland</asp:ListItem>
                                <asp:ListItem value="SE">Sweden</asp:ListItem>
                                <asp:ListItem value="CH">Switzerland</asp:ListItem>
                                <asp:ListItem value="SY">Syrian</asp:ListItem>
                                <asp:ListItem value="TW">Taiwan</asp:ListItem>
                                <asp:ListItem value="TJ">Tajikistan</asp:ListItem>
                                <asp:ListItem value="TZ">Tanzania</asp:ListItem>
                                <asp:ListItem value="TH">Thailand</asp:ListItem>
                                <asp:ListItem value="TL">Timor-leste</asp:ListItem>
                                <asp:ListItem value="TG">Togo</asp:ListItem>
                                <asp:ListItem value="TK">Tokelau</asp:ListItem>
                                <asp:ListItem value="TO">Tonga</asp:ListItem>
                                <asp:ListItem value="TT">Trinidad and Tobago</asp:ListItem>
                                <asp:ListItem value="TN">Tunisia</asp:ListItem>
                                <asp:ListItem value="TR">Turkey</asp:ListItem>
                                <asp:ListItem value="TM">Turkmenistan</asp:ListItem>
                                <asp:ListItem value="TC">Turks Islands</asp:ListItem>
                                <asp:ListItem value="TV">Tuvalu</asp:ListItem>
                                <asp:ListItem value="UG">Uganda</asp:ListItem>
                                <asp:ListItem value="UA">Ukraine</asp:ListItem>
                                <asp:ListItem value="AE">United Arab Emirates</asp:ListItem>
                                <asp:ListItem value="GB">United Kingdom</asp:ListItem>
                                <asp:ListItem value="US">United States</asp:ListItem>
                                <asp:ListItem value="UY">Uruguay</asp:ListItem>
                                <asp:ListItem value="UZ">Uzbekistan</asp:ListItem>
                                <asp:ListItem value="VU">Vanuatu</asp:ListItem>
                                <asp:ListItem value="VE">Venezuela</asp:ListItem>
                                <asp:ListItem value="VN">Viet Nam</asp:ListItem>
                                <asp:ListItem value="VG">Virgin Islands</asp:ListItem>
                                <asp:ListItem value="WF">Wallis and Futuna</asp:ListItem>
                                <asp:ListItem value="EH">Western Sahara</asp:ListItem>
                                <asp:ListItem value="YE">Yemen</asp:ListItem>
                                <asp:ListItem value="ZM">Zambia</asp:ListItem>
                                <asp:ListItem value="ZW">Zimbabwe</asp:ListItem>
                         </asp:DropDownList></td>
                                            </tr>
                                            <tr>
                                                <td>
                                                    <asp:RequiredFieldValidator ID="RequiredFieldValidator7" runat="server" 
                                                        ControlToValidate="txtzip" ErrorMessage="Enter Zip/Postal Code" 
                                                        ValidationGroup="validate"></asp:RequiredFieldValidator>
                                                </td>
                                                <td>
                                                    &nbsp;</td>
                                            </tr>
                                            <tr>
                                                <td>
                                                    Mobile No <FONT color="Red">*</FONT></td>
                                                <td>
                                                    &nbsp;</td>
                                            </tr>
                                            <tr>
                                                <td>
                                                    <asp:TextBox ID="txtphone" runat="server" Width="190px"></asp:TextBox>
                                                </td>
                                                <td>
                                                    &nbsp;</td>
                                            </tr>
                                            <tr>
                                                <td>
                                                    <asp:RequiredFieldValidator ID="RequiredFieldValidator8" runat="server" 
                                                        ControlToValidate="txtphone" ErrorMessage="Enter Mobile No" 
                                                        ValidationGroup="validate"></asp:RequiredFieldValidator>
                                                    <br />
                                                    <asp:RegularExpressionValidator ID="RegularExpressionValidator2" runat="server" 
                                                        ControlToValidate="txtphone" ErrorMessage="Enter Mobile No Correctly" 
                                                        ValidationExpression="^([7-9]{1})([0-9]{9})$" ValidationGroup="validate"></asp:RegularExpressionValidator>
                                                </td>
                                                <td>
                                                    <asp:Label ID="labtotal" runat="server" Visible="False"></asp:Label>
                                                </td>
                                            </tr>
                                          
                                           
                          
                                            <tr>
                                                <td>
                                                    &nbsp;</td>
                                                <td>
                                                    <asp:Button ID="Button1" runat="server" onclick="Button1_Click" Text="Submit" />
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