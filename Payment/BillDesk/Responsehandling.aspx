<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Responsehandling.aspx.cs" Inherits="PayU_Responsehandling" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
</head>
<body>
    <form id="form1" runat="server">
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
        
            <table>
                <tr>
                    <td>

                    </td>
                </tr>
            </table>
        
            <p style="text-align:center"><asp:Label ID="Label3" ForeColor="Blue" Font-Size="Medium" runat="server"><a href="../../Index.aspx">Go to Home</a></asp:Label></p>
    </div>
    </form>
</body>
</html>
