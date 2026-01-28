<%@ Page Title="" Language="C#" MasterPageFile="~/Visitor.master" EnableEventValidation="false"  AutoEventWireup="true" CodeFile="ShoppingCheckout.aspx.cs" Inherits="ShoppingCheckout" %>


<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server">
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">
      <script type="text/javascript" src="//ajax.googleapis.com/ajax/libs/jquery/1.11.0/jquery.min.js"></script>
    <link href="css/product.css" rel="stylesheet" />
  
    <asp:ScriptManager ID="ScriptManager1" runat="server">
    </asp:ScriptManager>
    <!--====== INNER BANNER PART START ======-->

    <section class="page-title-area bg-product">
        <div class="container">
            <div class="row">
                <div class="col-md-12">
                    <div class="page-title-content">
                        <h4 class="title">Checkout
                        </h4>
                        <nav aria-label="breadcrumb">
                            <ol class="breadcrumb">
                                <li class="breadcrumb-item"><a href="#">Home</a></li>
                                <li class="breadcrumb-item active">Checkout</li>
                            </ol>
                        </nav>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <section class="checkout-box" runat="server">
        <div class="container" runat="server">

            <div class="row" id="table1" runat="server">
                <div class="col-md-12">
                    <div class="check-inner-box">
                        <img src="image/check-out-1.png" style="width:60%; height:auto;" />
                        
                    </div>

                </div>
                <div class="col-md-12 offset-md-2">
                    <asp:Label ID="lblmsg" runat="server" EnableViewState="false"></asp:Label>
                    <hr class="underline mb-0">
                    <div class="check-form text-center">
                        <div class="form-check form-check-inline">
                            <asp:RadioButtonList ID="rbusertype" runat="server" RepeatDirection="Horizontal"
                                Height="20px" RepeatLayout="Table" Width="75%" Style="margin: 0px auto">
                                <asp:ListItem Text="Registered Member" style="padding: 15px; margin: 0px;"></asp:ListItem>
                                <asp:ListItem Text="Register Now" style="padding: 15px; margin: 0px;"></asp:ListItem>
                                <asp:ListItem Text="Without Registration" style="padding: 15px; display: none"></asp:ListItem>
                            </asp:RadioButtonList>
                            <%--<input class="form-check-input" type="radio" name="inlineRadioOptions" id="inlineRadio1" value="option1">
  <label class="form-check-label" for="inlineRadio1">Registered Member</label>
</div>
<div class="form-check form-check-inline">
  <input class="form-check-input" type="radio" name="inlineRadioOptions" id="inlineRadio2" value="option2">
  <label class="form-check-label" for="inlineRadio2">Register Now	
