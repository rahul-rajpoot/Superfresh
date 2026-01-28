<%@ Page Language="C#" AutoEventWireup="true" CodeFile="PrintOption.aspx.cs"   Inherits="BO_PrintOption" %>

<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="cc1" %>
<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head>
    <link href="http://ajax.googleapis.com/ajax/libs/jqueryui/1.8.1/themes/base/jquery-ui.css"
        rel="stylesheet" type="text/css" />
    <script type="text/javascript" src="http://ajax.googleapis.com/ajax/libs/jqueryui/1.8.1/jquery-ui.min.js"></script>
</head>
<body>
    <form id="form1" runat="server">
    <asp:ScriptManager ID="ScriptManager1" EnablePageMethods="true" runat="server" AsyncPostBackTimeout="36000">
    </asp:ScriptManager>
 
    <div align="center">
    <br />
    <br />
    <br />
    <br />
        <table id="tblpritOption" runat="server" style="border:1px solid Blue;" width="50%">
            <tr>
                <td colspan="3">
                    &nbsp;
                </td>
            </tr>
            <tr>
                <td colspan="3">
                    &nbsp;
                </td>
            </tr>
            <tr>
                <td colspan="3" align="center">
                    <span style="color: Green;">Invoice successfully generated, select if not printed</span>
                </td>
            </tr>
            <tr>
                <td colspan="3">
                    &nbsp;
                </td>
            </tr>
            <tr>
                <td align="right" style="width: 40%;">
                    Invoice No.
                </td>
                <td align="center" style="width: 5%; font-weight: bold">
                    :
                </td>
                <td style="width: 55%;">
                    <asp:LinkButton ID="linkbtnInvoNo" runat="server" OnClick="linkbtnInvoNo_Click" OnClientClick="window.document.forms[0].target='_blank';">&nbsp;&nbsp;&nbsp;&nbsp;(Normal Printer)</asp:LinkButton>
                </td>
            </tr>
            <tr>
                <td colspan="3">
                    &nbsp;
                </td>
            </tr>
          <%--  <tr>
                <td align="right">
                    Receipt No.
                </td>
                <td align="center" style="font-weight: bold">
                    :
                </td>
                <td>
                    <asp:LinkButton ID="likbtnReceiptNo" runat="server" OnClick="likbtnReceiptNo_Click"
                        OnClientClick="window.document.forms[0].target='_blank';"> &nbsp;&nbsp;&nbsp;&nbsp;(POS Printer)</asp:LinkButton>
                </td>
            </tr>--%>
            <tr>
                <td colspan="3">
                    &nbsp;
                </td>
            </tr>
            <tr>
                <td colspan="2">
                </td>
                <td>
                    <a href="BillingForm.aspx" rel="gb_page_center[1100,850]" title="New Bill">
                        <img src="images/but_newBill.gif" /></a>&nbsp;
                    <%--<a class="btn" href="javascript:window.close();">
                     <img src="../images/but_cancel.gif" /></a>--%>
                    <%--  <asp:ImageButton ID="btncancel" runat="server" ImageUrl="~/images/but_cancel.gif" OnClientClick="Window.close();"
                        ToolTip="Cancel" />--%>
                </td>
            </tr>
            <tr>
                <td colspan="3">
                    &nbsp;
                </td>
            </tr>
        </table>
    </div>
</form>
</body>
</html>