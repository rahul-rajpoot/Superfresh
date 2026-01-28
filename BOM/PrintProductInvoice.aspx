<%@ Page Title="" Language="C#" AutoEventWireup="true" CodeFile="PrintProductInvoice.aspx.cs"
    Inherits="SP_PrintProductInvoice" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
 <html xmlns="http://www.w3.org/1999/xhtml">
 
 <head id="Head1" runat="server">
    <meta charset="utf-8" />
    <title>Invoice</title>
    <meta content="width=device-width, initial-scale=1.0" name="viewport" />
    <meta content="" name="description" />
    <meta content="" name="author" />
    <link href="../assets/bootstrap/css/bootstrap.min.css" rel="stylesheet" />
    <link href="../assets/bootstrap/css/bootstrap-responsive.min.css" rel="stylesheet" />
    <link href="../assets/font-awesome/css/font-awesome.css" rel="stylesheet" />
    <link href="../css/style.css" rel="stylesheet" />
    <link href="../css/style_responsive.css" rel="stylesheet" />
    <link href="../css/style_default.css" rel="stylesheet" id="style_color" />
    <style>
        body {
            color: Black;
        }

        .table th {
            font-weight: normal;
        }

        ul.amounts li {
            border: 0px;
            background-color: White;
        }

        .table-striped tbody > tr:nth-child(odd) > td, .table-striped tbody > tr:nth-child(odd) > th {
            background-color: White;
        }

        .table th, .table td {
            border-top: 1px dotted #ddd;
        }

        .fotterclass {
            padding-right: 10px;
        }
    </style>
    <script>
        function callPrint() {
            w = window.open("MemberPrint.htm", "", "location=0,status=1,scrollbars=1,width=1000,height=650");
            w.moveTo(0, 0);
        }
        function TABLE1_onclick() {

        }

        function p_onclick() {

        }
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
</head>
<body>
    <form id="form1" runat="server">
        <style type="text/css">
            .aline {
                text-align: right;
            }

            .aline2 {
                text-align: right;
                font-weight: bold;
            }

            .aline1 {
                text-align: center;
            }

            .aline11 {
                text-align: center;
            }

            .auto-style1 {
                height: 10px;
            }

            .auto-style2 {
                width: 81%;
            }

            .auto-style3 {
                height: 15px;
            }
        </style>
        <table id="printT" border="0" style="padding-top: 20px;" cellpadding="0" cellspacing="0"
            width="100%">
            <tr>
                <td bgcolor="White" style="padding-right:10px;padding-top:10px;padding-left:10px">

                    <%--retail inovie--%>

                    <table id="challan" runat="server" visible="true" cellpadding="0" cellspacing="0"
                        width="100%" style="font-size: 8pt; font-family: Verdana;">
                        <tbody>
                            <tr>
                                <td colspan="3">
                                    <table cellpadding="0" cellspacing="0" style="width: 100%; border-bottom: #000000 1px solid">
                                        <tr>
                                            <td style="width: 60%; text-align: left;padding-right:144px" colspan="2" align="left">
                                                <span style="font-size: medium">
                                                  <asp:Label ID="lbl_Companyname" runat="server" Text=""></asp:Label></span><span
                                                        style="font-size: x-large"><br />
                                                    </span><span style="font-size: 11px">
                                                  <asp:Label ID="lbl_tin" runat="server" Visible="false" Text=""></asp:Label><br />
                                                        <asp:Label ID="lbl_comAddress"   runat="server" Text="ComAddress:"></asp:Label><br/>
														<asp:Label ID="lbl_mobile" runat="server" Text=""></asp:Label><br />
                                        <asp:Label ID="lblphne" runat="server" Text="PhoneNomber:"></asp:Label>
                                                        <br />
                                                   <asp:Label ID="lblemail" runat="server" Text=""></asp:Label><br />
                                                     <asp:Label ID="lblwebsite" runat="server" Text=""></asp:Label>
                                                    </span>
                                            </td>
                                            
                                             <td colspan="1" style="width: 40%;;margin-right:  12px; " align="right">

                                               <img src="../images/logo.png" style="width:100px;" alt="image"   />
                                            </td>

                                        </tr>
                                        <tr>
                                             
                                            <td style="width: 100%; text-align: center" colspan="3" align="left">
                                                <strong><span style="font-size: 7pt"> INVOICE &nbsp;</span></strong>
                                            </td>
                                            
                                        </tr>
                                    </table>
                                </td>
                            </tr>
                            <tr  >
                                <td align="left" style="width: 45%; padding-left: 10px; line-height: 15px; padding-top: 5px;">
                                    <table cellpadding="0" cellspacing="0" width="100%" style="font-size: 8pt; font-family: Verdana;
                                        padding: 0px 0px 0px 0px;display:none">
                                        <tr>
                                            <td align="left">
                                                <strong>
                                                    <asp:Label ID="lblPDPtype" runat="server">PDP Type</asp:Label></strong>
                                            </td>
                                        </tr>
                                        <tr>
                                            <td align="left">
                                                <asp:Label ID="lblPDPName" runat="server">PDP Name</asp:Label>
                                            </td>
                                        </tr>
                                        <tr>
                                            <td align="left" class="auto-style3">
                                                <asp:Label ID="lblPDPAddress1" runat="server">PDP Adress</asp:Label>
                                            </td>
                                        </tr>
                                        <tr>
                                            <td align="left">
                                                <asp:Label ID="lblPDPAddress2" runat="server">PDP Adress2</asp:Label>
                                            </td>
                                        </tr>
                                        <tr>
                                            <td align="left">

                                                <asp:Label ID="lblCST" runat="server" Style="font-weight: 700">TIN/CST#:</asp:Label>
                                                <asp:Label ID="lblVat" runat="server" Style="font-weight: 700">TIN/GRN</asp:Label>
                                            </td>
                                        </tr>
                                        <tr>
                                            <td align="left">&nbsp;
                                            </td>
                                        </tr>
                                        <tr>
                                            <td align="left">&nbsp;
                                            </td>
                                        </tr>
                                    </table>
                                </td>
                                <td style="width: 5%;"></td>
                                <td align="right" style="width: 45%; line-height: 15px; padding-top: 5px;">
                                   <table width="100%" cellpadding="0" cellspacing="0" style="font-size: 8pt; font-family: Verdana;
                                        display: none">
                                        <tr>
                                            <td align="left">
                                                <strong>Ship To:</strong>
                                            </td>
                                        </tr>
                                        <tr>
                                            <td align="left">
                                                <span style="font-size: 14px;">
                                                    <asp:Label ID="Label1" runat="server"></asp:Label>,&nbsp; </span>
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
                                <td align="left" style="width: 40%; padding-left: 10px; line-height: 16px; padding-top: 0px;">
                                    <table cellpadding="0" cellspacing="0" width="100%" style="font-size: 8pt; font-family: Verdana;
                                        padding: 0px 0px 0px 0px; vertical-align:top">
                                        <tr>
                                            <td align="left">
                                                <strong>Bill To:</strong>
                                            </td>
                                        </tr>
                                        <tr>
                                            <td align="left">
                                                <span style="font-size: 12px;">
                                                    <asp:Label ID="lblcustomername1" runat="server"></asp:Label>,&nbsp; </span>
                                            </td>
                                        </tr>
                                        <tr>
                                            <td align="left">
                                                <asp:Label ID="lbladdress1" runat="server"></asp:Label>
                                            </td>
                                        </tr>
                                        <tr>
                                            <td align="left">
                                                <asp:Label ID="lbldist" runat="server" Text=""></asp:Label>
                                            </td>
                                        </tr>
                                        <tr>
                                            <td align="left">
                                                <asp:Label ID="lblsate" runat="server" Text=""></asp:Label>
                                            </td>
                                        </tr>
                                        <tr>
                                            <td align="left">Mobile -
                                                <asp:Label ID="lblmobile" runat="server" Text=""></asp:Label>

                                            </td>
                                        </tr>
                                         <tr>
                                            <td align="left"> 
                                                <asp:Label ID="Label4" runat="server" Text=""></asp:Label>

                                            </td>
                                        </tr>
                                         <tr>
                                            <td align="left"> 
                                                <asp:Label ID="Label5" runat="server" Text=""></asp:Label>

                                            </td>
                                        </tr>
                                        <tr>
                                            <td align="left"> 
                                                <asp:Label ID="Label6" runat="server" Text=""></asp:Label>

                                            </td>
                                        </tr>
                                         <tr>
                                            <td align="left"> 
                                                <asp:Label ID="Label7" runat="server" Text=""></asp:Label>

                                            </td>
                                        </tr>
                                    </table>
                                </td>
                                <td style="width: 5%;"></td>
                                <td align="left" style="width: 45%;">
                                   <table width="100%" style="font-size: 8pt; font-family: Verdana; padding: 0px 0px 0px 0px; line-height: 15px;"
                                        cellpadding="0"
                                        cellspacing="0">
                                        <tr>
                                            <td align="right">
                                                <asp:Label ID="lblDistributortype" runat="server">Distributor ID</asp:Label>
                                            </td>
                                            <td align="center">:
                                            </td>
                                            <td align="left">&nbsp;&nbsp;<asp:Label ID="lbldisID" runat="server">Distributor ID</asp:Label>
                                            </td>
                                        </tr>
                                        <tr>
                                            <td align="right">Order No.
                                            </td>
                                            <td align="center">:
                                            </td>
                                            <td align="left">&nbsp;&nbsp;<asp:Label ID="lblorderno1" runat="server"></asp:Label>
                                            </td>
                                        </tr>
                                        <tr>
                                            <td align="right">Invoice No.
                                            </td>
                                            <td align="center">:
                                            </td>
                                            <td align="left">&nbsp;&nbsp;<asp:Label ID="lblinvoiceno1" runat="server"></asp:Label>
                                            </td>
                                        </tr>
                                        <tr>
                                            <td align="right">Invoice Date</td>
                                            <td align="center">:
                                            </td>
                                            <td align="left">&nbsp;&nbsp;<asp:Label ID="lblinvoicedate1" runat="server"></asp:Label>
                                            </td>
                                        </tr>
                                        <tr>
                                            <td align="right">Payment Mode</td>
                                            <td align="center">:
                                            </td>
                                            <td align="left">&nbsp;&nbsp;<asp:Label ID="lblpaymentmodeI" runat="server"></asp:Label>
                                            </td>
                                        </tr>
                                        <tr>
                                            <td align="right">Shipping Method
                                            </td>
                                            <td align="center">:
                                            </td>
                                            <td align="left">&nbsp;&nbsp;<asp:Label ID="lblmod1" runat="server"></asp:Label>
                                            </td>
                                        </tr>
                                        <tr style="display:none">
                                            <td align="right">Delivery Mode
                                            </td>
                                            <td align="center">:
                                            </td>
                                            <td align="left">&nbsp;&nbsp;<asp:Label ID="lbldeliverymodeI" runat="server"></asp:Label>
                                            </td>
                                        </tr>


                                        <tr>
                                            <td align="right">Dispatch Date
                                            </td>
                                            <td align="center">:
                                            </td>
                                            <td align="left">&nbsp;&nbsp;<asp:Label ID="lbldispatchdate1" runat="server"></asp:Label>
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
                                <td align="left" colspan="3" style="width: 40%; padding-left: 7px; padding-right: 7px;
                                    line-height: 15px; padding-top: 5px;">
                                    <table cellpadding="0" cellspacing="0" width="100%" style="font-size: 7pt;">
                                        <tr>
                                            <td align="center">

                                            <asp:Repeater ID="GridView2" runat="server" OnItemDataBound="StateGrid_ItemDataBound">
                    <HeaderTemplate>
                        <table cellpadding="0" cellspacing="0" style="width: 100%; font-family: Verdana;
                            font-size: 10px;">
                            <tr style="border-bottom: 1px solid black; border-left: 1px solid black;">
                                <td style="width: 5%; border-left: Black 1px solid; border-right: Black 1px solid;
                                    border-bottom: 1px solid black; border-top: 1px solid black">
                                    <span style="color: black; padding-left: 5px;">#</span>
                                </td>
                                <td style="width: 10%; border-right: Black 1px solid; border-bottom: 1px solid black;
                                    border-top: 1px solid black;">
                                    <span style="color: black; padding-left: 5px;">SKU No.</span>
                                </td>
                                <td style="border-right: Black 1px solid; border-bottom: 1px solid black; border-top: 1px solid black;
                                    width: 30%;">
                                    <span style="color: black; padding-left: 4px">Product Name</span>
                                </td>
                                <td align="center" style="border-right: Black 1px solid; border-bottom: 1px solid black;
                                    border-top: 1px solid black; width: 7%;">
                                    <span style="color: black; padding-right: 4px">Unit Price</span>
                                </td>
                                <td align="center" style="border-right: Black 1px solid; border-bottom: 1px solid black;
                                    border-top: 1px solid black; width: 7%;">
                                    <span style="color: black; padding-right: 4px">DP</span>
                                </td>
                                <td align="center" style="border-right: Black 1px solid; border-bottom: 1px solid black;
                                    border-top: 1px solid black; width: 7%; display:none">
                                    <span style="color: black; padding-right: 4px">PV</span>
                                </td>
                                <td align="right" style="border-right: Black 1px solid; border-bottom: 1px solid black;
                                    border-top: 1px solid black; width: 5%;">
                                    <span style="color: black; padding-right: 4px">QTY</span>
                                </td>
                                <td align="center" style="border-right: Black 1px solid; border-bottom: 1px solid black;
                                    border-top: 1px solid black; width: 5%;">
                                    <span style="color: black; padding-right: 4px">Tax</span>
                                </td>
                                <td align="center" style="border-right: Black 1px solid; border-bottom: 1px solid black;
                                    border-top: 1px solid black; width: 5%; display:none">
                                    <span style="color: black; padding-right: 4px">QTY X BV</span>
                                </td>
                                <td align="right" style="border-right: Black 1px solid; border-bottom: 1px solid black;
                                    border-top: 1px solid black; width: 5%;">
                                    <span style="color: black; padding-right: 4px">Amount</span>
                                </td>
                                 
                            </tr>
                    </HeaderTemplate>
                    <ItemTemplate>
                        <tr>
                            <td align="center" style="width: 3%; border-left: Black 1px solid; border-right: Black 1px solid;
                                border-bottom: Black 1px solid;">
                                <%# Container.ItemIndex + 1 %>.
                            </td>
                            <td style="padding-left: 7px; width: 10%; border-right: Black 1px solid; border-bottom: Black 1px solid;">
                                <%# Eval("pcode")%>
                            </td>
                            <td align="left" style="border-right: Black 1px solid; width: 30%; border-bottom: Black 1px solid;">
                                <%# Eval("pname")%><asp:HiddenField ID="pid" runat="server" Value='<%# Eval("pid")%>' />
                            </td>
                            
                             
                            <td align="center" style="width: 7%; border-right: Black 1px solid; padding-right: 5px;
                                border-bottom: Black 1px solid;">
                                &nbsp;<asp:Label ID="lblunit" runat="server" Text='<%# Eval("MRP")%>'></asp:Label>
                            </td>
                            
                             <td align="right" style="width: 5%; border-right: Black 1px solid; padding-right: 5px;
                                border-bottom: Black 1px solid;">
                                &nbsp;<asp:Label ID="lbldiscount" runat="server" Text='<%# Eval("DP","{0:f}")%>'></asp:Label>
                            </td>
                             <td align="right" style="width: 10%; border-right: Black 1px solid; border-bottom: Black 1px solid;display:none">
                                <strong>
                                    <asp:Label ID="Label2" runat="server" Text='<%# Eval("bv", "{0:f}")%>'></asp:Label></strong>
                            </td>
                            <td align="right" style="width: 5%; border-right: Black 1px solid; padding-right: 5px;
                                border-bottom: Black 1px solid;">
                                &nbsp;<asp:Label ID="lblqty" runat="server" Text='<%# Eval("quantity")%>'></asp:Label>
                            </td>
                            <td align="right" style="width: 5%; border-right: Black 1px solid; padding-right: 5px;
                                border-bottom: Black 1px solid;">
                                &nbsp;<asp:Label ID="lbltax" runat="server" Text='<%# Eval("taxrate","{0:f}") %>'></asp:Label>
                            </td>
                             <td align="right" style="width: 10%; border-right: Black 1px solid; border-bottom: Black 1px solid; display:none">
                                <strong>
                                    <asp:Label ID="Label3" runat="server" Text='<%# Eval("totalbv", "{0:f}")%>'></asp:Label></strong>
                            </td>
                            <td align="right" style="width: 10%; border-right: Black 1px solid; border-bottom: Black 1px solid;">
                                <strong>
                                    <asp:Label ID="lblsubtotaldp" runat="server" Text='<%# Eval("TA", "{0:f}")%>'></asp:Label></strong>
                            </td>
                        </tr>
                        <tr id="trcombo" runat="server">
                            <td colspan="13" style="font-size: 9px;">
                                <asp:GridView ID="GridView0" AutoGenerateColumns="False" ForeColor="Green" ShowFooter="false"
                                    ShowHeader="false" runat="server" Width="100%">
                                    <Columns>
                                        <asp:TemplateField HeaderText="Sl. No." HeaderStyle-HorizontalAlign="Left">
                                            <ItemStyle HorizontalAlign="Center" Width="3%" />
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
                                                <asp:Label ID="lbl1" runat="server" Text='<%# Eval("product", "{0:f}")%>'></asp:Label>
                                            </ItemTemplate>
                                        </asp:TemplateField>
                                         
                                        
                                       
                                        <asp:TemplateField HeaderText="MRP" HeaderStyle-HorizontalAlign="Left">
                                            <ItemStyle HorizontalAlign="Right" Width="5%" />
                                            <ItemTemplate>
                                                <asp:Label ID="GMRP" runat="server" Text='<%# Eval("GMRP","{0:f}")%>'></asp:Label>
                                            </ItemTemplate>
                                        </asp:TemplateField>
                                        <asp:TemplateField HeaderText="DP" HeaderStyle-HorizontalAlign="Left">
                                            <ItemStyle HorizontalAlign="Right" Width="5%" />
                                            <ItemTemplate>
                                                 <asp:Label ID="GOPSP" runat="server" Text='<%# Eval("OPSP","{0:f}")%>'></asp:Label>
                                            </ItemTemplate>
                                        </asp:TemplateField>
                                         <asp:TemplateField HeaderText="BV" Visible="false" HeaderStyle-HorizontalAlign="Left">
                                            <ItemStyle HorizontalAlign="Right" Width="6%" />
                                            <ItemTemplate>
                                                <asp:Label ID="GOPSPs" runat="server" Text='<%# Eval("me","{0:f}")%>'></asp:Label>
                                            </ItemTemplate>
                                        </asp:TemplateField>
                                        <asp:TemplateField HeaderText="Qty." HeaderStyle-HorizontalAlign="Left">
                                            <ItemStyle HorizontalAlign="Right" Width="5%" />
                                            <ItemTemplate>
                                                <asp:Label ID="qt2" runat="server" ForeColor="Green" Text='<%# Eval("quantity", "{0:0}")%>'></asp:Label>
                                            </ItemTemplate>
                                        </asp:TemplateField>
                                        <asp:TemplateField HeaderText="Tax Amount" HeaderStyle-HorizontalAlign="Left">
                                            <ItemStyle HorizontalAlign="Right" Width="5%" />
                                            <ItemTemplate>
                                                <asp:Label ID="GOPSP" runat="server" Text='<%# Eval("GtaxAmount")%>'></asp:Label>
                                            </ItemTemplate>
                                        </asp:TemplateField>
                                         
                                        <asp:TemplateField HeaderText="Amount" HeaderStyle-HorizontalAlign="Left">
                                            <ItemStyle HorizontalAlign="Right" Width="13%" />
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
                        <tr align="center" class="datagrid" style="background-color: Silver; font-family: Verdana;
                            font-size: small; font-weight: normal; display: none;">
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
                                    </table>
                                </td>
                            </tr>
                            <tr>
                                <td colspan="3" class="auto-style1"></td>
                            </tr>
                            <tr>
                                <td colspan="3">
                                    <br />
                                    <table width="100%">
                                        <tr>
                                            <td align="left" style="width: 45%; line-height: 15px; padding-top: 5px;">
                                                <table cellpadding="0" cellspacing="0" width="100%" style="border: 1px solid Back;
                                                    font-size: 7pt; font-family: Verdana;">
                                                    <thead style="border: 1px solid back;">
                                                        <tr>
                                                            <td align="center">
                                                                <strong>Tax Receipt Summary </strong>
                                                            </td>
                                                        </tr>
                                                        <tr>
                                                            <td align="center" style="padding: 0px 0 0px  0;">
                                                                <asp:DataList ID="DataList1" Width="98%" runat="server" BorderWidth="1px" CellPadding="1"
                                                                    GridLines="Both" OnItemDataBound="DataList1_ItemDataBound">
                                                                    <HeaderStyle />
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
                                                                                    <b>Taxable Amt.</b>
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
                                                                                <td width="20%" align="center">
                                                                                    <%# Eval("price","{0:f}")%>
                                                                                </td>
                                                                                <td width="20%" align="center">
                                                                                    <asp:Label ID="lbltotaltaxamt" runat="server" Text='<%# Eval("vatAmt","{0:f}")%>'></asp:Label>
                                                                                </td>
                                                                                <td width="20%" align="center">
                                                                                    <asp:Label ID="lbltotalamt" runat="server" Text=' <%# Eval("netamount", "{0:f}")%>'></asp:Label>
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
                                                                                <td width="20%" align="center">
                                                                                    <asp:Label ID="lbltotaltaxamt1" runat="server" Text="0.00"></asp:Label>
                                                                                </td>
                                                                                <td width="20%" align="center">
                                                                                    <asp:Label ID="lbltotalamt1" runat="server" Text="0.00"></asp:Label>
                                                                                </td>
                                                                            </tr>
                                                                        </table>
                                                                    </FooterTemplate>
                                                                    <SelectedItemStyle BackColor="#669999" Font-Bold="True" ForeColor="White" />
                                                                </asp:DataList>
                                                                <asp:DataList ID="DataList3" Width="98%" runat="server" BorderWidth="1px" CellPadding="3"
                                                                    GridLines="Both" OnItemDataBound="DataList3_ItemDataBound" Visible="false">
                                                                    <HeaderStyle />
                                                                    <HeaderTemplate>
                                                                        <table width="100%" cellpadding="0" cellspacing="0">
                                                                            <tr>
                                                                                <td width="25%" align="center">GST</td>
                                                                                <td width="15%" align="center">
                                                                                    <b>Taxable Amnt</b>
                                                                                </td>
                                                                                <td width="15%" align="center">
                                                                                    <b>SGST</b>
                                                                                </td>
                                                                                <td width="15%" align="center">
                                                                                    <b>CGST</b>
                                                                                </td>
                                                                                <td width="15%" align="center">
                                                                                    <b>IGST</b>
                                                                                </td>
                                                                                <td width="15%" align="center">
                                                                                    <b>Net Amt.</b>
                                                                                </td>
                                                                            </tr>
                                                                        </table>
                                                                    </HeaderTemplate>
                                                                    <ItemStyle ForeColor="#000066" />
                                                                    <ItemTemplate>
                                                                        <table width="100%" cellpadding="0" cellspacing="0">
                                                                            <tr>
                                                                                <td width="25%" align="center" style="padding-left: 5px;">
                                                                                    <%# Eval("taxclass")%>
                                                                                </td>
                                                                                <td width="15%" align="center">
                                                                                    <%# Eval("price","{0:f}")%>
                                                                                </td>
                                                                                <td width="15%" align="center">
                                                                                    <asp:Label ID="lblsgst" runat="server" Text='<%# Eval("SGST","{0:f}")%>'></asp:Label>
                                                                                </td>
                                                                                <td width="15%" align="center">
                                                                                    <asp:Label ID="lblcgst" runat="server" Text='<%# Eval("CGST","{0:f}")%>'></asp:Label>
                                                                                </td>
                                                                                <td width="15%" align="center">
                                                                                    <asp:Label ID="lbltotaltaxamt12" runat="server" Text='<%# Eval("IGST","{0:f}")%>'></asp:Label>
                                                                                </td>
                                                                                <td width="15%" align="center">
                                                                                    <asp:Label ID="lbltotalamt12" runat="server" Text=' <%# Eval("netamount", "{0:f}")%>'></asp:Label>
                                                                                </td>
                                                                            </tr>
                                                                        </table>
                                                                    </ItemTemplate>
                                                                    <FooterStyle BackColor="White" ForeColor="#000066" />
                                                                    <FooterTemplate>
                                                                        <table width="100%" cellpadding="0" cellspacing="0">
                                                                            <tr>
                                                                                <td width="40%" align="center">Total
                                                                                </td>
                                                                                 <td width="15%" align="center">
                                                                                    <asp:Label ID="lblsgsttotal" runat="server" Text="0.00"></asp:Label>
                                                                                </td>
                                                                                 <td width="15%" align="center">
                                                                                    <asp:Label ID="lblcgsttotal" runat="server" Text="0.00"></asp:Label>
                                                                                </td>
                                                                                <td width="15%" align="center">
                                                                                    <asp:Label ID="lbltotaltaxamt11" runat="server" Text="0.00"></asp:Label>
                                                                                </td>
                                                                                <td width="15%" align="center">
                                                                                    <asp:Label ID="lbltotalamt11" runat="server" Text="0.00"></asp:Label>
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
                                            <td align="center" style="width: 20%; font-size: 8pt; font-family: Verdana;">
                                                <table width="100%">

                                                    <tr style="display:none">
                                                        <td align="center">Total
                                <asp:Label ID="lblsubpointcaption" runat="server">Points</asp:Label>:
                                <asp:Label ID="lbltotalPoints" runat="server" Style="font-weight: 700">0.000</asp:Label>
                                                        </td>
                                                    </tr>

                                                </table>
                                            </td>
                                            <td align="left" style="width: 35%; line-height: 15px; padding-top: 5px;">
                                                <table width="100%" style="font-size: 8pt; font-family: Verdana; height: 15px;">
                                                    <tr style="display:none;">
                                                        <td align="right" style="width: 85%;">Tax Incl. Amount(Rs.)
                                                        </td>
                                                        <td align="center" style="width: 2%;">:
                                                        </td>
                                                        <td align="right" style="width: 13%; padding-right: 10px;">
                                                            <asp:Label ID="lblSubTotal" runat="server" Visible="true" Style="font-weight: 700">SubTotal</asp:Label>
                                                        </td>
                                                    </tr>
                                                    <tr style="display:none;">
                                                        <td align="right" style="width: 85%;">Discount(Rs.)
                                                        </td>
                                                        <td align="center" style="width: 2%;">:
                                                        </td>
                                                        <td align="right" style="width: 13%; padding-right: 10px;">
                                                            <asp:Label ID="lbldiscount" runat="server" Style="font-weight: 700">Discount</asp:Label>
                                                        </td>
                                                    </tr>
                                                    <tr  style="display:none">
                                                        <td align="right" style="width: 85%;">Tax Incl. Subtotal(Rs.)
                                                        </td>
                                                        <td align="center" style="width: 2%;">:
                                                        </td>
                                                        <td align="right" style="width: 13%; padding-right: 10px;">
                                                            <asp:Label ID="lbltaxicludsubtotal" runat="server" Style="font-weight: 700">lbltaxicludsubtotal</asp:Label>
                                                        </td>
                                                    </tr>
                                                    <tr style="display:none">
                                                        <td align="right" style="width: 85%;">Delivery Charge(Rs.)
                                                        </td>
                                                        <td align="center" style="width: 2%;">:
                                                        </td>
                                                        <td align="right" style="width: 13%; padding-right: 10px;">
                                                            <asp:Label ID="lbldelivery" runat="server" Style="font-weight: 700">0.00</asp:Label>
                                                        </td>
                                                    </tr>
                                                    <tr>
                                                        <td align="right" style="width: 85%;">Tax Incl. Total(Rs.)
                                                        </td>
                                                        <td align="center" style="width: 2%;">:
                                                        </td>
                                                        <td align="right" style="width: 13%; padding-right: 10px;">
                                                            <asp:Label ID="lbltaxincludtotal" runat="server" Style="font-weight: 700">lbltaxincludtotal</asp:Label>
                                                        </td>
                                                    </tr>
                                                    <tr>
                                                        <td align="right" style="width: 85%;"></td>
                                                        <td align="center" style="width: 2%;"></td>
                                                        <td align="left" style="width: 13%;"></td>
                                                    </tr>
                                                    <tr>
                                                        <td align="right" style="width: 85%;"></td>
                                                        <td align="center" style="width: 2%;"></td>
                                                        <td align="left" style="width: 13%;"></td>
                                                    </tr>
                                                </table>
                                            </td>
                                        </tr>
                                    </table>
                                </td>
                            </tr>

                            <tr>
                                <td colspan="3" style="padding-left: 7px; padding-top: 7px; height: 15px; text-align: left"
                                    align="left">Amount In Words:
                                    <asp:Label ID="lbAmtWords1" runat="server" Font-Size="11px"></asp:Label>. 
                   
                    <br />
                                </td>
                            </tr>
                            <tr>
                                <td colspan="3" style="padding-left: 7px;">
                                    <table cellpadding="0" cellspacing="0" width="100%" style="font-size: 10px; font-family: Verdana;">
                                        <thead>
                                            <tr>
                                                <td align="left" style="font-size: 11px;">
                                                    
                                                </td>
                                            </tr>
                                            <tr>
                                                <td align="center">
                                                    <strong>THANK YOU FOR YOUR ORDER. WE APPRECIATE YOUR BUSINESS.</strong>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td align="left" style="border-top: solid 1px; font-weight: bold;">Terms &amp; Conditions:
                                                </td>

                                            </tr>
                                            <tr>
                                                <td align="left">1. Errors and Omission must be brought to the notice of the issuer within 15 days from the date of the invoice.
                                    
                                        <br />
                                                  2. All disputes are subject to Kolkatta Jurisdiction only.<asp:Label Visible="false" ID="lblphoneno1" runat="server"> </asp:Label>
                                                    <asp:Label Visible="false" ID="labelfooterFax" runat="server"> </asp:Label>

                                                    <br />

                                                3. Cancellation Charges apply. 
                                  
                                                </td>

                                            </tr>
                                            <tr >
                                                <td align="left" style="border-top: solid 1px; font-size: 11px; display:none;">
                                                    
                                                </td>

                                            </tr>
                                        </thead>
                                    </table>
                                </td>
                            </tr>
                            <tr>
                                <td colspan="3" align="center">
                                    <br />
                                </td>
                            </tr>
                        </tbody>
                    </table>

                    <%--end retail invioce--%>
                    <table id="saleionvoice" runat="server" visible="true" cellpadding="0" cellspacing="0"
                        width="97%" style="font-size: 8pt; font-family: Verdana">
                        <tbody>
                            <tr>
                                <td colspan="3">
                                    <table cellpadding="0" cellspacing="0" style="width: 100%; border-bottom: #000000 1px solid">
                                        <tr>
                                          
                                               
                                            <td style="width: 60%; text-align: left;padding-right:144px" colspan="2" align="left">
                                                <span style="font-size: medium">
                                                    <asp:Label ID="lbl_Companyname1" runat="server" Text=""></asp:Label></span><span
                                                        style="font-size: x-large"><br />
                                                    </span><span style="font-size: 11px">
                                                       <asp:Label ID="lbl_tin1" runat="server" Text=""></asp:Label><br />
                                                        <asp:Label ID="lbl_comAddress1"  runat="server" Width="400px" Text=""></asp:Label><br />
														<asp:Label ID="lbl_mobile1" runat="server" Text=""></asp:Label><br />
                                                      <asp:Label ID="lblphne1" runat="server" Text=""></asp:Label><br />
                                                        <asp:Label ID="lblemail1" runat="server" Text=""></asp:Label><br />

                                                        <asp:Label ID="lblwebsite1" runat="server" Text=""></asp:Label>
                                                    </span>
                                            </td>
                                              <td colspan="1" style="width: 40%;text-align:right ;margin-right:  12px; " >
                                                <img src="../images/logo.png" style="width:100px;" alt="image" />
                                            </td>
                                        </tr>
                                        <tr>
                                            
                                            <td style="width: 100%; text-align: center" colspan="3"  >
                                                <strong><span style="font-size: 7pt">SALES ORDER&nbsp;</span></strong>
                                            </td>
                                           
                                        </tr>
                                    </table>
                                </td>
                            </tr>
                            <tr>
                                <td align="left" style="width: 45%; padding-left: 10px; line-height: 15px; padding-top: 5px;">
                                     <table cellpadding="0" cellspacing="0" width="100%" style="font-size: 8pt; font-family: Verdana;
                                        padding: 0px 0px 0px 0px;">
                                        <tr>
                                            <td align="left">
                                                <strong>Bill To:</strong>
                                            </td>
                                        </tr>
                                        <tr>
                                            <td align="left">
                                                <span style="font-size: 11px;">
                                                    <asp:Label ID="lblcustomername" runat="server"></asp:Label>,&nbsp; </span>
                                            </td>
                                        </tr>
                                        <tr>
                                            <td align="left">
                                                <asp:Label ID="lbladdress" runat="server"></asp:Label>
                                            </td>
                                        </tr>
                                        <tr>
                                            <td align="left">
                                                <asp:Label ID="lbldist1" runat="server" Text=""></asp:Label>
                                            </td>
                                        </tr>
                                        <tr>
                                            <td align="left">
                                                <asp:Label ID="lblstate1" runat="server" Text=""></asp:Label>
                                            </td>
                                        </tr>
                                        <tr>
                                            <td align="left">Mobile -
                                                <asp:Label ID="lblmobile1" runat="server" Text=""></asp:Label>

                                            </td>
                                        </tr>
                                    </table>
                                   
                                   
                                   
                                </td>
                                <td style="width: 5%;"></td>
                                <td align="right" style="width: 50%; line-height: 15px; padding-top: 5px;">
                                    <table width="100%" style="font-size: 8pt; font-family: Verdana; padding: 0px 0px 0px 0px;"
                                        cellpadding="0"
                                        cellspacing="0">
                                        <tr>
                                            <td align="right" style="width: 30%;">
                                                <asp:Label ID="Label13" runat="server">Distributor ID</asp:Label>
                                            </td>
                                            <td align="center" style="width: 2%;">:
                                            </td>
                                            <td align="left" style="width: 65%;">&nbsp;&nbsp;<asp:Label ID="lbldisID1" runat="server">Distributor ID</asp:Label>
                                            </td>
                                        </tr>
                                        <tr>
                                            <td align="right" style="width: 30%;">Order No.
                                            </td>
                                            <td align="center" style="width: 2%;">:
                                            </td>
                                            <td align="left" style="width: 60%;">&nbsp;&nbsp;<asp:Label ID="lblorderno" runat="server"></asp:Label></asp:Label>
                                            </td>
                                        </tr>
                                        <tr>
                                            <td align="right" style="width: 30%;">Order Date
                                            </td>
                                            <td align="center" style="width: 2%;">:
                                            </td>
                                            <td align="left" style="width: 60%;">&nbsp;&nbsp;<asp:Label ID="lblinvoicedate" runat="server"></asp:Label>
                                            </td>
                                        </tr>
                                        <tr>
                                            <td align="right" style="width: 30%;">Payment Mode
                                            </td>
                                            <td align="center" style="width: 2%;">:
                                            </td>
                                            <td align="left" style="width: 60%;">&nbsp;&nbsp;<asp:Label ID="lblpaymentmodeO"
                                                runat="server"></asp:Label>
                                            </td>
                                        </tr>
                                        <tr>
                                            <td align="right" style="width: 30%;">Reference No.</td>
                                            <td align="center" style="width: 2%;">:
                                            </td>
                                            <td align="left" style="width: 60%;">&nbsp;&nbsp;<asp:Label ID="lblrefno" runat="server"></asp:Label>
                                            </td>
                                        </tr>
                                        <tr style="display:none">
                                            <td align="right" style="width: 30%;">Shipping Method
                                            </td>
                                            <td align="center" style="width: 2%;">:
                                            </td>
                                            <td align="left" style="width: 60%;">&nbsp;&nbsp;<asp:Label ID="lblmop" runat="server"></asp:Label>
                                            </td>
                                        </tr>
                                        <tr style="display:none">
                                            <td align="right" style="width: 30%;">Delivery Mode
                                            </td>
                                            <td align="center" style="width: 2%;">:
                                            </td>
                                            <td align="left" style="width: 60%;">&nbsp;&nbsp;<asp:Label ID="lbldeliverymodeO"
                                                runat="server"></asp:Label>
                                            </td>
                                        </tr>



                                        <tr style="display:none">
                                            <td align="right" style="width: 30%;">Dispatch Date
                                            </td>
                                            <td align="center" style="width: 2%;">:
                                            </td>
                                            <td align="left" style="width: 60%;">&nbsp;&nbsp;<asp:Label ID="lbldispatchdate"
                                                runat="server"></asp:Label>
                                            </td>
                                        </tr>
                                    </table>
                                </td>
                            </tr>

                            <tr>
                                <td align="left" style="width: 45%; padding-left: 10px; line-height: 15px; padding-top: 5px;">
                                   <table cellpadding="0" cellspacing="0" width="100%" style="font-size: 8pt; font-family: Verdana;
                                        padding: 0px 0px 0px 0px;display:none">
                                        <tr>
                                            <td align="left">
                                                <strong>
                                                    <asp:Label ID="lblPDPtype1" runat="server">PDP Type</asp:Label></strong>
                                            </td>
                                        </tr>
                                        <tr>
                                            <td align="left">
                                                <asp:Label ID="lblPDPName1" runat="server">PDP Name</asp:Label>
                                            </td>
                                        </tr>
                                        <tr>
                                            <td align="left">
                                                <asp:Label ID="lblPDPAddress11" runat="server">PDP Adress1</asp:Label>
                                            </td>
                                        </tr>
                                        <tr>
                                            <td align="left">
                                                <asp:Label ID="lblPDPAddress21" runat="server">PDP Adress2</asp:Label>
                                            </td>
                                        </tr>
                                        <tr>
                                            <td align="left">
                                                
                                                <asp:Label ID="Label12" runat="server" Style="font-weight: 700">TIN/CST#:</asp:Label>&nbsp;<asp:Label ID="lblVat1" runat="server" Style="font-weight: 700">TIN/GRN</asp:Label>
                                            </td>
                                        </tr>
                                        <tr>
                                            <td align="left">&nbsp;
                                            </td>
                                        </tr>
                                        <tr>
                                            <td align="left">&nbsp;
                                            </td>
                                        </tr>
                                    </table>

                                </td>
                                <td style="width: 5%;"></td>
                                <td align="left" style="width: 45%;">
                                    <table width="100%" cellpadding="0" cellspacing="0" style="font-size: 8pt; font-family: Verdana;
                                        display: none">
                                        <tr>
                                            <td align="left">
                                                <strong>Ship To:</strong>
                                            </td>
                                        </tr>
                                        <tr>
                                            <td align="left">
                                                <span style="font-size: 14px;">
                                                    <asp:Label ID="Label25" runat="server"></asp:Label>,&nbsp; </span>
                                            </td>
                                        </tr>
                                        <tr>
                                            <td align="left">
                                                <asp:Label ID="Label26" runat="server">D. Adress1</asp:Label>
                                            </td>
                                        </tr>
                                        <tr>
                                            <td align="left">
                                                <asp:Label ID="Label27" runat="server" Visible="false">D Adress2</asp:Label>
                                            </td>
                                        </tr>
                                        <tr>
                                            <td align="left">
                                                <asp:Label ID="Label28" runat="server">D Adress3</asp:Label>
                                            </td>
                                        </tr>
                                        <tr>
                                            <td align="left">
                                                <asp:Label ID="Label29" runat="server">email</asp:Label>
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
                                <td align="left" colspan="3" style="width: 40%; padding-left: 7px; padding-right: 7px;
                                    line-height: 15px; padding-top: 5px;">
                                    <table cellpadding="0" cellspacing="0" width="100%" style="font-size: 7pt;">
                                        <tr>
                                            <td align="center">

                                             <asp:Repeater ID="GridView1" runat="server" OnItemDataBound="StateGrid0_ItemDataBound">
                    <HeaderTemplate>
                        <table cellpadding="0" cellspacing="0" style="width: 100%; font-family: Verdana;
                            font-size: 10px;">
                            <tr style="border-bottom: 1px solid black; border-left: 1px solid black;">
                                <td style="width: 5%; border-left: Black 1px solid; border-right: Black 1px solid;
                                    border-bottom: 1px solid black; border-top: 1px solid black">
                                    <span style="color: black; padding-left: 5px;">#</span>
                                </td>
                                <td style="width: 10%; border-right: Black 1px solid; border-bottom: 1px solid black;
                                    border-top: 1px solid black;">
                                    <span style="color: black; padding-left: 5px;">SKU No.</span>
                                </td>
                                <td style="border-right: Black 1px solid; border-bottom: 1px solid black; border-top: 1px solid black;
                                    width: 30%;">
                                    <span style="color: black; padding-left: 4px">Product Name</span>
                                </td>
                                <td align="center" style="border-right: Black 1px solid; border-bottom: 1px solid black;
                                    border-top: 1px solid black; width: 7%;">
                                    <span style="color: black; padding-right: 4px">MRP</span>
                                </td>
                                <td align="center" style="border-right: Black 1px solid; border-bottom: 1px solid black;
                                    border-top: 1px solid black; width: 7%;">
                                    <span style="color: black; padding-right: 4px">DP</span>
                                </td>
                                 
                                <td align="center" style="border-right: Black 1px solid; border-bottom: 1px solid black;
                                    border-top: 1px solid black; width: 7%; display:none">
                                    <span style="color: black; padding-right: 4px">PV</span>
                                </td>
                                <td align="right" style="border-right: Black 1px solid; border-bottom: 1px solid black;
                                    border-top: 1px solid black; width: 5%;">
                                    <span style="color: black; padding-right: 4px">QTY</span>
                                </td>
                                <td align="center" style="border-right: Black 1px solid; border-bottom: 1px solid black;
                                    border-top: 1px solid black; width: 5%;">
                                    <span style="color: black; padding-right: 4px">Tax</span>
                                </td>
                                <td align="center" style="border-right: Black 1px solid; border-bottom: 1px solid black;
                                    border-top: 1px solid black; width: 5%;; display:none">
                                    <span style="color: black; padding-right: 4px">QTY X PV</span>
                                </td>
                                <td align="right" style="border-right: Black 1px solid; border-bottom: 1px solid black;
                                    border-top: 1px solid black; width: 5%;">
                                    <span style="color: black; padding-right: 4px">Amount</span>
                                </td>
                                 
                            </tr>
                    </HeaderTemplate>
                    <ItemTemplate>
                        <tr>
                            <td align="center" style="width: 3%; border-left: Black 1px solid; border-right: Black 1px solid;
                                border-bottom: Black 1px solid;">
                                <%# Container.ItemIndex + 1 %>.
                            </td>
                            <td style="padding-left: 7px; width: 10%; border-right: Black 1px solid; border-bottom: Black 1px solid;">
                                <%# Eval("pcode")%>
                            </td>
                            <td align="left" style="border-right: Black 1px solid; width: 30%; border-bottom: Black 1px solid;">
                                <%# Eval("pname")%><asp:HiddenField ID="pid" runat="server" Value='<%# Eval("pid")%>' />
                            </td>
                            
                             
                            <td align="center" style="width: 7%; border-right: Black 1px solid; padding-right: 5px;
                                border-bottom: Black 1px solid;">
                                &nbsp;<asp:Label ID="lblunit" runat="server" Text='<%# Eval("MRP", "{0:f}")%>'></asp:Label>
                            </td>
                            <td align="center" style="width: 7%; border-right: Black 1px solid; padding-right: 5px;
                                border-bottom: Black 1px solid;">
                                &nbsp;<asp:Label ID="Label8" runat="server" Text='<%# Eval("DP", "{0:f}")%>'></asp:Label>
                            </td>
                             
                             <td align="right" style="width: 10%; border-right: Black 1px solid; border-bottom: Black 1px solid; display:none">
                                <strong>
                                    <asp:Label ID="Label2" runat="server" Text='<%# Eval("bv", "{0:f}")%>'></asp:Label></strong>
                            </td>
                            <td align="right" style="width: 5%; border-right: Black 1px solid; padding-right: 5px;
                                border-bottom: Black 1px solid;">
                                &nbsp;<asp:Label ID="lblqty" runat="server" Text='<%# Eval("quantity")%>'></asp:Label>
                            </td>
                            <td align="right" style="width: 5%; border-right: Black 1px solid; padding-right: 5px;
                                border-bottom: Black 1px solid;">
                                &nbsp;<asp:Label ID="lbltax" runat="server" Text='<%# Eval("TaxAmt","{0:f}") %>'></asp:Label>
                            </td>
                             <td align="right" style="width: 10%; border-right: Black 1px solid; border-bottom: Black 1px solid; display:none">
                                <strong>
                                    <asp:Label ID="Label3" runat="server" Text='<%# Eval("totalbv", "{0:f}")%>'></asp:Label></strong>
                            </td>
                            <td align="right" style="width: 10%; border-right: Black 1px solid; border-bottom: Black 1px solid;">
                                <strong>
                                    <asp:Label ID="lblsubtotaldp" runat="server" Text='<%# Eval("TA", "{0:f}")%>'></asp:Label></strong>
                            </td>
                        </tr>
                        <tr id="trcombo" runat="server">
                            <td colspan="13" style="font-size: 9px;">
                                <asp:GridView ID="GridView0" AutoGenerateColumns="False" ForeColor="Green" ShowFooter="false"
                                    ShowHeader="false" runat="server" Width="100%">
                                   <Columns>
                                        <asp:TemplateField HeaderText="Sl. No." HeaderStyle-HorizontalAlign="Left">
                                            <ItemStyle HorizontalAlign="Center" Width="3%" />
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
                                                <asp:Label ID="lbl1" runat="server" Text='<%# Eval("product", "{0:f}")%>'></asp:Label>
                                            </ItemTemplate>
                                        </asp:TemplateField>
                                       
                                        <asp:TemplateField HeaderText="MRP" HeaderStyle-HorizontalAlign="Left">
                                            <ItemStyle HorizontalAlign="Right" Width="5%" />
                                            <ItemTemplate>
                                                <asp:Label ID="GMRP" runat="server" Text='<%# Eval("GMRP","{0:f}")%>'></asp:Label>
                                            </ItemTemplate>
                                        </asp:TemplateField>
                                        <asp:TemplateField HeaderText="DP" HeaderStyle-HorizontalAlign="Left">
                                            <ItemStyle HorizontalAlign="Right" Width="5%" />
                                            <ItemTemplate>
                                                 <asp:Label ID="GOPSP" runat="server" Text='<%# Eval("OPSP","{0:f}")%>'></asp:Label>
                                            </ItemTemplate>
                                        </asp:TemplateField>
                                         <asp:TemplateField Visible="false" HeaderText="BV" HeaderStyle-HorizontalAlign="Left">
                                            <ItemStyle HorizontalAlign="Right" Width="6%" />
                                            <ItemTemplate>
                                                <asp:Label ID="GOPSP" runat="server" Text='<%# Eval("me","{0:f}")%>'></asp:Label>
                                            </ItemTemplate>
                                        </asp:TemplateField>
                                        <asp:TemplateField HeaderText="Qty." HeaderStyle-HorizontalAlign="Left">
                                            <ItemStyle HorizontalAlign="Right" Width="5%" />
                                            <ItemTemplate>
                                                <asp:Label ID="qt2" runat="server" ForeColor="Green" Text='<%# Eval("quantity", "{0:0}")%>'></asp:Label>
                                            </ItemTemplate>
                                        </asp:TemplateField>
                                        <asp:TemplateField HeaderText="Tax Amount" HeaderStyle-HorizontalAlign="Left">
                                            <ItemStyle HorizontalAlign="Right" Width="5%" />
                                            <ItemTemplate>
                                                <asp:Label ID="GOPSP" runat="server" Text='<%# Eval("GTAXRATE")%>'></asp:Label>
                                            </ItemTemplate>
                                        </asp:TemplateField>
                                         
                                        <asp:TemplateField HeaderText="Amount" HeaderStyle-HorizontalAlign="Left">
                                            <ItemStyle HorizontalAlign="Right" Width="13%" />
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
                        <tr align="center" class="datagrid" style="background-color: Silver; font-family: Verdana;
                            font-size: small; font-weight: normal; display: none;">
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
                                    </table>
                                </td>
                            </tr>

                            <tr>
                                <td colspan="3">
                                    <br />
                                    <table width="100%">
                                        <tr>
                                            <td align="left" style="width: 35%; padding-left: 7px;">
                                             <table cellpadding="0" cellspacing="0" width="100%" style="display: none; font-size: 8pt;
                                                 font-family: Verdana;">
                                                 <thead>
                                                     <tr>
                                                         <td align="center">
                                                             <strong>Tax Receipt Summary </strong>
                                                         </td>
                                                     </tr>
                                                     <tr>
                                                         <td align="center" style="padding: 10px 0 10px 0;">
                                                             <asp:DataList ID="DataList2" Width="98%" runat="server" BorderWidth="1px" CellPadding="3"
                                                                 GridLines="Both" OnItemDataBound="DataList2_ItemDataBound">
                                                                 <HeaderStyle />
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
                                                                             <td width="20%" align="center">
                                                                                 <%# Eval("price","{0:f}")%>
                                                                             </td>
                                                                             <td width="20%" align="center">
                                                                                 <asp:Label ID="lbltotaltaxamt" runat="server" Text='<%# Eval("vatAmt","{0:f}")%>'></asp:Label>
                                                                             </td>
                                                                             <td width="20%" align="center">
                                                                                 <asp:Label ID="lbltotalamt" runat="server" Text=' <%# Eval("netamount", "{0:f}")%>'></asp:Label>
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
                                                                             <td width="20%" align="center">
                                                                                 <asp:Label ID="lbltotaltaxamt1" runat="server" Text="0.00"></asp:Label>
                                                                             </td>
                                                                             <td width="20%" align="center">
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
                                            </td>
                                            <td align="center" style="width: 30%; font-size: 8pt; font-family: Verdana;">
                                                <table width="100%">

                                                    <tr style="display:none;">
                                                        <td align="center">Total
                                <asp:Label ID="lblsubpointcaptiono" runat="server">Points</asp:Label>:
                                <asp:Label ID="lbltotalPointso" runat="server" Style="font-weight: 700">0.000</asp:Label>
                                                        </td>
                                                    </tr>

                                                </table>
                                            </td>
                                            <td align="left" style="width: 35%; line-height: 15px; padding-top: 5px;">
                                                <table width="100%" style="font-size: 8pt; font-family: Verdana; height: 15px;">
                                                    <tr>
                                                        <td align="right" class="auto-style2">Total Amount (Rs.)
                                                        </td>
                                                        <td align="center" style="width: 2%;">:
                                                        </td>
                                                        <td align="right" style="width: 13%; padding-right: 10px;">
                                                            <asp:Label ID="lbltaxinlmrp" runat="server" Visible="true" Style="font-weight: 700">SubTotal</asp:Label>
                                                        </td>
                                                    </tr>
                                                    <tr>
                                                        <td align="right" class="auto-style2">Discount
                                                        </td>
                                                        <td align="center" style="width: 2%;">:
                                                        </td>
                                                        <td align="right" style="width: 13%; padding-right: 10px;">
                                                            <asp:Label ID="lbldisc" runat="server" Style="font-weight: 700">0.00</asp:Label>
                                                        </td>
                                                    </tr>
                                                    <tr  style="display:none">
                                                        <td align="right" class="auto-style2">Tax Incl. Subtotal (Rs.)
                                                        </td>
                                                        <td align="center" style="width: 2%;">:
                                                        </td>
                                                        <td align="right" style="width: 13%; padding-right: 10px;">
                                                            <asp:Label ID="lblsubtotle" runat="server" Style="font-weight: 700"></asp:Label>
                                                        </td>
                                                    </tr>
                                                    <tr  style="display:none">
                                                        <td align="right" class="auto-style2">Delivery Charge(Rs.)
                                                        </td>
                                                        <td align="center" style="width: 2%;">:
                                                        </td>
                                                        <td align="right" style="width: 13%; padding-right: 10px;">
                                                            <asp:Label ID="Label33" runat="server" Style="font-weight: 700">0.00</asp:Label>
                                                        </td>
                                                    </tr>
                                                    <tr>
                                                        <td align="right" class="auto-style2">Tax Incl. Total(Rs.)
                                                        </td>
                                                        <td align="center" style="width: 2%;">:
                                                        </td>
                                                        <td align="right" style="width: 13%; padding-right: 10px;">
                                                            <asp:Label ID="lbltaxtotle" runat="server" Style="font-weight: 700"></asp:Label>
                                                        </td>
                                                    </tr>
                                                    <tr>
                                                        <td align="right" class="auto-style2"></td>
                                                        <td align="center" style="width: 2%;"></td>
                                                        <td align="left" style="width: 13%;"></td>
                                                    </tr>
                                                    <tr>
                                                        <td align="right" class="auto-style2"></td>
                                                        <td align="center" style="width: 2%;"></td>
                                                        <td align="left" style="width: 13%;"></td>
                                                    </tr>
                                                </table>
                                            </td>
                                        </tr>
                                    </table>
                                </td>
                            </tr>
                            <tr>
                                <td colspan="3" style="padding-left: 7px;">
                                    <table cellpadding="0" cellspacing="0" width="100%" style="font-size: 9px; font-family: Verdana;">
                                        <thead>
                                            <tr>
                                                <td align="left" style="font-size: 11px;"> 
                                                   Amount In Words: <asp:Label ID="lblAmtWOrd"
                                                    runat="server" Font-Size="11px"></asp:Label>.
                                                </td>
                                            </tr>
                                            <tr>
                                                <td align="left" style="font-size: 11px;">
                                                </td>
                                            </tr>
                                            <tr>
                                                <td align="center">
                                                    <strong>THANK YOU FOR YOUR ORDER. WE APPRECIATE YOUR BUSINESS.</strong>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td align="left" style="border-top: solid 1px; font-weight: bold;">Terms &amp; Conditions:
                                                </td>

                                            </tr>
                                            <tr>
                                                <td align="left">1. Errors and Omission must be brought to the notice of the issuer within 15 days from the date of the invoice. 
                                    
                                        <br />
                                                  2. All disputes are subject to Kolkatta Jurisdiction only. <asp:Label Visible="false" ID="lblphoneno" runat="server"> </asp:Label>
                                                    <asp:Label Visible="false" ID="label37" runat="server"> </asp:Label>

                                                    <br />

                                                   3. Cancellation Charges apply.   
                                                </td>

                                            </tr>
                                            
                                        </thead>
                                    </table>
                                </td>
                            </tr>
                            <tr>
                                <td colspan="3" align="center"></td>
                            </tr>
                        </tbody>
                    </table>
                </td>
            </tr>
            <tr>
                <td align="center" style="height: 22px;">
                    <input id="p" class="button" type="button" value="Print" style="width: 75px" onclick="javascript: return PriT()" />
                </td>
            </tr>
        </table>
    </form>
</body>
</html>
