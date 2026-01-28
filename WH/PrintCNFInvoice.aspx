<%@ Page Language="C#" AutoEventWireup="true" CodeFile="PrintCNFInvoice.aspx.cs"
    Inherits="HO_PrintCNFInvoiceQ" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head id="Head1" runat="server">
    <title>
        <%=ConfigurationManager.AppSettings["titleBar"].ToString() %>
    </title>
    <link href="../css/main.css" rel="stylesheet" type="text/css" />
    <script language="javascript" type="text/javascript">
        // <!CDATA[

        function Button3_onclick() {
            var d = document.getElementById("Button3");
            d.style.display = "none";
            window.print();


        }

        // ]]>
    </script>
     <script language="javascript" type="text/javascript">




         var str = window.opener.document.getElementById("printT").innerHTML;
         document.getElementById("d").innerHTML = str;
         document.getElementById("p").style.display = "none";



         function PriT() {
             document.getElementById("p").style.display = "none";
             window.print();
         }
    </script>
    <style type="text/css">
        .print {
            background-image: url('../Images/print_f2.png');
            cursor: pointer;
            width: 37px;
            height: 37px;
        }

        table tr td {
            line-height: 2;
        }
    </style>
</head>
<body style="color: #000000">
    <form id="form1" runat="server">
        <table cellpadding="0" cellspacing="0" width="100%" style="font-size: 9px; font-family: Verdana;">
            <tbody>
                <tr>
                    <td colspan="3">
                        <table cellpadding="0" cellspacing="0" style="width: 100%; border-bottom: #000000 1px solid">
                            <tr>
                                <td align="left" style="width: 10%;">
                                    <img style="width: 100px; height: 100px" src="../image/logo.png" />
                                </td>
                                <td style="width: 70%; text-align: center" align="left">
                                    <strong><span style="font-size: large">
                                        <asp:Label ID="lbl_Companyname" runat="server" Text=" "></asp:Label></span><span
                                            style="font-size: x-large"><br />
                                        </span><span style="font-size: 12px">
                                            <asp:Label ID="lbl_comAddress" runat="server" Text=" "></asp:Label>.<br />
                                            <asp:Label ID="lbl_comAddress2" runat="server" Text=" "></asp:Label>
                                            <br />
                                            GSTIN-
                                        <asp:Label ID="lbl_tin" runat="server" Text="  "></asp:Label>.
                                        <asp:Label ID="lbl_fax" runat="server" Text=" "></asp:Label>
                                        </span></strong>
                                </td>
                                <td style="text-align: right; width: 20%;"></td>
                            </tr>
                            <tr>
                                <td align="left" style="width: 10%;"></td>
                                <td style="width: 60%; text-align: center" align="left">
                                    <strong><span style="font-size: 7pt">Wholesale Invoice </span></strong>
                                </td>
                                <td style="text-align: right; width: 30%;">
                                    <strong><span style="font-size: 7pt; font-family: Verdana; padding-left:5px;">Invoice Date:
                                    <asp:Label ID="Label13" runat="server"></asp:Label>&nbsp;</span></strong>
                                </td>
                            </tr>
                        </table>
                    </td>
                </tr>
                <tr>
                    <td align="left" style="width: 45%; padding-left: 10px;">
                        <table cellpadding="0" cellspacing="0" width="100%" style="font-size: 9px; font-family: Verdana;">
                            <tr>
                                <td align="left">
                                    <strong>
                                        <asp:Label ID="lblPDPtype" runat="server">Ware House</asp:Label></strong>
                                </td>
                            </tr>
                            <tr>
                                <td align="left">
                                    <asp:Label ID="lblcompany" runat="server">Retails Details</asp:Label>
                                </td>
                            </tr>
                            <tr>
                                <td align="left">

                                    <asp:Label ID="lblPDPName" runat="server">PDP Name</asp:Label>
                                </td>
                            </tr>
                            <tr>
                                <td align="left">
                                    <asp:Label ID="lblPDPAddress1" runat="server">PDP Adress1</asp:Label>
                                </td>
                            </tr>
                            <tr>
                                <td align="left">
                                    <asp:Label ID="lblPDPAddress2" runat="server">PDP Adress2</asp:Label>
                                </td>
                            </tr>
                            <tr>
                                <td align="left">
                                    <asp:Label ID="lblVat" runat="server">Vat#____</asp:Label>
                                    <asp:Label ID="lblCST" runat="server">CST#____</asp:Label>
                                </td>
                            </tr>
                        </table>
                    </td>
                    <td style="width: 10%;"></td>
                    <td align="right" style="width: 45%;">
                        <table width="100%" style="font-size: 9px; font-family: Verdana;">
                            <tr>
                                <td align="right" style="width: 48%;">
                                    <asp:Label ID="lblDistributortype" runat="server">Distributor ID</asp:Label>
                                </td>
                                <td align="center" style="width: 2%;">:
                                </td>
                                <td align="left" style="width: 60%;">
                                    <asp:Label ID="lbldisID" runat="server">Distributor ID</asp:Label>
                                </td>
                            </tr>
                            <tr>
                                <td align="right" style="width: 48%;">Order No.
                                </td>
                                <td align="center" style="width: 2%;">:
                                </td>
                                <td align="left" style="width: 60%;">
                                    <asp:Label ID="lblorderno" runat="server">Order No.</asp:Label>
                                </td>
                            </tr>
                            <tr>
                                <td align="right" style="width: 48%;">Invoice No.
                                </td>
                                <td align="center" style="width: 2%;">:
                                </td>
                                <td align="left" style="width: 60%;">
                                    <asp:Label ID="lblinvoiceno" runat="server">Invoice No.</asp:Label>
                                </td>
                            </tr>
                            <tr>
                                <td align="right" style="width: 48%;">Shipping Method
                                </td>
                                <td align="center" style="width: 2%;">:
                                </td>
                                <td align="left" style="width: 60%;">
                                    <asp:Label ID="lblshippingmethod" runat="server"> By hand</asp:Label>
                                </td>
                            </tr>
                            <tr>
                                <td align="right" style="width: 48%;">Courier Name</td>
                                <td align="center" style="width: 2%;">:</td>
                                <td align="left" style="width: 60%;">
                                    <asp:Label ID="lblcourierName" runat="server"> Courier Name</asp:Label>
                                </td>
                            </tr>
                            <tr>
                                <td align="right" style="width: 48%;">Tracking No.</td>
                                <td align="center" style="width: 2%;">:</td>
                                <td align="left" style="width: 60%;">
                                    <asp:Label ID="lbltrackingNo" runat="server">Tracking No.</asp:Label>
                                </td>
                            </tr>
                        </table>
                    </td>
                </tr>

                <tr>
                    <td align="left" style="width: 45%; padding-left: 10px;">
                        <table cellpadding="0" cellspacing="0" width="100%" style="font-size: 9px; font-family: Verdana;">
                            <tr>
                                <td align="left">
                                    <strong>Bill To:</strong>
                                </td>
                            </tr>
                             <tr>
                                <td align="left">
                                    <asp:Label ID="Label3" runat="server">Disb. Name</asp:Label>
                                </td>
                            </tr>
                            <tr>
                                <td align="left">
                                    <asp:Label ID="lbldistributorname" runat="server">Disb. Name</asp:Label>
                                </td>
                            </tr>
                            <tr>
                                <td align="left">
                                    <asp:Label ID="lbldistad1" runat="server">D. Adress1</asp:Label>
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
                            <tr>
                                <td align="left">
                                    <asp:Label ID="Label2" runat="server">email</asp:Label>
                                </td>
                            </tr>
                        </table>
                    </td>
                    <td style="width: 10%;"></td>
                    <td align="left" style="width: 45%; display:none;">
                        <table width="100%" cellpadding="0" cellspacing="0" style="font-size: 9px; font-family: Verdana;">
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
                    <td colspan="3">
                        <br />
                    </td>
                </tr>
                <tr>
                    <td align="left" colspan="3" style="width: 100%; padding-left:5px; padding-right:5px;">
                        <table cellpadding="0" cellspacing="0" width="100%" style="font-size: 9px;">
                            <tr>
                                <td align="center">
                                    <asp:Repeater ID="GridView1" runat="server" OnItemDataBound="StateGrid_ItemDataBound">
                                        <HeaderTemplate>
                                            <table cellpadding="0" cellspacing="0" style="width: 100%; font-family: Verdana;
                                                font-size: 7pt;">
                                                <tr style=" border-bottom: 1px solid black;
                                                    border-left: 1px solid black; ">
                                                    <td style="width: 5%; border-left: Black 1px solid; border-right: Black 1px solid;
                                                        border-bottom: 1px solid black; border-top: 1px solid black">
                                                      <strong> <span style="color: black; padding-left: 5px;">Sl.No.</span></strong> 
                                                    </td>
                                                    <td style="width: 8%;  border-right: Black 1px solid;
                                                        border-bottom: 1px solid black; border-top: 1px solid black">
                                                        <strong>  <span style="color: black; padding-left: 5px;">SKU No.</span></strong> 
                                                    </td>
                                                    <td style="border-right: Black 1px solid; border-bottom: 1px solid black; border-top: 1px solid black;
                                                        width: 20%;">
                                                        <strong>  <span style="color: black; padding-left: 4px">Product Name</span></strong> 
                                                    </td>
                                                    <td align="center" style="border-right: Black 1px solid; border-bottom: 1px solid black;
                                                        border-top: 1px solid black; width: 5%;">
                                                        <strong>  <span style="color: black; padding-right: 4px">Order Qty.</span></strong> 
                                                    </td>

                                                    <td align="center" style="border-right: Black 1px solid; border-bottom: 1px solid black;
                                                        border-top: 1px solid black; width: 5%;">
                                                         <strong> <span style="color: black; padding-right: 4px">DP</span></strong> 
                                                    </td>
                                                    <td align="center" style="border-right: Black 1px solid; border-bottom: 1px solid black;
                                                        border-top: 1px solid black; width: 5%;">
                                                         <strong> <span style="color: black; padding-right: 4px">Margin</span></strong> 
                                                    </td>
                                                    <td align="center" style="border-right: Black 1px solid; border-bottom: 1px solid black;
                                                        border-top: 1px solid black; width: 5%;">
                                                        <strong>  <span style="color: black; padding-right: 4px">C&F Price</span></strong> 
                                                    </td>
                                                    <td align="center" style="border-right: Black 1px solid; border-bottom: 1px solid black;
                                                        border-top: 1px solid black; width: 5%;">
                                                       <strong>   <span style="color: black; padding-right: 4px">TEWP</span></strong> 
                                                    </td>
                                                    <td align="right" style="border-right: Black 1px solid; border-bottom: 1px solid black;
                                                        border-top: 1px solid black; width: 5%;">
                                                        <strong>  <span style="color: black; padding-right: 4px">Tax %</span></strong> 
                                                    </td>
                                                    <td align="right" style="border-right: Black 1px solid; border-bottom: 1px solid black;
                                                        border-top: 1px solid black; width: 5%;">
                                                       <strong>   <span style="color: black; padding-right: 4px">Tax Amount</span></strong> 
                                                    </td>
                                                    <td align="center" style="width: 100px; border-bottom: 1px solid black; border-top: 1px solid black;
                                                        border-right: 1px solid black; width: 5%;">
                                                      <strong>   <span style="color: black;">Amount&nbsp;</span></strong> 
                                                    </td>
                                                </tr>
                                        </HeaderTemplate>
                                        <ItemTemplate>
                                            <tr style="height: 20px">
                                                <td style="padding-left: 7px; width: 5%; border-left: Black 1px solid; border-right: Black 1px solid;
                                                    border-bottom: Black 1px solid;">
                                                    <%# Container.ItemIndex + 1%>
                                                </td>
                                                <td style="padding-left: 7px; width: 8%; border-right: Black 1px solid;
                                                    border-bottom: Black 1px solid;">
                                                    <%# Eval("pcode")%>
                                                </td>
                                                <td align="left" style="border-right: Black 1px solid; width: 20%; border-bottom: Black 1px solid; padding-left:5px;">
                                                    <%# Eval("pname")%><asp:HiddenField ID="pid" runat="server" Value='<%# Eval("pid")%>' />
                                                </td>
                                                <td align="right" style="width: 5%; border-right: Black 1px solid; padding-right: 5px;
                                                    border-bottom: Black 1px solid;">&nbsp;<asp:Label ID="lblqty" runat="server" Text='<%# Eval("QTY")%>'></asp:Label>
                                                    &nbsp;<asp:Label ID="lblunit" runat="server" Text='<%# Eval("Piece")%>'></asp:Label>
                                                </td>


                                                <td align="right" style="width: 5%; border-right: Black 1px solid; padding-right: 5px;
                                                    border-bottom: Black 1px solid;">&nbsp;<asp:Label ID="lblDP" runat="server" Text='<%# Eval("DP","{0:f}")%>'></asp:Label>
                                                </td>
                                                <td align="right" style="width: 5%; border-right: Black 1px solid; padding-right: 5px;
                                                    border-bottom: Black 1px solid;">&nbsp;<asp:Label ID="lblDmargin" runat="server"
                                                        Text='<%# Eval("Dmargin","{0:f}")%>'></asp:Label>
                                                </td>
                                                <td align="right" style="border-right: Black 1px solid; padding-right: 5px; width: 5%;
                                                    border-bottom: Black 1px solid;">
                                                    <asp:Label ID="lblcnfamount" runat="server" Text='<%# Eval("CNFPRICE", "{0:f}")%>'></asp:Label>
                                                </td>
                                                <td align="right" style="border-right: Black 1px solid; padding-right: 5px; width: 5%;
                                                    border-bottom: Black 1px solid;">
                                                    <asp:Label ID="lblTEWP" runat="server" Text='<%# Eval("TEWP", "{0:f}")%>'></asp:Label>
                                                </td>
                                                <td align="right" style="width: 5%; border-right: Black 1px solid; padding-right: 5px;
                                                    border-bottom: Black 1px solid;">
                                                    <asp:Label ID="lbltaxhead" runat="server" Text='<%# Eval("TaxHead") %>'></asp:Label>&nbsp;<asp:Label
                                                        ID="lbltax" runat="server" Text='<%# Eval("Taxrate","{0:f}") %>'></asp:Label>%
                                                </td>
                                                <td align="right" style="border-right: Black 1px solid; padding-right: 5px; width: 5%;
                                                    border-bottom: Black 1px solid;">
                                                    <asp:Label ID="lbltaxAmount" runat="server" Text='<%# Eval("taxAmount", "{0:f}")%>'></asp:Label>
                                                </td>
                                                <td align="right" style="width: 5%; border-right: Black 1px solid; border-bottom: Black 1px solid;
                                                    padding-right: 5px;">
                                                    <strong>
                                                        <asp:Label ID="lbltotalmrp" runat="server" Visible="false"  Text='<%# Eval("MRPT", "{0:f}")%>'></asp:Label>
                                                        <asp:Label ID="lblsubtotalFp" runat="server" Visible="true" Text='<%# Eval("FPT", "{0:f}")%>'></asp:Label></strong>
                                                </td>
                                            </tr>
                                             <tr id="trcombo" runat="server">
                                            <td colspan="13" style="font-size: 10px;">
                                                <asp:GridView ID="GridView2" AutoGenerateColumns="False" ForeColor="Green" ShowFooter="false"
                                                    ShowHeader="false" runat="server" Width="100%" CssClass="Gridview" OnRowDataBound="GridView2_RowDataBound">
                                                    <Columns>
                                                        <asp:TemplateField HeaderText="Sl. No." HeaderStyle-HorizontalAlign="center">
                                                            <HeaderStyle />
                                                            <ItemStyle HorizontalAlign="left" Width="5%" />
                                                            <ItemTemplate>
                                                                <asp:Label ID="Label1" runat="server" Text="<%# Container.DataItemIndex+1 %>"></asp:Label>.
                                                            </ItemTemplate>
                                                        </asp:TemplateField>
                                                        <asp:TemplateField HeaderText="SKU No." HeaderStyle-HorizontalAlign="Left">
                                                            <ItemStyle HorizontalAlign="Left" Width="8%" />
                                                            <ItemTemplate>
                                                                <asp:Label ID="Gpcode" runat="server" Text='<%# Eval("pCode")%>'></asp:Label>
                                                            </ItemTemplate>
                                                            <ItemStyle />
                                                        </asp:TemplateField>
                                                        <asp:TemplateField HeaderText="Product Name" HeaderStyle-HorizontalAlign="Left">
                                                            <ItemStyle HorizontalAlign="Left" Width="20%" />
                                                            <ItemTemplate>
                                                                <asp:Label ID="lbl1" runat="server" Text='<%# Eval("product")%>'></asp:Label>
                                                            </ItemTemplate>
                                                        </asp:TemplateField>
                                                        <asp:TemplateField HeaderText="Qty." HeaderStyle-HorizontalAlign="Left">
                                                            <ItemStyle HorizontalAlign="Right" Width="5%" />
                                                            <ItemTemplate>
                                                                <asp:Label ID="lblQTY" runat="server" ForeColor="Green" Text='<%# Eval("quantity")%>'></asp:Label>
                                                                <asp:Label ID="qt2" runat="server" ForeColor="Green" Text='<%# Eval("GUnit")%>'></asp:Label>
                                                            </ItemTemplate>
                                                        </asp:TemplateField>
                                                        <%--<asp:TemplateField HeaderText="Unit" HeaderStyle-HorizontalAlign="Left">
                                                            <ItemStyle HorizontalAlign="Right" Width="5%" />
                                                            <ItemTemplate>
                                                                <asp:Label ID="qt22" runat="server" ForeColor="Green" Text='<%# Eval("GUnit")%>'></asp:Label>
                                                            </ItemTemplate>
                                                        </asp:TemplateField>--%>
                                                        <%--<asp:TemplateField HeaderText="MRp" HeaderStyle-HorizontalAlign="Left">
                                                            <ItemStyle HorizontalAlign="right" Width="5%" />
                                                            <ItemTemplate>
                                                                <asp:Label ID="lblMRP" runat="server" Text='<%# Eval("GMRP","{0:f}")%>'></asp:Label>
                                                            </ItemTemplate>
                                                        </asp:TemplateField>--%>
                                                        <asp:TemplateField HeaderText="DP" HeaderStyle-HorizontalAlign="Left">
                                                            <ItemStyle HorizontalAlign="Right" Width="5%" />
                                                            <ItemTemplate>
                                                                <asp:Label ID="lbldp" runat="server" Text='<%# Eval("DP","{0:f}")%>'></asp:Label>
                                                            </ItemTemplate>
                                                        </asp:TemplateField>

                                                        <asp:TemplateField HeaderText="Margin" HeaderStyle-HorizontalAlign="Left">
                                                            <ItemStyle HorizontalAlign="Right" Width="5%" />
                                                            <ItemTemplate>
                                                                <asp:Label ID="lblmargin" runat="server" ForeColor="Green" Text='<%# Eval("CMargin")%>'></asp:Label>
                                                            </ItemTemplate>
                                                        </asp:TemplateField>
                                                        <asp:TemplateField HeaderText="C&F Price" HeaderStyle-HorizontalAlign="Left">
                                                            <ItemStyle HorizontalAlign="Right" Width="5%" />
                                                            <ItemTemplate>
                                                                <asp:Label ID="lblcnfprice" runat="server" ForeColor="Green" Text='<%# Eval("CNFPrice")%>'></asp:Label>
                                                            </ItemTemplate>
                                                        </asp:TemplateField>

                                                        <asp:TemplateField HeaderText="TEWP" HeaderStyle-HorizontalAlign="Left">
                                                            <ItemStyle HorizontalAlign="Right" Width="5%" />
                                                            <ItemTemplate>
                                                                <asp:Label ID="lblFP" runat="server" Text='<%# Eval("TEWP", "{0:f}")%>'></asp:Label>
                                                                
                                                            </ItemTemplate>
                                                        </asp:TemplateField>                                                        
                                                        <asp:TemplateField HeaderText="Tax %" HeaderStyle-HorizontalAlign="Left">
                                                            <ItemStyle HorizontalAlign="Right" Width="5%" />
                                                            <ItemTemplate>
                                                                <asp:Label ID="lbltaxrate" runat="server" Text='<%# Eval("GTAXRATE","{0:f}")%>'></asp:Label>
                                                            </ItemTemplate>
                                                        </asp:TemplateField>
                                                        <asp:TemplateField HeaderText="Tax Amount" HeaderStyle-HorizontalAlign="Left">
                                                            <ItemStyle HorizontalAlign="Right" Width="5%" />
                                                            <ItemTemplate>
                                                                <asp:Label ID="lblTaxAmount" runat="server" Text='<%# Eval("TaxAmount","{0:f}")%>'></asp:Label>
                                                            </ItemTemplate>
                                                        </asp:TemplateField>
                                                        <asp:TemplateField HeaderText="Amount" HeaderStyle-HorizontalAlign="Left">
                                                            <ItemStyle HorizontalAlign="Right" Width="5%" />
                                                            <ItemTemplate>
                                                                <asp:Label ID="lbltotalAmount" runat="server">0.00</asp:Label>
                                                            </ItemTemplate>
                                                        </asp:TemplateField>
                                                    </Columns>
                                                </asp:GridView>
                                            </td>
                                        </tr>
                                        </ItemTemplate>

                                        <FooterTemplate>
                                            <tr align="center" class="datagrid" style="background-color: Silver; font-family: Verdana;
                                                font-size: small; font-weight: normal; display: none;">
                                                <td align="right" style="width: 80px;">&nbsp;<asp:Label ID="footerlbltotalRP" runat="server">footerlbltotalRP</asp:Label>
                                                </td>
                                                <td align="right" style="width: 80px; padding-right: 5px;"></td>
                                            </tr>
                                           
                                            </table>
                                        </FooterTemplate>
                                    </asp:Repeater>
                                </td>
                            </tr>
                        </table>
                    </td>
                </tr>
                <tr>
                    <td colspan="3">
                        <br />
                    </td>
                </tr>
                <tr style=" padding-left:5px; padding-right:5px;">
                    <td align="left" style="width: 45%; ">
                        <table cellpadding="0" cellspacing="0" width="100%" style="border: 1px solid back;
                            font-size: 9px; font-family: Verdana;">
                            <thead style="border: 1px solid back;">
                                <tr>
                                    <td align="center">
                                        <strong>  </strong>
                                    </td>
                                </tr>
                                <tr>
                                    <td align="center" style="padding: 10px 0 10px 0;">
                                        <asp:DataList ID="DataList1" Visible="false" Width="98%" runat="server" BackColor="White" BorderColor="#CCCCCC"
                                            BorderStyle="None" BorderWidth="1px" CellPadding="3" GridLines="Both" OnItemDataBound="DataList1_ItemDataBound">
                                            <HeaderStyle BackColor="#006699" Font-Bold="True" ForeColor="White" />
                                            <HeaderTemplate>
                                                <table width="100%" cellpadding="0" cellspacing="0">
                                                    <tr>
                                                        <td width="40%"></td>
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
                                                            <asp:Label ID="lblnetamt" runat="server" Text='<%# Eval("netamount", "{0:f}")%>'></asp:Label>
                                                        </td>
                                                    </tr>
                                                </table>
                                            </ItemTemplate>
                                            <FooterStyle BackColor="White" ForeColor="#000066" />
                                            <FooterTemplate>
                                                <table width="100%" cellpadding="0" cellspacing="0">
                                                    <tr>
                                                        <td width="40%" align="right">Total
                                                        </td>
                                                        <td width="20%"></td>
                                                        <td width="20%" align="right">
                                                            <asp:Label ID="lbltotaltaxamt1" runat="server" Text="0.00"></asp:Label>
                                                        </td>
                                                        <td width="20%" align="right">
                                                            <asp:Label ID="lblnetamt1" runat="server" Text="0.00"></asp:Label>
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
                    </td>
                    <td align="center" style="width: 10%; font-size: 9px; font-family: Verdana;">
                        <asp:Label ID="lblsubpointcaption" Visible="false" runat="server">Points</asp:Label>
                        <asp:Label ID="lbltotalPoints" runat="server" Visible="false" Style="font-weight: 700">0.000</asp:Label>
                        <asp:HiddenField ID="h1discount" runat="server" />
                        <asp:HiddenField ID="h2totalfoot" runat="server" />
                        <asp:HiddenField ID="h3finaltotal" runat="server" />
                    </td>
                    <td align="left" style="width: 45%;">
                        <table width="100%" style="font-size: 9px; font-family: Verdana;">
                            <tr>
                                <td align="right" style="width: 88%;">Total Tax Excluding Wholesale Price (TEWP) (Rs.)
                                </td>
                                <td align="center" style="width: 2%;">:
                                </td>
                                <td align="right" style="width: 10%; padding-right: 10px;">
                                    <asp:Label ID="lblSubTotal" runat="server" Visible="true" Style="font-weight: 700">SubTotal</asp:Label>
                                </td>
                            </tr>
                            <tr>
                                <td align="right" style="width: 88%;">Tax Amount (Rs.)
                                </td>
                                <td align="center" style="width: 2%;">:
                                </td>
                                <td align="right" style="width: 10%; padding-right: 10px;">
                                    <asp:Label ID="lblTax" runat="server" Style="font-weight: 700">0.00</asp:Label>
                                </td>
                            </tr>
                            <tr>
                                <td align="right" style="width: 88%;">Total Net Amount (Rs.)
                                </td>
                                <td align="center" style="width: 2%;">:
                                </td>
                                <td align="right" style="width: 10%; padding-right: 10px;">
                                    <asp:Label ID="lblnetAmount" runat="server" Style="font-weight: 700">0.00</asp:Label>
                                </td>
                            </tr>
                            <tr>
                                <td align="right" style="width: 88%;">Shipping Charge(Rs.)
                                </td>
                                <td align="center" style="width: 2%;">:
                                </td>
                                <td align="right" style="width: 10%; padding-right: 10px;">
                                    <asp:Label ID="lblShipCharge" runat="server" Style="font-weight: 700">0.00</asp:Label>
                                </td>
                            </tr>
                            <tr>
                                <td align="right" style="width: 88%;">Grand Total (Rs.)
                                </td>
                                <td align="center" style="width: 2%;">:
                                </td>
                                <td align="right" style="width: 10%; padding-right: 10px;">
                                    <asp:Label ID="lblGTotal" runat="server" Style="font-weight: 700">0.00</asp:Label>
                                </td>
                            </tr>


                        </table>
                    </td>
                </tr>
                <tr>
                    <td colspan="3" style="padding-left: 7px; padding-top: 7px; height: 15px; text-align: left"
                        align="left">Amount Chargeable(In Words)<br />
                        <asp:Label ID="lbAmtWords" runat="server" Font-Bold="True" Font-Size="7pt"></asp:Label>
                        .<br />
                    </td>
                </tr>
                <tr >
                    <td colspan="3">
                        <table cellpadding="0" cellspacing="0" width="100%" style="font-size: 9px; font-family: Verdana; padding-left:5px; padding-right:5px;">
                            <thead>
                                <tr>
                                    <td align="center">
                                        <strong>THANK YOU FOR YOUR ORDER. WE APPRECIATE YOUR BUSINESS.</strong>
                                    </td>
                                </tr>
                                <tr>
                                    <td align="left">
                                  
                                            Please verify the stocks immediately upon receipt at the PDP, item shortages and
                                            demaged merchandise MUST BE reported immediately upon receipt.
                                      
                                    </td>
                                </tr>
                                 <tr>
                                    <td align="left">
                                  
                                           
                                       
                                            Returns will not be entertained once the goods have moved out of our premise.
                                        
 
                                           
                                      
                                    </td>
                                </tr>
                                 <tr>
                                    <td align="left">
                                  
                                           
                                            Please contact Customer Service for authorization to return product. Unauthorized
                                            returns are not accepted. Phone:<asp:Label ID="labelfooterPhone" runat="server">________</asp:Label>
                                            Fax:<asp:Label ID="labelfooterFax" runat="server">________</asp:Label>
                                      
                                    </td>
                                </tr>
                                 <tr>
                                    <td align="left">
                                  
                                           
                                    
                                            E. & O. E.
                                      
                                    </td>
                                </tr>
                            </thead>
                        </table>
                    </td>
                </tr>
                <tr>
                    <td colspan="3" align="center">
                         <input id="p" class="button" type="button" value="Print" style="width: 75px" onclick="javascript: return PriT()" />
                    </td>
                </tr>
            </tbody>
        </table>
    </form>
</body>
</html>
