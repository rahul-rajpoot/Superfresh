<%@ Control Language="C#" AutoEventWireup="true" CodeFile="SalesDetail.ascx.cs" Inherits="UserControls_SalesDetail" %>
<%@ Register Src="~/UserControls/JqueryReferences.ascx" TagName="JqueryReferences"
    TagPrefix="uc1" %>
<%--   meta name="viewport" content="width=device-width, initial-scale=1">--%>
<link rel="stylesheet" href="http://cdnjs.cloudflare.com/ajax/libs/font-awesome/4.3.0/css/font-awesome.min.css">
<link rel="stylesheet" href="w3css.css">
<link rel="foundation-icons.css" href="w3css.css">
<link href="MyStyles.css" rel="stylesheet" type="text/css" />
<style>
    .gg
    {
        border-radius: 50%;
        width: 200px;
        height: 200px;
        margin: 5px 5px 5px 5px;
    }
</style>
<table style="width: 80%; height: 70px; font-size: 11px;" cellpadding="0" cellspacing="0"
    bgcolor="White">
    <tr>
        <td>
            <table cellpadding="0" cellspacing="0" runat="server" id="preMonth" >
                <tr>
                    <td align="center" valign="middle">
                        <img id="Img5" src="~/images/MonthlySales.jpg" style="width: 50px; height: 50px;"
                            runat="server" />
                    </td>
                </tr>
                <tr>
                    <td align="center" valign="middle">
                        Last Month Sale
                    </td>
                </tr>
                <tr>
                    <td align="center" valign="middle">
                        <asp:Label ID="lbllastmonthlysale1" Style="color: #0E6580;" runat="server"></asp:Label>
                    </td>
                </tr>
            </table>
        </td>
        <td>
            <table cellpadding="0" cellspacing="0" runat="server" id="currentmonth">
                <tr>
                    <td align="center" valign="middle">
                        <img id="Img1" src="~/images/sale3.png" style="width: 50px; height: 50px;" runat="server" />
                    </td>
                </tr>
                <tr>
                    <td align="center" valign="middle">
                        Current Month Sale
                    </td>
                </tr>
                <tr>
                    <td align="center" valign="middle">
                        <asp:Label ID="lblCurrentmonthlysale1" Style="color: #0E6580;" runat="server"></asp:Label>
                    </td>
                </tr>
            </table>
        </td>
        <td>
            <table cellpadding="0" cellspacing="0" runat="server" id="currentweek">
                <tr>
                    <td align="center" valign="middle">
                        <img id="Img2" src="~/images/WeeklySales.gif" style="width: 50px; height: 50px;"
                            runat="server" />
                    </td>
                </tr>
                <tr>
                    <td align="center" valign="middle">
                        Current Week Sale
                    </td>
                </tr>
                <tr>
                    <td align="center" valign="middle">
                        <asp:Label ID="lblweeklysale1" Style="color: #0E6580;" runat="server"></asp:Label>
                    </td>
                </tr>
            </table>
        </td>
        <td>
            <table cellpadding="0" cellspacing="0" runat="server" id="today">
                <tr>
                    <td align="center" valign="middle">
                        <img id="Img3" src="~/images/sale2.png" style="width: 50px; height: 50px;" runat="server" />
                    </td>
                </tr>
                <tr>
                    <td align="center" valign="middle">
                        Today's Sale
                    </td>
                </tr>
                <tr>
                    <td align="center" valign="middle">
                        <asp:Label ID="Labeldalysale" Style="color: #0E6580;" runat="server"></asp:Label>
                    </td>
                </tr>
            </table>
        </td>
    </tr>
</table>
