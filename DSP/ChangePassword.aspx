<%@ Page Language="C#" AutoEventWireup="true" CodeFile="ChangePassword.aspx.cs" Inherits="RO_ChangePass" %>
<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
</head>
<body>

<%--<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">--%>
<%--<div class="content_pane_top">
        <div class="content_pane_top_right">
            <div class="content_pane_mid">
                <div class="content_pane_top_head">
                </div>
                <div class="content_pane_top_status">
                   Change Password
                </div>
                <div class="content_pane_top_sep">
                </div>
            </div>
        </div>
    </div>--%>

        <%--<div class="content_pane_cont" id="contentPane">--%>
    <form id="form1" runat="server">
    <table style="width: 570px; height:215px" align="center" >
        
            <%--<tr>
                <td align="center" colspan="1" style="height: 16px" valign="middle">
                </td>
            </tr>--%>
            <tr>
                <td align="center" colspan="1" valign="middle">
                   
                    <table border="0" style="font-family: Times New Roman; ">
                        <%--<tr>
                            <td colspan="4" style="color:White;" >
                            <div class="subTitle"> Change Password </div>
                            
                            </td>
                        </tr>--%>
                        <%--<tr>
                            <td align="right" style="font-weight: normal; font-size: 9pt; width: 41%; font-family: Times New Roman;
                                height: 8px">
                            </td>
                            <td align="center" style="font-weight: bold; width: 2%; height: 8px">
                            </td>
                            <td align="left" colspan="2" style="font-weight: bold; font-size: 9pt; width: 52%;
                                height: 8px">
                                &nbsp;</td>
                        </tr>--%>
                        <tr>
                            <td align="right" style="width: 41%; font-weight: normal; font-size: 10pt; font-family: Verdana;">
                                Old Password</td>
                            <td align="center" style="font-weight: bold; width: 2%;">
                                :</td>
                            <td align="left" colspan="2" style="font-weight: bold; font-size: 9pt; width: 52%; height: 26px;">
                                <asp:TextBox ID="txtoldpass" runat="server" TextMode="Password" ></asp:TextBox><asp:RequiredFieldValidator
                                    ID="RequiredFieldValidator1" runat="server" ControlToValidate="txtoldpass" Display="Dynamic"
                                    ErrorMessage="Please Fill Old Password">*</asp:RequiredFieldValidator></td>
                        </tr>
                        <tr>
                            <td align="right" style="width: 41%; font-weight: normal; font-size: 10pt; font-family: Verdana;">
                                New Password</td>
                            <td align="center" style="font-weight: bold; width: 2%;">
                                :</td>
                            <td align="left" colspan="2" style="font-weight: bold; font-size: 9pt; height: 26px; width: 52%;">
                                <asp:TextBox ID="txtnewpass" runat="server" TextMode="Password"></asp:TextBox><span
                                    style="font-size: 5pt"> </span>
                                <asp:RequiredFieldValidator ID="RequiredFieldValidator9" runat="server" ControlToValidate="txtnewpass"
                                    ErrorMessage="Enter New Password">*</asp:RequiredFieldValidator></td>
                        </tr>
                        <tr style="color: #000000">
                            <td align="right" style="width: 41%; font-weight: normal; font-size: 10pt; font-family: Verdana;">
                                Confirm Password</td>
                            <td align="center" style="font-weight: bold; width: 2%;">
                                :</td>
                            <td align="left" colspan="2" style="height: 26px; font-weight: bold; font-size: 9pt; width: 52%;">
                                <asp:TextBox ID="TextBox40" runat="server" TextMode="Password"></asp:TextBox><asp:CompareValidator
                                    ID="CompareValidator1" runat="server" ControlToCompare="txtnewpass" ControlToValidate="TextBox40"
                                    ErrorMessage="Both Password are Diffrent">*</asp:CompareValidator>
                                    <asp:RequiredFieldValidator ID="RequiredFieldValidator2" runat="server" ControlToValidate="TextBox40"
                                    ErrorMessage="Enter Confirm Password">*</asp:RequiredFieldValidator>
                                    </td>
                        </tr>
                        <tr>
                            <td align="center" colspan="4">
                                <asp:ValidationSummary ID="ValidationSummary1" runat="server" ShowMessageBox="True"
                                    ShowSummary="False" />
                            </td>
                        </tr>
                        <tr>
                            <td align="center" colspan="4">
                                &nbsp;<asp:Label ID="Label1" runat="server" Enabled="False" Font-Names="Times New Roman" Font-Size="10pt"
                                    ForeColor="Crimson"></asp:Label>
                                <asp:Label ID="Label2" runat="server" Font-Names="Verdana" Font-Size="10pt" ForeColor="#FF0066"
                                    Width="48px"></asp:Label></td>
                        </tr>
                        <tr>
                            <td align="center" colspan="4" style="height: 24px">
                                <asp:ImageButton ID="OkButton" runat="server" ImageUrl="~/images/but_update.gif" CssClass="button" OnClick="OkButton_Click"
                                    Text="Update" />
                                <%--<input id="Button2" class="button" onclick="javascript: window.location='default.aspx';"
                                    type="button" value="Cancel" />--%></td>
                            <%--<input id="Button1" runat="server" causesvalidation="false" class="button" onserverclick="Button1_ServerClick"
                                    type="button" value="Cancel" /></td>--%>
                        </tr>
                        <%--<tr>
                            <td colspan="4" style="background-image: url(Images/listViewBg2.gif);">
                                &nbsp;&nbsp;</td>
                        </tr>--%>
                    </table>
                    
                </td>
            </tr>
            <%--<tr>
                <td colspan="1">
                </td>
            </tr>--%>
    </table>
    </form>

    </body>
    </html>
    <%--</div>--%>
<%--</asp:Content>--%>