<%@ Page Language="C#" AutoEventWireup="true" CodeFile="MemberInvoice.aspx.cs" Inherits="sftware_AdminPanel_MemberInvoice" %>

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
        body
        {
            color: Black;
        }
        .table th
        {
            font-weight: normal;
        }
        ul.amounts li
        {
            border: 0px;
            background-color: White;
        }
        .table-striped tbody > tr:nth-child(odd) > td, .table-striped tbody > tr:nth-child(odd) > th
        {
            background-color: White;
        }
        .table th, .table td
        {
            border-top: 1px dotted #ddd;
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
        .aline
        {
            text-align: right;
        }
        .aline2
        {
            text-align: right;
            font-weight: bold;
        }
        .aline1
        {
            text-align: center;
        }
        .aline11
        {
            text-align: center;
        }
    </style>
    <table id="printT" border="0" style="padding-top: 20px;" cellpadding="0" cellspacing="0"
        width="100%">
        <tr>
            <td bgcolor="White">
                <br />
                <br />
                <br />
                <table id="challan" cellpadding="0" cellspacing="0" runat="server" visible="true"
                    align="center" width="95%">
                    <tr>
                        <td style="width: 100%; padding-left: 2px; padding-right: 5px;" align="center" bgcolor="White">
                            <table width="100%" cellpadding="0" cellspacing="0">
                                <tbody>
                                    <tr>
                                        <td colspan="4">
                                            <img src="../images/logo.png" style="height: 50px; padding: 13px 0px 20px 12px;" />
                                        </td>
                                    </tr>
                                    <tr>
                                        <td align="center" colspan="4" style="border-bottom: black 1px solid; border-top: black 1px solid;
                                            padding-top: 5px; padding-bottom: 5px">
                                            <span style="font-size: 20px;">RETAIL/TAX INVOICE</span>
                                        </td>
                                    </tr>
                                    <tr>
                                        <td colspan="2" align="center" style="border-bottom: black 1px solid; padding-top: 5px;
                                            padding-bottom: 4px;">
                                            <span style="font-size: 18px;">Buyer/Shipping Address</span>
                                        </td>
                                        <td colspan="2" align="center" style="border-bottom: black 1px solid; border-left: black 1px solid;
                                            padding-top: 5px; padding-bottom: 4px;">
                                            <span style="font-size: 18px;">Sender Return To Address (R T O)</span>
                                        </td>
                                    </tr>
                                    <tr>
                                        <td align="left" colspan="2" style="border-right: 1px solid black; padding-top: 5px;">
                                            <span style="font-size: 14px;">
                                                <asp:Label ID="lblcustomername1" runat="server"></asp:Label>,&nbsp; </span>
                                        </td>
                                        <td colspan="2" align="left" style="width: 50%; padding-top: 5px;">
                                            <span style="font-size: 14px; padding-left: 10px"> Hicofi</span>
                                        </td>
                                    </tr>
                                    <tr>
                                        <td align="left" colspan="2" style="border-right: 1px solid black; width: 50%; height: 20px">
                                            <span style="font-size: 14px;">
                                                <asp:Label ID="lbladdress1" runat="server"></asp:Label>&nbsp; </span>
                                        </td>
                                        <td colspan="2" align="left" style="width: 50%;">
                                            <span style="font-size: 14px; padding-left: 10px;"> Biswas Good health Co.
B-43,&nbsp; </span>
                                        </td>
                                    </tr>
                                    <tr>
                                        <td align="left" colspan="2" style="border-right: 1px solid black; width: 50%;">
                                            <span style="font-size: 14px;">
                                                <asp:Label ID="lbldist" runat="server" Text=""></asp:Label><%--<asp:Label ID="lblpincode"
                                                    runat="server" Text=""></asp:Label>--%>
                                            </span>
                                        </td>
                                        <td colspan="2" align="left" style="width: 50%;">
                                            <span style="font-size: 14px; padding-left: 10px;"> DSIDC Complex,
Kalyanpuri, Delhi-110091, </span>
                                        </td>
                                    </tr>
                                    <tr>
                                        <td align="left" colspan="2" style="border-right: 1px solid black; width: 50%;">
                                            <span style="font-size: 14px;">
                                                <asp:Label ID="lblsate" runat="server" Text=""></asp:Label>
                                            </span>
                                        </td>
                                        <td colspan="2" align="left" style="width: 50%;">
                                            <span style="font-size: 14px; padding-left: 10px;">Ph: 044 - 49011111 </span>
                                        </td>
                                    </tr>
                                    <tr>
                                        <td colspan="2" align="left" style="border-right: 1px solid black; width: 50%;">
                                            <span style="font-size: 14px;">Mobile -
                                                <asp:Label ID="lblmobile" runat="server" Text=""></asp:Label>
                                            </span>
                                        </td>
                                        <td colspan="2" align="left" style="width: 50%;">
                                            <span style="font-size: 14px; padding-left: 10px;">e-mail : mail@kjlife.in
                                            </span>
                                        </td>
                                    </tr>
                                    <tr>
                                        <td align="left" colspan="2" style="border-right: 1px solid black; width: 50%;">
                                            <span style="font-size: 14px; padding-left: 5px;"></span>
                                        </td>
                                        <td colspan="2" align="left" style="width: 50%;">
                                            <span style="font-size: 14px; padding-left: 10px;">VAT TIN: 29751252694</span>
                                        </td>
                                    </tr>
                                    <tr>
                                        <td colspan="2" style="border-right: 1px solid black; width: 50%;">
                                            <span style="font-size: 9pt; padding-left: 5px;"></span>
                                        </td>
                                        <td colspan="2" align="left" style="width: 50%;">
                                            <span style="font-size: 14px; padding-left: 5px;"></span>
                                        </td>
                                    </tr>
                                    <tr>
                                        <td colspan="2" style="border-right: 1px solid black; border-bottom: 1px solid black;
                                            width: 50%; height: 20px">
                                            <span style="font-size: 9pt; padding-left: 5px; font-weight: bold"></span>
                                        </td>
                                        <td colspan="2" style="border-bottom: 1px solid black; width: 50%; height: 20px">
                                            <span style="font-size: 9pt; padding-left: 5px; font-weight: bold"></span>
                                        </td>
                                    </tr>
                                    <tr>
                                        <td style="height: 19px; border-right-style: dotted; border-left: 1px solid black;
                                            border-bottom: 1px solid black;" width="25%">
                                            <span style="font-size: 9pt; padding-left: 5px;">INVOICE No.</span>
                                        </td>
                                        <td style="height: 19px; border-bottom: 1px solid black; border-right: 1px solid black;"
                                            width="25%">
                                            <span style="font-size: 9pt; color: #000000; font-family: Tahoma; padding-left: 5px">
                                                <asp:Label ID="lblinvoiceno1" runat="server"></asp:Label>
                                            </span>
                                        </td>
                                        <td style="height: 19px; border-right-style: dotted; border-bottom: 1px solid black;"
                                            width="25%">
                                            <span style="font-size: 9pt; padding-left: 5px;">Buyer Order NO. </span>
                                        </td>
                                        <td style="height: 19px; border-bottom: 1px solid black; border-right: 1px solid black;"
                                            width="25%">
                                            <span style="font-size: 9pt; color: #000000; font-family: Tahoma; padding-left: 5px">
                                                <asp:Label ID="lblorderno1" runat="server"></asp:Label>
                                            </span>
                                        </td>
                                    </tr>
                                    <tr>
                                        <td style="height: 19px; border-right-style: dotted; border-left: 1px solid black;
                                            border-bottom: 1px solid black;" width="25%">
                                            <span style="font-size: 9pt; padding-left: 5px;">INVOICE Date</span>
                                        </td>
                                        <td style="height: 19px; border-bottom: 1px solid black; border-right: 1px solid black;"
                                            width="25%">
                                            <span style="font-size: 9pt; color: #000000; font-family: Tahoma; padding-left: 5px">
                                                <asp:Label ID="lblinvoicedate1" runat="server"></asp:Label>
                                            </span>
                                        </td>
                                        <td style="height: 19px; border-right-style: dotted; border-bottom: 1px solid black;"
                                            width="25%">
                                            <span style="font-size: 9pt; color: #000000; padding-left: 5px;">Dispatch Date </span>
                                        </td>
                                        <td style="height: 19px; border-bottom: 1px solid black; border-right: 1px solid black;"
                                            width="25%">
                                            <span style="font-size: 9pt; color: #000000; font-family: Tahoma; padding-left: 5px">
                                                <asp:Label ID="lbldispatchdate1" runat="server"></asp:Label>
                                            </span>
                                        </td>
                                    </tr>
                                    <tr>
                                        <td style="height: 19px; border-right-style: dotted; border-left: 1px solid black;
                                            border-bottom: 1px solid black;" width="25%;">
                                            <span style="font-size: 9pt; padding-left: 5px;">Mode/Term Of Payment</span>
                                        </td>
                                        <td style="height: 19px; border-bottom: 1px solid black; border-right: 1px solid black;"
                                            width="25%">
                                            <span style="font-size: 9pt; color: #000000; font-family: Tahoma; padding-left: 5px">
                                                <asp:Label ID="lblmod1" runat="server"></asp:Label>
                                            </span>
                                        </td>
                                        <td style="height: 19px; border-right-style: dotted; border-bottom: 1px solid black;"
                                            width="25%;">
                                            <span style="font-size: 9pt; padding-left: 5px;">Dispatch Mode </span>
                                        </td>
                                        <td style="height: 19px; border-bottom: 1px solid black; border-right: 1px solid black;"
                                            width="25%">
                                            <span style="font-size: 9pt; color: #000000; font-family: Tahoma; padding-left: 5px">
                                                <asp:Label ID="Label1" runat="server"></asp:Label>
                                            </span>
                                        </td>
                                    </tr>
                                    <tr>
                                        <td colspan="4">
                                            <br />
                                            <br />
                                        </td>
                                    </tr>
                                    <tr>
                                        <td colspan="4" align="center" width="100%" style="font-family: Arial; font-size: 9pt;"
                                            valign="top">
                                            <asp:GridView ID="GridView2" Width="100%" runat="server" AutoGenerateColumns="false"
                                                OnRowDataBound="GridView2_RowDataBound" ShowFooter="true">
                                                <Columns>
                                                    <asp:TemplateField HeaderText="Sl.No.">
                                                        <ItemTemplate>
                                                            <asp:Label ID="Se" runat="server" Text='<%# Getno1() %>'></asp:Label>
                                                        </ItemTemplate>
                                                        <ItemStyle CssClass="aline11" />
                                                    </asp:TemplateField>
                                                    <asp:TemplateField HeaderText="Description Of Goods">
                                                        <ItemTemplate>
                                                            <asp:Label ID="Label2" runat="server" Text='<%# Eval("Categoryname") %>'></asp:Label>-
                                                            <asp:Label ID="lbltotBV1" runat="server" Text='<%#Eval("mrp","{0:f}") %>'></asp:Label></span>
                                                        </ItemTemplate>
                                                        <FooterTemplate>
                                                            Total</FooterTemplate>
                                                        <ItemStyle CssClass="aline1" />
                                                        <FooterStyle CssClass="aline1" HorizontalAlign="Right" />
                                                    </asp:TemplateField>
                                                    <asp:TemplateField HeaderText="Quantity">
                                                        <ItemTemplate>
                                                            <asp:Label ID="lblqty" runat="server" Text='<%#Eval("quantity","{0:0}") %>'></asp:Label>
                                                        </ItemTemplate>
                                                        <ItemStyle CssClass="aline1" HorizontalAlign="Center" />
                                                    </asp:TemplateField>
                                                    <asp:TemplateField HeaderText="Rate">
                                                        <ItemTemplate>
                                                            <asp:Label ID="lbltotBV" runat="server" Text='<%#Eval("mrp","{0:f}") %>'></asp:Label>
                                                        </ItemTemplate>
                                                        <ItemStyle CssClass="aline1" HorizontalAlign="Right" />
                                                    </asp:TemplateField>
                                                    <%--<asp:TemplateField HeaderText="Per">
                                                        <ItemTemplate>
                                                            <asp:Label ID="lbltotBV2" runat="server" Text="Nos"></asp:Label>
                                                        </ItemTemplate>
                                                        <ItemStyle CssClass="aline" HorizontalAlign="Right" />
                                                    </asp:TemplateField>--%>
                                                    <asp:TemplateField HeaderText="Total Amount">
                                                        <ItemTemplate>
                                                            <asp:Label ID="lblDepaosit" runat="server" Text='<%# Eval("ta","{0:f}")%>'></asp:Label>
                                                        </ItemTemplate>
                                                        <FooterTemplate>
                                                            <img src="../img/indian-rupee.png" style="height: 15px; width: 12px" /><asp:Label
                                                                ID="lbltotalamount" runat="server" Text="Total Amount"></asp:Label>
                                                        </FooterTemplate>
                                                        <ItemStyle CssClass="aline1" HorizontalAlign="Right" />
                                                        <FooterStyle CssClass="aline1" HorizontalAlign="Right" />
                                                    </asp:TemplateField>
                                                </Columns>
                                                <RowStyle CssClass="repOdd" />
                                                <SelectedRowStyle Font-Bold="True" />
                                                <PagerStyle CssClass="repPage" ForeColor="DarkViolet" HorizontalAlign="Center" />
                                                <HeaderStyle CssClass="repHeader" />
                                                <AlternatingRowStyle CssClass="repEven" />
                                            </asp:GridView>
                                        </td>
                                    </tr>
                                    <tr>
                                        <td colspan="4">
                                            <tr id="Tr2" runat="server">
                                                <td colspan="4" style="height: 15px; text-align: left; padding-left: 5px;" align="left">
                                                    Amount Payable(In Words) :
                                                    <asp:Label ID="lbAmtWords1" runat="server" Font-Size="10pt"></asp:Label>
                                                    *
                                                </td>
                                            </tr>
                                        </td>
                                    </tr>
                                    <tr>
                                        <td colspan="4" style="display: none;">
                                            <table cellpadding="0" cellspacing="0" width="100%">
                                                <tr>
                                                    <td align="right" style="width: 50%; padding-right: 50px; height: 21px; border-bottom: Black 1px solid;
                                                        border-right: black 1px solid;">
                                                    </td>
                                                    <td align="left" style="padding-left: 50px; height: 21px; border-bottom: Black 1px solid;">
                                                    </td>
                                                </tr>
                                            </table>
                                        </td>
                                    </tr>
                                    <tr>
                                        <td colspan="3">
                                        </td>
                                    </tr>
                                    <tr style="width: 100%;">
                                        <td colspan="4" style="width: 100%;">
                                            <table cellpadding="0" cellspacing="0" style="width: 100%; height: 60px;">
                                                <tr>
                                                    <td align="left" style="font-size: 9pt; font-family: Tahoma; width: 50%; padding-left: 5px;"
                                                        valign="top">
                                                    </td>
                                                    <td align="right" style="padding-right: 40px" valign="Bottom">
                                                        <%-- <img src="../images/logo.png" style="height: 100px; width: 150px; padding-right: 25px;" />--%>
                                                    </td>
                                                </tr>
                                            </table>
                                        </td>
                                    </tr>
                                    <tr>
                                        <td colspan="3" valign="top" align="left" style="padding-left: 5px">
                                            <p style="font-size: 11pt; font-family: Tahoma;">
                                                Terms And Condition :</p>
                                            <p style="padding: 0px 0px 5px; margin: 0px; font-size: 10pt; line-height: 15px;">
                                                1. Order will dispatch on payment realization only
                                                <br />
                                                <span id="s1" runat="server" visible="false">2. your order will dispatch by courier</span>
                                                <br />
                                                <span id="s2" runat="server" visible="false">2. you can pick the product from any strore point on showing order PIN</span>
                                                <br />
                                                <span id="s3" runat="server" visible="false">3. Disclose order PIN only after assurance of the product availability at that
                                                    store point</span>
                                                <br />
                                                <span id="s4" runat="server" visible="false">4. you can reset the order PIN before delivery</span>
                                                <br />
                                                <br />
                                            </p>
                                        </td>
                                        <td align="right">
                                            <%--<img src="../img/logoooo.png" style="height: 100px; width: 150px;  padding-right: 25px;"  />--%>
                                        </td>
                                    </tr>
                                    <tr>
                                        <td colspan="4" style="text-align: center; border-bottom: 1px solid black; border-top: 1px solid black;
                                            padding-top: 5px; padding-top: 5px">
                                            <span style="font-family: Papyrus; font-size: 16px;">This is Computer generated invoice.
                                                No Signature required </span>
                                        </td>
                                    </tr>
                                </tbody>
                            </table>
                        </td>
                    </tr>
                </table>
                <table id="saleionvoice" cellpadding="0" cellspacing="0" runat="server" visible="true"
                    align="center" width="95%">
                    <tr>
                        <td style="width: 100%;" align="center" bgcolor="White">
                            <table width="100%" cellpadding="0" cellspacing="0">
                                <tbody>
                                    <tr>
                                        <td colspan="4">
                                            <img src="../images/logo.png" style="height: 50px; padding: 13px 0px 20px 12px;" />
                                        </td>
                                    </tr>
                                    <tr>
                                        <td align="center" colspan="4" style="border-bottom: black 1px solid; border-top: 1px solid black;
                                            padding-top: 5px; padding-bottom: 5px">
                                            <span style="font-size: 20px;">SALES ORDER</span>
                                        </td>
                                    </tr>
                                    <tr>
                                        <td colspan="2" align="center" style="border-bottom: black 1px solid; padding-top: 5px;
                                            padding-bottom: 4px;">
                                            <span style="font-size: 18px;">Buyer/Shipping Address</span>
                                        </td>
                                        <td colspan="2" align="center" style="border-bottom: black 1px solid; border-left: black 1px solid;
                                            padding-top: 5px; padding-bottom: 4px;">
                                            <span style="font-size: 18px;">Sender Return To Address (R T O)</span>
                                        </td>
                                    </tr>
                                    <tr>
                                        <td align="left" colspan="2" style="border-right: 1px solid black; height: 10px;
                                            padding-top: 5px;">
                                            <span style="font-size: 14px;">
                                                <asp:Label ID="lblcustomername" runat="server"></asp:Label>,&nbsp; </span>
                                        </td>
                                        <td colspan="2" align="left" style="width: 50%; height: 10px; padding-top: 5px;">
                                            <span style="font-size: 14px; padding-left: 10px"> Hicofi.</span>
                                        </td>
                                    </tr>
                                    <tr>
                                        <td align="left" colspan="2" style="border-right: 1px solid black; width: 50%; height: 10px;">
                                            <span style="font-size: 14px;">
                                                <asp:Label ID="lbladdress" runat="server"></asp:Label>&nbsp; </span>
                                        </td>
                                        <td colspan="2" align="left" style="width: 50%; height: 10px;">
                                            <span style="font-size: 14px; padding-left: 10px;">No. 12 Srinivasa Nagar, Rajiv Gandhi
                                                Salai, &nbsp; </span>
                                        </td>
                                    </tr>
                                    <tr>
                                        <td align="left" colspan="2" style="border-right: 1px solid black; width: 50%; height: 10px;">
                                            <span style="font-size: 14px;">
                                                <asp:Label ID="lbldist1" runat="server" Text=""></asp:Label>
                                            </span>
                                        </td>
                                        <td colspan="2" align="left" style="width: 50%; height: 10px;">
                                            <span style="font-size: 14px; padding-left: 10px;">Perengudi, Chennai - 600096, Tamil
                                                Nadu </span>
                                        </td>
                                    </tr>
                                    <tr>
                                        <td align="left" colspan="2" style="border-right: 1px solid black; width: 50%; height: 10px;">
                                            <span style="font-size: 14px;">
                                                <asp:Label ID="lblstate1" runat="server" Text=""></asp:Label>
                                            </span>
                                        </td>
                                        <td colspan="2" align="left" style="width: 50%; height: 10px;">
                                            <span style="font-size: 14px; padding-left: 10px;">Ph: 044 - 49011111 </span>
                                        </td>
                                    </tr>
                                    <tr>
                                        <td colspan="2" align="left" style="border-right: 1px solid black; width: 50%; height: 10px;">
                                            <span style="font-size: 14px;">Mobile:
                                                <asp:Label ID="lblmobile1" runat="server" Text=""></asp:Label>
                                            </span>
                                        </td>
                                        <td colspan="2" align="left" style="width: 50%; height: 10px;">
                                            <span style="font-size: 14px; padding-left: 10px;">e-mail : info@mydivinenoni.com</span>
                                        </td>
                                    </tr>
                                    <tr>
                                        <td colspan="2" style="border-right: 1px solid black; width: 50%;">
                                            <span style="font-size: 9pt; padding-left: 10px; font-weight: bold"></span>
                                        </td>
                                        <td colspan="2" align="left" style="width: 50%;">
                                            <span style="font-size: 9pt; padding-left: 7px;"></span>
                                        </td>
                                    </tr>
                                    <tr>
                                        <td colspan="2" style="border-right: 1px solid black; height: 10px; width: 50%; height: 20px">
                                            <span style="font-size: 9pt; padding-left: 5px; font-weight: bold"></span>
                                        </td>
                                        <td colspan="2" style="width: 50%; height: 20px">
                                            <span style="font-size: 9pt; padding-left: 5px; font-weight: bold"></span>
                                        </td>
                                    </tr>
                                    <tr>
                                        <td style="height: 10px; border-right-style: dotted; border-left: 1px solid black;
                                            border-top: 1px solid black; border-bottom: 1px solid black;" width="25%;">
                                            <span style="font-size: 9pt; padding-left: 5px;">INVOICE No.</span>
                                        </td>
                                        <td style="height: 19px; border-bottom: 1px solid black; border-top: 1px solid black;"
                                            width="25%">
                                            <span style="font-size: 9pt; color: #000000; font-family: Tahoma; padding-left: 5px">
                                                <asp:Label ID="lblinvoiceNo" runat="server"></asp:Label>
                                            </span>
                                        </td>
                                        <td style="height: 19px; border-right-style: dotted; border-bottom: 1px solid black;
                                            border-top: 1px solid black; border-left: 1px solid black;" width="25%;">
                                            <span style="font-size: 9pt; padding-left: 5px;">Buyer Order NO. </span>
                                        </td>
                                        <td style="height: 19px; border-bottom: 1px solid black; border-top: 1px solid black;
                                            border-right: 1px solid black;" width="25%">
                                            <span style="font-size: 9pt; color: #000000; font-family: Tahoma; padding-left: 5px">
                                                <asp:Label ID="lblorderno" runat="server"></asp:Label>
                                            </span>
                                        </td>
                                    </tr>
                                    <tr>
                                        <td style="height: 19px; border-right-style: dotted; border-left: 1px solid black;
                                            border-bottom: 1px solid black;" width="25%;">
                                            <span style="font-size: 9pt; padding-left: 5px;">INVOICE Date</span>
                                        </td>
                                        <td style="height: 19px; border-bottom: 1px solid black;" width="25%">
                                            <span style="font-size: 9pt; color: #000000; font-family: Tahoma; padding-left: 5px">
                                                <asp:Label ID="lblinvoicedate" runat="server"></asp:Label>
                                            </span>
                                        </td>
                                        <td style="height: 19px; border-right-style: dotted; border-bottom: 1px solid black;
                                            border-left: 1px solid black;" width="25%;">
                                            <span style="font-size: 9pt; padding-left: 5px;">Dispatch Date </span>
                                        </td>
                                        <td style="height: 19px; border-bottom: 1px solid black; border-right: 1px solid black;"
                                            width="25%">
                                            <span style="font-size: 9pt; color: #000000; font-family: Tahoma; padding-left: 5px">
                                                <asp:Label ID="lbldispatchdate" runat="server"></asp:Label>
                                            </span>
                                        </td>
                                    </tr>
                                    <tr>
                                        <td style="height: 19px; border-right-style: dotted; border-left: 1px solid black;
                                            border-bottom: 1px solid black;" width="25%;">
                                            <span style="font-size: 9pt; padding-left: 5px;">Mode/Term Of Payment</span>
                                        </td>
                                        <td style="height: 19px; border-bottom: 1px solid black;" width="25%">
                                            <span style="font-size: 9pt; color: #000000; font-family: Tahoma; padding-left: 5px">
                                                <asp:Label ID="lblmop" runat="server"></asp:Label>
                                            </span>
                                        </td>
                                        <td style="height: 19px; border-right-style: dotted; border-bottom: 1px solid black;
                                            border-left: 1px solid black;" width="25%;">
                                            <span style="font-size: 9pt; padding-left: 5px;">Dispatch Mode </span>
                                        </td>
                                        <td style="height: 19px; border-bottom: 1px solid black; border-right: 1px solid black;"
                                            width="25%">
                                            <span style="font-size: 9pt; color: #000000; font-family: Tahoma; padding-left: 5px">
                                                <asp:Label ID="Label3" runat="server"></asp:Label>
                                            </span>
                                        </td>
                                    </tr>
                                    <tr>
                                        <td colspan="4">
                                            <br />
                                            <br />
                                        </td>
                                    </tr>
                                    <tr>
                                        <td colspan="4" align="center" width="100%" style="font-family: Arial; font-size: 9pt;"
                                            valign="top">
                                            <asp:GridView ID="GridView1" Width="100%" runat="server" AutoGenerateColumns="false"
                                                OnRowDataBound="GridView1_RowDataBound" ShowFooter="true" OnSelectedIndexChanged="GridView1_SelectedIndexChanged">
                                                <Columns>
                                                    <asp:TemplateField HeaderText="Sl.No.">
                                                        <ItemTemplate>
                                                            <asp:Label ID="Se" runat="server" Text='<%# Getno() %>'></asp:Label>
                                                        </ItemTemplate>
                                                        <ItemStyle CssClass="aline11" />
                                                    </asp:TemplateField>
                                                    <asp:TemplateField HeaderText="Description Of Goods">
                                                        <ItemTemplate>
                                                            <asp:Label ID="Label2" runat="server" Text='<%# Eval("categoryname") %>'></asp:Label>-
                                                            <asp:Label ID="lbltotBV1" runat="server" Text='<%#Eval("mrp","{0:f}") %>'></asp:Label></span>
                                                        </ItemTemplate>
                                                        <FooterTemplate>
                                                            Total</FooterTemplate>
                                                        <ItemStyle CssClass="aline1" />
                                                        <FooterStyle CssClass="aline1" HorizontalAlign="Right" />
                                                    </asp:TemplateField>
                                                    <asp:TemplateField HeaderText="Quantity">
                                                        <ItemTemplate>
                                                            <asp:Label ID="lblqty" runat="server" Text='<%#Eval("quantity","{0:0}") %>'></asp:Label>
                                                        </ItemTemplate>
                                                        <ItemStyle CssClass="aline1" HorizontalAlign="Right" />
                                                    </asp:TemplateField>
                                                    <asp:TemplateField HeaderText="Rate">
                                                        <ItemTemplate>
                                                            <asp:Label ID="lbltotBV" runat="server" Text='<%#Eval("mrp","{0:f}") %>'></asp:Label>
                                                        </ItemTemplate>
                                                        <ItemStyle CssClass="aline1" HorizontalAlign="Right" />
                                                    </asp:TemplateField>
                                                    <%--<asp:TemplateField HeaderText="Per">
                                                        <ItemTemplate>
                                                            <asp:Label ID="lbltotBV2" runat="server" Text="Nos"></asp:Label>
                                                        </ItemTemplate>
                                                        <ItemStyle CssClass="aline1" HorizontalAlign="Right" />
                                                    </asp:TemplateField>--%>
                                                    <asp:TemplateField HeaderText="Total Amount">
                                                        <ItemTemplate>
                                                            <asp:Label ID="lblDepaosit" runat="server" Text='<%# Eval("ta","{0:f}")%>'></asp:Label>
                                                        </ItemTemplate>
                                                        <FooterTemplate>
                                                            <img src="../img/indian-rupee.png" style="height: 15px; width: 12px" /><asp:Label
                                                                ID="lbltotalamount" runat="server" Text="Total Amount"></asp:Label>
                                                        </FooterTemplate>
                                                        <ItemStyle CssClass="aline1" HorizontalAlign="Right" />
                                                        <FooterStyle CssClass="aline1" HorizontalAlign="Right" />
                                                    </asp:TemplateField>
                                                </Columns>
                                                <RowStyle CssClass="repOdd" />
                                                <SelectedRowStyle Font-Bold="True" />
                                                <PagerStyle CssClass="repPage" ForeColor="DarkViolet" HorizontalAlign="Center" />
                                                <HeaderStyle CssClass="repHeader" />
                                                <AlternatingRowStyle CssClass="repEven" />
                                            </asp:GridView>
                                        </td>
                                    </tr>
                                    <tr>
                                        <td colspan="3">
                                            <tr id="Tr1" runat="server">
                                                <td colspan="4" style="height: 15px; text-align: left; padding-left: 5px;" align="left">
                                                    Amount Payable(In Words) :
                                                    <asp:Label ID="lblAmtWOrd" runat="server" Font-Size="10pt"></asp:Label>
                                                    *
                                                </td>
                                            </tr>
                                        </td>
                                    </tr>
                                    <tr>
                                        <td colspan="4" style="display: none;">
                                            <table cellpadding="0" cellspacing="0" width="100%">
                                                <tr>
                                                    <td align="right" style="width: 50%; padding-right: 50px; height: 21px; border-bottom: Black 1px solid;
                                                        border-right: black 1px solid;">
                                                    </td>
                                                    <td align="left" style="padding-left: 50px; height: 21px; border-bottom: Black 1px solid;">
                                                    </td>
                                                </tr>
                                            </table>
                                        </td>
                                    </tr>
                                    <tr>
                                        <td colspan="4">
                                        </td>
                                    </tr>
                                    <tr style="width: 100%;">
                                        <td colspan="4" style="width: 100%;">
                                            <table cellpadding="0" cellspacing="0" style="width: 100%; height: 60px;">
                                                <tr>
                                                    <td align="left" style="font-size: 9pt; font-family: Tahoma; width: 50%; padding-left: 5px;"
                                                        valign="top">
                                                    </td>
                                                    <td align="right" style="padding-right: 40px" valign="Bottom">
                                                        <%--Reciever Signature--%>
                                                        <%--  <img src="../images/logo.png" style="height: 100px; width: 150px; padding-right: 25px;" />--%>
                                                    </td>
                                                </tr>
                                            </table>
                                            <%-- <hr style="border: 1px solid #000000; width: 100%; background-color: #000000" />--%>
                                        </td>
                                    </tr>
                                    <tr>
                                        <td colspan="3" valign="top" align="left" style="padding-left: 5px">
                                            <p style="font-size: 11pt; font-family: Tahoma;">
                                                Terms And Condition :</p>
                                            <p style="padding: 0px 0px 5px; margin: 0px; font-size: 10pt; line-height: 15px;">
                                                 1. Order will dispatch on payment realization only
                                                <br />
                                                <span id="Span1" runat="server" visible="false">2. your order will dispatch by courier</span>
                                                <br />
                                                <span id="Span2" runat="server" visible="false">2. you can pick the product from any strore point on showing order PIN</span>
                                                <br />
                                                <span id="Span3" runat="server" visible="false">3. Disclose order PIN only after assurance of the product availability at that
                                                    store point</span>
                                                <br />
                                                <span id="Span4" runat="server" visible="false">4. you can reset the order PIN before delivery</span>
                                                <br />
                                            </p>
                                        </td>
                                        <td align="right">
                                            <%--<img src="../img/logoooo.png" style="height: 100px;width: 150px; padding-right: 25px;"/>--%>
                                        </td>
                                    </tr>
                                    <tr>
                                        <td colspan="4" style="text-align: center; border-bottom: 1px solid black; border-top: 1px solid black;
                                            padding-top: 5px; padding-top: 5px">
                                            <span style="font-family: Papyrus; font-size: 16px;">This is Computer generated invoice.
                                                No Signature required </span>
                                        </td>
                                    </tr>
                                </tbody>
                            </table>
                        </td>
                    </tr>
                </table>
            </td>
        </tr>
        <tr>
            <td align="center" style="height: 22px;">
                <input id="p" class="button" type="button" value="Print" style="width: 75px" onclick="javascript:return PriT()" />
            </td>
        </tr>
    </table>
    </form>
</body>
</html>
