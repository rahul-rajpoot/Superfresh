<%@ Page Language="C#" MasterPageFile="~/index.master" AutoEventWireup="true" CodeFile="Checkout.aspx.cs"
    Inherits="checkout" EnableEventValidation="false" %>
<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="cc1" %>
<asp:Content ID="Content2" ContentPlaceHolderID="head" runat="Server">
	<style>
	.checkout .col-md-8  .table tr td input,
.checkout .col-md-8  .table tr td textarea, 
.checkout .col-md-8  .table tr td select{
      width: 100% !important;
      border-color: transparent;
      height: 28px !important;
      background: transparent;
      max-width: 100%;
      color: #000;
      font-size: 15px !important;
	outline: none;
}
.checkout .col-md-8  .table tr td:first-child,
.checkout .col-md-8  .table tr td:last-child{
      width: 46%;vertical-align: middle;}
		.checkout .col-md-8  .table tr td:first-child{
    font-weight: bold;
}
	</style>
	
</asp:Content>

<asp:Content ID="content1" ContentPlaceHolderID="contentplaceholder1" runat="server">
  <asp:ScriptManager ID="scrtp" runat="server"></asp:ScriptManager>
  <section class="service-section">
    <div class="container checkout">
      <div class="col-md-12">
       <table id="table1" runat="server"   style="border: 1px Groove #DFDFDF; background-color: White; padding-left: 0px; vertical-align: top;">
        <tr>
          <td colspan="2" align="center"><asp:Image ID="img1" runat="server" ImageUrl="~/image/l1.png" /></td>
        </tr>
        
        <tr>
          <td colspan="2" align="center" style="padding-top: 7px; border-top: 1px Groove #DFDFDF;"><span style="font-family: Tahoma; font-size: 11.5px; font-weight: bold; color: #7f7d7d;">
            <asp:RadioButtonList ID="rbusertype" runat="server" RepeatDirection="Horizontal"
                            Height="20px" RepeatLayout="Table" Width="80%">
              <asp:ListItem Value="RegisteredMember" Text="Registered Member"></asp:ListItem>
              <asp:ListItem Value="RegisterNow" Text="Register Now"></asp:ListItem>
              <%--  <asp:ListItem Value="WithourRegistration" Text="Without Registration"></asp:ListItem>--%>
            </asp:RadioButtonList>
            </span></td>
        </tr>
        <tr>
          <td colspan="2" align="center"><asp:Button ID="btncontinue1" runat="server" Text="Continue" Width="105px" OnClick="btncontinue1_Click"
                        CssClass="button" /></td>
        </tr>
        <tr>
          <td colspan="2" align="center"><asp:Label ID="lblmsg" runat="server"></asp:Label></td>
        </tr>

      
      </table>
      </div>
      
      <table id="table2" runat="server">
        <tr>
          <td colspan="3" align="center"><asp:Image ID="Image2" runat="server" ImageUrl="~/image/l1.png" />
            <br /></td>
        </tr>
        <tr style="vertical-align: middle;">
          <td style="width: 40%; padding-left: 10px; border-top: 1px Groove #DFDFDF;" align="right"><br />
            <span style="font-size: 12px;">Email Id</span></td>
          <td style="width: 5%; border-top: 1px Groove #DFDFDF;" align="center">: </td>
          <td style="width: 55%; border-top: 1px Groove #DFDFDF;" align="left"><asp:TextBox ID="txtusername" runat="server" Font-Size="12px"></asp:TextBox></td>
        </tr>
        <tr style="vertical-align: middle;">
          <td style="padding-left: 10px;" align="right" class="style1"><span style="font-size: 12px;">Password</span></td>
          <td align="center" class="style2">: </td>
          <td align="left" class="style3"><asp:TextBox ID="txtpassword" TextMode="Password" runat="server" Font-Size="12px"></asp:TextBox></td>
        </tr>
        <tr>
          <td colspan="3" align="center"><asp:Label ID="lblmsg1" runat="server" EnableViewState="false"></asp:Label></td>
        </tr>
        <tr>
          <td colspan="3" align="center"><asp:Button ID="Button1" runat="server" OnClientClick="return validate();" Text="Submit"
                        Width="105px" OnClick="Button1_Click" CssClass="button" />
            &nbsp;
            <asp:Button ID="btncancel1" runat="server" Text="Cancel" Width="105px" OnClick="btncancel1_Click"
                        CssClass="button" /></td>
        </tr>
        <tr>
          <td colspan="3" align="center">&nbsp </td>
        </tr>
      </table>
      <table id="table7" runat="server" cellpadding="0" cellspacing="0" border="0" width="70%"
            align="left" style="border: 1px Groove #DFDFDF; vertical-align: top; background-color: White; padding-left: 0px;">
        <tr id="trDID" runat="server" visible="false" style="vertical-align: middle;">
          <td style="padding-left: 10px;" align="right" class="style1"><span style="font-size: 12px;">Distributor ID</span></td>
          <td align="center" class="style2">: </td>
          <td align="left" class="style3"><asp:DropDownList ID="ddlistodDID" runat="server" AutoPostBack="true"
                        Font-Size="12px" Width="170px"
                        OnSelectedIndexChanged="ddlistodDID_SelectedIndexChanged"> </asp:DropDownList></td>
        </tr>
       
      </table>
      <table id="table3" runat="server" width="70%" align="left" style="border: 1px Groove #DFDFDF; vertical-align: top; background-color: White; padding-left: 0px; height: 250px;">
        <tr>
          <td colspan="3" align="center"><asp:Image ID="Image3" runat="server" ImageUrl="~/image/l1.png" />
            <br /></td>
        </tr>
        <tr>
          <td style="width: 40%; padding-left: 10px; border-top: 1px Groove #DFDFDF;" align="right"><br />
            <span style="font-size: 12px;">Email </span></td>
          <td style="width: 5%; border-top: 1px Groove #DFDFDF;" align="center">: </td>
          <td style="width: 55%; border-top: 1px Groove #DFDFDF;" align="left"><asp:TextBox ID="txtmailid" runat="server" Font-Size="12px"></asp:TextBox>
            <asp:RegularExpressionValidator ID="RegularExpressionValidator1" runat="server" ErrorMessage="Enter Valid Mail id"
                        ControlToValidate="txtmailid" SetFocusOnError="True" ValidationExpression="\w+([-+.']\w+)*@\w+([-.]\w+)*\.\w+([-.]\w+)*">*</asp:RegularExpressionValidator></td>
        </tr>
        <tr>
          <td style="padding-left: 10px;" align="right" class="style1"><span style="font-size: 12px;">Password </span></td>
          <td align="center" class="style2">: </td>
          <td align="left" class="style3"><asp:TextBox ID="txtpasswordnew" runat="server" Font-Size="12px" MaxLength="20"></asp:TextBox></td>
        </tr>
        <tr>
          <td style="padding-left: 10px;" align="right" class="style1"><span style="font-size: 12px;">Mobile No. </span></td>
          <td align="center" class="style2">: </td>
          <td align="left" class="style3"><asp:TextBox ID="txtrmobilenumber" runat="server" Font-Size="12px" MaxLength="20"></asp:TextBox></td>
        </tr>
        <tr>
          <td colspan="3" align="center"><asp:Label ID="lblmsg2" runat="server" EnableViewState="true" Font-Size="10px"></asp:Label></td>
        </tr>
        <tr>
          <td colspan="3" align="center"><asp:Button ID="btnsubmit3" runat="server" OnClientClick="return validate2();" Text="Submit"
                        Width="105px" OnClick="btnsubmit3_Click" CssClass="button" />
            &nbsp;
            <asp:Button ID="Button2" runat="server" Text="Cancel" Width="105px" OnClick="btncancel1_Click"
                        CssClass="button" /></td>
        </tr>
        <tr>
          <td colspan="3" align="left"><span style="color: #B52323; font-size: 12px; font: Calibri;">Note: Your first password
            will be your mobile number</span></td>
        </tr>
      </table>
      <div>
        <asp:UpdateProgress ID="UpdateProgress2" AssociatedUpdatePanelID="UpdatePanel1" runat="server">
          <ProgressTemplate> <img src="../image/progress new.gif" alt="Please Wait.." /> </ProgressTemplate>
        </asp:UpdateProgress>
      </div>
      <div class=col-md-8>
      	<asp:UpdatePanel ID="UpdatePanel1" runat="server">
        <ContentTemplate>
          <table id="table4" runat="server" class="table table-bordered" >
            <tr>
              <th colspan="3" style="    background: #930302;
    color: #fff;"><span style="font-size: small; font-weight: bold;">Billing Details</span> <span style="float: right;"><asp:CheckBox ID="chkbill" runat="server" Checked="true" AutoPostBack="true" OnCheckedChanged="chkbill_CheckedChanged"></asp:CheckBox>
                &nbsp;&nbsp;Bill On my name </span></th>
              
            </tr>
            <tr>
              <td style="padding-left: 10px; border-top: 1px Groove #DFDFDF;" align="right" class="style4">
                <span>Full Name</span></td>
              <td align="center" style="border-top: 1px Groove #DFDFDF;" class="style5">: </td>
              <td align="left" style="border-top: 1px Groove #DFDFDF;" class="style6"><asp:TextBox ID="txtbillname" runat="server" Width="179px" Font-Size="12px" Enabled="false"></asp:TextBox></td>
            </tr>
            <tr>
              <td style="padding-left: 10px; border-top: 1px Groove #DFDFDF;" align="right" class="style4">
                <span>Mobile No.</span></td>
              <td align="center" style="border-top: 1px Groove #DFDFDF;" class="style5">: </td>
              <td align="left" style="border-top: 1px Groove #DFDFDF;" class="style6"><asp:TextBox ID="txtbillmobile" runat="server" Width="179px" Font-Size="12px" Enabled="false"></asp:TextBox></td>
            </tr>
            <tr>
              <td style="padding-left: 10px; border-top: 1px Groove #DFDFDF;" align="right" class="style4">
                <span>Email Id</span></td>
              <td align="center" style="border-top: 1px Groove #DFDFDF;" class="style5">: </td>
              <td align="left" style="border-top: 1px Groove #DFDFDF;" class="style6"><asp:TextBox ID="txtbillemail" runat="server" Width="179px" Font-Size="12px" Enabled="false"></asp:TextBox></td>
            </tr>
            <tr>
              <td style="padding-left: 10px;" align="right" class="style4"><span>Address</span></td>
              <td align="center" class="style5">: </td>
              <td align="left" class="style6"><asp:TextBox ID="txtbilladdress" CssClass="minh" runat="server" TextMode="MultiLine" Font-Size="12px" Width="179px" Enabled="false"></asp:TextBox></td>
            </tr>
            <tr>
              <td style="padding-left: 10px;" align="right" class="style4"><span>State</span></td>
              <td align="center" class="style5">: </td>
              <td align="left" class="style6"><asp:DropDownList ID="ddlbillstate" runat="server" AutoPostBack="true" Width="191px"
                                Font-Size="12px" Enabled="false" OnSelectedIndexChanged="ddlbillstate_SelectedIndexChanged">
                  <asp:ListItem Selected="True" Value="0">-Select State-</asp:ListItem>
                </asp:DropDownList></td>
            </tr>
            <tr>
              <td style="padding-left: 10px;" align="right" class="style4"><span>District</span></td>
              <td align="center" class="style5">: </td>
              <td align="left" class="style6"><asp:DropDownList ID="ddlbilldistrict" runat="server" AutoPostBack="true" Enabled="false"
                                Font-Size="12px" Width="191px" OnSelectedIndexChanged="ddlbilldistrict_SelectedIndexChanged">
                  <asp:ListItem Selected="True" Value="0">-District-</asp:ListItem>
                </asp:DropDownList></td>
            </tr>
            <tr>
              <td style="padding-left: 10px;" align="right" class="style4"><span>City</span></td>
              <td align="center" class="style5">: </td>
              <td align="left" class="style6"><asp:DropDownList ID="ddlbillcity" runat="server" Width="191px" AutoPostBack="true"
                                Font-Size="12px" Enabled="false" OnSelectedIndexChanged="ddlbillcity_SelectedIndexChanged">
                  <asp:ListItem Selected="True" Value="0">-City-</asp:ListItem>
                </asp:DropDownList></td>
            </tr>
            <tr>
              <td style="padding-left: 10px;" align="right" class="style4"><span>Pin Code</span></td>
              <td align="center" class="style5">: </td>
              <td align="left" class="style6"><asp:TextBox ID="txtbillpincode" runat="server" Width="179px" TextMode="SingleLine"
                                Enabled="false" Font-Size="12px" MaxLength="10"></asp:TextBox></td>
            </tr>
            <tr style="display: none;">
              <td style="padding-left: 10px;" align="right" class="style4"><span>Nearest Land Mark</span></td>
              <td align="center" class="style5">: </td>
              <td align="left" class="style6"><asp:TextBox ID="txtbillnland" Width="179px" runat="server" TextMode="SingleLine"
                                Font-Size="12px" Enabled="false"></asp:TextBox></td>
            </tr>
            <tr>
              <th colspan="3" style="    background: #930302;
    color: #fff;"><span style="font-size: small; font-weight: bold;">Shipping Details</span> <span style="float: right;"><asp:CheckBox ID="chkshipp" runat="server" Checked="true" AutoPostBack="true" OnCheckedChanged="chkshipp_CheckedChanged"></asp:CheckBox>
                &nbsp;&nbsp;Shipped On my name</span></th>
            </tr>
            <tr>
              <td style="padding-left: 10px; border-top: 1px Groove #DFDFDF;" align="right" class="style4">
                <span>Full Name</span></td>
              <td align="center" style="border-top: 1px Groove #DFDFDF;" class="style5">: </td>
              <td align="left" style="border-top: 1px Groove #DFDFDF;" class="style6"><asp:TextBox ID="txtfullname" runat="server" Width="179px" Enabled="false"></asp:TextBox></td>
            </tr>
            <tr>
              <td style="padding-left: 10px; border-top: 1px Groove #DFDFDF;" align="right" class="style4">
                <span>Mobile No.</span></td>
              <td align="center" style="border-top: 1px Groove #DFDFDF;" class="style5">: </td>
              <td align="left" style="border-top: 1px Groove #DFDFDF;" class="style6"><asp:TextBox ID="txtshippmobile" runat="server" Width="179px" Font-Size="12px" Enabled="false"></asp:TextBox></td>
            </tr>
            <tr>
              <td style="padding-left: 10px; border-top: 1px Groove #DFDFDF;" align="right" class="style4">
                <span>Email Id</span></td>
              <td align="center" style="border-top: 1px Groove #DFDFDF;" class="style5">: </td>
              <td align="left" style="border-top: 1px Groove #DFDFDF;" class="style6"><asp:TextBox ID="txtshppemail" runat="server" Width="179px" Font-Size="12px" Enabled="false"></asp:TextBox></td>
            </tr>
            <tr>
              <td style="padding-left: 10px;" align="right" class="style4"><span>Address</span></td>
              <td align="center" class="style5">: </td>
              <td align="left" class="style6"><asp:TextBox ID="txtshippingadress" CssClass="minh" Font-Size="12px" runat="server"
                                Width="179px" TextMode="MultiLine" Enabled="false"></asp:TextBox></td>
            </tr>
            <tr>
              <td style="padding-left: 10px;" align="right" class="style4"><span>State</span></td>
              <td align="center" class="style5">: </td>
              <td align="left" class="style6"><asp:DropDownList ID="ddlshippingstate" runat="server" AutoPostBack="true" Width="191px"
                                Font-Size="12px" Enabled="false" OnSelectedIndexChanged="ddlshippingstate_SelectedIndexChanged">
                  <asp:ListItem Selected="True" Value="0">-Select State-</asp:ListItem>
                </asp:DropDownList></td>
            </tr>
            <tr>
              <td style="padding-left: 10px;" align="right" class="style4"><span>District</span></td>
              <td align="center" class="style5">: </td>
              <td align="left" class="style6"><asp:DropDownList ID="ddlshippingdistrict" runat="server" AutoPostBack="true" Enabled="false"
                                Font-Size="12px" Width="191px" OnSelectedIndexChanged="ddlshippingdistrict_SelectedIndexChanged">
                  <asp:ListItem Selected="True" Value="0">-District-</asp:ListItem>
                </asp:DropDownList></td>
            </tr>
            <tr>
              <td style="padding-left: 10px;" align="right" class="style4"><span>City</span></td>
              <td align="center" class="style5">: </td>
              <td align="left" class="style6"><asp:DropDownList ID="ddlshippingcity" runat="server" Width="191px" AutoPostBack="true"
                                Font-Size="12px" Enabled="false" OnSelectedIndexChanged="ddlshippingcity_SelectedIndexChanged">
                  <asp:ListItem Selected="True" Value="0">-City-</asp:ListItem>
                </asp:DropDownList></td>
            </tr>
            <tr>
              <td style="padding-left: 10px;" align="right" class="style4"><span>Pin Code</span></td>
              <td align="center" class="style5">: </td>
              <td align="left" class="style6"><asp:TextBox ID="txtshippingpin" runat="server" Width="179px" TextMode="SingleLine"
                                Enabled="false" Font-Size="12px" MaxLength="10"></asp:TextBox></td>
            </tr>
          
            <tr style="display: none;">
              <td style="padding-left: 10px;" align="right" class="style4"><span>Nearest Land Mark</span></td>
              <td align="center" class="style5">: </td>
              <td align="left" class="style6"><asp:TextBox ID="txtnearestlandmark" Width="179px" runat="server" TextMode="SingleLine"
                                Font-Size="12px" Enabled="false"></asp:TextBox></td>
            </tr>
            
            <tr>
              <td colspan="2" style="text-align: right;border-right: none;
