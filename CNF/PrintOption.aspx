<%@ Page Language="C#" AutoEventWireup="true" CodeFile="PrintOption.aspx.cs" Inherits="BO_PrintOption" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <link rel="stylesheet" href="../css/dynamic.css" type="text/css" />
</head>
<body>
    <form id="form1" runat="server" >
    <div align="center">
    <br />
    <br />
    <br />
    <br />
        <table id="tblpritOption" runat="server" class="table" width="50%">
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
                <span style="color:Green;"> Invoice successfully generated, select if not printed</span>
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
                    <asp:LinkButton ID="linkbtnInvoNo"  runat="server" OnClick="linkbtnInvoNo_Click" OnClientClick="window.document.forms[0].target='_blank';"></asp:LinkButton> &nbsp;&nbsp;&nbsp;&nbsp;(Normal Printer)
                </td>
            </tr>
            <tr>
                <td colspan="3">
                    &nbsp;
                </td>
            </tr>
            <tr style="display:none">
                <td align="right">
                    Receipt No.
                </td>
                <td align="center" style="font-weight: bold">
                    :
                </td>
                <td>
                    <asp:LinkButton ID="likbtnReceiptNo" runat="server" OnClick="likbtnReceiptNo_Click" OnClientClick="window.document.forms[0].target='_blank';"></asp:LinkButton> &nbsp;&nbsp;&nbsp;&nbsp;(POS Printer)
                </td>
            </tr>
            <tr>
                <td colspan="3">
                    &nbsp;
                </td>
            </tr>
            <tr>
                <td colspan="2">
                </td>
                <td>
                    <a href="offlineinvoiceBSP.aspx" rel="gb_page_center[1000,500]" title="New Bill">
                        <img src="../images/but_newBill.gif" /></a>&nbsp;
                    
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
