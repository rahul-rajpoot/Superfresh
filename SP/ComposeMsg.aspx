<%@ Page Title="" Language="C#" MasterPageFile="~/SP/dynamicBF.master" AutoEventWireup="true" CodeFile="ComposeMsg.aspx.cs" Inherits="BO_ComposeMsg" %>

<%@ Register Assembly="Moxiecode.TinyMCE" Namespace="Moxiecode.TinyMCE.Web" TagPrefix="tinymce" %>
<%@ Register TagPrefix="cc" Namespace="Winthusiasm.HtmlEditor" Assembly="Winthusiasm.HtmlEditor" %>
<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <div class="content_pane_top">
        <div class="content_pane_top_right">
            <div class="content_pane_mid">
                <div class="content_pane_top_head">
                </div>
                <div class="content_pane_top_status">
                    Compose Message
                </div>
                <div class="content_pane_top_sep">
                </div>
            </div>
        </div>
    </div>
    <div class="content_pane_cont" id="contentPane" align="center">
        <table id="TABLE1" align="center" runat="server" class="" style="width: 95%">
           
            <tr>
                <td align="center" style="padding-left: 80px; text-align: center; height: 8px;">
                    <br />
                    <table id="Table5"   class="table"
                        style="width: 95%; ">  
                        <tr>
                                <td align="left" colspan="8" style="height: 25%; padding-top: 10px;" >
                                &nbsp;<span style="font-size: 9pt; color: Black; height: 25px; font-family: Verdana"><strong></strong></span>
                            </td>
                            
                        </tr>
                        <tr>
                           <td colspan="4" style="width: 100px; color: Black">
                               To&nbsp;: <asp:RadioButton ID="RadioButton1" runat="server" GroupName="g1" Text=" " OnCheckedChanged="RadioButton1_CheckedChanged" AutoPostBack="true" />
                               Administrator&nbsp;&nbsp;&nbsp;&nbsp;
                               <asp:RadioButton ID="RadioButton4" runat="server" GroupName="g1" Text=" "  OnCheckedChanged="RadioButton4_CheckedChanged" AutoPostBack="true" />
                                My Associated Store
                            </td> 
                           
                        </tr>
                        <tr>
                            <td colspan="4">
                            </td>
                            <td style="width: 102px">
                            </td>
                            <td style="width: 9px">
                            </td>
                            <td style="width: 9px">
                            </td>
                        </tr>
                        <tr>
                            <td colspan="4">
                            </td>
                            <td style="width: 102px">
                            </td>
                            <td style="width: 9px">
                            </td>
                            <td style="width: 9px">
                            </td>
                        </tr>
                        <tr id="tr2" runat="server">
                            
                                 <td colspan="4" style="width: 191px; color: Black" >
                               Store Type&nbsp;:&nbsp; <asp:DropDownList ID="ddlstoretype" runat="server" Width="130px" AutoPostBack="true" OnSelectedIndexChanged="ddlstoretype_SelectedIndexChanged">
                                  <asp:ListItem Value="0">--Select--</asp:ListItem>
                                </asp:DropDownList>
                               &nbsp;&nbsp;&nbsp;&nbsp;<asp:DropDownList ID="ddlbranch" runat="server" Width="130px" Visible="false" OnSelectedIndexChanged="ddlbranch_SelectedIndexChanged" AutoPostBack="true">
                                 <asp:ListItem Value="0">--Select--</asp:ListItem>
                                 </asp:DropDownList>
                                 
                            </td>
                        </tr>
                        <tr>
                            <td style="width: 3%">
                            </td>
                            <td colspan="2" style="width: 20%">
                            </td>
                            <td style="width: 191px">
                            </td>
                            <td colspan="3">
                            </td>
                        </tr>
                        <tr>
                            <td colspan="4">
                                &nbsp;
                            </td>
                            <td style="width: 102px">
                            </td>
                            <td style="width: 9px">
                            </td>
                            <td style="width: 9px">
                            </td>
                        </tr>
                        <tr>
                            <td style="width: 3%">
                            </td>
                            <td colspan="2" style="width: 20%">
                            </td>
                            <td style="width: 191px">
                            </td>
                            <td colspan="3">
                            </td>
                        </tr>
                        
                    </table>
                </td>
            </tr>
           
        </table>
        <table id="TABLE2" align="center" runat="server" class="" style="width: 95%">
            <tr>
                <td align="center">
                    <br />
                    &nbsp;
                </td>
            </tr>
            <tr>
                <td align="right" style="text-align: center; height: 8px;">
                    <br />
                     <div style = "padding-left:80px;">

                    <table id="Table3" class="table"  style=" width:95%;  font-size: small;  font-family:Verdana;">
                        <tr>
                            <td  colspan="4">
                                
                            </td>
                        </tr>
                        <tr>
                            <td align="left" colspan="4" style="font-size: 9pt; height: 21px">
                                &nbsp;<span style="font-size: 9pt">
                                    </span>&nbsp;
                                <asp:ImageButton ID="Button2" ImageUrl="~/images/but_inbox.gif" runat="server" CausesValidation="False" CssClass="button" OnClick="Button2_Click"
                                   Text="Inbox" />
                                &nbsp;&nbsp;
                             <center>  <asp:Label ID="lblMsg" runat="server" Font-Bold="True" EnableViewState="false" Font-Names="Verdana" ForeColor="Red"></asp:Label></center> 
                            </td>
                        </tr>
                        <tr>
                            <td>
                            </td>
                            <td colspan="3">
                                &nbsp;
                            </td>
                        </tr>
                        <tr>
                            <td style="height: 25px">
                            </td>
                            <td style="width:15%; height: 25px; text-align: right">
                                <span><span style="font-family: Verdana"><span style="font-size: 9pt"><span>Messa</span>ge
                                    T<span>y</span>pe</span></span></span>
                            </td>
                            <td style="width: 6px; height: 25px; padding-right:10px">
                                :
                            </td>
                            <td align="left" style="width: 78%; height: 26px">
                                <asp:DropDownList  ValidationGroup="g1" ID="ddlMsgType" runat="server" Width="180px">
                                    <asp:ListItem Selected="True">Select</asp:ListItem>
                                    <asp:ListItem>Message</asp:ListItem>
                                    <asp:ListItem>Greetings</asp:ListItem>
                                    <asp:ListItem>Motivation</asp:ListItem>
                                    <asp:ListItem>News</asp:ListItem>
                                    <asp:ListItem>Notice</asp:ListItem>
                                </asp:DropDownList>
                                <asp:CompareValidator ID="CompareValidator1" runat="server" ControlToValidate="ddlMsgType"
                                    ErrorMessage="Select Message Type" Operator="NotEqual"  ValidationGroup="g1" SetFocusOnError="True"
                                    ValueToCompare="Select">*</asp:CompareValidator>
                            </td>
                        </tr>
                        <tr>
                            <td style="height: 19px">
                            </td>
                            <td style="width:15%; height: 26px; text-align: right">
                                <span style="font-size: 9pt">To</span>
                            </td>
                            <td style="width: 6px; height: 19px ; padding-right:10px">
                                :
                            </td>
                            <td align="left" style="width: 78%; height: 26px">
                                <asp:Label ID="Label1" runat="server"></asp:Label>
                            </td>
                        </tr>
                        <tr>
                            <td style="height: 26px">
                            </td>
                            <td style="width:15%; height: 26px; text-align: right">
                                <span style="font-size: 9pt; font-family: Verdana">Subject</span>
                            </td>
                            <td style="width: 6px; height: 26px; padding-right:10px">
                                :
                            </td>
                            <td align="left" style="width: 78%; height: 26px">
                                <asp:TextBox ID="txtSubject" runat="server"  MaxLength="249" Width="422px" 
                                    ValidationGroup="g1"></asp:TextBox>
                                <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" ControlToValidate="txtSubject"
                                    ErrorMessage="Enter Subject"  ValidationGroup="g1" SetFocusOnError="True">*</asp:RequiredFieldValidator>&nbsp;
                            </td>
                        </tr>
                        <tr style="display: none;">
                            <td style="height: 26px">
                            </td>
                            <td style="width:15%; height: 26px; text-align: right">
                                <span style="font-size: 9pt; font-family: Verdana">Business Plan </span>
                            </td>
                            <td style="width: 6px; height: 26px; padding-right:10px">
                                :
                            </td>
                            <td align="left" style="width: 78%; height: 26px">
                                <asp:DropDownList ID="ddlKit" runat="server" Width="175px">
                                </asp:DropDownList>
                            </td>
                        </tr>
                        <tr>
                            <td style="height: 26px">
                            </td>
                            <td style="width:15%; height: 26px; text-align: right">
                                <span style="font-size: 9pt; font-family: Verdana">Message</span>
                            </td>
                            <td style="width: 6px; height: 18px; padding-right:10px">
                                :
                            </td>
                            <td style="width: 78%; height: 26px">
                            </td>
                        </tr>
                        <tr>
                            <td style="height: 26px">
                            </td>
                            <td colspan="3" align="center" style="height: 26px ;padding-right: 180px">
                                <cc:HtmlEditor ID="elm1" runat="server" Height="200px" Width="500px" />
                                <br /><input id="Submit1" runat="server"   ValidationGroup="g1" name="save" onserverclick="Submit1_ServerClick"
                                    type="image" src="~/images/but_sendSMS.gif" style="height:20px; width:90px" value="Sent"  />&nbsp;
                                <asp:ImageButton id="Reset1" runat="server"  name="reset" type="reset" 
                                    value="Reset" ImageUrl="~/images/but_reset.gif" style="height:18px;" onclick="Reset1_Click" />
                            </td>
                        </tr>
                        <tr>
                            <td style="height: 18px">
                            </td>
                            <td colspan="3" style="height: 18px">
                            </td>
                        </tr>
                        <tr>
                            <td>
                            </td>
                            <td colspan="3">
                                <span style="color: #cc0033">N.B. : All Message will be delivered in your Internal Inbox,
                                    Not in your External Mail Address.</span>&nbsp;
                            </td>
                        </tr>
                        <tr>
                            <td>
                            </td>
                            <td colspan="3">
                               &nbsp;
                            </td>
                        </tr>
                        <tr>
                            <td>
                            </td>
                            <td colspan="3">
                                <asp:ValidationSummary ID="ValidationSummary1"  ValidationGroup="g1" runat="server" ShowMessageBox="True"
                                    ShowSummary="False" />
                            </td>
                        </tr>
                    </table>
                    </div>
                </td>
            </tr>
            <tr>
                <td align="right" style="height: 8px; text-align: center">
                    <asp:HiddenField ID="HiddenField1" runat="server" />
                </td>
            </tr>
            <tr>
                <td align="right" style="text-align: center">
                    &nbsp;
                </td>
            </tr>
        </table>
    </div>
</asp:Content>

