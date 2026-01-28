<%@ Page Language="C#" AutoEventWireup="true" CodeFile="printPOSprinterBA.aspx.cs"
    Inherits="BO_printPOSprinterBA" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head id="Head1" runat="server">
    <script language="javascript" type="text/javascript">
        // <!CDATA[

        function Button3_onclick() {
            var d = document.getElementById("p");
            d.style.display = "none";
            window.print();


        }

        // ]]>
    </script>
    <style type="text/css">
        .print
        {
            background-image: url('../Images/print_f2.png');
            cursor: pointer;
            width: 37px;
            height: 37px;
        }
        .csstax
        {
            border: Black 0pt solid;
        }
        .style1
        {
            font-weight: bold;
        }
    </style>
</head>
<body style="color: #000000; padding-left: 0px; margin-left: 0px; padding-right: 0px;
    margin-right: 0px;" >
    <form id="form1" runat="server">
    <table width="100%">
        <tr>
            <td align="center">
                <table cellpadding="0" cellspacing="0" width="95%" style="font-size: 8pt; font-family: Verdana;">
                    <tbody>
                        <tr>
                            <td align="center" colspan="3">
                                <table cellpadding="0" cellspacing="0" style="width: 100%;">
                                    <tr>
                                        <td align="left" colspan="3" style="width: 10%;">
                                            <img src="../images/logoBnW.jpg" />
                                        </td>
                                    </tr>
                                    <tr>
                                        <td colspan="3" style="width: 100%;" align="center">
                                            <asp:Label ID="lbl_Companyname" runat="server"></asp:Label>
                                        </td>
                                    </tr>
                                    <tr>
                                        <td colspan="3" style="width: 100%;" align="center">
                                            <table cellpadding="0" cellspacing="0" width="100%">
                                                <tr>
                                                    <td align="center">
                                                        <asp:Label ID="lblPDPtype" runat="server">PDP Type</asp:Label>
                                                    </td>
                                                </tr>
                                                <tr>
                                                    <td align="center">
                                                        <asp:Label ID="lblcompany" runat="server">MFA Details</asp:Label>
                                                    </td>
                                                </tr>
                                                <tr>
                                                    <td align="center">
                                                        C/o:
                                                        <asp:Label ID="lblPDPName" runat="server">PDP Name</asp:Label>
                                                    </td>
                                                </tr>
                                                <tr>
                                                    <td align="center">
                                                        <asp:Label ID="lblPDPAddress1" runat="server">PDP Adress1</asp:Label>
                                                    </td>
                                                </tr>
                                                <tr>
                                                    <td align="center">
                                                        <asp:Label ID="lblPDPAddress2" runat="server">PDP Adress2</asp:Label><asp:Label ID="lblComEmail"
                                                            runat="server"></asp:Label>
                                                    </td>
                                                </tr>
                                                <tr>
                                                    <td align="center">
                                                        <b>Vat#:
                                                        </b>
                                                        <asp:Label ID="lblVat" runat="server" CssClass="style1">Vat#___</asp:Label><b>,
                                                        </b>
                                                        <asp:Label ID="lblCST" runat="server" CssClass="style1">CST#____</asp:Label>
                                                    </td>
                                                </tr>
                                            </table>
                                        </td>
                                    </tr>
                                    <tr>
                                        <td colspan="3">
                                            <table width="100%">
                                                <tr>
                                                    <td align="center" colspan="3" style="width: 100%;">
                                                        RECEIPT
                                                    </td>
                                                </tr>
                                            </table>
                                            <hr />
                                        </td>
                                    </tr>
                                    <tr>
                                        <td colspan="3">
                                            <table width="100%">
                                                <tr>
                                                    <td align="left" style="width: 30%; padding-left: 5px;">
                                                        <asp:Label ID="lblreceivedno" runat="server">Received No.</asp:Label>
                                                    </td>
                                                    <td align="right" style="width: 70%; padding-right: 5px;">
                                                        <asp:Label ID="lbldatetime" runat="server">Datetime</asp:Label>
                                                    </td>
                                                </tr>
                                            </table>
                                            <hr />
                                        </td>
                                    </tr>
                                    <tr>
                                        <td align="left" colspan="3" style="font-size: 8pt;">
                                            Customer Details &nbsp;&nbsp;&nbsp;
                                            <asp:Label ID="lblDistributortype" runat="server">Distributor Type</asp:Label>:
                                            <asp:Label ID="lbldisID" runat="server">Distributor ID</asp:Label>
                                            <hr />
                                        </td>
                                    </tr>
                                    <tr>
                                        <td align="left" colspan="3">
                                            <table width="100%" cellpadding="0" cellspacing="0" style="font-size: 8pt;">
                                                <tr>
                                                    <td align="left">
                                                        Order No.:<asp:Label ID="lblorderno" runat="server">Order No.</asp:Label>&nbsp;&nbsp;
                                                        Inv No.:<asp:Label ID="lblinvoiceno" runat="server">Invoice No.</asp:Label>
                                                    </td>
                                                </tr>
                                                <tr>
                                                    <td align="left">
                                                    </td>
                                                </tr>
                                            </table>
                                        </td>
                                    </tr>
                                </table>
                            </td>
                        </tr>
                        <tr>
                            <td colspan="3">
                                <hr />
                            </td>
                        </tr>
                        <tr style="border-bottom: #000000 1px solid;">
                            <td align="center" colspan="3">
                                <table cellpadding="0" cellspacing="0" style="width: 100%; font-size: 8pt;">
                                    <tr>
                                        <td align="center">
                                            <asp:Repeater ID="GridView1" runat="server" OnItemDataBound="StateGrid_ItemDataBound">
                                                <HeaderTemplate>
                                                    <tr>
                                                        <td align="left" style="width: 60%;">
                                                            <span style="color: Black; padding-left: 0px;">ItemsName</span>
                                                        </td>
                                                        <td align="right" style="width: 15%;">
                                                            <span style="color: Black; padding-right: 4px">MRP</span>
                                                        </td>
                                                        <td align="right" style="width: 10%;">
                                                            <span style="color: Black; padding-right: 4px">Qty.</span>
                                                        </td>
                                                        <td align="right" style="width: 15%;">
                                                            <span style="color: Black; padding-right: 5px;">Amount(Rs.)</span>
                                                        </td>
                                                    </tr>
                                                     <tr>
                                                        <td align="left" style="width: 60%;">
                                                        
                                                        </td>
                                                        <td align="right" style="width: 15%;">
                                                           
                                                        </td>
                                                        <td align="right" style="width: 10%;">
                                                           
                                                        </td>
                                                        <td align="right" style="width: 15%;">
                                                            <span style="color: Black; padding-right: 5px;">SP/DP*Qty.</span>
                                                        </td>
                                                    </tr>
                                                    <tr>
                                                        <td colspan="4">
                                                            <hr />
                                                        </td>
                                                    </tr>
                                                </HeaderTemplate>
                                                <ItemTemplate>
                                                    <tr>
                                                        <td align="left" style="width: 60%;">
                                                            <span style="color: Black;">
                                                                <%# Eval("pname")%></span>
                                                        </td>
                                                        <td align="right" style="width: 10%;">
                                                            <span style="color: Black; padding-right: 4px">
                                                                <asp:Label ID="lblMRP" runat="server" Text='<%# Eval("MRP","{0:f}")%>'></asp:Label></span>
                                                        </td>
                                                        <td align="right" style="width: 10%;">
                                                            <span style="color: Black; padding-right: 4px">
                                                                <asp:Label ID="lblqty" runat="server" Text='<%# Eval("quantity")%>'></asp:Label>
                                                                  <asp:Label ID="lblpid" runat="server" Visible="false" Text='<%# Eval("productID")%>'></asp:Label>
                                                                <asp:Label ID="lblshipqty" runat="server" Visible="false" Text='<%# Eval("shipqty")%>'></asp:Label>
                                                                <asp:Label ID="lbltotalpoints" runat="server" Visible="false" Text='<%# Eval("totalpoits","{0:f}")%>'></asp:Label>
                                                                <asp:Label ID="lbloffer" runat="server" Visible="false" Text='<%# Eval("offerprice","{0:f}")%>'></asp:Label>
                                                                <asp:Label ID="lbldiscount" runat="server" Visible="false" Text='<%# Eval("TotalDiscount","{0:f}")%>'>
                                                                </asp:Label>
                                                                <asp:Label ID="lblretails" runat="server" Visible="false" Text='<%# Eval("points","{0:f}")%>'></asp:Label></span>
                                                        </td>
                                                        <td align="right" style="width: 15%;">
                                                            <span style="color: Black; padding-right: 5px;">
                                                                <asp:Label ID="lblsubtotaldp" runat="server" Text='<%# Eval("totaldp", "{0:f}")%>'></asp:Label></span>
                                                        </td>
                                                    </tr>
                                                       <tr id="trcombo" runat="server">
                                                        <td colspan="4" style="font-size: 10px;">
                                                            <asp:GridView ID="GridView2" AutoGenerateColumns="False" ForeColor="Green" ShowFooter="false"
                                                                ShowHeader="false" runat="server" Width="100%">
                                                                <Columns>
                                                                    <asp:TemplateField HeaderText="Product Name" HeaderStyle-HorizontalAlign="Left">
                                                                        <ItemStyle HorizontalAlign="Left" BorderStyle="None" Width="60%" />
                                                                        <ItemTemplate>
                                                                            <asp:Label ID="lbl1" runat="server" Text='<%# Eval("product", "{0:f}")%>'></asp:Label>
                                                                        </ItemTemplate>
                                                                    </asp:TemplateField>
                                                                    <asp:TemplateField HeaderText="MRP" HeaderStyle-HorizontalAlign="Left">
                                                                        <ItemStyle HorizontalAlign="Right" BorderStyle="None" Width="15%" />
                                                                        <ItemTemplate>
                                                                            <asp:Label ID="GMRP" runat="server" Text='<%# Eval("GMRP","{0:f}")%>'></asp:Label>
                                                                        </ItemTemplate>
                                                                    </asp:TemplateField>
                                                                    <asp:TemplateField HeaderText="Qty." HeaderStyle-HorizontalAlign="Left">
                                                                        <ItemStyle HorizontalAlign="Right" BorderStyle="None" Width="10%" />
                                                                        <ItemTemplate>
                                                                            <asp:Label ID="lbl2" runat="server" ForeColor="Green" Text='<%# Eval("quantity", "{0:0}")%>'></asp:Label>
                                                                        </ItemTemplate>
                                                                    </asp:TemplateField>
                                                                    <asp:TemplateField HeaderText="Amount" HeaderStyle-HorizontalAlign="Left">
                                                                        <ItemStyle HorizontalAlign="Right" BorderStyle="None" Width="15%" />
                                                                        <ItemTemplate>
                                                                            <asp:Label ID="tAmount" runat="server" Text='<%# Eval("GTAmount","{0:f}")%>'></asp:Label>
                                                                        </ItemTemplate>
                                                                    </asp:TemplateField>
                                                                </Columns>
                                                            </asp:GridView>
                                                        </td>
                                                    </tr>
                                                </ItemTemplate>
                                               
                                            </asp:Repeater>
                                        </td>
                                    </tr>
                                </table>
                            </td>
                        </tr>
                        <tr>
                            <td colspan="3" style="width: 100%;">
                                <hr />
                                <br />
                            </td>
                        </tr>
                        <tr>
                            <td colspan="3">
                                <table width="100%">
                                    <tr>
                                        <td align="left" style="width: 80%;">
                                            Tax Incl. MRP(Rs.)
                                        </td>
                                        <td align="center" style="width: 8%;">
                                        </td>
                                        <td align="center" style="width: 2%;">
                                            :
                                        </td>
                                        <td align="right" style="width: 10%; padding-right: 10px;">
                                            <asp:Label ID="lblSubTotal" runat="server">SubTotal</asp:Label>
                                        </td>
                                    </tr>
                                    <tr>
                                        <td align="left" style="width: 80%;">
                                            Discount(Rs.)
                                        </td>
                                        <td align="center" style="width: 8%;">
                                        </td>
                                        <td align="center" style="width: 2%;">
                                            :
                                        </td>
                                        <td align="right" style="width: 10%; padding-right: 10px;">
                                            <asp:Label ID="lbldiscountResult" runat="server">Discount</asp:Label>
                                        </td>
                                    </tr>
                                    <tr style="display:none;">
                                        <td align="left" style="width: 80%;">
                                            M.Discount on product
                                        </td>
                                        <td align="center" style="width: 8%;">
                                        </td>
                                        <td align="center" style="width: 2%;">
                                            :
                                        </td>
                                        <td align="right" style="width: 10%; padding-right: 10px;">
                                            <asp:Label ID="lblmdiscount" runat="server">lblmdiscount</asp:Label>
                                        </td>
                                    </tr>
                                    <tr>
                                        <td align="left" style="width: 80%;">
                                            Tax Incl. Subtotal(Rs.)
                                        </td>
                                        <td align="center" style="width: 8%;">
                                        </td>
                                        <td align="center" style="width: 2%;">
                                            :
                                        </td>
                                        <td align="right" style="width: 10%; padding-right: 10px;">
                                            <asp:Label ID="lbltaxicludsubtotal" runat="server">lbltaxicludsubtotal</asp:Label>
                                        </td>
                                    </tr>
                                    <tr>
                                        <td align="left" style="width: 80%;">
                                            Delivery(Rs.)
                                        </td>
                                        <td align="center" style="width: 8%;">
                                        </td>
                                        <td align="center" style="width: 2%;">
                                            :
                                        </td>
                                        <td align="right" style="width: 10%; padding-right: 10px;">
                                            <asp:Label ID="lbldelivery" runat="server">0.00</asp:Label>
                                        </td>
                                    </tr>
                                    <tr>
                                        <td colspan="4">
                                            <hr />
                                        </td>
                                    </tr>
                                    <tr>
                                        <td align="left" style="width: 80%;">
                                            Net Total(Rs.)
                                        </td>
                                        <td align="center" style="width: 8%;">
                                        </td>
                                        <td align="center" style="width: 2%;">
                                            :
                                        </td>
                                        <td align="right" style="width: 10%; padding-right: 10px;">
                                            <asp:Label ID="lbltaxincludtotal" runat="server">lbltaxincludtotal</asp:Label>
                                        </td>
                                    </tr>
                                    <tr>
                                        <td align="left" style="width: 80;">
                                            <asp:HiddenField ID="h1discount" runat="server" />
                                            <asp:HiddenField ID="h2totalfoot" runat="server" />
                                            <asp:HiddenField ID="h3finaltotal" runat="server" />
                                        </td>
                                        <td align="center" style="width: 8%;">
                                        </td>
                                        <td align="center" style="width: 2%;">
                                        </td>
                                        <td align="left" style="width: 10%;">
                                        </td>
                                    </tr>
                                    <tr>
                                        <td align="right" style="width: 80%;">
                                        </td>
                                        <td align="center" style="width: 8%;">
                                        </td>
                                        <td align="center" style="width: 2%;">
                                        </td>
                                        <td align="left" style="width: 10%;">
                                        </td>
                                    </tr>
                                </table>
                                <table width="100%">
                                    <tr>
                                        <td align="left" style="width: 50%;">
                                            BALANCE DUE(Rs.)
                                        </td>
                                        <td align="right" style="width: 50%; padding-right: 10px;">
                                            <asp:Label ID="lblbalance" runat="server">0.00</asp:Label>
                                        </td>
                                    </tr>
                                    <tr>
                                        <td align="left" style="width: 50%;">
                                            Cash(Rs.)
                                        </td>
                                        <td align="right" style="width: 50%; padding-right: 10px;">
                                            <asp:Label ID="lblcash" runat="server">0.00</asp:Label>
                                        </td>
                                    </tr>
                                    <tr>
                                        <td align="left" style="width: 50%;">
                                            CHANGE DUE(Rs.)
                                        </td>
                                        <td align="right" style="width: 50%; padding-right: 10px;">
                                            <asp:Label ID="lblchangedue" runat="server">0.00</asp:Label>
                                        </td>
                                    </tr>
                                    <tr>
                                        <td align="left" style="width: 50%;">
                                        </td>
                                        <td align="left" style="width: 50%;">
                                        </td>
                                    </tr>
                                </table>
                            </td>
                        </tr>
                        <tr>
                            <td align="left" colspan="3">
                                Items Purchased&nbsp;=&nbsp;<asp:Label ID="lblnoofitems" runat="server">Items</asp:Label>
                            </td>
                        </tr>
                        <tr>
                            <td align="left" colspan="3">
                                Total Points&nbsp;=&nbsp;<asp:Label ID="lbltotalpoints" runat="server">Points</asp:Label>
                            </td>
                        </tr>
                        <tr>
                            <td align="left" colspan="3">
                                Saved Amount(Rs.):&nbsp;
                                <asp:Label ID="lblsavedAmt" runat="server">SavedAmount</asp:Label>
                            </td>
                        </tr>
                        <tr>
                            <td colspan="3">
                                <br />
                            </td>
                        </tr>
                        <tr>
                            <td colspan="3" align="center">
                                <table cellpadding="0" cellspacing="0" style="width: 100%; font-family: Verdana;
                                    font-size: 8pt;">
                                    <table cellpadding="0" cellspacing="0" style="width: 100%; font-family: Verdana;
                                        font-size: 8pt;">
                                        <thead style="border: 1px solid back;">
                                            <tr>
                                                <td align="center">
                                                    <strong>Tax Receipt Summary </strong>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td align="center" style="padding: 10px 0 10px 0;">
                                                    <asp:DataList ID="DataList1" Width="98%" runat="server" BorderColor="#CCCCCC" BorderStyle="None"
                                                        BorderWidth="1px" CellPadding="3" GridLines="Both" OnItemDataBound="DataList1_ItemDataBound">
                                                        <HeaderStyle Font-Bold="True" ForeColor="Black" />
                                                        <HeaderTemplate>
                                                            <table width="100%" cellpadding="0" cellspacing="0">
                                                                <tr>
                                                                    <td width="40%">
                                                                    </td>
                                                                    <td width="20%" align="center">
                                                                        <b>Price</b>
                                                                    </td>
                                                                    <td width="20%" align="center">
                                                                        <b>Tax Amt.</b>
                                                                    </td>
                                                                    <td width="20%" align="center">
                                                                        <b>Net Amt.</b>
                                                                    </td>
                                                                </tr>
                                                            </table>
                                                        </HeaderTemplate>
                                                        <ItemStyle ForeColor="#000066" />
                                                        <ItemTemplate>
                                                            <table width="100%" cellpadding="0" cellspacing="0">
                                                                <tr>
                                                                    <td width="40%" align="left" style="padding-left: 5px;">
                                                                        <%# Eval("taxclass")%>
                                                                    </td>
                                                                    <td width="20%" align="right">
                                                                        <%# Eval("price","{0:f}")%>
                                                                    </td>
                                                                    <td width="20%" align="right">
                                                                        <asp:Label ID="lbltotaltaxamt" runat="server" Text='<%# Eval("vatAmt","{0:f}")%>'></asp:Label>
                                                                    </td>
                                                                    <td width="20%" align="right">
                                                                        <asp:Label ID="lbltotalamt" runat="server" Text='<%# Eval("netamount", "{0:f}")%>'></asp:Label>
                                                                    </td>
                                                                </tr>
                                                            </table>
                                                        </ItemTemplate>
                                                        <FooterStyle BackColor="White" ForeColor="#000066" />
                                                        <FooterTemplate>
                                                            <table width="100%" cellpadding="0" cellspacing="0">
                                                                <tr>
                                                                    <td width="40%" align="right">
                                                                        Total Tax
                                                                    </td>
                                                                    <td width="20%">
                                                                    </td>
                                                                    <td width="20%" align="right">
                                                                        <asp:Label ID="lbltotaltaxamt1" runat="server" Text="0.00"></asp:Label>
                                                                    </td>
                                                                    <td width="20%" align="right">
                                                                        <asp:Label ID="lbltotalamt1" runat="server" Text="0.00"></asp:Label>
                                                                    </td>
                                                                </tr>
                                                            </table>
                                                        </FooterTemplate>
                                                        <SelectedItemStyle BackColor="#669999" Font-Bold="True" ForeColor="White" />
                                                    </asp:DataList>
                                                </td>
                                            </tr>
                                        </thead>
                                    </table>
                                </table>
                            </td>
                        </tr>
                        <tr>
                            <td align="left" colspan="3">
                                UserID:&nbsp;
                                <asp:Label ID="lblSalemanId" runat="server">SalesManID</asp:Label>
                            </td>
                        </tr>
                        <tr>
                            <td colspan="3">
                                <table width="100%">
                                    <tr>
                                        <td align="center" style="width: 50%">
                                            <table width="100%">
                                                <tr>
                                                    <td align="center" style="height: 50px;">
                                                    </td>
                                                </tr>
                                                <tr>
                                                    <td align="left">
                                                        Manager&#39;s/Cashier&#39;s Signature
                                                    </td>
                                                </tr>
                                            </table>
                                        </td>
                                        <td align="center" style="width: 50%">
                                            <table width="100%">
                                                <tr>
                                                    <td align="center" style="height: 50px;">
                                                    </td>
                                                </tr>
                                                <tr>
                                                    <td align="right">
                                                        Customer&#39;s Signature
                                                    </td>
                                                </tr>
                                            </table>
                                        </td>
                                    </tr>
                                </table>
                            </td>
                        </tr>
                        <tr>
                            <td colspan="3" align="center">
                                <input id="p" onclick="javascript: Button3_onclick();" class="button" type="button"
                                    value="Print" />
                            </td>
                        </tr>
                    </tbody>
                </table>
            </td>
        </tr>
    </table>
    </form>
</body>
</html>
