<%@ Page Title="" Language="C#" AutoEventWireup="true" CodeFile="Paysuccess.aspx.cs" Inherits="Payment_Depositpay" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
</head>
<body>
    <form id="form1" runat="server">
        <img src="../images/logo.png" style="width:5%" />
        <div id="failed" runat="server" visible="false">
    <br /><br />
    <br /><br />
    <br /><br />
    <br /><br />
    <p style="text-align:center"><asp:Label ID="lblmsg" ForeColor="Red" runat="server">Oops !! Transaction failed Please Try Again</asp:Label></p>
            <p style="text-align:center"><asp:Label ID="Label1" ForeColor="Blue" Font-Size="Medium" runat="server"><a href="../../Index.aspx">Go to Home</a></asp:Label></p>
    </div>

         <div id="successdiv" runat="server" visible="false">
    <br /><br />
    <br /><br />
    <br /><br />
    <br /><br />
        <p style="text-align:center"><asp:Label ID="Label2" ForeColor="Green" runat="server">Success !! Your Transaction Completed Successfully!</asp:Label></p>
            <table style="width:100%">
                <tr>
                    <td style="width:25%"></td>
                    <td style="width:50%">
            <table style="width:100%; border:solid 1px black;">
                <tr><td>Order No</td><td>:</td><td><asp:Label ID="lblOrder" runat="server"></asp:Label></td></tr>
                <tr><td>Paid Amount</td><td>:</td><td><asp:Label ID="lblamount" runat="server"></asp:Label></td></tr>
                <tr><td>Payment Date</td><td>:</td><td><asp:Label ID="lblPayDate" runat="server"></asp:Label></td></tr>
                <tr><td>Transaction ID</td><td>:</td><td><asp:Label ID="lbltrID" runat="server"></asp:Label></td></tr>
                <tr><td>Payment Mode </td><td>:</td><td><asp:Label ID="lblMode" runat="server"></asp:Label></td></tr>
            </table></td>
                    <td style="width:25%"></td>
                </tr>
                </table>
        
            <p style="text-align:center"><asp:Label ID="Label3" ForeColor="Blue" Font-Size="Medium" runat="server"><a href="../../Index.aspx">Go to Home</a></asp:Label></p>
    </div>
    </form>
</body>
</html>