">
                               <asp:Label ID="lblmsg3" runat="server" EnableViewState="true"></asp:Label>
                              <span> <asp:Button ID="Button3" runat="server" Text="Submit" OnClientClick="return validate1();"
                                OnClick="Button3_Click" CssClass="btn btn-base" Style="background: #930302;width: 82px !important;max-width: 100%;padding: 8px 10px;height: auto !important;font-weight: bold;border-radius: 0;box-shadow: 0 0 3px black;color: #fff;" /></span>
              				
                </td>
                <td style="border-left: none;
">
                	<span>
                               <asp:Button ID="Button4" runat="server" Text="Cancel"  OnClick="btncancel1_Click"
                                CssClass="btn btn-base" Style="text-align: left;background: #efecec;width: 82px !important;max-width: 100%;padding: 8px 10px;height: auto !important;font-weight: bold;border-radius: 0;box-shadow: 0 0 3px black;" /></span>
                </td>
            </tr>
        
          </table>
        </ContentTemplate>
        <Triggers>
          <asp:PostBackTrigger ControlID="Button3" />
        </Triggers>
      </asp:UpdatePanel>
      <table id="table5" runat="server">
        <tr>
          <td colspan="3" align="center"><asp:Image ID="Image5" runat="server" ImageUrl="~/image/l3.png" />
            <br /></td>
        </tr>
        <tr>
          <td colspan="3">&nbsp;</td>
        </tr>
        <tr style="height: 30px;">
          <td style="width: 40%; border-top: 1px Groove #DFDFDF; padding-left: 10px;" align="right"><br />
            <span style="font-weight:bold;">Delivery Mode</span></td>
          <td style="width: 5%; border-top: 1px Groove #DFDFDF" align="center">: </td>
          <td style="width: 55%; font-family: Tahoma; font-size: 12.5px; border-top: 1px Groove #DFDFDF"
                    align="left"><asp:RadioButtonList ID="rbdradio" runat="server" AutoPostBack="true" RepeatDirection="Horizontal" OnSelectedIndexChanged="rbdradio_SelectedIndexChanged">
              <asp:ListItem Value="0" Selected="True">
                <label style="margin:1px; font-size: 13px;"  title='Courier: Shipment charge can be applicable. Order will delivered to your delivery address within a standard time'>Courier by company</label>
              </asp:ListItem>
              <asp:ListItem Value="2">
                <label style="margin:0px; font-size: 13px;"   title='Stockist: You can collect Unconfirm order products from selected Stockist.'>From Selected Stockist</label>
              </asp:ListItem>
              <asp:ListItem Value="1">
                <label style="margin:0px; font-size: 13px;"   title='Stockist: You can collect confirm order products from any Stockist by disclosing your order PIN.'>From Any Stockist</label>
              </asp:ListItem>
            </asp:RadioButtonList></td>
        </tr>
        <tr style="height: 30px;" id="div21" runat="server" visible="false">
          <td style="width: 40%; border-top: 1px Groove #DFDFDF; padding-left: 10px;" align="right"><span>State</span>
            <asp:DropDownList ID="ddlstatett" runat="server"  CssClass="span10 tooltips"
                                                data-placement="right" AutoPostBack="true" OnSelectedIndexChanged="ddlstatett_SelectedIndexChanged" data-original-title="Select"> </asp:DropDownList></td>
          <td style="width: 5%; border-top: 1px Groove #DFDFDF" align="center">: </td>
          <td style="width: 55%; font-family: Tahoma; font-size: 11px; border-top: 1px Groove #DFDFDF"
                    align="left"> Stockist
            <asp:DropDownList ID="ddlstockpoint" runat="server" Enabled="false" CssClass="span10 tooltips"
                                                data-placement="right" data-original-title="Select">
              <asp:ListItem Value="0">--Select--</asp:ListItem>
            </asp:DropDownList></td>
        </tr>
        <tr style="height: 30px;">
          <td style="width: 40%; border-top: 1px Groove #DFDFDF; padding-left: 10px;" align="right"><br />
            <span>Paymode</span></td>
          <td style="width: 5%; border-top: 1px Groove #DFDFDF" align="center">: </td>
          <td style="width: 55%; font-family: Tahoma; font-size: 12.5px; border-top: 1px Groove #DFDFDF"
                    align="left"><asp:DropDownList ID="ddlpaymode" runat="server" Width="170px" AutoPostBack="true" OnSelectedIndexChanged="ddlpaymode_SelectedIndexChanged"
                        Style="height: 26px">
              
              <asp:ListItem Value="0" Selected="True">--Select--</asp:ListItem>
              <asp:ListItem Value="Bank Deposit" Text="Bank Deposit"></asp:ListItem>
              <asp:ListItem Value="Ewallet" Text="Ewallet"></asp:ListItem>
              <%-- <asp:ListItem Value="Online Payment" Text="Online Payment"></asp:ListItem>--%>
              <%-- <asp:ListItem Text="Ewallet"></asp:ListItem>--%>
            </asp:DropDownList></td>
        </tr>
        <tr id="trewalletbal" runat="server" visible="false" style="height: 30px;">
          <td style="width: 40%; padding-left: 10px;" align="right">Current Ewallet Balance </td>
          <td style="width: 5%" align="center">: </td>
          <td style="width: 55%" align="left"><asp:Label ID="lblcurrencysymbol" runat="server" Font-Bold="true" Style="color: Black; line-height: normal;">INR</asp:Label>
            <asp:Label ID="lblewalletbalance" runat="server" Font-Bold="true" Style="color: Black; line-height: normal;">0</asp:Label></td>
        </tr>
        <tr style="height: 30px;" id="divref" runat="server">
          <td style="width: 40%; padding-left: 10px;" align="right">Refrence No. </td>
          <td style="width: 5%" align="center">: </td>
          <td style="width: 55%" align="left"><asp:TextBox ID="txtrefno" runat="server"></asp:TextBox></td>
        </tr>
        <tr style="height: 30px;" id="bankdiv" runat="server">
          <td style="width: 40%; padding-left: 10px;" align="right">Bank Name </td>
          <td style="width: 5%" align="center">: </td>
          <td style="width: 55%" align="left"><asp:TextBox ID="txtbankname" runat="server"></asp:TextBox></td>
        </tr>
        <tr style="height: 30px;">
          <td style="padding-left: 10px;" align="right" class="style1"><span>Payment Date</span></td>
          <td align="center" class="style2">: </td>
          <td align="left" class="style3"><asp:TextBox ID="txtpaydate" runat="server"></asp:TextBox>
            <cc1:CalendarExtender ID="txtPydate_CalendarExtender" runat="server" Enabled="True"
                        TargetControlID="txtpaydate" PopupButtonID="imgCal1"> </cc1:CalendarExtender>
            <img src="Images/calendar.gif" id="imgCal1" /></td>
        </tr>
        <tr style="height: 30px;">
          <td colspan="3" align="center"><asp:Label ID="lblmsg4" runat="server" ForeColor="Red" EnableViewState="false"></asp:Label></td>
        </tr>
        <tr>
          <td colspan="3" align="center"><input type="hidden" runat="server" id="key" name="key" />
            <input type="hidden" runat="server" id="hash" name="hash" />
            <input type="hidden" runat="server" id="txnid" name="txnid" />
            <input type="hidden" runat="server" id="enforce_paymethod" name="enforce_paymethod" />
            <asp:Button ID="Button5" runat="server" OnClientClick="return validate10();" Text="Submit"
                        Width="105px" OnClick="Button5_Click" CssClass="btn btn-base" Style="height: 33px;" />
            &nbsp;
            <asp:Button ID="Button6" runat="server" Text="Cancel" Width="105px" OnClick="btncancel1_Click"
                        CssClass="btn btn-base" Style="height: 33px;" />
        <tr style="height: 30px;">
          <td colspan="3" align="center"><asp:Label ID="msgsuccess" runat="server" ForeColor="Red" EnableViewState="false"></asp:Label></td>
        </tr>
          </td>
        
          </tr>
        
        <tr>
          <td colspan="3" align="center">&nbsp;</td>
        </tr>
      </table>
      </div>
      <div class="col-md-4">
      	<div style="padding-left: 18px;">
        <table id="table6" runat="server" class="table table-bordered">
          <tr>
            <td><table style="width: 100%" cellpadding="0" cellspacing="0" border="0">
                <tr>
                  <td colspan="4" class="style7" style="border: none;" align="center">100% Secure Shopping Guarantee </td>
                </tr>
                <tr>
                  <td colspan="4" class="style7" align="center">Your Shopping Details </td>
                </tr>
                <tr>
                  <td style="width: 55%; padding-top: 10px; font-size: 12px; border-bottom: 1px Groove Black"
                                    align="right" valign="top">Cart Summary </td>
                  <td style="width: 5%; padding-top: 10px; border-bottom: 1px Groove Black" align="center"
                                    valign="top">: </td>
                  <td style="width: 5%; border-bottom: 1px Groove Black" align="left" valign="bottom"><span style="background: none; margin-left: 0px;">
                    <asp:ImageButton ID="img" runat="server" ImageUrl="~/images/kosar.png" Height="20px"
                                            Width="18px" />
                    </span></td>
                  <td style="width: 35%; border-bottom: 1px Groove Black; padding-top: 10px;" align="left"
                                    valign="top"><span style="margin-top: 0px;"><a id="itemcount" runat="server" href="#">
                    <asp:Label ID="totalitems" runat="server"></asp:Label>
                    </a></span></td>
                </tr>
                <tr align="right" style="height: 35px; font-size: 12px; font-family: Tahoma;">
                  <td>Total Item </td>
                  <td align="center">: </td>
                  <td align="left" colspan="3"><asp:Label ID="lblcount" runat="server">0</asp:Label></td>
                </tr>
                <tr align="right" style="height: 35px; font-size: 12px; font-family: Tahoma;">
                  <td align="right">Total Amount </td>
                  <td align="center">: </td>
                  <td align="left" colspan="3"><asp:Label ID="lblcurrency1" runat="server"></asp:Label>
                    <asp:Label ID="lbltotalamt" runat="server">0</asp:Label></td>
                </tr>
                <tr align="right" style="height: 35px; font-size: 12px; font-family: Tahoma; display: none">
                  <td align="right">Shipping Amount </td>
                  <td align="center">: </td>
                  <td align="left" colspan="3"><asp:Label ID="lblcurrency2" runat="server"></asp:Label>
                    <asp:Label ID="lblshippingamt" runat="server">0</asp:Label></td>
                </tr>
                <tr align="right" style="height: 35px; font-size: 12px; font-family: Tahoma;">
                  <td align="right">BV </td>
                  <td align="center">: </td>
                  <td align="left" colspan="3"><asp:Label ID="lblcurrency3" runat="server"></asp:Label>
                    <asp:Label ID="lbldiscount" runat="server">0</asp:Label></td>
                </tr>
                <tr align="right" style="height: 35px; font-size: 12px; font-family: Tahoma;">
                  <td align="right" style="height: 35px;"><strong>Net Payable Amount</strong></td>
                  <td align="center">: </td>
                  <td align="left" colspan="3"><strong>
                    <asp:Label ID="lblcurrency4" runat="server"></asp:Label>
                    <asp:Label ID="lblpayableamt" runat="server">0</asp:Label>
                    </strong></td>
                </tr>
              </table></td>
          </tr>
        </table>
      </div>
      </div>
      
      <table id="table8" runat="server">
        <tr>
          <td colspan="5" align="center"><asp:Image ID="Image1" runat="server" ImageUrl="~/images/kosar.png" /></td>
        </tr>
        <tr>
          <td colspan="5" align="center">&nbsp;</td>
          <td><asp:Label ID="lblerror" runat="server"><strong>Sorry,Your Cart Is empty!!!.</strong></asp:Label></td>
          <td><asp:Button ID="btncncl" runat="server" CssClass="btn-danger" OnClick="btncancel1_Click" Text="Continue Shopping" Height="70%" BackColor="#3366ff" BorderStyle="Inset"   /></td>
        </tr>
      </table>
    </div>
  </section>
</asp:Content>