</label>--%>
                        </div>
                        <div class="check-btn">

                            <asp:Button ID="btncontinue1" CausesValidation="False" runat="server" Text="Continue" Width="180px" BackColor="Green" ForeColor="White" OnClick="btncontinue1_Click"
                                CssClass="btn btn-large" />

                        </div>
                    </div>
                    <div class="bottom-note">
                        <p>Note: You have to register first to avail the benifit of cashback</p>
                        <p>Note: You will receive your login details via email</p>
                    </div>
                </div>
            </div>
            <div class="row" id="table2" runat="server">
                <div class="col-md-12">
                    <div class="check-inner-box">                        
                         <img src="image/check-out-1.png"  style="width:60%; height:auto;" />                        
                    </div>
                </div>
                <div class="col-md-12">
                    <hr class="underline mb-0">
                    <div class="check-form text-center">
                        <asp:Label ID="lblmsg1" runat="server" EnableViewState="false"></asp:Label>
                        <div class="form-group row">
                            <label for="" class="col-sm-2 col-form-label">Username :</label>
                            <div class="col-sm-4 ">
                                <%--<input type="text" class="form-control"  placeholder="">--%>
                                <asp:TextBox ID="txtusername" class="form-control" runat="server" Font-Size="12px"></asp:TextBox>
                            </div>
                        </div>
                        <div class="form-group row">
                            <label for="" class="col-sm-2 col-form-label">Password :</label>
                            <div class="col-sm-4">
                                <%--<input type="password" class="form-control"  placeholder="">--%>
                                <asp:TextBox ID="txtpassword" TextMode="Password" runat="server" class="form-control" Font-Size="12px"></asp:TextBox>
                            </div>
                        </div>

                        <div class="check-btn-1">
                            <%--<a href="#" class="btn bg-success">Submit</a>--%>
                            <asp:Button ID="Button1" runat="server" OnClientClick="return validate();" Text="Submit" BackColor="Green" ForeColor="White"
                                Width="180px" OnClick="Button1_Click" CssClass="btn bg-success" />
                            <%--<a href="#" class="btn bg-red">Cancel</a>--%>
                            <asp:Button ID="btncancel1" runat="server" Text="Cancel" Width="180px" OnClick="btncancel1_Click" ForeColor="White" BackColor="Red"
                                CssClass="btn bg-red" />
                        </div>
                    </div>

                </div>
            </div>

            <asp:UpdatePanel ID="UpdatePanel1" runat="server">
                <ContentTemplate>
                    <div class="row" id="table4" runat="server">
                        <div class="col-md-12">
                            <div class="check-inner-box">
                                <img src="image/check-out-2.png"  style="width:60%; height:auto;" />                                
                            </div>

                        </div>
                        <div class="col-md-12">
                            <hr class="underline mb-0">
                            <div class="check-form bg-white">
                                <asp:Label ID="lblmsg3" runat="server" EnableViewState="false"></asp:Label>
                                <div class="form-heading text-center">
                                    <h5>Billing Details</h5>
                                    <small>(*) mandetory Fields</small>
                                </div>
                                <hr class="underline">


                                <div class="form-group row">

                                    <div class="col-sm-6">
                                        <label for="" class="col-form-label">Full Name <span class="text-danger"><sup>*</sup></span> :</label>
                                        <%--<input type="text" class="form-control"  placeholder="">--%>
                                        <asp:TextBox ID="txtbillname" runat="server" class="form-control"></asp:TextBox>
                                    </div>
                                    <div class="col-sm-6" style="display: none;">
                                        <label for="" class="col-form-label">Mobile No :</label>

                                        <input type="text" class="form-control" placeholder="">
                                    </div>
                                    <div class="col-sm-6">
                                        <label for="" class=" col-form-label">Mobile No :</label>

                                        <%--  <input type="text" class="form-control" placeholder="">--%>
                                        <asp:TextBox ID="txtbillmobile" runat="server" class="form-control" MaxLength="10"></asp:TextBox>
                                    </div>
                                    <div class="col-sm-12">
                                        <label for="" class="col-form-label">Email Id  :</label>

                                        <%-- <input type="email" class="form-control" placeholder="">--%>
                                        <asp:TextBox ID="txtbillemail" runat="server" class="form-control" Font-Size="12px"></asp:TextBox>
                                    </div>
                                    <div class="col-sm-12">
                                        <label for="" class="col-form-label">Address <span class="text-danger"><sup>*</sup></span>  :</label>

                                        <%--<input type="text" class="form-control" placeholder="">--%>
                                        <asp:TextBox ID="txtbilladdress" class="form-control" runat="server" TextMode="MultiLine"></asp:TextBox>
                                    </div>
                                    <div class="col-sm-6">
                                        <label for="" class="col-form-label">State <span class="text-danger"><sup>*</sup></span> :</label>

                                        <%--<input type="text" class="form-control" placeholder="">--%>
                                        <asp:TextBox ID="ddlbillstate" runat="server" class="form-control"></asp:TextBox>
                                    </div>
                                    <div class="col-sm-6" style="display: none;">
                                        <label for="" class="col-form-label">District  :</label>

                                        <%--<input type="text" class="form-control" placeholder="">--%>
                                        <asp:DropDownList ID="ddlbilldistrict" runat="server" AutoPostBack="true"
                                            Font-Size="12px" class="form-control">
                                            <asp:ListItem Selected="True" Value="0">-District-</asp:ListItem>
                                        </asp:DropDownList>
                                    </div>
                                    <div class="col-sm-6">
                                        <label for="" class="col-form-label">City  :</label>

                                        <%--<input type="text" class="form-control" placeholder="">--%>
                                        <asp:TextBox ID="ddlbillcity" runat="server" class="form-control">
                       
                                        </asp:TextBox>
                                    </div>
                                    <div class="col-sm-6">
                                        <label for="" class="col-form-label">Zip Code <span class="text-danger"><sup>*</sup></span> :</label>

                                        <%--<input type="text" class="form-control" placeholder="">--%>
                                        <asp:TextBox ID="txtbillpincode" runat="server" class="form-control" TextMode="SingleLine"
                                            MaxLength="10"></asp:TextBox>
                                    </div>
                                    <div class="col-sm-6">
                                        <label for="" class="col-form-label">Nearest Land Mark  :</label>

                                        <%--  <input type="text" class="form-control" placeholder="">--%>
                                        <asp:TextBox ID="txtbillnland" runat="server" class="form-control" TextMode="SingleLine"></asp:TextBox>
                                    </div>
                                </div>



                                <div class="form-heading text-center margin-top-70">
                                    <h5>Shipping Details</h5>
                                    <small>(*) mandetory Fields</small>
                                </div>
                                <hr class="underline">

                                <div class="form-group row">

                                    <div class="col-sm-6">
                                        <label for="" class="col-form-label">Full Name <span class="text-danger"><sup>*</sup></span> :</label>
                                        <%-- <input type="text" class="form-control"  placeholder="">--%>
                                        <asp:TextBox ID="txtfullname" runat="server" class="form-control"></asp:TextBox>
                                    </div>
                                    <div class="col-sm-6">
                                        <label for="" class="col-form-label">Mobile No :</label>

                                        <%--<input type="text" class="form-control" placeholder="">--%>
                                        <asp:TextBox ID="txtshippmobile" runat="server" class="form-control" MaxLength="10"></asp:TextBox>

                                    </div>
                                    <div class="col-sm-6" style="display: none;">
                                        <label for="" class=" col-form-label">Mobile No :</label>

                                        <input type="text" class="form-control" placeholder="">
                                    </div>
                                    <div class="col-sm-12">
                                        <label for="" class="col-form-label">Email Id  :</label>

                                        <%--   <input type="email" class="form-control" placeholder="">--%>
                                        <asp:TextBox ID="txtshppemail" runat="server" class="form-control"></asp:TextBox>
                                    </div>
                                    <div class="col-sm-12">
                                        <label for="" class="col-form-label">Address <span class="text-danger"><sup>*</sup></span> :</label>

                                        <%-- <input type="text" class="form-control" placeholder="">--%>
                                        <asp:TextBox ID="txtshippingadress" class="form-control" runat="server" TextMode="MultiLine"></asp:TextBox>
                                    </div>
                                    <div class="col-sm-6">
                                        <label for="" class="col-form-label">State <span class="text-danger"><sup>*</sup></span> :</label>

                                        <%-- <input type="text" class="form-control" placeholder="">--%>
                                        <asp:TextBox ID="ddlshippingstate" runat="server" class="form-control">
                        
                                        </asp:TextBox>
                                    </div>
                                    <div class="col-sm-6 " style="display: none;">
                                        <label for="" class="col-form-label">District  :</label>

                                        <%--<input type="text" class="form-control" placeholder="">--%>
                                        <asp:DropDownList ID="ddlshippingdistrict" runat="server" AutoPostBack="true"
                                            class="form-control">
                                            <asp:ListItem Selected="True" Value="0">-District-</asp:ListItem>
                                        </asp:DropDownList>
                                    </div>
                                    <div class="col-sm-6">
                                        <label for="" class="col-form-label">City  :</label>

                                        <%--<input type="text" class="form-control" placeholder="">--%>
                                        <asp:TextBox ID="ddlshippingcity" runat="server" class="form-control">
                       
                                        </asp:TextBox>
                                    </div>
                                    <div class="col-sm-6">
                                        <label for="" class="col-form-label">Zip Code <span class="text-danger"><sup>*</sup></span> :</label>

                                        <%-- <input type="text" class="form-control" placeholder="">--%>
                                        <asp:TextBox ID="txtshippingpin" runat="server" class="form-control" TextMode="SingleLine"
                                            MaxLength="10"></asp:TextBox>
                                    </div>
                                    <div class="col-sm-6">
                                        <label for="" class="col-form-label">Nearest Land Mark  :</label>

                                        <%--<input type="text" class="form-control" placeholder="">--%>
                                        <asp:TextBox ID="txtnearestlandmark" runat="server" class="form-control" TextMode="SingleLine"></asp:TextBox>
                                    </div>
                                </div>



                                <div class="check-btn-1 text-center">
                                    <%--<a href="#" class="btn bg-success">Submit</a>
								<a href="#" class="btn bg-red">Cancel</a>--%>
                                    <asp:Button ID="Button3" runat="server" Text="Submit" OnClientClick="return validate1();"
                                        Width="180px" BackColor="Green" ForeColor="White" OnClick="Button3_Click" CssClass="btn bg-success" />
                                    &nbsp;
                    <asp:Button ID="Button4" runat="server" Text="Cancel" BackColor="Red" ForeColor="White" Width="180px" OnClick="btncancel1_Click"
                        CssClass="btn bg-red" />
                                </div>
                            </div>
                        </div>
                    </div>

                </ContentTemplate>
                <Triggers>
                    <asp:PostBackTrigger ControlID="Button3" />
                </Triggers>
            </asp:UpdatePanel>

            <div class="row" id="table5" runat="server">
                <div class="col-md-12">
                    <div class="check-inner-box">
                        <img src="image/check-out-3.png"  style="width:60%; height:auto;" />                        
                    </div>
                </div>
                <div class="col-md-12 offset-md-2">
                    <hr class="underline mb-0">
                    <div class="check-form">
                        <asp:Label ID="lblmsg4" runat="server" ForeColor="Red" EnableViewState="false"></asp:Label>

                        <div class="form-group row">
                            <label for="" class="col-sm-3 col-form-label">Paymode :</label>
                            <div class="col-sm-4 ">
                                <%-- 
                                  <select class="form-control">
                                  <option>Cash</option>
                                  <option>Net Banking</option>      
                                  </select>
                                --%>
                                <asp:DropDownList ID="ddlpaymode" runat="server" class="form-control" Width="175px"
                                    Style="height: 40px;">
                                    <asp:ListItem Text="--Select--"></asp:ListItem>
                                    <asp:ListItem Selected="True" Text="Cash"></asp:ListItem>
                                    <asp:ListItem Text="Online"></asp:ListItem>
                                </asp:DropDownList>
                            </div>
                        </div>
                        <div class="form-group row">
                            <label for="" class="col-sm-3 col-form-label">Payment Date :</label>
                            <div class="col-sm-4">
                                <%--<input type="text" class="form-control" placeholder="3/22/2021">--%>
                                <asp:TextBox ID="txtpaydate" runat="server" Width="178px" Enabled="false"></asp:TextBox>
                            </div>
                        </div>
                        <div class="check-btn-1 text-center">
                            <asp:Button ID="Button5" runat="server" class="btn bg-success" OnClientClick="return validate10();" Text="Submit"
                                OnClick="Button5_Click" Width="180px" BackColor="Green" ForeColor="White" CssClass="btn btn-large" />

                            <asp:Button ID="Button6" runat="server" Text="Cancel" Width="180px" OnClick="btncancel1_Click" BackColor="Red" ForeColor="White"
                                CssClass="btn bg-Cancel" />
                            <%--<a href="#" class="btn bg-success">Submit</a>
								<a href="#" class="btn ">Cancel</a>--%>
                        </div>
                    </div>

                </div>
            </div>
            <div id="xyz" runat="server" visible="false">
                <table id="table6" runat="server" width="100%" height="255px" align="right" style="border: 1px Groove #DFDFDF; vertical-align: top; background-color: White; padding: 16px">
                    <tr>
                        <td>
                            <table style="width: 90%; margin: 16px auto" cellpadding="0" cellspacing="0" border="0">
                                <tr>
                                    <td colspan="4" class="style7" style="border: none;" align="center">100% Secure Shopping Guarantee
                                    </td>
                                </tr>
                                <tr>
                                    <td colspan="4" class="style7" align="center">Your Shopping Details
                                    </td>
                                </tr>
                                <tr>
                                    <td style="width: 55%; padding-top: 10px; font-size: 12px; border-bottom: 1px Groove Black" align="right"
                                        valign="top">Cart Summary
                                    </td>
                                    <td style="width: 5%; padding-top: 10px; border-bottom: 1px Groove Black" align="center"
                                        valign="top">:
                                    </td>
                                    <td style="width: 5%; border-bottom: 1px Groove Black" align="left" valign="bottom">
                                        <span style="background: none; margin-left: 0px;">
                                            <img runat="server" src="image/cart.jpg"
                                                style="height: 20px; width: 18px"></span>
                                    </td>
                                    <td style="width: 35%; border-bottom: 1px Groove Black; padding-top: 10px;" align="left"
                                        valign="top">
                                        <span style="margin-top: 0px;"><a id="itemcount" runat="server">0</a></span>
                                    </td>
                                </tr>
                                <tr align="right" style="height: 35px; font-size: 12px; font-family: Tahoma;">
                                    <td>Total Item
                                    </td>
                                    <td align="center">:
                                    </td>
                                    <td align="left" colspan="3">
                                        <asp:Label ID="lblcount" runat="server">0</asp:Label>
                                    </td>
                                </tr>
                                <tr align="right" style="height: 35px; font-size: 12px; font-family: Tahoma;">
                                    <td align="right">Total Amount
                                    </td>
                                    <td align="center">:
                                    </td>
                                    <td align="left" colspan="3">
                                        <asp:Label ID="lblcurrency1" runat="server">$</asp:Label>
                                        <asp:Label ID="lbltotalamt" runat="server">0</asp:Label>
                                    </td>
                                </tr>
                                <tr align="right" style="height: 35px; font-size: 12px; font-family: Tahoma; display: none;">
                                    <td align="right">Shipping Amount
                                    </td>
                                    <td align="center">:
                                    </td>
                                    <td align="left" colspan="3">
                                        <asp:Label ID="lblcurrency2" runat="server">$</asp:Label>
                                        <asp:Label ID="lblshippingamt" runat="server">0</asp:Label>
                                    </td>
                                </tr>
                                <tr align="right" style="height: 35px; font-size: 12px; font-family: Tahoma; display: none">
                                    <td align="right">Total BV
                                    </td>
                                    <td align="center">:
                                    </td>
                                    <td align="left" colspan="3">
                                        <%--  <asp:Label ID="lblcurrency3" runat="server"></asp:Label>--%>
                                        <asp:Label ID="lbldiscount" runat="server">0</asp:Label>
                                    </td>
                                </tr>
                                <tr align="right" style="height: 35px; font-size: 12px; font-family: Tahoma;">
                                    <td align="right" style="height: 35px;">
                                        <strong>Net Payable Amount</strong>
                                    </td>
                                    <td align="center">:
                                    </td>
                                    <td align="left" colspan="3">
                                        <strong>
                                            <asp:Label ID="lblcurrency4" runat="server">$</asp:Label>
                                            <asp:Label ID="lblpayableamt" runat="server">0</asp:Label></strong>
                                    </td>
                                </tr>
                            </table>
                        </td>
                    </tr>
                </table>
            </div>
            <div id="table3" runat="server">
                <table width="100%" align="left" style="vertical-align: top; background-color: White; padding-left: 0px; height: 250px; margin: 0px auto; text-align: center">
                    <tr>
                        <td colspan="3" align="center" style="text-align: center">
                            <asp:Image ID="Image3" runat="server" ImageUrl="image/l1.png" />
                            <br />
                        </td>
                    </tr>
                    <tr>
                        <td style="width: 40%; padding-left: 10px; border-top: 1px Groove #DFDFDF; padding-top: 15px; text-align: right" align="right">
                            <span style="font-size: 12px;">Email </span>
                        </td>
                        <td style="width: 5%; border-top: 1px Groove #DFDFDF; text-align: center; padding-top: 15px" align="center">:
                        </td>
                        <td style="width: 55%; border-top: 1px Groove #DFDFDF; padding-top: 15px" align="left">
                            <asp:TextBox ID="txtmailid" runat="server" Font-Size="12px"></asp:TextBox>
                            <asp:RegularExpressionValidator ID="RegularExpressionValidator1" runat="server" ErrorMessage="Enter Valid Mail id"
                                ControlToValidate="txtmailid" SetFocusOnError="True" ValidationExpression="\w+([-+.']\w+)*@\w+([-.]\w+)*\.\w+([-.]\w+)*">*</asp:RegularExpressionValidator>
                        </td>
                    </tr>
                    <tr>
                        <td style="padding-left: 10px; text-align: right" align="right" class="style1">
                            <span style="font-size: 12px;">Password </span>
                        </td>
                        <td align="center" style="text-align: center" class="style2">:
                        </td>
                        <td align="left" class="style3">
                            <asp:TextBox ID="txtpasswordnew" TextMode="Password" runat="server" Font-Size="12px" MaxLength="20"></asp:TextBox>
                        </td>
                    </tr>
                    <tr>
                        <td style="padding-left: 10px; text-align: right" align="right" class="style1">
                            <span style="font-size: 12px;">Mobile No. </span>
                        </td>
                        <td align="center" class="style2" style="text-align: center">:
                        </td>
                        <td align="left" class="style3">
                            <asp:TextBox ID="txtrmobilenumber" runat="server" Font-Size="12px" MaxLength="10"></asp:TextBox>
                        </td>
                    </tr>
                    <tr>
                        <td colspan="3" align="center" style="text-align: center; line-height: 30px;">
                            <asp:Label ID="lblmsg2" runat="server" EnableViewState="false" Font-Size="10px"></asp:Label>
                        </td>
                    </tr>
                    <tr>
                        <td colspan="3" align="center" style="text-align: center !important;">
                            <asp:Button ID="btnsubmit3" runat="server" OnClientClick="return validate2();" Text="Submit"
                                Width="105px" OnClick="btnsubmit3_Click" CssClass="btn btn-base" />
                            &nbsp;
                    <asp:Button ID="Button2" runat="server" Text="Cancel" Width="105px" OnClick="btncancel1_Click" ForeColor="White" BackColor="Red"
                        CssClass="btn btn-base" />
                        </td>
                    </tr>
                    <tr>
                        <td colspan="3" align="left">
                            <span style="color: #B52323; font-size: 12px; font: Calibri;">Note: Your first password
                        will be your mobile number</span>
                        </td>
                    </tr>
                </table>

                <asp:Label ID="lblcurrencysymbol" runat="server" Font-Bold="true" Style="color: Black; line-height: normal;">INR</asp:Label>
            </div>
        </div>

    </section>
       
    <div style="visibility: hidden;">
        <%-- style="visibility: hidden;"--%>
        <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False" ShowFooter="True" Width="100%">
            <RowStyle CssClass="repOdd" Font-Names="Verdana" Font-Size="X-Small" HorizontalAlign="Center" Width="80%" Wrap="True" />
            <Columns>
                <asp:TemplateField HeaderText="Image">
                    <ItemTemplate>
                        <asp:Image ID="image1" runat="server" Width="75px" Height="100" />
                        <asp:HiddenField ID="pidhf" runat="server" Value='<%#Eval("pid") %>' />
                        <asp:HiddenField ID="hdfslids" runat="server" Value='<%#Eval("slid") %>' />
                        <asp:HiddenField ID="hdfsize" runat="server" Value='<%#Eval("size") %>' />
                    </ItemTemplate>
                </asp:TemplateField>
                <asp:TemplateField HeaderText="Product Code">
                    <ItemTemplate>
                        <asp:Label ID="lblPcode" runat="server" Text='<%#Eval("pcode") %>'></asp:Label>
                        </label>
                    </ItemTemplate>
                </asp:TemplateField>
                <asp:TemplateField HeaderText="Product Name">
                    <ItemTemplate>
                        <asp:Label ID="lblPName" runat="server" Text='<%#Eval("pname") %>'></asp:Label>
                        </label>
                    </ItemTemplate>
                </asp:TemplateField>
                <asp:TemplateField HeaderText="MRP">
                    <ItemTemplate>
                        <asp:Label ID="lblmrp" runat="server" Text='<%#Eval("Mprice","{0:f}") %>'></asp:Label>
                        </label>
                    </ItemTemplate>
                </asp:TemplateField>
                <asp:TemplateField HeaderText="Selling Price">
                    <ItemTemplate>
                        <asp:Label ID="lblsellingprice" runat="server" Text='<%#Eval("rprice","{0:f}") %>'></asp:Label>
                        </label>
                    </ItemTemplate>
                </asp:TemplateField>
                <asp:TemplateField HeaderText="BV">
                    <ItemTemplate>
                        <asp:Label ID="lblbv" runat="server" Text='<%#Eval("bv","{0:f}") %>'></asp:Label>
                        </label>
                    </ItemTemplate>
                </asp:TemplateField>
                <asp:TemplateField HeaderText="Quantity">
                    <ItemTemplate>
                        <asp:TextBox ID="txtqty" runat="server" Text='<%#Eval("Qty") %>' Width="40px"></asp:TextBox>
                    </ItemTemplate>
                </asp:TemplateField>
                <asp:TemplateField HeaderText="Total Amount">
                    <ItemTemplate>
                        <asp:Label ID="lbltotal" runat="server" Text='<%#Eval("Totamount","{0:f}") %>'></asp:Label>
                    </ItemTemplate>
                </asp:TemplateField>
            </Columns>
            <FooterStyle CssClass="repFooter" />
            <HeaderStyle CssClass="repHeader" Wrap="False" />
            <PagerSettings Position="TopAndBottom" />
            <PagerStyle CssClass='listViewPaginationTdS1' ForeColor="DarkViolet" HorizontalAlign="Center" />
            <RowStyle CssClass="repOdd" />
            <AlternatingRowStyle CssClass="repEven" />
        </asp:GridView>
    </div>
</asp:Content>

