<%@ Page Language="C#" AutoEventWireup="true" CodeFile="print_PrintProductInvoice.aspx.cs"
    Inherits="BO_print_print_PrintProductInvoice" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head id="Head1" runat="server">
    <title>
        <%=ConfigurationManager.AppSettings["titleBar"].ToString() %>
    </title>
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
    </style>
</head>
<body style="color: #000000">
    <form id="form1" runat="server">
    <table cellpadding="0" cellspacing="0" width="98%" style="font-size: 9pt; font-family: Calibri;">
        <tr>
            <td colspan="3">
                <table cellpadding="0" cellspacing="0" style="width: 100%; border-bottom: #000000 1px solid">
                    <tr>
                        <td align="left" style="width: 10%;">
                            <img style="width: 188px; height: 100px" src="../../image/logo.PNG" />
                        </td>
                        <td style="width: 70%; text-align: center" align="left">
                            <strong><span style="font-size: large">
                                <asp:Label ID="lbl_Companyname" runat="server" Text=" "></asp:Label></span><span style="font-size: x-large"><br />
                                </span><span style="font-size: 11pt">
                                    <asp:Label ID="lbl_comAddress" runat="server" Text=" "></asp:Label>.
                                    <asp:Label ID="lbl_comAddress2" runat="server" Text=" "></asp:Label>
                                    <br />
                                    <asp:Label ID="lbl_tin" runat="server" Text="  "></asp:Label>,
                                    <asp:Label ID="lbl_fax" runat="server" Text=" "></asp:Label>
                                </span></strong>
                        </td>
                        <td style="text-align: right; width: 20%;">
                        </td>
                    </tr>
                    <tr>
                        <td align="left" style="width: 10%;">
                        </td>
                        <td style="width: 70%; text-align: center" align="left">
                            <strong><span style="font-size: 7pt">Invoice &nbsp;Details </span></strong>
                        </td>
                        <td style="text-align: right; width: 20%;">
                            <strong><span style="font-size: 7pt; font-family: Verdana">Invoice Date:
                                <asp:Label ID="Label13" runat="server"></asp:Label>&nbsp;</span></strong>
                        </td>
                    </tr>
                </table>
            </td>
        </tr>
        <tr>
            <td align="left" style="width: 33%; padding-left: 10px;">
                <table cellpadding="0" cellspacing="0" width="100%">
                    <tr>
                        <td align="left">
                            <asp:Label ID="lblPDPtype" runat="server" Font-Bold="true"></asp:Label>
                        </td>
                    </tr>
                    <%-- <tr>
                            <td align="left">
                                <asp:Label ID="lblPDPName" runat="server">PDP Name</asp:Label>
                            </td>
                        </tr>--%>
                    <tr>
                        <td align="left">
                            <asp:Label ID="lblPDPAddress1" runat="server"></asp:Label>
                        </td>
                    </tr>
                    <tr>
                        <td align="left">
                            <asp:Label ID="lblPDPAddress2" runat="server"></asp:Label>
                        </td>
                    </tr>
                    <tr>
                        <td align="left">
                            <asp:Label ID="lblCST" runat="server" Style="font-weight: bold"> </asp:Label>
                        </td>
                    </tr>
                </table>
            </td>
            <td style="width: 39%;">
            </td>
            <td align="right" valign="top" style="width: 28%;">
                <table width="100%" cellpadding="0" cellspacing="0">
                    <tr>
                        <td align="left">
                            <asp:Label ID="lblstockpointname" runat="server" Font-Bold="true"></asp:Label>
                        </td>
                    </tr>
                    <tr>
                        <td align="left">
                            <asp:Label ID="lblcustomerid" runat="server"></asp:Label>
                        </td>
                    </tr>
                    <tr>
                        <td align="left">
                            <asp:Label ID="lblorder_no" runat="server"></asp:Label>
                        </td>
                    </tr>
                    <tr>
                        <td align="left">
                            <asp:Label ID="lblinvoice_no" runat="server"></asp:Label>
                        </td>
                    </tr>
                    <tr>
                        <td align="left">
                            <asp:Label ID="lblshippingmethod" runat="server"></asp:Label>
                        </td>
                    </tr>
                    <tr>
                        <td align="left">
                            <asp:Label ID="lblcourierName" runat="server"></asp:Label>
                        </td>
                    </tr>
                    <tr>
                        <td align="left">
                            <asp:Label ID="lbltrackingNo" runat="server"></asp:Label>
                        </td>
                    </tr>
                </table>
            </td>
        </tr>
        <tr>
            <td>
                &nbsp;
            </td>
            <td>
                &nbsp;
            </td>
            <td>
                &nbsp;
            </td>
        </tr>
        <tr>
            <td align="left" style="padding-left: 10px;">
                <table cellpadding="0" cellspacing="0" width="100%">
                    <tr>
                        <td align="left">
                            <strong>Bill To: <strong>Bill To:</strong>
                        </td>
                    </tr>
                    <tr>
                        <td align="left">
                            <asp:Label ID="lbldistributorname" runat="server"></asp:Label>
                        </td>
                    </tr>
                    <tr>
                        <td align="left">
                            <asp:Label ID="lbldistad1" runat="server"></asp:Label>
                        </td>
                    </tr>
                    <tr>
                        <td align="left">
                            <asp:Label ID="lbldisad2" runat="server" Visible="false">D Adress2</asp:Label>
                        </td>
                    </tr>
                    <tr>
                        <td align="left">
                            <asp:Label ID="lbldisad3" runat="server">D Adress3</asp:Label>
                        </td>
                    </tr>
                    <tr>
                        <td align="left">
                            <asp:Label ID="lblemail" runat="server">email</asp:Label>
                        </td>
                    </tr>
                </table>
            </td>
            <td>
            </td>
            <td align="left">
                <table width="100%" cellpadding="0" cellspacing="0">
                    <tr>
                        <td align="left">
                            <strong>Ship To:</strong>
                        </td>
                    </tr>
                    <tr>
                        <td align="left">
                            <asp:Label ID="lbldistributornameC" runat="server">Disb. Name</asp:Label>
                        </td>
                    </tr>
                    <tr>
                        <td align="left">
                            <asp:Label ID="lbldistad1C" runat="server">D. Adress1</asp:Label>
                        </td>
                    </tr>
                    <tr>
                        <td align="left">
                            <asp:Label ID="lbldisad2C" runat="server" Visible="false">D Adress2</asp:Label>
                        </td>
                    </tr>
                    <tr>
                        <td align="left">
                            <asp:Label ID="lbldisad3C" runat="server">D Adress3</asp:Label>
                        </td>
                    </tr>
                    <tr>
                        <td align="left">
                            <asp:Label ID="lblemailC" runat="server">email</asp:Label>
                        </td>
                    </tr>
                </table>
            </td>
        </tr>
        <tr>
            <td>
            </td>
            <td>
                &nbsp;
            </td>
            <td>
            </td>
        </tr>
        <tr>
            <td align="center" colspan="3">
                <asp:Repeater ID="GridView1" runat="server" OnItemDataBound="StateGrid_ItemDataBound">
                    <HeaderTemplate>
                        <table cellpadding="0" cellspacing="0" style="width: 100%; font-family: Verdana; font-size: 7pt;">
                            <tr style="  height: 25px; border-bottom: 1px solid black; border-left: 1px solid black;">
                                <td style="width: 3%; border-left: Black 1px solid; border-right: Black 1px solid; border-bottom: 1px solid black; border-top: 1px solid black">
                                    <span style="color: black; padding-left: 5px;">Sl. No.</span>
                                </td>
                                <td style="width: 10%; border-right: Black 1px solid; border-bottom: 1px solid black; border-top: 1px solid black;">
                                    <span style="color: black; padding-left: 5px;">SKU No.</span>
                                </td>
                                <td style="border-right: Black 1px solid; border-bottom: 1px solid black; border-top: 1px solid black; width: 30%;">
                                    <span style="color: black; padding-left: 4px">Product Name</span>
                                </td>
                                <td align="center" style="border-right: Black 1px solid; border-bottom: 1px solid black; border-top: 1px solid black; width: 5%;">
                                    <span style="color: black; padding-right: 4px">Order Qty.</span>
                                </td>
                                <td align="center" style="border-right: Black 1px solid; border-bottom: 1px solid black; border-top: 1px solid black; width: 5%;">
                                    <span style="color: black; padding-right: 4px">Ship Qty.</span>
                                </td>
                                <td align="center" style="border-right: Black 1px solid; border-bottom: 1px solid black; border-top: 1px solid black; width: 7%;">
                                    <span style="color: black; padding-right: 4px">Unit</span>
                                </td>
                                <td align="right" style="border-right: Black 1px solid; border-bottom: 1px solid black; border-top: 1px solid black; width: 5%;">
                                    <span style="color: black; padding-right: 4px">R.Points</span>
                                </td>
                                <td align="center" style="border-right: Black 1px solid; border-bottom: 1px solid black; border-top: 1px solid black; width: 5%;">
                                    <span style="color: black; padding-right: 4px">TRP</span>
                                </td>
                                <td align="center" style="border-right: Black 1px solid; border-bottom: 1px solid black; border-top: 1px solid black; width: 5%;">
                                    <span style="color: black; padding-right: 4px">MRP</span>
                                </td>
                                <td align="right" style="border-right: Black 1px solid; border-bottom: 1px solid black; border-top: 1px solid black; width: 5%;">
                                    <span style="color: black; padding-right: 4px">Discount</span>
                                </td>
                                <td align="center" style="border-right: Black 1px solid; border-bottom: 1px solid black; border-top: 1px solid black; width: 5%;">
                                    <span style="color: black; padding-right: 4px">Tax %</span>
                                </td>
                                <td align="center" style="border-right: Black 1px solid; border-bottom: 1px solid black; border-top: 1px solid black; width: 10%;">
                                    <span style="color: black; padding-right: 4px">Tax Incl. OP/SP</span>
                                </td>
                                <td align="center" style="border-bottom: 1px solid black; border-top: 1px solid black; border-right: 1px solid black; width: 10%;">
                                    <span style="color: black;">Amount&nbsp;</span>
                                </td>
                            </tr>
                    </HeaderTemplate>
                    <ItemTemplate>
                        <tr style="height: 20px">
                            <td align="center" style="width: 3%; border-left: Black 1px solid; border-right: Black 1px solid; border-bottom: Black 1px solid;">
                                <%# Container.ItemIndex + 1 %>.
                            </td>
                            <td style="padding-left: 7px; width: 10%; border-right: Black 1px solid; border-bottom: Black 1px solid;">
                                <%# Eval("pcode")%>
                            </td>
                            <td align="left" style="border-right: Black 1px solid; width: 30%; border-bottom: Black 1px solid;">
                                <%# Eval("pname")%><asp:HiddenField ID="pid" runat="server" Value='<%# Eval("ProductID")%>' />
                            </td>
                            <td align="right" style="width: 5%; border-right: Black 1px solid; padding-right: 5px; border-bottom: Black 1px solid;">
                                &nbsp;<asp:Label ID="lblqty" runat="server" Text='<%# Eval("quantity")%>'></asp:Label>
                            </td>
                            <td align="right" style="width: 5%; border-right: Black 1px solid; border-bottom: Black 1px solid;">
                                &nbsp;<asp:Label ID="lblshipqty" runat="server" Text='<%# Eval("shipqty")%>'></asp:Label>
                            </td>
                            <td align="center" style="width: 7%; border-right: Black 1px solid; padding-right: 5px; border-bottom: Black 1px solid;">
                                &nbsp;<asp:Label ID="lblunit" runat="server" Text='<%# Eval("Piece")%>'></asp:Label>
                            </td>
                            <td align="right" style="width: 5%; border-right: Black 1px solid; padding-right: 5px; border-bottom: Black 1px solid;">
                                &nbsp;<asp:Label ID="lblretails" runat="server" Text='<%# Eval("points","{0:f}")%>'></asp:Label>
                            </td>
                            <td align="right" style="width: 5%; border-right: Black 1px solid; padding-right: 5px; border-bottom: Black 1px solid;">
                                &nbsp;<asp:Label ID="lbltotalpoints" runat="server" Text='<%# Eval("totalpoits","{0:f}")%>'></asp:Label>
                            </td>
                            <td align="right" style="width: 5%; border-right: Black 1px solid; padding-right: 5px; border-bottom: Black 1px solid;">
                                &nbsp;<asp:Label ID="lbloffer" runat="server" Text='<%# Eval("offerprice","{0:f}")%>'></asp:Label>
                            </td>
                            <td align="right" style="width: 5%; border-right: Black 1px solid; padding-right: 5px; border-bottom: Black 1px solid;">
                                &nbsp;<asp:Label ID="lbldiscount" runat="server" Text='<%# Eval("TotalDiscount","{0:f}")%>'></asp:Label>
                            </td>
                            <td align="right" style="width: 5%; border-right: Black 1px solid; padding-right: 5px; border-bottom: Black 1px solid;">
                                &nbsp;<asp:Label ID="lbltax" runat="server" Text='<%# Eval("taxrate","{0:f}") %>'></asp:Label>
                            </td>
                            <td align="right" style="border-right: Black 1px solid; padding-right: 5px; width: 10%; border-bottom: Black 1px solid;">
                                <asp:Label ID="lbldp" runat="server" Text='<%# Eval("dp", "{0:f}")%>'></asp:Label>
                            </td>
                            <td align="right" style="width: 10%; border-right: Black 1px solid; border-bottom: Black 1px solid;">
                                <strong>
                                    <asp:Label ID="lblsubtotaldp" runat="server" Text='<%# Eval("totaldp", "{0:f}")%>'></asp:Label></strong>
                            </td>
                        </tr>
                        <tr id="trcombo" runat="server">
                            <td colspan="13" style="font-size: 10px;">
                                <asp:GridView ID="GridView2" AutoGenerateColumns="False" ForeColor="Green" ShowFooter="false" ShowHeader="false" runat="server" Width="100%">
                                    <Columns>
                                        <asp:TemplateField HeaderText="Sl. No." HeaderStyle-HorizontalAlign="Left">
                                            <ItemStyle HorizontalAlign="Center" Width="3%" />
                                            <ItemTemplate>
                                                <asp:Label ID="Label1" runat="server" Text="<%# Container.DataItemIndex+1 %>"></asp:Label>.
                                            </ItemTemplate>
                                        </asp:TemplateField>
                                        <asp:TemplateField HeaderText="SKU No." HeaderStyle-HorizontalAlign="Left">
                                            <ItemStyle HorizontalAlign="Left" Width="10%" />
                                            <ItemTemplate>
                                                <asp:Label ID="Gpcode" runat="server" Text='<%# Eval("pCode")%>'></asp:Label>
                                            </ItemTemplate>
                                            <ItemStyle />
                                        </asp:TemplateField>
                                        <asp:TemplateField HeaderText="Product Name" HeaderStyle-HorizontalAlign="Left">
                                            <ItemStyle HorizontalAlign="Left" Width="30%" />
                                            <ItemTemplate>
                                                <asp:Label ID="lbl1" runat="server" Text='<%# Eval("product", "{0:f}")%>'></asp:Label>
                                            </ItemTemplate>
                                        </asp:TemplateField>
                                        <asp:TemplateField HeaderText="Qty." HeaderStyle-HorizontalAlign="Left">
                                            <ItemStyle HorizontalAlign="Right" Width="5%" />
                                            <ItemTemplate>
                                                <asp:Label ID="lbl2" runat="server" ForeColor="Green" Text='<%# Eval("quantity", "{0:0}")%>'></asp:Label>
                                            </ItemTemplate>
                                        </asp:TemplateField>
                                        <asp:TemplateField HeaderText="Qty." HeaderStyle-HorizontalAlign="Left">
                                            <ItemStyle HorizontalAlign="Right" Width="5%" />
                                            <ItemTemplate>
                                                <asp:Label ID="qt2" runat="server" ForeColor="Green" Text='<%# Eval("quantity", "{0:0}")%>'></asp:Label>
                                            </ItemTemplate>
                                        </asp:TemplateField>
                                        <asp:TemplateField HeaderText="Unit" HeaderStyle-HorizontalAlign="Left">
                                            <ItemStyle HorizontalAlign="Center" Width="7%" />
                                            <ItemTemplate>
                                                <asp:Label ID="GUnit" runat="server" Text='<%# Eval("GUnit")%>'></asp:Label>
                                            </ItemTemplate>
                                        </asp:TemplateField>
                                        <asp:TemplateField HeaderText="R.Points" HeaderStyle-HorizontalAlign="Left">
                                            <ItemStyle HorizontalAlign="Right" Width="5%" />
                                            <ItemTemplate>
                                                <asp:Label ID="GPoints" runat="server" Text='<%# Eval("Gpoints","{0:f}")%>'></asp:Label>
                                            </ItemTemplate>
                                        </asp:TemplateField>
                                        <asp:TemplateField HeaderText="R.Points" HeaderStyle-HorizontalAlign="Left">
                                            <ItemStyle HorizontalAlign="Right" Width="5%" />
                                            <ItemTemplate>
                                                <asp:Label ID="GPoints" runat="server" Text='<%# Eval("Gpoints","{0:f}")%>'></asp:Label>
                                            </ItemTemplate>
                                        </asp:TemplateField>
                                        <asp:TemplateField HeaderText="MRP" HeaderStyle-HorizontalAlign="Left">
                                            <ItemStyle HorizontalAlign="Right" Width="5%" />
                                            <ItemTemplate>
                                                <asp:Label ID="GMRP" runat="server" Text='<%# Eval("GMRP","{0:f}")%>'></asp:Label>
                                            </ItemTemplate>
                                        </asp:TemplateField>
                                        <asp:TemplateField HeaderText="Discount" HeaderStyle-HorizontalAlign="Left">
                                            <ItemStyle HorizontalAlign="Right" Width="5%" />
                                            <ItemTemplate>
                                                <asp:Label ID="Gdiscount" runat="server" Text='<%# Eval("Gdiscount","{0:f}")%>'></asp:Label>
                                            </ItemTemplate>
                                        </asp:TemplateField>
                                        <asp:TemplateField HeaderText="Tax Amount" HeaderStyle-HorizontalAlign="Left">
                                            <ItemStyle HorizontalAlign="Right" Width="5%" />
                                            <ItemTemplate>
                                                <asp:Label ID="GOPSP" runat="server" Text='<%# Eval("GTAXRATE")%>'></asp:Label>
                                            </ItemTemplate>
                                        </asp:TemplateField>
                                        <asp:TemplateField HeaderText="OP/SP" HeaderStyle-HorizontalAlign="Left">
                                            <ItemStyle HorizontalAlign="Right" Width="10%" />
                                            <ItemTemplate>
                                                <asp:Label ID="GOPSP" runat="server" Text='<%# Eval("OPSP","{0:f}")%>'></asp:Label>
                                            </ItemTemplate>
                                        </asp:TemplateField>
                                        <asp:TemplateField HeaderText="Amount" HeaderStyle-HorizontalAlign="Left">
                                            <ItemStyle HorizontalAlign="Right" Width="10%" />
                                            <ItemTemplate>
                                                <asp:Label ID="GTAmount" runat="server" Text='<%# Eval("GTAmount","{0:f}")%>'></asp:Label>
                                            </ItemTemplate>
                                        </asp:TemplateField>
                                    </Columns>
                                </asp:GridView>
                            </td>
                        </tr>
                    </ItemTemplate>
                    <FooterTemplate>
                        <tr align="center" class="datagrid" style="background-color: Silver; font-family: Verdana; font-size: small; font-weight: normal; display: none;">
                            <td align="right" style="width: 80px; padding-right: 5px;">
                                Total :
                            </td>
                            <td align="right" style="width: 100px; padding-right: 5px;">
                                &nbsp;<asp:Label ID="footerlbltotalRP" runat="server">footerlbltotalRP</asp:Label>
                            </td>
                        </tr>
                        </table>
                    </FooterTemplate>
                </asp:Repeater>
            </td>
        </tr>
        <tr>
            <td>
            </td>
            <td>
                &nbsp;
            </td>
            <td>
            </td>
        </tr>
        <tr>
            <td align="center">
                <strong>Tax Receipt Summary </strong>
                <br />
                <asp:DataList ID="DataList1" Width="99%" runat="server" BackColor="White" BorderColor="#CCCCCC" BorderWidth="1px" CellPadding="3" GridLines="Both" OnItemDataBound="DataList1_ItemDataBound">
                    <HeaderStyle BackColor="#006699" Font-Bold="True" ForeColor="White" />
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
                                    <asp:Label ID="lbltotalamt" runat="server" Text=' <%# Eval("netamount", "{0:f}")%>'></asp:Label>
                                </td>
                            </tr>
                        </table>
                    </ItemTemplate>
                    <FooterStyle BackColor="White" ForeColor="#000066" />
                    <FooterTemplate>
                        <table width="100%" cellpadding="0" cellspacing="0">
                            <tr>
                                <td width="40%" align="right">
                                    Total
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
            <td align="center">
                <table width="99%">
                    <tr>
                        <td align="center">
                            Total
                            <asp:Label ID="lblsubpointcaption" runat="server">Points</asp:Label>:
                            <asp:Label ID="lbltotalPoints" runat="server" Style="font-weight: 700">0.000</asp:Label>
                        </td>
                    </tr>
                    <tr>
                        <td align="center">
                            Saved Amount:
                            <asp:Label ID="lblsaveamountCDD" runat="server" Style="font-weight: 700">0.000</asp:Label>
                            <asp:HiddenField ID="h1discount" runat="server" />
                            <asp:HiddenField ID="h2totalfoot" runat="server" />
                            <asp:HiddenField ID="h3finaltotal" runat="server" />
                            <asp:HiddenField ID="hf_sid" runat="server" />
                            <asp:TextBox ID="txtreturncomment" runat="server" Visible="false" TextMode="MultiLine" Width="200px" Height="50px" Font-Size="10px"></asp:TextBox>
                        </td>
                    </tr>
                </table>
            </td>
            <td>
                <table width="100%">
                    <tr>
                        <td align="right" style="width: 88%;">
                            Tax Incl. MRP(Rs.)
                        </td>
                        <td align="center" style="width: 2%;">
                            :
                        </td>
                        <td align="right" style="width: 10%; padding-right: 10px;">
                            <asp:Label ID="lblSubTotal" runat="server" Visible="true" Style="font-weight: 700">SubTotal</asp:Label>
                        </td>
                    </tr>
                    <tr>
                        <td align="right" style="width: 88%;">
                            Discount(Rs.)
                        </td>
                        <td align="center" style="width: 2%;">
                            :
                        </td>
                        <td align="right" style="width: 10%; padding-right: 10px;">
                            <asp:Label ID="lbldiscount" runat="server" Style="font-weight: 700">Discount</asp:Label>
                        </td>
                    </tr>
                    <tr>
                        <td align="right" style="width: 88%;">
                            Tax Incl. Subtotal(Rs.)
                        </td>
                        <td align="center" style="width: 2%;">
                            :
                        </td>
                        <td align="right" style="width: 10%; padding-right: 10px;">
                            <asp:Label ID="lbltaxicludsubtotal" runat="server" Style="font-weight: 700">lbltaxicludsubtotal</asp:Label>
                        </td>
                    </tr>
                    <tr>
                        <td align="right" style="width: 88%;">
                            Delivery(Rs.)
                        </td>
                        <td align="center" style="width: 2%;">
                            :
                        </td>
                        <td align="right" style="width: 10%; padding-right: 10px;">
                            <asp:Label ID="lbldelivery" runat="server" Style="font-weight: 700">0.00</asp:Label>
                        </td>
                    </tr>
                    <tr>
                        <td align="right" style="width: 88%;">
                            Tax Incl. Total(Rs.)
                        </td>
                        <td align="center" style="width: 2%;">
                            :
                        </td>
                        <td align="right" style="width: 10%; padding-right: 10px;">
                            <asp:Label ID="lbltaxincludtotal" runat="server" Style="font-weight: 700">lbltaxincludtotal</asp:Label>
                        </td>
                    </tr>
                    <tr>
                        <td align="right" style="width: 88%;">
                        </td>
                        <td align="center" style="width: 2%;">
                        </td>
                        <td align="left" style="width: 10%;">
                        </td>
                    </tr>
                    <tr>
                        <td align="right" style="width: 88%;">
                        </td>
                        <td align="center" style="width: 2%;">
                        </td>
                        <td align="left" style="width: 10%;">
                        </td>
                    </tr>
                </table>
            </td>
        </tr>
        <tr>
            <td colspan="3" style="padding-left: 7px; padding-top: 7px; height: 15px; text-align: left" align="left">
                Amount Chargeable(In Words)<br />
                <asp:Label ID="lbAmtWords" runat="server" Font-Bold="True"></asp:Label>
                .<br />
            </td>
        </tr>
        <tr>
            <td colspan="3">
                <table cellpadding="0" cellspacing="0" width="100%">
                    <thead>
                        <tr>
                            <td align="center">
                                <strong>THANK YOU FOR YOUR ORDER. WE APPRECIATE YOUR BUSINESS.</strong>
                            </td>
                        </tr>
                        <tr>
                            <td align="left">
                                <p>
                                    Please verify the stocks immediately upon receipt at the PDP, item shortages and demaged merchandise MUST BE reported immediately upon receipt.</p>
                                <p>
                                    Returns will not be entertained once the goods have moved out of our premise.</p>
                                <p>
                                    Please contact Customer Service for authorization to return product. Unauthorized returns are not accepted. Phone:<asp:Label ID="labelfooterPhone" runat="server">________</asp:Label>
                                    Fax:
                                    <asp:Label ID="labelfooterFax" runat="server">________</asp:Label></p>
                                <p>
                                    E. & O. E.</p>
                            </td>
                        </tr>
                    </thead>
                </table>
            </td>
        </tr>
        <tr>
            <td colspan="3" align="center">
                <input id="p" onclick="javascript: Button3_onclick();" class="button" type="button" value="Print" />
            </td>
        </tr>
    </table>
    </form>
</body>
</html>
