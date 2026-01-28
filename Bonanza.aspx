<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Bonanza.aspx.cs" Inherits="Bonanza" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
</head>
<body>
    <form id="form1" runat="server">
    <div style="vertical-align: middle">
        <marquee direction="up" scrollamount="2" onmouseover="this.stop()" onmouseout="this.start()"
            height="170px">
                   
        
        <asp:DataList ID="dlListings" runat="server" RepeatColumns="1" Width="100%" RepeatLayout="Table"
            CellSpacing="15" CellPadding="0" RepeatDirection="Horizontal" HorizontalAlign="Center">
            <HeaderTemplate>
            </HeaderTemplate>
            <ItemTemplate>
                <table width="100%" style="font-family: Calibri;" cellpadding="0" cellspacing="0" >
                    <tr>
                        <td align="center" width="100%">
                            <div >
                                <div>
                                    <div style="background-color: White;" align="center">
                                       
                                         <asp:Label ID="lblprice" runat="server" Text='<%#Eval("news") %>'></asp:Label><br />
                                         
                                       
                                    </p>
                                </div>
                            </div>
                        </td>
                    </tr>
                </table>
            </ItemTemplate>
        </asp:DataList>
        </marquee>
    </div>
    </form>
</body>
</html>
