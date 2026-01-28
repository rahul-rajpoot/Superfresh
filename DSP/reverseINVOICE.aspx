<%@ Page Language="C#" AutoEventWireup="true" CodeFile="reverseINVOICE.aspx.cs" Inherits="BO_reverseINVOICE" %>

<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="cc1" %>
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
        .tdhead
        {
            background-color: #005596;
            color: White;
            height: 25px;
            border-bottom: 1px solid black;
            border-left: 1px solid black;
            font-family: Verdana;
            font-size: 7pt;
            text-align: center;
        }
    </style>
</head>
<body style="color: #000000">
 <div class="content_pane_cont" id="divundermaintance" runat="server" visible="false">
            <iframe src="undeamaintance.aspx" frameborder="0" scrolling="yes" width="1000px"
                height="700px"></iframe>
            <asp:Label ID="lblOffLinemode" runat="server" Visible="False" Text="Online billing is not applicable in this Branch/PDP!"
                Font-Size="30px" ForeColor="#FF6699" Style="font-weight: 700"></asp:Label>
        </div>
          <div runat="server" class="content_pane_cont" id="contentPane" align="center">
    <form id="form1" runat="server">
    <asp:ScriptManager ID="ScriptManager1" EnablePageMethods="true" runat="server">
    </asp:ScriptManager>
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
                                        Tin.-
                                        <asp:Label ID="lbl_tin" runat="server" Text="  "></asp:Label>., Fax -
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
                                <strong><span style="font-size: 7pt; font-family: Verdana">Date:
                                    <asp:Label ID="Label13" runat="server"></asp:Label>&nbsp;</span></strong>
                            </td>
                        </tr>
                    </table>
                </td>
            </tr>
            <tr>
                <td align="left" style="width: 35%; padding-left: 10px;">
                    <table cellpadding="0" cellspacing="0" width="100%" style="font-size: 8pt; font-family: Verdana;">
                        <tr>
                            <td align="left">
                                <strong>
                                    <asp:Label ID="lblPDPtype" runat="server">PDP Type</asp:Label></strong>
                            </td>
                        </tr>
                        <tr>
                            <td align="left">
                                <asp:Label ID="lblcompany" runat="server">MFA Details</asp:Label>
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
                                <asp:Label ID="lblVat" runat="server">Vat#____</asp:Label>,
                                <asp:Label ID="lblCST" runat="server">CST#____</asp:Label>
                            </td>
                        </tr>
                    </table>
                </td>
                <td style="width: 30%;">
                </td>
                <td align="right" style="width: 35%;">
                    <table width="100%" style="font-size: 8pt; font-family: Verdana;">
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
                                Invoice Date
                            </td>
                            <td align="center" style="width: 2%;">
                                :
                            </td>
                            <td align="left" style="width: 60%;">
                                <asp:Label ID="lblinvoicedate" runat="server">Invoice Date</asp:Label>
                            </td>
                        </tr>
                        <tr>
                            <td align="right" style="width: 48%;">
                            </td>
                            <td align="center" style="width: 2%;">
                            </td>
                            <td align="left" style="width: 60%;">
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
                <td align="left" style="width: 35%; padding-left: 10px;">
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
                <td style="width: 30%;" align="center">
                    <table width="100%" style="font-size: 8pt; font-family: Verdana; text-align: center;">
                        <tr>
                            <td align="right" style="width: 40%;">
                                Tax Incl. Offer Price(Rs.)
                            </td>
                            <td align="center" style="width: 2%;">
                                :
                            </td>
                            <td align="right" style="width: 38%; padding-right: 10px;">
                                <asp:Label ID="lblSubTotal" runat="server" Visible="true" Style="font-weight: 700">SubTotal</asp:Label>
                            </td>
                            <td style="width: 20%">
                            </td>
                        </tr>
                        <tr>
                            <td align="right" style="width: 40%;">
                                Discount(Rs.)
                            </td>
                            <td align="center" style="width: 2%;">
                                :
                            </td>
                            <td align="right" style="width: 38%; padding-right: 10px;">
                                <asp:Label ID="lbldiscount" runat="server" Style="font-weight: 700">Discount</asp:Label>
                            </td>
                            <td style="width: 20%">
                            </td>
                        </tr>
                        <tr>
                            <td align="right" style="width: 40%;">
                                Tax Incl. Subtotal(Rs.)
                            </td>
                            <td align="center" style="width: 2%;">
                                :
                            </td>
                            <td align="right" style="width: 38%; padding-right: 10px;">
                                <asp:Label ID="lbltaxicludsubtotal" runat="server" Style="font-weight: 700">lbltaxicludsubtotal</asp:Label>
                            </td>
                            <td style="width: 20%">
                            </td>
                        </tr>
                        <tr>
                            <td align="right" style="width: 40%;">
                                Delivery(Rs.)
                            </td>
                            <td align="center" style="width: 2%;">
                                :
                            </td>
                            <td align="right" style="width: 38%; padding-right: 10px;">
                                <asp:Label ID="lbldelivery" runat="server" Style="font-weight: 700">0.00</asp:Label>
                            </td>
                            <td style="width: 20%">
                            </td>
                        </tr>
                        <tr>
                            <td align="right" style="width: 40%;">
                                Tax Incl. Total(Rs.)
                            </td>
                            <td align="center" style="width: 2%;">
                                :
                            </td>
                            <td align="right" style="width: 38%; padding-right: 10px;">
                                <asp:Label ID="lbltaxincludtotal" runat="server" Style="font-weight: 700">lbltaxincludtotal</asp:Label>
                            </td>
                            <td style="width: 20%">
                            </td>
                        </tr>
                        <tr>
                            <td align="center" colspan="4" style="width: 100%;">
                                <asp:Label ID="lblsubpointcaption" runat="server">Points</asp:Label>:
                                <asp:Label ID="lbltotalPoints" runat="server" Style="font-weight: 700">0.000</asp:Label>
                            </td>
                        </tr>
                        <tr>
                            <td align="left" colspan="4" style="width: 100%;">
                                In Words:
                                <asp:Label ID="lbAmtWords" runat="server" Font-Bold="True" Font-Size="7pt"></asp:Label>
                            </td>
                        </tr>
                    </table>
                </td>
                <td align="left" style="width: 35%;">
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
                <td align="center" colspan="3">
                    <asp:Label ID="lblmsg" ForeColor="Red" runat="server" Font-Bold="true" EnableViewState="false"></asp:Label>
                    <br />
                </td>
            </tr>
            <tr>
                <td align="left" colspan="3" style="width: 100%;">
                    <table cellpadding="0" cellspacing="0" width="100%" style="font-size: 8pt;">
                        <tr>
                            <td style="width: 100%; border: 1px solid black;">
                                <asp:GridView ID="grdINVOICEOLD" runat="server" AutoGenerateColumns="false" Width="100%"
                                    HeaderStyle-CssClass="tdhead" OnRowDataBound="grdINVOICEOLD_RowDataBound" GridLines="Both"
                                    OnRowCommand="grdINVOICEOLD_RowCommand">
                                    <Columns>
                                        <asp:TemplateField HeaderText="SKU No.">
                                            <ItemTemplate>
                                                <asp:Label ID="lblpcode" runat="server" Text='<%# Eval("pcode")%>'></asp:Label>
                                            </ItemTemplate>
                                            <ItemStyle HorizontalAlign="Left" />
                                        </asp:TemplateField>
                                        <asp:TemplateField HeaderText="Product Name">
                                            <ItemTemplate>
                                                <asp:Label ID="lblpname" runat="server" Text='<%# Eval("pname")%>'></asp:Label>
                                                <asp:HiddenField ID="hdMPOID" runat="server" Value='<%# Eval("mpoid")%>' />
                                                <asp:HiddenField ID="hdRMPOID" runat="server" Value='<%# Eval("RMPOID")%>' />
                                                <asp:HiddenField ID="hdPID" runat="server" Value='<%# Eval("ProductID")%>' />
                                            </ItemTemplate>
                                            <ItemStyle HorizontalAlign="Left" />
                                        </asp:TemplateField>
                                        <asp:TemplateField HeaderText="Shipped Qty.">
                                            <ItemTemplate>
                                                <asp:Label ID="lblshipqty" runat="server" Text='<%# Eval("shipqty")%>'></asp:Label>
                                            </ItemTemplate>
                                            <ItemStyle HorizontalAlign="Center" />
                                        </asp:TemplateField>
                                        <asp:TemplateField HeaderText="Returned">
                                            <ItemTemplate>
                                                <asp:Label ID="lblReturned" runat="server" Text="0"></asp:Label>
                                                <%--   <asp:Label ID="lblReturned" runat="server" Text='<%# Eval("shipqty")%>'></asp:Label>--%>
                                            </ItemTemplate>
                                            <ItemStyle HorizontalAlign="Center" />
                                        </asp:TemplateField>
                                        <asp:TemplateField HeaderText="Return">
                                            <ItemTemplate>
                                                <asp:TextBox ID="txtretrn" runat="server" Width="50px">0</asp:TextBox>
                                                <cc1:FilteredTextBoxExtender ID="FilteredTextBoxExtender4" runat="server" TargetControlID="txtretrn"
                                                    ValidChars="0123456789">
                                                </cc1:FilteredTextBoxExtender>
                                            </ItemTemplate>
                                            <ItemStyle HorizontalAlign="Center" />
                                        </asp:TemplateField>
                                        <asp:TemplateField HeaderText="Unit">
                                            <ItemTemplate>
                                                <asp:Label ID="lblpieces" runat="server" Text='<%# Eval("Piece")%>'></asp:Label>
                                            </ItemTemplate>
                                            <ItemStyle HorizontalAlign="Center" />
                                        </asp:TemplateField>
                                        <asp:TemplateField HeaderText="Points">
                                            <ItemTemplate>
                                                <asp:Label ID="lblpoints" runat="server" Text='<%# Eval("points","{0:f}")%>'></asp:Label>
                                            </ItemTemplate>
                                            <ItemStyle HorizontalAlign="Right" />
                                        </asp:TemplateField>
                                        <asp:TemplateField HeaderText="Total Points">
                                            <ItemTemplate>
                                                <asp:Label ID="lbltotalpoints" runat="server" Text='<%# Eval("totalpoits","{0:f}")%>'></asp:Label>
                                            </ItemTemplate>
                                            <ItemStyle HorizontalAlign="Right" />
                                        </asp:TemplateField>
                                        <asp:TemplateField HeaderText="Offer Price">
                                            <ItemTemplate>
                                                <asp:Label ID="lblofferprice" runat="server" Text='<%# Eval("offerprice","{0:f}")%>'></asp:Label>
                                            </ItemTemplate>
                                            <ItemStyle HorizontalAlign="Right" />
                                        </asp:TemplateField>
                                        <asp:TemplateField HeaderText="Discount">
                                            <ItemTemplate>
                                                <asp:Label ID="lblTotalDiscount" runat="server" Text='<%# Eval("TotalDiscount","{0:f}")%>'></asp:Label>
                                            </ItemTemplate>
                                            <ItemStyle HorizontalAlign="Right" />
                                        </asp:TemplateField>
                                        <asp:TemplateField HeaderText="Tax Incl. DP">
                                            <ItemTemplate>
                                                <asp:Label ID="lbltotaldp" runat="server" Text='<%# Eval("totaldp", "{0:f}")%>'></asp:Label>
                                                <asp:HiddenField ID="hddp" runat="server" Value='<%# Eval("dp")%>' />
                                            </ItemTemplate>
                                            <ItemStyle HorizontalAlign="Right" />
                                        </asp:TemplateField>
                                        <asp:TemplateField HeaderText="Tax Amt.">
                                            <ItemTemplate>
                                                <asp:Label ID="lbltaxamt" runat="server" Text='<%# Eval("taxamt","{0:f}")%>'></asp:Label>
                                            </ItemTemplate>
                                            <ItemStyle HorizontalAlign="Right" />
                                        </asp:TemplateField>
                                        <asp:TemplateField HeaderText="Amount">
                                            <ItemTemplate>
                                                <strong>
                                                    <asp:Label ID="lblsubtotaldp" runat="server" Text='<%# Eval("totaldp", "{0:f}")%>'></asp:Label></strong>
                                            </ItemTemplate>
                                            <ItemStyle HorizontalAlign="Right" />
                                        </asp:TemplateField>
                                        <asp:TemplateField HeaderText="Return">
                                            <ItemTemplate>
                                                <asp:ImageButton ID="imageUpdate" runat="server" Width="30px" Height="30px" ToolTip="Return"
                                                    CommandArgument='<%# Container.DataItemIndex %>' CommandName="Return" ImageUrl="~/images/UpdateQuantity.png" />
                                            </ItemTemplate>
                                            <ItemStyle HorizontalAlign="Center" />
                                        </asp:TemplateField>
                                    </Columns>
                                </asp:GridView>
                            </td>
                        </tr>
                        <tr>
                            <td align="center">
                            </td>
                        </tr>
                        <tr>
                            <td align="center">
                                <table width="100%" id="tabreverse" runat="server" visible="false">
                                    <tr>
                                        <td align="left" style="height: 25px; padding-left: 20px;">
                                            <strong>RETURN DETAILS</strong>
                                        </td>
                                    </tr>
                                    <tr>
                                        <td style="width: 100%;">
                                            <asp:GridView ID="grdNewInvoiceRETURN" runat="server" AutoGenerateColumns="false"
                                                Width="100%" HeaderStyle-CssClass="tdhead" OnRowCommand="grdNewInvoiceRETURN_RowCommand"
                                                OnRowDataBound="grdNewInvoiceRETURN_RowDataBound" OnRowDeleting="grdNewInvoiceRETURN_RowDeleting">
                                                <Columns>
                                                    <asp:TemplateField HeaderText="SKU No.">
                                                        <ItemTemplate>
                                                            <asp:Label ID="lblslno" runat="server" Text='<%# Eval("SNo")%>' Visible="false"></asp:Label>
                                                            <asp:Label ID="lblpcode" runat="server" Text='<%# Eval("pcode")%>'></asp:Label>
                                                            <asp:Label ID="lblpid" runat="server" Visible="false" Text='<%# Eval("pid")%>'></asp:Label>
                                                        </ItemTemplate>
                                                        <ItemStyle HorizontalAlign="Left" />
                                                    </asp:TemplateField>
                                                    <asp:TemplateField HeaderText="Product Name">
                                                        <ItemTemplate>
                                                            <asp:Label ID="lblpname" runat="server" Text='<%# Eval("pname")%>'></asp:Label>
                                                        </ItemTemplate>
                                                        <ItemStyle HorizontalAlign="Left" />
                                                    </asp:TemplateField>
                                                    <asp:TemplateField HeaderText="Return">
                                                        <ItemTemplate>
                                                            <asp:TextBox ID="txtretrn" runat="server" Width="50px" AutoPostBack="true" Text='<%# Eval("qty")%>'
                                                                ReadOnly="true"></asp:TextBox>
                                                            <cc1:FilteredTextBoxExtender ID="FilteredTextBoxExtender4" runat="server" TargetControlID="txtretrn"
                                                                ValidChars="0123456789">
                                                            </cc1:FilteredTextBoxExtender>
                                                            <asp:HiddenField ID="hdsppedqty" runat="server" Value='<%# Eval("sppedqty")%>' />
                                                        </ItemTemplate>
                                                        <ItemStyle HorizontalAlign="Center" />
                                                    </asp:TemplateField>
                                                    <asp:TemplateField HeaderText="Unit">
                                                        <ItemTemplate>
                                                            <asp:Label ID="lblpieces" runat="server" Text='<%# Eval("Piece")%>'></asp:Label>
                                                        </ItemTemplate>
                                                        <ItemStyle HorizontalAlign="Center" />
                                                    </asp:TemplateField>
                                                    <asp:TemplateField HeaderText="Points">
                                                        <ItemTemplate>
                                                            <asp:Label ID="lblpoints" runat="server" Text='<%# Eval("points","{0:f}")%>'></asp:Label>
                                                        </ItemTemplate>
                                                        <ItemStyle HorizontalAlign="Right" />
                                                    </asp:TemplateField>
                                                    <asp:TemplateField HeaderText="Total Points">
                                                        <ItemTemplate>
                                                            <asp:Label ID="lbltotalpoints" runat="server" Text='<%# Eval("totalpoints","{0:f}")%>'></asp:Label>
                                                        </ItemTemplate>
                                                        <ItemStyle HorizontalAlign="Right" />
                                                    </asp:TemplateField>
                                                    <asp:TemplateField HeaderText="Offer Price">
                                                        <ItemTemplate>
                                                            <asp:Label ID="lblofferprice" runat="server" Text='<%# Eval("offerprice","{0:f}")%>'></asp:Label>
                                                        </ItemTemplate>
                                                        <ItemStyle HorizontalAlign="Right" />
                                                    </asp:TemplateField>
                                                    <asp:TemplateField HeaderText="Discount">
                                                        <ItemTemplate>
                                                            <asp:Label ID="lblTotalDiscount" runat="server" Text='<%# Eval("TotalDiscount","{0:f}")%>'></asp:Label>
                                                        </ItemTemplate>
                                                        <ItemStyle HorizontalAlign="Right" />
                                                    </asp:TemplateField>
                                                    <asp:TemplateField HeaderText="Tax Incl. DP">
                                                        <ItemTemplate>
                                                            <asp:Label ID="lbltotaldp" runat="server" Text='<%# Eval("totaldp", "{0:f}")%>'></asp:Label>
                                                        </ItemTemplate>
                                                        <ItemStyle HorizontalAlign="Right" />
                                                    </asp:TemplateField>
                                                    <asp:TemplateField HeaderText="Tax Amt.">
                                                        <ItemTemplate>
                                                            <%# Eval("taxamt")%>
                                                        </ItemTemplate>
                                                        <ItemStyle HorizontalAlign="Right" />
                                                    </asp:TemplateField>
                                                    <asp:TemplateField HeaderText="Amount">
                                                        <ItemTemplate>
                                                            <strong>
                                                                <asp:Label ID="lblsubtotaldp" runat="server" Text='<%# Eval("totaldp", "{0:f}")%>'></asp:Label></strong>
                                                        </ItemTemplate>
                                                        <ItemStyle HorizontalAlign="Right" />
                                                    </asp:TemplateField>
                                                    <asp:TemplateField HeaderText="Delete">
                                                        <ItemTemplate>
                                                            <asp:ImageButton ID="imgbtn" runat="server" Height="30" ImageUrl="~/images/Remove_icon.png"
                                                                OnClientClick="return confirm('Are you sure want to Remove this product?');"
                                                                CommandName="Delete" CommandArgument='<%#Eval("pid") %>' />
                                                        </ItemTemplate>
                                                        <ItemStyle HorizontalAlign="Center" />
                                                    </asp:TemplateField>
                                                </Columns>
                                            </asp:GridView>
                                        </td>
                                    </tr>
                                    <tr>
                                        <td align="center">
                                        </td>
                                    </tr>
                                    <tr>
                                        <td>
                                            <table width="100%">
                                                <tr>
                                                    <td align="left" style="width: 40%;">
                                                        <table cellpadding="0" cellspacing="0" width="100%" style="border: 1px solid back;
                                                            font-size: 8pt; font-family: Verdana;">
                                                            <thead style="border: 1px solid back;">
                                                                <tr>
                                                                    <td colspan="4" align="center">
                                                                        <strong>Tax Totals </strong>
                                                                    </td>
                                                                </tr>
                                                                <tr>
                                                                    <td colspan="4">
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
                                                        <table width="100%">
                                                            <tr>
                                                                <td align="right" style="padding: 0 30px 0 0;">
                                                                    Total Return
                                                                    <asp:Label ID="lblsubpointcaptionR" runat="server">Points</asp:Label>:
                                                                    <asp:Label ID="lbltotalPointsR" runat="server" Style="font-weight: 700">0.000</asp:Label>
                                                                    <asp:HiddenField ID="h1discountR" runat="server" />
                                                                    <asp:HiddenField ID="h2totalfootR" runat="server" />
                                                                    <asp:HiddenField ID="h3finaltotalR" runat="server" />
                                                                </td>
                                                            </tr>
                                                            <tr>
                                                                <td align="right">
                                                                    <br />
                                                                    <asp:TextBox ID="txtcomment" runat="server" Height="50px" TextMode="MultiLine" Width="80%"
                                                                        placeholder="Please enter return note"></asp:TextBox>
                                                                </td>
                                                            </tr>
                                                        </table>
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
                                                                    <asp:Label ID="lblSubTotalR" runat="server" Visible="true" Style="font-weight: 700">SubTotal</asp:Label>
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
                                                                    <asp:Label ID="lbldiscountR" runat="server" Style="font-weight: 700">Discount</asp:Label>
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
                                                                    <asp:Label ID="lbltaxicludsubtotalR" runat="server" Style="font-weight: 700">lbltaxicludsubtotal</asp:Label>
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
                                                                    <asp:Label ID="lbldeliveryR" runat="server" Style="font-weight: 700">0.00</asp:Label>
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
                                                                    <asp:Label ID="lbltaxincludtotalR" runat="server" Style="font-weight: 700">lbltaxincludtotal</asp:Label>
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
                                                        <asp:Label ID="lbAmtWordsR" runat="server" Font-Bold="True" Font-Size="7pt"></asp:Label>
                                                        .<br />
                                                    </td>
                                                </tr>
                                                <tr>
                                                    <td colspan="3" align="center">
                                                        <asp:ImageButton ID="ii" runat="server" ImageUrl="~/Images/but_submit1.gif" OnClientClick="return confirm('Are you sure want to Return this product?');"
                                                            OnClick="ii_Click" />
                                                        &nbsp;<asp:ImageButton ID="btncancel" runat="server" CausesValidation="False" ImageUrl="~/Images/but_cancel.gif"
                                                            ToolTip="Cancel" OnClick="btncancel_Click" />
                                                    </td>
                                                </tr>
                                            </table>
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
                    <br />
                </td>
            </tr>
        </tbody>
    </table>
    </form>
    </div>
</body>
</html>
