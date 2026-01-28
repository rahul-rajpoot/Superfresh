<%@ Page Language="C#" AutoEventWireup="true" CodeFile="print_ReceivingNoteDetails.aspx.cs"
    Inherits="HO_print_print_ReceivingNoteDetails" %>

<%@ Register Src="../../UserControls/JqueryReferences.ascx" TagName="JqueryReferences"
    TagPrefix="uc1" %>
<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
    <uc1:JqueryReferences ID="JqueryReferences1" runat="server" />
    <style type="text/css">
        .style1
        {
            height: 53px;
            width: 14%;
        }
        .style2
        {
            height: 46px;
            width: 14%;
        }
        .style3
        {
            height: 52px;
            width: 14%;
        }
        .style4
        {
            width: 14%;
        }
        .style7
        {
            height: 15px;
        }
        .style8
        {
            height: 15px;
            width: 14%;
        }
        .style9
        {
            height: 9px;
            width: 14%;
        }
        .style10
        {
            height: 9px;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
    <div>
        <table border="0" cellpadding="0" cellspacing="0" width="100%">
            <tr>
                <td align="center">
                    <table border="0" cellpadding="0" cellspacing="0" width="100%" style="text-align: center;">
                        <tr>
                            <td align="center">
                                <table id="printT" class="infoTable" style="width: 100%; box-shadow: inset 0px 0px 8px #90B6D8;
                                    border-radius: 10px;">
                                    <tr>
                                        <td align="center" style="width: 20%;">
                                            <table width="100%">
                                                <tr>
                                                    <td align="left" style="padding-left: 15px;">
                                                        <asp:Image ID="conpanylogo" runat="server" Width="100px" Height="60px" />
                                                    </td>
                                                </tr>
                                            </table>
                                        </td>
                                        <td align="left" style="width: 50%;">
                                            <table width="100%">
                                                <tr>
                                                    <td align="left" rowspan="4">
                                                        &nbsp;
                                                    </td>
                                                </tr>
                                            </table>
                                        </td>
                                        <td align="left" style="width: 30%;">
                                            <table width="100%" style="height: 70px;">
                                                <tr>
                                                    <td align="left" style="width: 30%">
                                                        PO Number
                                                    </td>
                                                    <td align="center" style="width: 5%">
                                                        :
                                                    </td>
                                                    <td align="left" style="width: 65%">
                                                        <asp:Label ID="lblponumber" runat="server">N/A</asp:Label>
                                                    </td>
                                                </tr>
                                                <tr>
                                                    <td align="left" style="width: 30%">
                                                        PO Date
                                                    </td>
                                                    <td align="center" style="width: 5%">
                                                        :
                                                    </td>
                                                    <td align="left" style="width: 65%">
                                                        <asp:Label ID="Label1" runat="server"></asp:Label>
                                                    </td>
                                                </tr>
                                                <tr>
                                                    <td align="left" style="width: 30%">
                                                        Required Date
                                                    </td>
                                                    <td align="center" style="width: 5%">
                                                        :
                                                    </td>
                                                    <td align="left" style="width: 65%">
                                                        <asp:Label ID="lblpodate" runat="server">N/A</asp:Label>
                                                    </td>
                                                </tr>
                                            </table>
                                        </td>
                                    </tr>
                                    <tr>
                                        <td colspan="3" align="center">
                                            <table width="100%">
                                                <thead>
                                                    <tr style="background: #DDDDD7; border: 1px solid #000000; height: 25px; font-weight: bold;">
                                                        <td align="left" style="border: 1px solid #000000;">
                                                            CONSIGNEE
                                                        </td>
                                                        <td align="left" style="border: 1px solid #000000;">
                                                            RECEIVING NOTE
                                                        </td>
                                                    </tr>
                                                </thead>
                                                <tbody>
                                                    <tr>
                                                        <td align="center" style="width: 30%;">
                                                            <table width="100%" style="height: 70px;">
                                                                <tr>
                                                                    <td align="left" style="width: 30%">
                                                                        Address
                                                                    </td>
                                                                    <td align="center" style="width: 5%">
                                                                        :
                                                                    </td>
                                                                    <td align="left" style="width: 65%">
                                                                        <table width="100%">
                                                                            <tr>
                                                                                <td align="left" style="width: 60%">
                                                                                    <asp:Label ID="lblcaddress" runat="server" Width="200px" Height="20px">N/A</asp:Label>
                                                                                </td>
                                                                                <td align="center" style="width: 50%">
                                                                                    <%--  <asp:CheckBox ID="cform" runat="server" Text="C Form" />--%>
                                                                                </td>
                                                                            </tr>
                                                                        </table>
                                                                    </td>
                                                                </tr>
                                                                <tr>
                                                                    <td align="left" style="width: 30%">
                                                                        Mobile
                                                                    </td>
                                                                    <td align="center" style="width: 5%">
                                                                        :
                                                                    </td>
                                                                    <td align="left" style="width: 65%">
                                                                        <asp:Label ID="lblCmobile" runat="server">N/A</asp:Label>
                                                                    </td>
                                                                </tr>
                                                                <tr>
                                                                    <td align="left" style="width: 30%">
                                                                        Email Id
                                                                    </td>
                                                                    <td align="center" style="width: 5%">
                                                                        :
                                                                    </td>
                                                                    <td align="left" style="width: 65%">
                                                                        <asp:Label ID="lblcemail" runat="server">N/A</asp:Label>
                                                                    </td>
                                                                </tr>
                                                                <tr>
                                                                    <td align="left" style="width: 30%">
                                                                        Fax
                                                                    </td>
                                                                    <td align="center" style="width: 5%">
                                                                        :
                                                                    </td>
                                                                    <td align="left" style="width: 65%">
                                                                        <asp:Label ID="lblcfax" runat="server">N/A</asp:Label>
                                                                    </td>
                                                                </tr>
                                                                <tr>
                                                                    <td align="left" style="width: 30%">
                                                                        Website
                                                                    </td>
                                                                    <td align="center" style="width: 5%">
                                                                        :
                                                                    </td>
                                                                    <td align="left" style="width: 65%">
                                                                        <asp:Label ID="lblcwebsite" runat="server">N/A</asp:Label>
                                                                    </td>
                                                                </tr>
                                                            </table>
                                                        </td>
                                                        <td align="left" style="width: 30%;">
                                                            <table width="100%" style="height: 70px;">
                                                                <tr>
                                                                    <td align="left" style="width: 30%">
                                                                        Receive Note No.
                                                                    </td>
                                                                    <td align="center" style="width: 5%">
                                                                        :
                                                                    </td>
                                                                    <td align="left" style="width: 65%">
                                                                        <asp:Label ID="lblReceiveNo" runat="server">N/A</asp:Label>
                                                                    </td>
                                                                </tr>
                                                                <tr>
                                                                    <td align="left" style="width: 30%">
                                                                        Receiving Date
                                                                    </td>
                                                                    <td align="center" style="width: 5%">
                                                                        :
                                                                    </td>
                                                                    <td align="left" style="width: 65%">
                                                                        <asp:Label ID="lblredate" runat="server">N/A</asp:Label>
                                                                    </td>
                                                                </tr>
                                                                <tr>
                                                                    <td align="left" style="width: 30%">
                                                                        PO Invoice No.
                                                                    </td>
                                                                    <td align="center" style="width: 5%">
                                                                        :
                                                                    </td>
                                                                    <td align="left" style="width: 65%">
                                                                        <asp:Label ID="lblinvoiceno" runat="server">N/A</asp:Label>
                                                                    </td>
                                                                </tr>
                                                                <tr>
                                                                    <td align="left" style="width: 30%">
                                                                        Print Date
                                                                    </td>
                                                                    <td align="center" style="width: 5%">
                                                                        :
                                                                    </td>
                                                                    <td align="left" style="width: 65%">
                                                                        <asp:Label ID="lblcurrentdate" runat="server">N/A</asp:Label>
                                                                    </td>
                                                                </tr>
                                                            </table>
                                                        </td>
                                                    </tr>
                                                </tbody>
                                            </table>
                                        </td>
                                    </tr>
                                    <tr>
                                        <td colspan="3" align="center">
                                            <table width="100%">
                                                <thead>
                                                    <tr style="background: #DDDDD7; border: 1px solid #000000; height: 25px; font-weight: bold;">
                                                        <td align="left" style="border: 1px solid #000000;">
                                                            Consignor Details
                                                        </td>
                                                        <td align="left" style="border: 1px solid #000000;">
                                                            Shipping Address
                                                        </td>
                                                    </tr>
                                                </thead>
                                                <tbody>
                                                    <tr>
                                                        <td align="center" style="width: 30%;">
                                                            <table width="100%" style="height: 70px;">
                                                                <tr>
                                                                    <td align="left" style="width: 30%;">
                                                                        Name
                                                                    </td>
                                                                    <td align="center" style="width: 5%">
                                                                        :
                                                                    </td>
                                                                    <td align="left" style="width: 65%;">
                                                                        <table width="100%">
                                                                            <tr>
                                                                                <td align="left" style="width: 60%">
                                                                                    <asp:Label ID="lblwarehousename" runat="server" Width="200px" Height="20px">N/A</asp:Label>
                                                                                </td>
                                                                                <td align="center" style="width: 50%">
                                                                                </td>
                                                                            </tr>
                                                                        </table>
                                                                    </td>
                                                                </tr>
                                                                <tr>
                                                                    <td align="left" style="width: 30%;">
                                                                        Address
                                                                    </td>
                                                                    <td align="center" style="width: 5%">
                                                                        :
                                                                    </td>
                                                                    <td align="left" style="width: 65%;">
                                                                        <asp:Label ID="Lblwaddress" runat="server">N/A</asp:Label>
                                                                    </td>
                                                                </tr>
                                                                <tr>
                                                                    <td align="left" style="width: 30%;">
                                                                        Contact No.
                                                                    </td>
                                                                    <td align="center" style="width: 5%">
                                                                        :
                                                                    </td>
                                                                    <td align="left" style="width: 65%;">
                                                                        <asp:Label ID="Lblwcontactno" runat="server">N/A</asp:Label>
                                                                    </td>
                                                                </tr>
                                                                <tr>
                                                                    <td align="left" style="width: 30%;">
                                                                        Fax
                                                                    </td>
                                                                    <td align="center" style="width: 5%">
                                                                        :
                                                                    </td>
                                                                    <td align="left" style="width: 65%;">
                                                                        <asp:Label ID="Lblwfax" runat="server">N/A</asp:Label>
                                                                    </td>
                                                                </tr>
                                                                <tr>
                                                                    <td align="left" style="width: 30%;">
                                                                        Email
                                                                    </td>
                                                                    <td align="center" style="width: 5%">
                                                                        :
                                                                    </td>
                                                                    <td align="left" style="width: 65%;">
                                                                        <asp:Label ID="Lblweamil" runat="server">N/A</asp:Label>
                                                                    </td>
                                                                </tr>
                                                            </table>
                                                        </td>
                                                        <td align="left" style="width: 30%;">
                                                            <table width="100%" style="height: 70px;">
                                                                <tr>
                                                                    <td align="left" style="width: 30%;">
                                                                        Name
                                                                    </td>
                                                                    <td align="center" style="width: 5%">
                                                                        :
                                                                    </td>
                                                                    <td align="left" style="width: 65%;">
                                                                        <asp:Label ID="Lblsname" runat="server">N/A</asp:Label>
                                                                    </td>
                                                                </tr>
                                                                <tr>
                                                                    <td align="left" style="width: 30%;">
                                                                        Address
                                                                    </td>
                                                                    <td align="center" style="width: 5%">
                                                                        :
                                                                    </td>
                                                                    <td align="left" style="width: 65%;">
                                                                        <asp:Label ID="Lblsaddress" runat="server">N/A</asp:Label>
                                                                    </td>
                                                                </tr>
                                                                <tr>
                                                                    <td align="left" style="width: 30%;">
                                                                        Contact No.
                                                                    </td>
                                                                    <td align="center" style="width: 5%">
                                                                        :
                                                                    </td>
                                                                    <td align="left" style="width: 65%;">
                                                                        <asp:Label ID="Lblscontactno" runat="server">N/A</asp:Label>
                                                                    </td>
                                                                </tr>
                                                                <tr>
                                                                    <td align="left" style="width: 30%;">
                                                                        Email
                                                                    </td>
                                                                    <td align="center" style="width: 5%">
                                                                        :
                                                                    </td>
                                                                    <td align="left" style="width: 65%;">
                                                                        <asp:Label ID="Lblemail" runat="server">N/A</asp:Label>
                                                                    </td>
                                                                </tr>
                                                                <tr>
                                                                    <td align="left" style="width: 30%">
                                                                    </td>
                                                                    <td align="center" style="width: 5%">
                                                                    </td>
                                                                    <td align="left" style="width: 65%">
                                                                    </td>
                                                                </tr>
                                                            </table>
                                                        </td>
                                                    </tr>
                                                </tbody>
                                            </table>
                                        </td>
                                    </tr>
                                    <tr>
                                        <td align="center" colspan="3">
                                            <br />
                                            <table id="tblStateGrid" runat="server" width="100%">
                                                <tr>
                                                    <td>
                                                        <asp:Repeater ID="StateGrid" runat="server" OnItemCommand="StateGrid_ItemCommand"
                                                            OnItemDataBound="StateGrid_ItemDataBound">
                                                            <HeaderTemplate>
                                                                <table id="tblDataTables" cellpadding="0" cellspacing="0" class="display format"
                                                                    style="width: 100%;">
                                                                    <thead>
                                                                        <tr>
                                                                            <th style="width: 30px; border-left: 1px solid black; border-right: 1px solid black;
                                                                                border-bottom: 1px solid black;">
                                                                                S.No.
                                                                            </th>
                                                                            <th style="width: 100px; border-right: 1px solid black; border-bottom: 1px solid black;">
                                                                                Category
                                                                            </th>
                                                                           <%-- <th style="width: 100px; border-right: 1px solid black; border-bottom: 1px solid black;">
                                                                                Sub Category
                                                                            </th>--%>
                                                                            <th style="width: 100px; border-right: 1px solid black; border-bottom: 1px solid black;">
                                                                                Product Name
                                                                            </th>
                                                                             <th style="width: 100px; border-right: 1px solid black; border-bottom: 1px solid black;">
                                                                              MRP
                                                                            </th>
                                                                            <th style="width: 100px; border-right: 1px solid black; border-bottom: 1px solid black;">
                                                                                Vendor Cost
                                                                            </th>
                                                                            <th style="width: 100px; border-right: 1px solid black; border-bottom: 1px solid black;">
                                                                                R.QTY
                                                                            </th>
                                                                            <th style="width: 100px; border-right: 1px solid black; border-bottom: 1px solid black;">
                                                                                Unit Type
                                                                            </th>
                                                                            <th style="width: 100px; border-right: 1px solid black; border-bottom: 1px solid black;">
                                                                                Total VC
                                                                            </th>
                                                                        </tr>
                                                                    </thead>
                                                            </HeaderTemplate>
                                                            <ItemTemplate>
                                                                <tr>
                                                                    <td style="width: 30px; border-left: 1px solid black; border-right: 1px solid black;
                                                                        border-bottom: 1px solid black;">
                                                                        <%# Container.ItemIndex + 1%>
                                                                    </td>
                                                                    <td align="left" style="width: 100px; border-right: 1px solid black; border-bottom: 1px solid black;">
                                                                        <asp:Label ID="Lblstorename" runat="server" Text='<%# Eval("categoryname")%>'></asp:Label>
                                                                    </td>
                                                                  <%--  <td align="left" style="width: 100px; border-right: 1px solid black; border-bottom: 1px solid black;">
                                                                        <asp:Label ID="Lblcntctprson" runat="server" Text='<%# Eval("scatname")%>'></asp:Label>
                                                                    </td>--%>
                                                                    <td align="left" style="width: 100px; border-right: 1px solid black; border-bottom: 1px solid black;">
                                                                        <asp:Label ID="lblproductname" runat="server" Text='<%# Eval("Pname")%>'></asp:Label>
                                                                    </td>
                                                                    <td align="right" style="width: 100px; border-right: 1px solid black; border-bottom: 1px solid black;">
                                                                        <asp:Label ID="lblmrp" runat="server" Text='<%# Eval("MRP","{0:f}") %>'></asp:Label>
                                                                    </td>
                                                                    <td align="right" style="width: 100px; border-right: 1px solid black; border-bottom: 1px solid black;">
                                                                        <asp:Label ID="lblVCost" runat="server" Text='<%# Eval("Vendorcost","{0:f}") %>'></asp:Label>
                                                                    </td>
                                                                    <td align="right" style="width: 50px; border-right: 1px solid black; border-bottom: 1px solid black;">
                                                                        <asp:Label ID="lblQTY" runat="server" Text='<%# Eval("QTY") %>'></asp:Label>
                                                                    </td>
                                                                    <td align="center" style="width: 100px; border-right: 1px solid black; border-bottom: 1px solid black;">
                                                                        <asp:Label ID="lblunit" runat="server" Text='<%# Eval("u_code") %>'></asp:Label>
                                                                    </td>
                                                                    <td align="right" style="width: 100px; border-right: 1px solid black; border-bottom: 1px solid black;">
                                                                        <asp:Label ID="lbltotaovencost" runat="server" Text='<%# Eval("totalVC","{0:f}") %>'></asp:Label>
                                                                    </td>
                                                                </tr>
                                                            </ItemTemplate>
                                                            <FooterTemplate>
                                                                </tbody> </table>
                                                            </FooterTemplate>
                                                        </asp:Repeater>
                                                    </td>
                                                </tr>
                                                <tr>
                                                    <td style="height: 30px;">
                                                        <table id="FIELDSET1" runat="server" style="width: 100%;">
                                                            <tr>
                                                                <td align="center" width="100%">
                                                                    <table width="100%">
                                                                        <tr>
                                                                            <td align="left" style="width: 65%; border: 1px solid black;">
                                                                                <table id="Table2" cellpadding="0" cellspacing="0" runat="server" style="width: 100%;
                                                                                    font-family: Verdana; font-size: x-small;">
                                                                                    <tr>
                                                                                        <td align="right" class="style8">
                                                                                        </td>
                                                                                        <td align="left" class="style7">
                                                                                            <strong>Term &amp; Condition </strong>
                                                                                        </td>
                                                                                    </tr>
                                                                                    <tr>
                                                                                        <td align="right" class="style1">
                                                                                            &nbsp;
                                                                                        </td>
                                                                                        <td align="left" style="height: 53px">
                                                                                            <asp:Label ID="txtTerms" runat="server" TextMode="MultiLine"></asp:Label>
                                                                                        </td>
                                                                                    </tr>
                                                                                    <tr>
                                                                                        <td align="right" class="style2">
                                                                                        </td>
                                                                                        <td align="left" style="height: 46px">
                                                                                        </td>
                                                                                    </tr>
                                                                                    <tr>
                                                                                        <td align="right" class="style9">
                                                                                        </td>
                                                                                        <td align="left" class="style10">
                                                                                            <strong>Remark </strong>
                                                                                        </td>
                                                                                    </tr>
                                                                                    <tr>
                                                                                        <td align="right" class="style3">
                                                                                            <span style="color: Red;">
                                                                                        </td>
                                                                                        <td align="left" style="height: 52px">
                                                                                            <asp:Label ID="txtremark" runat="server" TextMode="MultiLine"></asp:Label>
                                                                                        </td>
                                                                                    </tr>
                                                                                    <tr>
                                                                                        <td align="right" class="style4">
                                                                                        </td>
                                                                                        <td align="left">
                                                                                            NB : E &amp; O. E.
                                                                                        </td>
                                                                                    </tr>
                                                                                </table>
                                                                            </td>
                                                                            <td align="right" style="width: 35%;">
                                                                                <table id="TB1" cellpadding="0" cellspacing="0" runat="server" style="width: 100%;
                                                                                    font-family: Verdana; font-size: x-small; border: 1px solid black;">
                                                                                    <tr style="border-top: 1px solid #4DA7C4;">
                                                                                        <td align="right" style="width: 61%; height: 25px; border-right: 1px solid black;
                                                                                            border-bottom: 1px solid black;">
                                                                                            <strong>Sub Totall</strong>
                                                                                        </td>
                                                                                        <td align="left" axis="left" style="width: 3%; border-right: 1px solid black; border-bottom: 1px solid black;">
                                                                                            :
                                                                                        </td>
                                                                                        <td align="right" colspan="2" style="width: 18%; border-bottom: 1px solid black;">
                                                                                            <asp:Label ID="lblSubT" runat="server" Text="0.00"></asp:Label>
                                                                                        </td>
                                                                                    </tr>
                                                                                    <tr>
                                                                                        <td align="right" style="width: 61%; height: 25px; border-right: 1px solid black;
                                                                                            border-bottom: 1px solid black;">
                                                                                            <asp:Label ID="lblDiscountmsg" runat="server" ForeColor="Red" EnableViewState="false"></asp:Label>
                                                                                            <strong>(-) Discount(%)</strong>
                                                                                        </td>
                                                                                        <td style="width: 3%; border-right: 1px solid black; border-bottom: 1px solid black;"
                                                                                            axis="left" align="left;">
                                                                                            :
                                                                                        </td>
                                                                                        <td align="left" style="width: 20%; border-bottom: 1px solid black;">
                                                                                            <asp:Label ID="txtdiscount" runat="server" MaxLength="5" Width="75px" Enabled="False">0</asp:Label>
                                                                                        </td>
                                                                                        <td align="right" style="border-bottom: 1px solid black;">
                                                                                            <asp:Label ID="lblDiscount" runat="server" Width="72px">0.00</asp:Label>
                                                                                        </td>
                                                                                    </tr>
                                                                                    <tr>
                                                                                        <td align="right" style="width: 61%; height: 25px; border-right: 1px solid black;
                                                                                            border-bottom: 1px solid black;">
                                                                                            <strong>(+) Taxes</strong>
                                                                                        </td>
                                                                                        <td align="left" axis="left" style="width: 3%; border-right: 1px solid black; border-bottom: 1px solid black;">
                                                                                            :
                                                                                        </td>
                                                                                        <td align="left" style="width: 20%; border-right: 1px solid black; border-bottom: 1px solid black;">
                                                                                            <asp:Label ID="lblTaxHead" runat="server"></asp:Label>
                                                                                        </td>
                                                                                        <td align="right" style="border-bottom: 1px solid black;">
                                                                                            <asp:Label ID="lblTax" runat="server" Text="0.00"></asp:Label>
                                                                                        </td>
                                                                                    </tr>
                                                                                    <tr>
                                                                                        <td align="right" style="width: 61%; height: 25px; border-right: 1px solid black;
                                                                                            border-bottom: 1px solid black;">
                                                                                            <strong style="color: Blue;">Total Net&nbsp; </strong>
                                                                                        </td>
                                                                                        <td style="width: 3%; border-right: 1px solid black; border-bottom: 1px solid black;"
                                                                                            axis="left" align="left">
                                                                                            :
                                                                                        </td>
                                                                                        <td align="right" colspan="2" style="width: 18%; border-bottom: 1px solid black;">
                                                                                            <asp:Label ID="lbltotalnet" runat="server" Width="71px">0.00</asp:Label>
                                                                                        </td>
                                                                                    </tr>
                                                                                    <tr>
                                                                                        <td align="right" style="width: 61%; height: 25px; border-right: 1px solid black;
                                                                                            border-bottom: 1px solid black;">
                                                                                            <strong>Handling Charge&nbsp; </strong>
                                                                                        </td>
                                                                                        <td style="width: 3%; border-right: 1px solid black; border-bottom: 1px solid black;"
                                                                                            axis="left" align="left">
                                                                                            :
                                                                                        </td>
                                                                                        <td style="width: 20%; border-right: 1px solid black; border-bottom: 1px solid black;">
                                                                                            <asp:Label ID="lblOldHandling" runat="server" Text="0.00"></asp:Label>
                                                                                        </td>
                                                                                        <td align="right" colspan="1" style="width: 18%; border-bottom: 1px solid black;">
                                                                                            <asp:Label ID="lblhandling" runat="server" Width="71px" Enabled="False">0.00</asp:Label>
                                                                                        </td>
                                                                                    </tr>
                                                                                    <tr>
                                                                                        <td align="right" style="width: 61%; height: 25px; border-right: 1px solid black;
                                                                                            border-bottom: 1px solid black;">
                                                                                            <strong>Price Adjustment&nbsp; </strong>
                                                                                        </td>
                                                                                        <td style="width: 3%; border-right: 1px solid black; border-bottom: 1px solid black;"
                                                                                            axis="left" align="left">
                                                                                            :
                                                                                        </td>
                                                                                        <td align="left" style="width: 20%; border-bottom: 1px solid black;">
                                                                                            &nbsp;
                                                                                        </td>
                                                                                        <td align="right" style="border-bottom: 1px solid black;">
                                                                                            <asp:Label ID="sign" runat="server"></asp:Label>
                                                                                            <asp:Label ID="lbladjust" runat="server" Text="0.00"></asp:Label>
                                                                                        </td>
                                                                                    </tr>
                                                                                    <tr>
                                                                                        <td align="right" style="width: 61%; height: 25px; border-right: 1px solid black;">
                                                                                        </td>
                                                                                        <td style="width: 3%; border-right: 1px solid black;" axis="left" align="left">
                                                                                        </td>
                                                                                        <td align="right" colspan="2">
                                                                                        </td>
                                                                                    </tr>
                                                                                    <tr>
                                                                                        <td align="right" style="width: 61%; height: 25px; border-right: 1px solid black;">
                                                                                            <strong>Grand Total</strong>
                                                                                        </td>
                                                                                        <td style="width: 3%; border-right: 1px solid black;" axis="left" align="left">
                                                                                            :
                                                                                        </td>
                                                                                        <td align="right" colspan="2" style="width: 18%; color: Black;">
                                                                                            <asp:Label ID="lblGT" runat="server" Width="71px">0.00</asp:Label>
                                                                                        </td>
                                                                                    </tr>
                                                                                </table>
                                                                            </td>
                                                                        </tr>
                                                                    </table>
                                                                </td>
                                                            </tr>
                                                            <tr>
                                                                <td align="center">
                                                                    &nbsp;<asp:Label ID="lblMsg" runat="server" EnableViewState="false" ForeColor="#C00000"></asp:Label>
                                                                </td>
                                                            </tr>
                                                            <tr>
                                                                <td align="center">
                                                                    <asp:HiddenField ID="HiddenField1" runat="server" />
                                                                    <input id="p" onclick="javascript: window.print();" class="button" type="button"
                                                                        value="Print" />
                                                                </td>
                                                            </tr>
                                                        </table>
                                                    </td>
                                                </tr>
                                            </table>
                                            <br />
                                            <br />
                                        </td>
                                    </tr>
                                </table>
                            </td>
                        </tr>
                    </table>
                </td>
                <td>
                    &nbsp;
                </td>
            </tr>
        </table>
    </div>
    </form>
</body>
</html>
