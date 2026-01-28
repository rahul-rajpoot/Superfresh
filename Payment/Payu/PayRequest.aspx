<%@ Page Language="C#" AutoEventWireup="true" CodeFile="PayRequest.aspx.cs" Inherits="Payment_Payu_PayRequest" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
</head>
<body>
    <form id="form1" runat="server">
        <div>
            Loading...
            <input type="hidden" runat="server" id="key" name="key" />
            <input type="hidden" runat="server" id="hash" name="hash" />
            <input type="hidden" runat="server" id="txnid" name="txnid" />
            <input type="hidden" runat="server" id="enforce_paymethod" name="enforce_paymethod" />

        </div>
    </form>
</body>
</html>
