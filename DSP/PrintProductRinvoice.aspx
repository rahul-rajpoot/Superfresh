<%@ Page Language="C#" AutoEventWireup="true" CodeFile="PrintProductRinvoice.aspx.cs" Inherits="BO_PrintProductRinvoice" %>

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
        function callPrint() {
            w = window.open("printwelcome.htm", "", "location=0,status=1,scrollbars=1,width=1000,height=800");
            w.moveTo(0, 0);
        }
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
    <table cellpadding="0" cellspacing="0" width="100%" style="font-size: 8pt; font-family: Verdana;">
        <tbody>
            <tr>
                <td colspan="3">
                    <table cellpadding="0" cellspacing="0" style="width: 100%; border-bottom: #000000 1px solid">
                        <tr>
                            <td align="left" style="width: 10%;">
                                <img style="width: 188px; height: 100px" src="../image/logo.png" />
                            </td>
                            <td style="width: 70%; text-align: center" align="left">
                                <strong><span style="font-size: large">
                                    <asp:Label ID="lbl_Companyname" runat="server" Text=" "></asp:Label></span><span
                                        style="font-size: x-large"><br />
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
                                <strong><span style="font-size: 7pt">Return Invoice&nbsp; </span></strong>
                            </td>
                            <td style="text-align: right; width: 20%;">
                                <strong><span style="font-size: 7pt; font-family: Verdana">Dated:
                                    <asp:Label ID="Label13" runat="server"></asp:Label>&nbsp;</span></strong>
                            </td>
                        </tr>
                    </table>
                </td>
            </tr>
            <tr>
                <td align="left" style="width: 40%; padding-left: 10px;">
                    <table cellpadding="0" cellspacing="0" width="100%" style="font-size: 8pt; font-family: Verdana;">
                        <tr>
                            <td align="left">
                                <strong>
                                    <asp:Label ID="lblPDPtype" runat="server">PDP Type</asp:Label></strong>
                            </td>
                        </tr>
                        <tr>
                            <td align="left">
                                <asp:Label ID="lblcompany" runat="server"></asp:Label>
                            </td>
                        </tr>
                        <tr>
                            <td align="left">
                                C/o:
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
                               <%-- <asp:Label ID="lblVat" runat="server" style="font-weight: 700">Vat#____</asp:Label>,
                                <asp:Label ID="lblCST" runat="server" style="font-weight: 700">CST#____</asp:Label>--%>
                            </td>
                        </tr>
                    </table>
                </td>
                <td style="width: 10%;">
                </td>
                <td align="right" style="width: 40%;">
                    <table width="100%" style="font-size: 8pt; font-family: Verdana;" cellpadding="0" cellspacing="0">
                        <tr>
                            <td align="right" style="width: 48%;">
                                <asp:Label ID="lblDistributortype" runat="server">Distributor ID</asp:Label>
                            </td>
                            <td align="center" style="width: 2%;">
                              :
                            </td>
                            <td align="left" style="width: 60%;">
                                <asp:Label ID="lbldisID" runat="server">Distributor ID</asp:Label>
                            </td>
                        </tr>
                        <tr>
                            <td align="right" style="width: 48%;">
                                Return
                                Order No.
                            </td>
                            <td align="center" style="width: 2%;">
                                :
                              </td>
                            <td align="left" style="width: 60%;">
                                <asp:Label ID="lblorderno" runat="server">Order No.</asp:Label>
                            </td>
                        </tr>
                        <tr>
                            <td align="right" style="width: 48%;">
                                Return
                                Invoice No.
                            </td>
                            <td align="center" style="width: 2%;">
                                :
                            </td>
                            <td align="left" style="width: 60%;">
                                <asp:Label ID="lblinvoiceno" runat="server">Invoice No.</asp:Label>
                            </td>
                        </tr>
                        <tr>
                            <td align="right" style="width: 48%;">
                                Shipping Method
                            </td>
                            <td align="center" style="width: 2%;">
                                :
                            </td>
                            <td align="left" style="width: 60%;">
                                <asp:Label ID="lblshippingmethod" runat="server"> By hand</asp:Label>
                            </td>
                        </tr>
                        <tr>
                            <td align="right" style="width: 48%;">
                                Courier Name
                            </td>
                            <td align="center" style="width: 2%;">
                                :
                            </td>
                            <td align="left" style="width: 60%;">
                                <asp:Label ID="lblcourierName" runat="server"> Courier Name</asp:Label>
                            </td>
                        </tr>
                        <tr>
                            <td align="right" style="width: 48%;">
                                Tracking No.
                            </td>
                            <td align="center" style="width: 2%;">
                                :
                            </td>
                            <td align="left" style="width: 60%;">
                                <asp:Label ID="lbltrackingNo" runat="server">Tracking No.</asp:Label>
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
                <td align="left" style="width: 40%; padding-left: 10px;">
                    <table cellpadding="0" cellspacing="0" width="100%" style="font-size: 8pt; font-family: Verdana;">
                        <tr>
                            <td align="left">
                                <strong>Bill To:</strong>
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
                    </table>
                </td>
                <td style="width: 20%;">
                </td>
                <td align="left" style="width: 40%;">
                    <table width="100%" cellpadding="0" cellspacing="0" style="font-size: 8pt; font-family: Verdana;">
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
                <td align="left" colspan="3" style="width: 40%;">
                    <table cellpadding="0" cellspacing="0" width="100%" style="font-size: 8pt;">
                        <tr>
                            <td align="center">
                                <asp:Repeater ID="GridView1" runat="server" OnItemDataBound="StateGrid_ItemDataBound">
                                    <HeaderTemplate>
                                        <table cellpadding="0" cellspacing="0" style="width: 100%; font-family: Verdana;
                                            font-size: 7pt;">
                                            <tr style="background-color: #005596; color: White; height: 25px; border-bottom: 1px solid black;
                                                border-left: 1px solid black;">
                                                <td style="width: 14%; border-left: Black 1px solid; border-right: Black 1px solid;
                                                    border-bottom: 1px solid black; border-top: 1px solid black">
                                                    <span style="color: white; padding-left: 5px;">SKU No.</span>
                                                </td>
                                                <td style="border-right: Black 1px solid; border-bottom: 1px solid black; border-top: 1px solid black;
                                                    width: 20%;">
                                                    <span style="color: white; padding-left: 4px">Product Name</span>
                                                </td>
                                                <td align="center" style="border-right: Black 1px solid; border-bottom: 1px solid black;
                                                    border-top: 1px solid black; width: 5%;">
                                                    <span style="color: white; padding-right: 4px">Returned Qty.</span>
                                                </td>
                                                <td align="center" style="border-right: Black 1px solid; border-bottom: 1px solid black;
                                                    border-top: 1px solid black; width: 5%;">
                                                    <span style="color: white; padding-right: 4px">Received Qty.</span>
                                                </td>
                                                <td align="right" style="border-right: Black 1px solid; border-bottom: 1px solid black;
                                                    border-top: 1px solid black; width: 5%;">
                                                    <span style="color: white; padding-right: 4px">Unit</span>
                                                </td>
                                                <td align="right" style="border-right: Black 1px solid; border-bottom: 1px solid black;
                                                    border-top: 1px solid black; width: 5%;">
                                                    <span style="color: white; padding-right: 4px">Points</span>
                                                </td>
                                                <td align="center" style="border-right: Black 1px solid; border-bottom: 1px solid black;
                                                    border-top: 1px solid black; width: 8%;">
                                                    <span style="color: white; padding-right: 4px">Total Points</span>
                                                </td>
                                                <td align="center" style="border-right: Black 1px solid; border-bottom: 1px solid black;
                                                    border-top: 1px solid black; width: 8%;">
                                                    <span style="color: white; padding-right: 4px">Offer Price</span>
                                                </td>
                                                <td align="right" style="border-right: Black 1px solid; border-bottom: 1px solid black;
                                                    border-top: 1px solid black">
                                                    <span style="color: white; padding-right: 4px">Discount</span>
                                                </td>
                                                <td align="right" style="border-right: Black 1px solid; border-bottom: 1px solid black;
                                                    border-top: 1px solid black; width: 5%;">
                                                    <span style="color: white; padding-right: 4px">Tax %</span>
                                                </td>
                                                <%--<td align="center" style="border-right: Black 1px solid; border-bottom: 1px solid black;
                                                    border-top: 1px solid black; width: 8%;">
                                                    <span style="color: white; padding-right: 4px">Tax Amount</span>
                                                </td>--%>
                                                <td align="center" style="border-right: Black 1px solid; border-bottom: 1px solid black;
                                                    border-top: 1px solid black; width: 8%;">
                                                    <span style="color: white; padding-right: 4px">Tax Incl. DP</span>
                                                </td>
                                                <td align="center" style="width: 100px; border-bottom: 1px solid black; border-top: 1px solid black;
                                                    border-right: 1px solid black; width: 5%;">
                                                    <span style="color: white;">Amount&nbsp;</span>
                                                </td>
                                            </tr>
                                    </HeaderTemplate>
                                    <ItemTemplate>
                                        <tr style="height: 20px">
                                            <td style="padding-left: 7px; width: 14%; border-left: Black 1px solid; border-right: Black 1px solid;
                                                border-bottom: Black 1px solid;">
                                                <%# Eval("pcode")%>
                                            </td>
                                            <td align="left" style="border-right: Black 1px solid; width: 20%; border-bottom: Black 1px solid;">
                                                <%# Eval("pname")%>
                                            </td>
                                            <td align="right" style="width: 5%; border-right: Black 1px solid; padding-right: 5px;
                                                border-bottom: Black 1px solid;">
                                                &nbsp;<asp:Label ID="lblqty" runat="server" Text='<%# Eval("quantity")%>'></asp:Label>
                                            </td>
                                            <td align="right" style="width: 5%; border-right: Black 1px solid; border-bottom: Black 1px solid;">
                                                &nbsp;<asp:Label ID="lblshipqty" runat="server" Text='<%# Eval("shipqty")%>'></asp:Label>
                                            </td>
                                            <td align="right" style="width: 5%; border-right: Black 1px solid; padding-right: 5px;
                                                border-bottom: Black 1px solid;">
                                                &nbsp;<asp:Label ID="lblunit" runat="server" Text='<%# Eval("Piece")%>'></asp:Label>
                                            </td>
                                            <td align="right" style="width: 5%; border-right: Black 1px solid; padding-right: 5px;
                                                border-bottom: Black 1px solid;">
                                                &nbsp;<asp:Label ID="lblretails" runat="server" Text='<%# Eval("points","{0:f}")%>'></asp:Label>
                                            </td>
                                            <td align="right" style="width: 8%; border-right: Black 1px solid; padding-right: 5px;
                                                border-bottom: Black 1px solid;">
                                                &nbsp;<asp:Label ID="lbltotalpoints" runat="server" Text='<%# Eval("totalpoits","{0:f}")%>'></asp:Label>
                                            </td>
                                            <td align="right" style="width: 8%; border-right: Black 1px solid; padding-right: 5px;
                                                border-bottom: Black 1px solid;">
                                                &nbsp;<asp:Label ID="lbloffer" runat="server" Text='<%# Eval("offerprice","{0:f}")%>'></asp:Label>
                                            </td>
                                            <td align="right" style="width: 5%; border-right: Black 1px solid; padding-right: 5px;
                                                border-bottom: Black 1px solid;">
                                                &nbsp;<asp:Label ID="lbldiscount" runat="server" Text='<%# Eval("TotalDiscount","{0:f}")%>'></asp:Label>
                                            </td>
                                            <td align="right" style="width: 5%; border-right: Black 1px solid; padding-right: 5px;
                                                border-bottom: Black 1px solid;">
                                                &nbsp;<asp:Label ID="lbltax" runat="server" Text='<%# Eval("taxrate","{0:f}") %>'></asp:Label>
                                                  <asp:Label ID="lbltaxamount" runat="server" Visible="false" Text='<%# Eval("taxAmount","{0:f}") %>'></asp:Label>
                                            </td>
                                            <%--<td align="right" style="width: 8%; border-right: Black 1px solid; padding-right: 5px;
                                                border-bottom: Black 1px solid;">
                                                &nbsp;<asp:Label ID="lbltaxamount" runat="server" Text='<%# Eval("taxAmount","{0:f}") %>'></asp:Label>
                                            </td>--%>
                                            <td align="right" style="border-right: Black 1px solid; padding-right: 5px; width: 8%;
                                                border-bottom: Black 1px solid;">
                                                <asp:Label ID="lbldp" runat="server" Text='<%# Eval("dp", "{0:f}")%>'></asp:Label>
                                            </td>
                                            <td align="right" style="width: 8%; border-right: Black 1px solid; border-bottom: Black 1px solid;">
                                                <strong>
                                                    <asp:Label ID="lblsubtotaldp" runat="server" Text='<%# Eval("offerprice", "{0:f}")%>'></asp:Label></strong>
                                            </td>
                                        </tr>
                                    </ItemTemplate>
                                    <AlternatingItemTemplate>
                                        <tr style="height: 20px">
                                            <td style="padding-left: 7px; width: 14%; border-left: Black 1px solid; border-right: Black 1px solid;
                                                border-bottom: Black 1px solid;">
                                                <%# Eval("pcode")%>
                                            </td>
                                            <td align="left" style="border-right: Black 1px solid; width: 20%; border-bottom: Black 1px solid;">
                                                <%# Eval("pname")%>
                                            </td>
                                            <td align="right" style="width: 5%; border-right: Black 1px solid; padding-right: 5px;
                                                border-bottom: Black 1px solid;">
                                                &nbsp;<asp:Label ID="lblqty" runat="server" Text='<%# Eval("quantity")%>'></asp:Label>
                                            </td>
                                            <td align="right" style="width: 5%; border-right: Black 1px solid; border-bottom: Black 1px solid;">
                                                &nbsp;<asp:Label ID="lblshipqty" runat="server" Text='<%# Eval("shipqty")%>'></asp:Label>
                                            </td>
                                            <td align="right" style="width: 5%; border-right: Black 1px solid; padding-right: 5px;
                                                border-bottom: Black 1px solid;">
                                                &nbsp;<asp:Label ID="lblunit" runat="server" Text='<%# Eval("Piece")%>'></asp:Label>
                                            </td>
                                            <td align="right" style="width: 5%; border-right: Black 1px solid; padding-right: 5px;
                                                border-bottom: Black 1px solid;">
                                                &nbsp;<asp:Label ID="lblretails" runat="server" Text='<%# Eval("points","{0:f}")%>'></asp:Label>
                                            </td>
                                            <td align="right" style="width: 8%; border-right: Black 1px solid; padding-right: 5px;
                                                border-bottom: Black 1px solid;">
                                                &nbsp;<asp:Label ID="lbltotalpoints" runat="server" Text='<%# Eval("totalpoits","{0:f}")%>'></asp:Label>
                                            </td>
                                            <td align="right" style="width: 8%; border-right: Black 1px solid; padding-right: 5px;
                                                border-bottom: Black 1px solid;">
                                                &nbsp;<asp:Label ID="lbloffer" runat="server" Text='<%# Eval("offerprice","{0:f}")%>'></asp:Label>
                                            </td>
                                            <td align="right" style="width: 5%; border-right: Black 1px solid; padding-right: 5px;
                                                border-bottom: Black 1px solid;">
                                                &nbsp;<asp:Label ID="lbldiscount" runat="server" Text='<%# Eval("TotalDiscount","{0:f}")%>'></asp:Label>
                                            </td>
                                            <td align="right" style="width: 5%; border-right: Black 1px solid; padding-right: 5px;
                                                border-bottom: Black 1px solid;">
                                                &nbsp;<asp:Label ID="lbltax" runat="server" Text='<%# Eval("taxrate","{0:f}") %>'></asp:Label>
                                                <asp:Label ID="lbltaxamount" runat="server" Visible="false" Text='<%# Eval("taxAmount","{0:f}") %>'></asp:Label>
                                            </td>
                                            <%--<td align="right" style="width: 8%; border-right: Black 1px solid; padding-right: 5px;
                                                border-bottom: Black 1px solid;">
                                                &nbsp;<asp:Label ID="lbltaxamount" runat="server" Text='<%# Eval("taxAmount","{0:f}") %>'></asp:Label>
                                            </td>--%>
                                            <td align="right" style="border-right: Black 1px solid; padding-right: 5px; width: 8%;
                                                border-bottom: Black 1px solid;">
                                                <asp:Label ID="lbldp" runat="server" Text='<%# Eval("dp", "{0:f}")%>'></asp:Label>
                                            </td>
                                            <td align="right" style="width: 8%; border-right: Black 1px solid; border-bottom: Black 1px solid;">
                                                <strong>
                                                    <asp:Label ID="lblsubtotaldp" runat="server" Text='<%# Eval("offerprice", "{0:f}")%>'></asp:Label></strong>
                                            </td>
                                        </tr>
                                    </AlternatingItemTemplate>
                                    <FooterTemplate>
                                        <tr align="center" class="datagrid" style="background-color: Silver; font-family: Verdana;
                                            font-size: small; font-weight: normal; display: none;">
                                            <td style="padding-left: 7px; width: 80px;">
                                            </td>
                                            <td align="left" style="width: 180px;">
                                            </td>
                                            <td align="right" style="width: 80px; padding-right: 5px;">
                                            </td>
                                            <td align="right" style="width: 80px;">
                                            </td>
                                            <td align="right" style="width: 80px; padding-right: 5px;">
                                            </td>
                                            <td align="right" style="width: 100px; padding-right: 5px;">
                                            </td>
                                            <td align="right" style="width: 100px; padding-right: 5px;">
                                            </td>
                                            <td align="right" style="width: 80px; padding-right: 5px;">
                                            </td>
                                            <td align="right" style="padding-right: 5px; width: 100px;">
                                            </td>
                                           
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
                </td>
            </tr>
            <tr>
                <td align="left" style="width: 40%;">
                     <table cellpadding="0" cellspacing="0" width="100%" style="border: 1px solid back;
                        font-size: 8pt; font-family: Verdana;">
                        <thead style="border: 1px solid back;">
                            <tr>
                                <td align="center">
                                    <strong>Tax Receipt Summary </strong>
                                </td>
                            </tr>
                            <tr>
                                <td align="center" style="padding: 10px 0 10px 0;">
                                    <asp:DataList ID="DataList1" Width="98%" runat="server" BackColor="White" BorderColor="#CCCCCC"
                                        BorderStyle="None" BorderWidth="1px" CellPadding="3" GridLines="Both" OnItemDataBound="DataList1_ItemDataBound">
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
                            </tr>
                        </thead>
                    </table>
                </td>
                <td align="center" style="width: 30%; font-size: 8pt; font-family: Verdana;">
                    Total
                    Return
                    <asp:Label ID="lblsubpointcaption" runat="server">Points</asp:Label>:
                    <asp:Label ID="lbltotalPoints" runat="server" Style="font-weight: 700">0.000</asp:Label>
                    <asp:HiddenField ID="h1discount" runat="server" />
                    <asp:HiddenField ID="h2totalfoot" runat="server" />
                    <asp:HiddenField ID="h3finaltotal" runat="server" />
                </td>
                <td align="left" style="width: 30%;">
                    <table width="100%" style="font-size: 8pt; font-family: Verdana;">
                        <tr>
                            <td align="right" style="width: 88%;">
                                Tax Incl. Offer Price(Rs.)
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
                <td colspan="3" style="padding-left: 7px; padding-top: 7px; height: 15px; text-align: left"
                    align="left">
                    Amount Chargeable(In Words)<br />
                    <asp:Label ID="lbAmtWords" runat="server" Font-Bold="True" Font-Size="7pt"></asp:Label>
                    .<br />
                </td>
            </tr>
            <tr>
                <td colspan="3">
                    <table cellpadding="0" cellspacing="0" width="100%" style="height: 136px; font-size: 8pt;
                        font-family: Verdana;">
                        <thead>
                            <tr>
                                <td align="center">
                                    <strong>THANK YOU FOR YOUR ORDER. WE APPRECIATE YOUR BUSINESS.</strong>
                                </td>
                            </tr>
                            <tr>
                                <td align="left">
                                    <p style="font-size: 7pt;">
                                        Please verify the stocks immediately upon receipt at the PDP, item shortages and
                                        demaged merchandise MUST BE reported immediately upon receipt.</p>
                                    <p style="font-size: 7pt;">
                                        Returns will not be entertained once the goods have moved out of our premise.</p>
                                    <p style="font-size: 7pt;">
                                        Please contact Customer Service for authorization to return product. Unauthorized
                                        returns are not accepted. Phone:__________ Fax:_________</p>
                                    <p style="font-size: 7pt;">
                                        E. & O. E.</p>
                                </td>
                            </tr>
                        </thead>
                    </table>
                </td>
            </tr>
            <tr>
                <td colspan="3" align="center">
                    <asp:ImageButton ID="ii" runat="server" ImageUrl="~/images/but_print.gif" OnClick="ii_Click" />
                </td>
            </tr>
        </tbody>
    </table>
    </form>
</body>
</html>
