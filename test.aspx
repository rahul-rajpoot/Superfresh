<%@ Page Language="C#" AutoEventWireup="true" CodeFile="test.aspx.cs" Inherits="test" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
</head>
<body>
    <form id="form1" runat="server">
    <div>
        <asp:TextBox ID="txt1" runat="server"></asp:TextBox>
                <br />
                <br />
                <asp:Button ID="bt" runat="server" Text="Check" OnClick="bt_Click" />

            <br />
    <asp:Label ID="lbl1" runat="server" ForeColor="Red"></asp:Label>
    </div>
    </form>
</body>
</html>
