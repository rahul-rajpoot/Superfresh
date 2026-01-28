<%@ Control Language="C#" AutoEventWireup="true" CodeFile="OrderDetails.ascx.cs"
    Inherits="UserControls_OrderDetails" %>
<style>
    .spacemargin
    {
        padding-left: 10px;
        padding-right:10px;
    }
</style>
<table style="width: 98%; border: 1px solid gray; margin: 5px; font-family:Verdana; font-size:10px;" class="table_pdp" cellpadding="0"
    cellspacing="0">
    <tr>
        <td class="spacemargin">
            <b>Order No.: <asp:Label ID="lblorderno" runat="server" ForeColor="Green"> Order No.</asp:Label>
            </b>
        </td>
        <td>
        </td>
        <td align="center" class="spacemargin">
            <b>Date: <asp:Label ID="lblorderdate" runat="server" ForeColor="Green"> Date</asp:Label>
            </b>
        </td>
    </tr>
    <tr>
        <td colspan="3">
            <hr style="color: Green;" />
        </td>
    </tr>
    <tr class="spacemargin">
        <td class="spacemargin" align="left" valign="middle" style="width: 45%;">
            <table style="width: 100%;" bgcolor="#c0c0c0" cellpadding="1" cellspacing="1">
                <tr>
                    <td colspan="3" style="color: White;" bgcolor="#005596">
                        Billing:
                    </td>
                </tr>
                <tr>
                    <td align="left" colspan="3" valign="middle">
                        <asp:Label ID="lblbillingAdress1" runat="server"> lblbillingAdress1</asp:Label>
                    </td>
                </tr>
                <tr>
                    <td align="left" colspan="3" valign="middle">
                        <asp:Label ID="lblbillingAdress2" runat="server"> lblbillingAdress2</asp:Label>
                    </td>
                </tr>
                <tr>
                    <td align="left" colspan="3" valign="middle">
                        <asp:Label ID="lblbillingAdress3" runat="server"> lblbillingAdress3</asp:Label>
                    </td>
                </tr>
            </table>
        </td>
        <td align="left" valign="middle" style="width: 5%">
            &nbsp;
        </td>
        <td class="spacemargin" align="left" valign="middle" style="width: 45%; ">
            <table style="width: 100%;" bgcolor="#c0c0c0" cellpadding="1" cellspacing="1">
                <tr>
                    <td colspan="3" style="color: White;" bgcolor="#005596">
                        Shipping:
                    </td>
                </tr>
                <tr>
                    <td align="left" colspan="3" valign="middle">
                        <asp:Label ID="lblshippingAdress1" runat="server"> lblshippingAdress1</asp:Label>
                    </td>
                </tr>
                <tr>
                    <td align="left" colspan="3" valign="middle">
                        <asp:Label ID="lblshippingAdress2" runat="server"> lblshippingAdress2</asp:Label>
                    </td>
                </tr>
                <tr>
                    <td align="left" colspan="3" valign="middle">
                        <asp:Label ID="lblshippingAdress3" runat="server"> lblbillingAdress3</asp:Label>
                    </td>
                </tr>
            </table>
        </td>
    </tr>
    <tr>
        <td class="spacemargin" align="left" valign="middle" style="width: 45%;">
            <table style="width: 100%;" bgcolor="#c0c0c0" cellpadding="1" cellspacing="1">
                <tr>
                    <td colspan="3" style="color: White;" bgcolor="#005596">
                        Customer Details:
                    </td>
                </tr>
                <tr>
                    <td align="left" style="width: 20%">
                        DID/CID
                    </td>
                    <td align="center" style="width: 1%">
                        :
                    </td>
                    <td align="left" colspan="1" style="width: 78%">
                        <asp:Label ID="lblDIDCID" runat="server"> lblDIDCID</asp:Label>
                    </td>
                </tr>
                <tr>
                    <td align="left" style="width: 10%">
                        Name
                    </td>
                    <td align="center" style="width: 1%">
                        :
                    </td>
                    <td align="left" colspan="1" style="width: 98%">
                        <asp:Label ID="lblname" runat="server"> lblname</asp:Label>
                    </td>
                </tr>
                <tr>
                    <td align="left" style="width: 20%">
                        Mobile
                    </td>
                    <td align="center" style="width: 1%">
                        :
                    </td>
                    <td align="left" colspan="1" style="width: 78%">
                        <asp:Label ID="lblmobile" runat="server"> lblmobile</asp:Label>
                    </td>
                </tr>
                <tr>
                    <td align="left" style="width: 20%">
                        Email Id
                    </td>
                    <td align="center" style="width: 1%">
                        :
                    </td>
                    <td align="left" colspan="1" style="width: 78%">
                        <asp:Label ID="lblemailid" runat="server"> lblemailid</asp:Label>
                    </td>
                </tr>
            </table>
        </td>
       <td align="left" valign="middle" style="width: 5%">
            &nbsp;
        </td>
        <td class="spacemargin" align="left" valign="middle" style="width: 45%;">
            <table style="width: 100%;" bgcolor="#c0c0c0" cellpadding="1" cellspacing="1">
                <tr>
                    <td colspan="3" style="color: White;" bgcolor="#005596">
                        Payment Details:
                    </td>
                </tr>
                <tr>
                    <td align="left" style="width: 20%">
                        Payment Mode
                    </td>
                    <td align="center" style="width: 1%">
                        :
                    </td>
                    <td align="left" colspan="1" style="width: 78%">
                        <asp:Label ID="lblpaymode" runat="server"> lblpaymode</asp:Label>
                    </td>
                </tr>
                <tr>
                    <td align="left" style="width: 20%">
                        Pay Date
                    </td>
                    <td align="center" style="width: 1%">
                        :</td>
                    <td align="left" colspan="1" style="width: 78%">
                        <asp:Label ID="lblpaydate"  runat="server"> lblpaydate </asp:Label>
                    </td>
                </tr>
                <tr>
                    <td align="left" style="width: 20%">
                        Ref.No.
                    </td>
                    <td align="center" style="width: 1%">
                        :
                    </td>
                    <td align="left" colspan="1" style="width: 78%">
                        <asp:Label ID="lblrefno" runat="server"> lblrefno</asp:Label>
                    </td>
                </tr>
                <tr>
                    <td align="left" style="width: 20%">
                        IP Address
                    </td>
                    <td align="center" style="width: 1%">
                        :
                    </td>
                    <td align="left" colspan="1" style="width: 78%">
                        <asp:Label ID="lblIPaddress" runat="server"> lblIPaddress</asp:Label>
                    </td>
                </tr>
            </table>
        </td>
    </tr>
    <tr><td><br /></td></tr>
</table>
