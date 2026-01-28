<%@ Page Title="" Language="C#" MasterPageFile="~/BOL/Locmaster.master" AutoEventWireup="true" CodeFile="GenerateNSPDetails.aspx.cs" Inherits="BOA_GenerateNSPDetails" %>
<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="cc1" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
<script src="../js/uplodify/jquery.uploadify.js" type="text/javascript"></script>
    <link rel="stylesheet" href="../assets/data-tables/DT_bootstrap.css" />
    <link href="../assets/fancybox/source/jquery.fancybox.css" rel="stylesheet">
    <script src="../assets/chosen-bootstrap/chosen/chosen.jquery.min.js" type="text/javascript"></script>
    <link rel="stylesheet" type="text/css" href="../assets/chosen-bootstrap/chosen/chosen.css" />
    <link rel="stylesheet" type="text/css" href="../assets/uniform/css/uniform.default.css" />
    <link rel="stylesheet" type="text/css" href="../assets/jquery-ui/jquery-ui-1.10.1.custom.min.css" />
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
 
    <div id="main-content">
        <!-- BEGIN PAGE CONTAINER-->
        <div class="container-fluid" style="padding: 10px">
            <div class="row-fluid">
                <div class="span12">
                    <div class="widget">
                        <div>
                            <%--<img src="../images/logo.png" />--%>
                        </div>
                        <div style="padding: 8px">
                            <table width="100%">
                                <thead>
                                    <tr style="background: #DDDDD7; border: 1px solid #DDDDD7; height: 25px; font-weight: bold;">
                                        <td align="center">
                                            <span style="color: Red;">*</span>Consignor Details
                                        </td>
                                        <td align="center">
                                            <span style="color: Red;">*</span>Consignee Details
                                            <asp:Label ID="lblstatetsnmessage" ForeColor="Red" runat="server"></asp:Label>
                                        </td>
                                        <td align="center">
                                            <span style="color: Red;">*</span>Billing Address
                                        </td>
                                    </tr>
                                </thead>
                                <tbody>
                                    <tr>
                                        <td align="center" style="width: 30%;">
                                            <table width="100%" style="height: 70px;">
                                                <tr>
                                                    <td align="left" style="width: 30%">
                                                        <asp:DropDownList ID="ddlFromID" runat="server" Width="100px" Font-Size="10px" AutoPostBack="true">
                                                            <asp:ListItem> -- From --</asp:ListItem>
                                                            <asp:ListItem Value="4" Selected="True">Warehouse</asp:ListItem>
                                                            <asp:ListItem Value="0">PDP (B)</asp:ListItem>
                                                        </asp:DropDownList>
                                                    </td>
                                                    <td align="center" style="width: 5%">
                                                        :
                                                    </td>
                                                    <td align="left" style="width: 65%">
                                                        <asp:DropDownList ID="ddTware" runat="server" Font-Size="10px" Width="158px" 
                                                            AutoPostBack="true" onselectedindexchanged="ddTware_SelectedIndexChanged">
                                                        </asp:DropDownList>
                                                    </td>
                                                </tr>
                                                <tr>
                                                    <td align="left" style="width: 30%">
                                                        Contact Person
                                                    </td>
                                                    <td align="center" style="width: 5%">
                                                        :
                                                    </td>
                                                    <td align="left" style="width: 65%">
                                                        <asp:Label ID="lblwarenameT" runat="server">N/A</asp:Label>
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
                                                        <asp:Label ID="lblwaremobileT" runat="server">N/A</asp:Label>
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
                                                        <asp:Label ID="lblwareemailT" runat="server">N/A</asp:Label>
                                                    </td>
                                                </tr>
                                                <tr>
                                                    <td align="left" style="width: 30%">
                                                        Address
                                                    </td>
                                                    <td align="center" style="width: 5%">
                                                        :
                                                    </td>
                                                    <td align="left" style="width: 65%">
                                                        <asp:Label ID="lblwareHaddressT" runat="server">N/A</asp:Label>
                                                    </td>
                                                </tr>
                                            </table>
                                        </td>
                                        <td align="left" style="width: 30%;">
                                            <table width="100%" style="height: 70px;">
                                                <tr>
                                                    <td align="left" style="width: 30%">
                                                        <asp:Label ID="lblpdptype" runat="server">NSP</asp:Label>
                                                    </td>
                                                    <td align="center" style="width: 5%">
                                                        :
                                                    </td>
                                                    <td align="left" style="width: 65%">
                                                        <table width="100%">
                                                            <tr>
                                                                <td align="left" style="width: 60%">
                                                                    <asp:DropDownList ID="ddbranch" runat="server" Enabled="false" AutoPostBack="true"
                                                                        Font-Size="10px" Width="180px">
                                                                    </asp:DropDownList>
                                                                </td>
                                                                <td align="center" style="width: 50%">
                                                                    <asp:CheckBox ID="cform" runat="server" Text="F Form" AutoPostBack="True" 
                                                                        oncheckedchanged="cform_CheckedChanged" />
                                                                </td>
                                                            </tr>
                                                        </table>
                                                    </td>
                                                </tr>
                                                <tr>
                                                    <td align="left" style="width: 30%">
                                                        Contact Person
                                                    </td>
                                                    <td align="center" style="width: 5%">
                                                        :
                                                    </td>
                                                    <td align="left" style="width: 65%">
                                                        <asp:Label ID="lblbaranchc" runat="server">N/A</asp:Label>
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
                                                        <asp:Label ID="lblbranchmobile" runat="server">N/A</asp:Label>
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
                                                        <asp:Label ID="lblbranchEmail" runat="server">N/A</asp:Label>
                                                    </td>
                                                </tr>
                                                <tr>
                                                    <td align="left" style="width: 30%">
                                                        Address
                                                    </td>
                                                    <td align="center" style="width: 5%">
                                                        :
                                                    </td>
                                                    <td align="left" style="width: 65%">
                                                        <asp:Label ID="lblbranchAddress" runat="server">N/A</asp:Label>
                                                    </td>
                                                </tr>
                                            </table>
                                        </td>
                                        <td align="left" style="width: 30%;">
                                            <table width="100%" style="height: 100px;">
                                                <tr>
                                                    <td align="left" style="width: 30%">
                                                        Address
                                                    </td>
                                                    <td align="center" style="width: 5%">
                                                        :
                                                    </td>
                                                    <td align="left" style="width: 65%">
                                                        <asp:Label ID="txtbillingaddress" runat="server">Noni BioTech pvt. Ltd.<br />
                                                                                                              No. 12 Srinivasa Nagar,
                                                                                                                 Rajiv Gandhi Salai
                                                                                                                    Perengudi Chennai - 96
                                                                                                                        Tamil Nadu </asp:Label>
                                                    </td>
                                                </tr>
                                            </table>
                                        </td>
                                    </tr>
                                </tbody>
                            </table>
                        </div>
                    </div>
                </div>
            </div>
            <div class="row-fluid">
                <div class="span12">
                    <div class="widget" style="padding: 6px;">
                        <table cellpadding="0" cellspacing="0" width="100%" style="font-size: 8pt;">
                            <tr>
                                <td align="center">
                                    <asp:Repeater ID="GridView1" runat="server" OnItemDataBound="StateGrid_ItemDataBound">
                                        <HeaderTemplate>
                                            <table cellpadding="0" cellspacing="0" style="width: 100%; font-family: Verdana;
                                                font-size: 7pt;">
                                                <tr style="background-color: White; color: Black; height: 25px; border-bottom: 1px solid black;
                                                    border-left: 1px solid black;">
                                                    <td style="width: 5%; border-left: Black 1px solid; border-right: Black 1px solid;
                                                        border-bottom: 1px solid black; border-top: 1px solid black">
                                                        <span style="color: Black; padding-left: 5px;">Sl.No.</span>
                                                    </td>
                                                    <td style="width: 14%; border-left: Black 1px solid; border-right: Black 1px solid;
                                                        border-bottom: 1px solid black; border-top: 1px solid black">
                                                        <span style="color: Black; padding-left: 5px;">SKU No.</span>
                                                    </td>
                                                    <td style="border-right: Black 1px solid; border-bottom: 1px solid black; border-top: 1px solid black;
                                                        width: 20%;">
                                                        <span style="color: Black; padding-left: 4px">Product Name</span>
                                                    </td>
                                                    <td align="center" style="border-right: Black 1px solid; border-bottom: 1px solid black;
                                                        border-top: 1px solid black; width: 5%;">
                                                        <span style="color: Black; padding-right: 4px">Read Qty.</span>
                                                    </td>
                                                    <td align="center" style="border-right: Black 1px solid; border-bottom: 1px solid black;
                                                        border-top: 1px solid black; width: 5%;">
                                                        <span style="color: Black; padding-right: 4px">Accept Qty.</span>
                                                    </td>
                                                    <td align="right" style="border-right: Black 1px solid; border-bottom: 1px solid black;
                                                        border-top: 1px solid black; width: 5%;">
                                                        <span style="color: Black; padding-right: 4px">Unit</span>
                                                    </td>
                                                    <td align="right" style="border-right: Black 1px solid; border-bottom: 1px solid black;
                                                        border-top: 1px solid black; width: 5%;">
                                                        <span style="color: Black; padding-right: 4px">MRP</span>
                                                    </td>
                                                    <td align="center" style="border-right: Black 1px solid; border-bottom: 1px solid black;
                                                        border-top: 1px solid black; width: 8%;">
                                                        <span style="color: Black; padding-right: 4px">DP</span>
                                                    </td>
                                                    <%--  <td align="center" style="border-right: Black 1px solid; border-bottom: 1px solid black;
                                                    border-top: 1px solid black; width: 8%;">
                                                    <span style="color: Black; padding-right: 4px">DSP Commission</span>
                                                </td>--%>
                                                    <td align="center" style="border-right: Black 1px solid; border-bottom: 1px solid black;
                                                        border-top: 1px solid black; width: 8%;">
                                                        <span style="color: Black; padding-right: 4px">Tax Incl. DSP Price</span>
                                                    </td>
                                                    <td align="right" style="border-right: Black 1px solid; border-bottom: 1px solid black;
                                                        border-top: 1px solid black; width: 5%;">
                                                        <span style="color: Black; padding-right: 4px">Tax %</span>
                                                    </td>
                                                    <td align="center" style="width: 100px; border-bottom: 1px solid black; border-top: 1px solid black;
                                                        border-right: 1px solid black; width: 5%;">
                                                        <span style="color: Black;">Amount&nbsp;</span>
                                                    </td>
                                                    <td align="center" style="width: 100px; border-bottom: 1px solid black; border-top: 1px solid black;
                                                        border-right: 1px solid black; width: 5%;">
                                                        <span style="color: Black;">Status&nbsp;</span>
                                                    </td>
                                                </tr>
                                        </HeaderTemplate>
                                        <ItemTemplate>
                                            <tr style="height: 20px">
                                                <td style="padding-left: 7px; width: 5%; border-left: Black 1px solid; border-right: Black 1px solid;
                                                    border-bottom: Black 1px solid;">
                                                    <%# Container.ItemIndex + 1%>
                                                </td>
                                                <td style="padding-left: 7px; width: 14%; border-left: Black 1px solid; border-right: Black 1px solid;
                                                    border-bottom: Black 1px solid;">
                                                    <%# Eval("pcode")%>
                                                </td>
                                                <td align="left" style="border-right: Black 1px solid; width: 20%; border-bottom: Black 1px solid; padding:5px;">
                                                    <%# Eval("pname")%><asp:HiddenField ID="pid" runat="server" Value='<%# Eval("pid")%>' />
                                                </td>
                                                <td align="right" style="width: 5%; border-right: Black 1px solid; padding-right: 5px;
                                                    border-bottom: Black 1px solid;">
                                                    &nbsp;<%--<asp:Label ID="lblqty" Visible="false" runat="server" Text='<%# Eval("QTY")%>'></asp:Label>--%><asp:TextBox ID="lblqty" OnTextChanged="txtQTY_TextChanged" AutoPostBack="true" runat="server"
                                                        Width="50px" Text='<%# Eval("QTY")%>'></asp:TextBox>
                                                </td>
                                                <td align="right" style="width: 5%; border-right: Black 1px solid; padding-right: 5px;
                                                    border-bottom: Black 1px solid;">
                                                    &nbsp;<%--<asp:Label ID="lblqty" Visible="false" runat="server" Text='<%# Eval("QTY")%>'></asp:Label>--%><asp:TextBox ID="txtqty" Enabled="false" runat="server" Width="50px" Text='<%# Eval("QTY")%>'></asp:TextBox>
                                                </td>
                                                <td align="right" style="width: 5%; border-right: Black 1px solid; padding-right: 5px;
                                                    border-bottom: Black 1px solid;">
                                                    &nbsp;<asp:Label ID="lblunit" runat="server" Text='<%# Eval("Piece")%>'></asp:Label>
                                                </td>
                                                <td align="right" style="width: 5%; border-right: Black 1px solid; padding-right: 5px;
                                                    border-bottom: Black 1px solid;">
                                                    &nbsp;<asp:Label ID="lblMRP" runat="server" Text='<%# Eval("MRP","{0:f}")%>'></asp:Label>
                                                </td>
                                                <td align="right" style="width: 8%; border-right: Black 1px solid; padding-right: 5px;
                                                    border-bottom: Black 1px solid;">
                                                    &nbsp;<asp:Label ID="lblDP" runat="server" Text='<%# Eval("DP","{0:f}")%>'></asp:Label>
                                                </td>
                                                <%--<td align="right" style="width: 5%; border-right: Black 1px solid; padding-right: 5px;
                                                border-bottom: Black 1px solid;">
                                                &nbsp;<asp:Label ID="lblDmargin" runat="server" Text='<%# Eval("DSPCommission","{0:f}")%>'></asp:Label>
                                            </td>--%>
                                                <td align="right" style="border-right: Black 1px solid; padding-right: 5px; width: 8%;
                                                    border-bottom: Black 1px solid;">
                                                    <asp:Label ID="lblFP" runat="server" Text='<%# Eval("FP", "{0:f}")%>'></asp:Label>
                                                </td>
                                                <td align="right" style="width: 5%; border-right: Black 1px solid; padding-right: 5px;
                                                    border-bottom: Black 1px solid;">
                                                    &nbsp;<asp:Label ID="lbltax" runat="server" Text='<%# Eval("Taxrate","{0:f}") %>'></asp:Label>
                                                </td>
                                                <td align="right" style="width: 8%; border-right: Black 1px solid; border-bottom: Black 1px solid;">
                                                    <strong>
                                                        <asp:Label ID="lbltotalmrp" runat="server" Visible="false" Text='<%# Eval("MRPT", "{0:f}")%>'></asp:Label>
                                                        <asp:Label ID="lblsubtotalFp" runat="server" Text='<%# Eval("FPT", "{0:f}")%>'></asp:Label></strong>
                                                </td>
                                                <td align="Center" style="width: 8%; border-right: Black 1px solid; border-bottom: Black 1px solid;">
                                                    <strong>
                                                       <a href="#!" >Received</a> </strong>
                                                </td>
                                            </tr>
                                            <tr id="trcombo" runat="server">
                                                <td colspan="13" style="font-size: 10px;">
                                                    <asp:GridView ID="GridView2" AutoGenerateColumns="False" ForeColor="Green" ShowFooter="false"
                                                        ShowHeader="false" runat="server" Width="100%" CssClass="Gridview">
                                                        <Columns>
                                                            <asp:TemplateField HeaderText="Sl. No." HeaderStyle-HorizontalAlign="center">
                                                                <HeaderStyle />
                                                                <ItemStyle HorizontalAlign="left" Width="5%" />
                                                                <ItemTemplate>
                                                                    <asp:Label ID="Label1" runat="server" Text="<%# Container.DataItemIndex+1 %>"></asp:Label>.
                                                                </ItemTemplate>
                                                            </asp:TemplateField>
                                                            <asp:TemplateField HeaderText="SKU No." HeaderStyle-HorizontalAlign="Left">
                                                                <ItemStyle HorizontalAlign="Left" Width="13.9%" />
                                                                <ItemTemplate>
                                                                    <asp:Label ID="Gpcode" runat="server" Text='<%# Eval("pCode")%>'></asp:Label>
                                                                </ItemTemplate>
                                                                <ItemStyle />
                                                            </asp:TemplateField>
                                                            <asp:TemplateField HeaderText="Product Name" HeaderStyle-HorizontalAlign="Left">
                                                                <ItemStyle HorizontalAlign="Left" Width="19.9%" />
                                                                <ItemTemplate>
                                                                    <asp:Label ID="lbl1" runat="server" Text='<%# Eval("product")%>'></asp:Label>
                                                                </ItemTemplate>
                                                            </asp:TemplateField>
                                                            <asp:TemplateField HeaderText="Qty." HeaderStyle-HorizontalAlign="Left">
                                                                <ItemStyle HorizontalAlign="Right" Width="5%" />
                                                                <ItemTemplate>
                                                                    <%--<asp:Label ID="lbl2" runat="server" ForeColor="Green" Text='<%# Eval("quantity")%>'></asp:Label>--%>
                                                                    <asp:TextBox ID="txtqty" runat="server" Text='<%# Eval("quantity")%>'></asp:TextBox>
                                                                </ItemTemplate>
                                                            </asp:TemplateField>
                                                            <asp:TemplateField HeaderText="Unit" HeaderStyle-HorizontalAlign="Left">
                                                                <ItemStyle HorizontalAlign="Right" Width="5%" />
                                                                <ItemTemplate>
                                                                    <asp:Label ID="qt2" runat="server" ForeColor="Green" Text='<%# Eval("GUnit")%>'></asp:Label>
                                                                </ItemTemplate>
                                                            </asp:TemplateField>
                                                            <asp:TemplateField HeaderText="MRp" HeaderStyle-HorizontalAlign="Left">
                                                                <ItemStyle HorizontalAlign="right" Width="5%" />
                                                                <ItemTemplate>
                                                                    <asp:Label ID="GUnit" runat="server" Text='<%# Eval("GMRP","{0:f}")%>'></asp:Label>
                                                                </ItemTemplate>
                                                            </asp:TemplateField>
                                                            <asp:TemplateField HeaderText="Subs.Price" HeaderStyle-HorizontalAlign="Left">
                                                                <ItemStyle HorizontalAlign="Right" Width="8%" />
                                                                <ItemTemplate>
                                                                    <asp:Label ID="GPoints" runat="server" Text='<%# Eval("OPSP","{0:f}")%>'></asp:Label>
                                                                </ItemTemplate>
                                                            </asp:TemplateField>
                                                            <asp:TemplateField HeaderText="MARGIN" HeaderStyle-HorizontalAlign="Left">
                                                                <ItemStyle HorizontalAlign="Right" Width="8%" />
                                                                <ItemTemplate>
                                                                    <asp:Label ID="GMRP" runat="server" Text='<%# Eval("Gpoints","{0:f}")%>'></asp:Label>
                                                                </ItemTemplate>
                                                            </asp:TemplateField>
                                                            <asp:TemplateField HeaderText="FP" HeaderStyle-HorizontalAlign="Left">
                                                                <ItemStyle HorizontalAlign="Right" Width="8%" />
                                                                <ItemTemplate>
                                                                    <asp:Label ID="Gdiscount" runat="server" Text='<%# Eval("Gdiscount", "{0:f}")%>'></asp:Label>
                                                                </ItemTemplate>
                                                            </asp:TemplateField>
                                                            <asp:TemplateField HeaderText="Tax" HeaderStyle-HorizontalAlign="Left">
                                                                <ItemStyle HorizontalAlign="Right" Width="5%" />
                                                                <ItemTemplate>
                                                                    <asp:Label ID="GPoints" runat="server" Text='<%# Eval("GTAXRATE","{0:f}")%>'></asp:Label>
                                                                </ItemTemplate>
                                                            </asp:TemplateField>
                                                            <asp:TemplateField HeaderText="Amount" HeaderStyle-HorizontalAlign="Left">
                                                                <ItemStyle HorizontalAlign="Right" Width="8%" />
                                                                <ItemTemplate>
                                                                    <asp:Label ID="GMRP" runat="server" Text='<%# Eval("GTAmount", "{0:f}")%>'></asp:Label>
                                                                </ItemTemplate>
                                                            </asp:TemplateField>
                                                            <asp:TemplateField HeaderText="status" HeaderStyle-HorizontalAlign="Left">
                                                                <ItemStyle HorizontalAlign="Right" Width="8%" />
                                                                <ItemTemplate>
                                                                    <asp:Label ID="status" runat="server" Text='Remove'></asp:Label>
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
                                                <td align="right" style="width: 80px;">
                                                    &nbsp;<asp:Label ID="footerlbltotalRP" runat="server">footerlbltotalRP</asp:Label>
                                                </td>
                                                <td align="right" style="width: 80px; padding-right: 5px;">
                                                </td>
                                            </tr>
                                            </table>
                                        </FooterTemplate>
                                    </asp:Repeater>
                                </td>
                            </tr>
                        </table>
                    </div>
                    <div class="row-fluid">
                        <div class="span12">
                            <div class="widget" style="padding: 7px;">
                                <table id="FIELDSET1" runat="server" style="width: 100%;">
                                    <tr>
                                        <td align="center" colspan="6">
                                            &nbsp;<asp:Label ID="lblMsg" Font-Size="12px" runat="server" ForeColor="#C00000"
                                                EnableViewState="false"></asp:Label>
                                        </td>
                                    </tr>
                                    <tr>
                                        <td colspan="6" style="border-bottom: 1px solid #4DA7C4;">
                                            Transfer Value Details :
                                        </td>
                                    </tr>
                                    <tr>
                                        <td colspan="6" align="right" style="width: 100%;">
                                            <table width="100%" style="border-bottom: 1px solid;">
                                                <tr>
                                                    <td align="left" style="width: 45%;">
                                                        <table width="99%" style="border: 0px solid #389Bc5; height: 25px;" cellspacing="0"
                                                            cellpadding="0">
                                                            <tr>
                                                                <td style="border-top: 1px solid #389Bc5; border-right: 0px solid #389Bc5; border-bottom: 1px solid #389Bc5;
                                                                    border-left: 1px solid #389Bc5; text-align: center; height: 35px;">
                                                                    Status <span style="color: #CC3300">*</span> :
                                                                    <asp:DropDownList ID="ddlstatus" runat="server" Width="146px">
                                                                        <asp:ListItem>-- Select Status--</asp:ListItem>
                                                                        <asp:ListItem Value="1">Approved</asp:ListItem>
                                                                        <asp:ListItem Value="0">Pending</asp:ListItem>
                                                                        <asp:ListItem Value="2">Reject</asp:ListItem>
                                                                    </asp:DropDownList>
                                                                </td>
                                                                <td style="border-top: 1px solid #389Bc5; border-right: 0px solid #389Bc5; border-bottom: 1px solid #389Bc5;
                                                                    border-left: 1px solid #389Bc5; text-align: center;" rowspan="2">
                                                                    Remarks<span style="color: #CC3300">*</span> :
                                                                </td>
                                                                <td style="border: 1px solid #389Bc5; text-align: center;" rowspan="2">
                                                                    &nbsp;<asp:TextBox ID="txtAWB" runat="server" Height="59px" TextMode="MultiLine"
                                                                        Width="183px"></asp:TextBox>
                                                                </td>
                                                            </tr>
                                                            <tr>
                                                                <td style="border-right: 0px solid #389Bc5; border-bottom: 1px solid #389Bc5; border-left: 1px solid #389Bc5;
                                                                    text-align: center; height: 34px;">
                                                                    <asp:ImageButton ID="btnsubmit" runat="server" ImageUrl="~/images/but_submit.gif"
                                                                        OnClick="btnsubmit_Click" Text="Submit" Style="height: 17px" />
                                                                    &nbsp;
                                                                </td>
                                                            </tr>
                                                        </table>
                                                    </td>
                                                    <td align="right" style="width: 55%;">
                                                        <table id="TB1" cellpadding="0" cellspacing="0" runat="server" style="width: 100%;
                                                            font-family: Verdana; font-size: x-small;">
                                                            <tr>
                                                                <td align="right" style="width: 50%; height: 25px">
                                                                    <strong>Sub Total</strong>
                                                                </td>
                                                                <td align="left" axis="left" style="width: 2%;">
                                                                    :
                                                                </td>
                                                                <td align="right" colspan="2" style="width: 18%;">
                                                                    <asp:Label ID="lblSubT" runat="server" Text="0.00"></asp:Label>
                                                                </td>
                                                            </tr>
                                                            <tr>
                                                                <td align="right" style="width: 50%; height: 25px">
                                                                    <asp:Label ID="lblDiscountmsg" runat="server" ForeColor="Red" EnableViewState="false"></asp:Label>
                                                                    <strong>(-) Discount(%)</strong>
                                                                </td>
                                                                <td style="width: 2%;" axis="left" align="left">
                                                                    :
                                                                </td>
                                                                <td align="left">
                                                                    <asp:TextBox ID="txtdiscount" runat="server" MaxLength="2" Width="75px" Font-Size="10px"
                                                                        AutoPostBack="true" Visible="false">0</asp:TextBox>
                                                                    <cc1:FilteredTextBoxExtender ID="FilteredTextBoxExtender1" runat="server" TargetControlID="txtdiscount"
                                                                        ValidChars="0123456789">
                                                                    </cc1:FilteredTextBoxExtender>
                                                                </td>
                                                                <td align="right">
                                                                    <asp:Label ID="lblDiscount" runat="server" Width="72px">0.00</asp:Label>
                                                                </td>
                                                            </tr>
                                                            <tr style="display: none;">
                                                                <td align="right" style="width: 50%; height: 25px;">
                                                                    <strong>(+) Taxes</strong>
                                                                </td>
                                                                <td align="left" axis="left" style="width: 2%;">
                                                                    :
                                                                </td>
                                                                <td align="left">
                                                                    <asp:DropDownList ID="ddtax" runat="server" Width="120px" AutoPostBack="true" Font-Size="10px">
                                                                    </asp:DropDownList>
                                                                </td>
                                                                <td align="right">
                                                                    <asp:Label ID="lblTax" runat="server">0.00</asp:Label>
                                                                </td>
                                                            </tr>
                                                            <tr>
                                                                <td align="right" style="width: 50%; height: 25px">
                                                                    <strong style="color: Blue;">Total Net&nbsp; </strong>
                                                                </td>
                                                                <td style="width: 2%;" axis="left" align="left">
                                                                    :
                                                                </td>
                                                                <td align="right" colspan="2" style="width: 18%;">
                                                                    <asp:Label ID="lbltotalnet" runat="server" Width="71px">0.00</asp:Label>
                                                                </td>
                                                            </tr>
                                                            <tr>
                                                                <td align="right" style="width: 50%; height: 25px">
                                                                    <strong>Shipping Charge&nbsp; </strong>
                                                                </td>
                                                                <td style="width: 2%;" axis="left" align="left">
                                                                    :
                                                                </td>
                                                                <td align="right" colspan="2" style="width: 18%;">
                                                                    <asp:TextBox ID="lblhandling" runat="server" Width="30px" Font-Size="10px" OnTextChanged="text_handlingcharge"
                                                                        AutoPostBack="True">0.00</asp:TextBox>
                                                                </td>
                                                            </tr>
                                                            <tr>
                                                                <td align="right" style="width: 50%; height: 25px">
                                                                    <strong>Grand Total</strong>
                                                                </td>
                                                                <td style="width: 2%;" axis="left" align="left">
                                                                    :
                                                                </td>
                                                                <td align="left" style="width: 15%;">
                                                                    <table width="100%;" style="background: #DDDDD7; display: none">
                                                                        <tr>
                                                                            <td style="width: 50%;">
                                                                                <%--<asp:TextBox ID="txtpriceadjust" AutoPostBack="true" EnableViewState="true" onpaste="return false"
                                                                    runat="server" Width="75px" Font-Size="10px" OnTextChanged="txtpriceadjust_TextChanged">0</asp:TextBox>
                                                                <cc1:FilteredTextBoxExtender ID="FilteredTextBoxExtender3" runat="server" TargetControlID="txtpriceadjust"
                                                                    ValidChars="0123456789">
                                                                </cc1:FilteredTextBoxExtender>--%>
                                                                            </td>
                                                                            <td style="width: 50%;">
                                                                                <%--<asp:DropDownList ID="ddPM" AutoPostBack="true" runat="server" Font-Size="10px" Width="72px"
                                                                    OnSelectedIndexChanged="ddPM_SelectedIndexChanged">
                                                                    <asp:ListItem Enabled="true" Value="0">+</asp:ListItem>
                                                                    <asp:ListItem Enabled="true" Value="1">-</asp:ListItem>
                                                                </asp:DropDownList>--%>
                                                                            </td>
                                                                        </tr>
                                                                    </table>
                                                                </td>
                                                                <td align="right">
                                                                    <%-- <asp:Label ID="sign" runat="server"></asp:Label><asp:Label ID="lbladjust" runat="server"
                                                        Text="0.00"></asp:Label>--%>
                                                                    <asp:Label ID="lblGT" runat="server" Width="71px">0.00</asp:Label>
                                                                </td>
                                                            </tr>
                                                            <tr>
                                                                <td align="right" style="width: 50%; height: 25px">
                                                                </td>
                                                                <td style="width: 2%;" axis="left" align="left">
                                                                </td>
                                                                <td align="right" colspan="2">
                                                                </td>
                                                            </tr>
                                                            <tr>
                                                                <td align="right" style="width: 50%; height: 25px">
                                                                    <%-- <strong>Grand Total</strong>--%>
                                                                </td>
                                                                <td style="width: 2%;" axis="left" align="left">
                                                                  
                                                                </td>
                                                                <td align="right" colspan="2" style="width: 18%; color: Black">
                                                                    <%--<asp:Label ID="lblGT" runat="server" Width="71px">0.00</asp:Label>--%>
                                                                </td>
                                                            </tr>
                                                        </table>
                                                    </td>
                                                </tr>
                                            </table>
                                            <tr>
                                                <td colspan="6" align="center">
                                                    <table cellpadding="0" cellspacing="0" class="infoTable" style="width: 100%; box-shadow: inset 0px 0px 8px #90B6D8;
                                                        border-radius: 10px;">
                                                        <tr>
                                                            <td align="left" style="padding: 20px;">
                                                                <table width="100%">
                                                                    <thead>
                                                                        <tr>
                                                                            <td align="center" colspan="2">
                                                                                <b>Related Documents</b>
                                                                                <hr />
                                                                            </td>
                                                                        </tr>
                                                                    </thead>
                                                                    <thead>
                                                                        <tr style="border: 1px solid #DDDDD7; height: 2px; font-weight: bold;">
                                                                            <td align="center">
                                                                                <div id="divfordispatch" runat="server" visible="false" style="color: Red; text-align: left;">
                                                                                    <asp:HyperLink ID="HpDispatch" runat="server" Visible="false" Text="Create Disdpatch Note"></asp:HyperLink>
                                                                                </div>
                                                                            </td>
                                                                        </tr>
                                                                    </thead>
                                                                    <tbody>
                                                                        <tr>
                                                                            <td align="left" style="width: 100%;">
                                                                                <asp:GridView ID="GridView3" runat="server" AutoGenerateColumns="false" GridLines="Both"
                                                                                    EmptyDataText="Pending Dispatch !!" HorizontalAlign="Left" Width="50%" PagerStyle-HorizontalAlign="Center"
                                                                                    PagerStyle-CssClass="repEven" AllowPaging="true" PageSize="10" HeaderStyle-CssClass="header"
                                                                                    OnRowDataBound="GridView1_RowDataBound">
                                                                                    <Columns>
                                                                                        <asp:TemplateField HeaderText="Sl.No.">
                                                                                            <ItemTemplate>
                                                                                                <%# Container.DataItemIndex+1 %>
                                                                                            </ItemTemplate>
                                                                                        </asp:TemplateField>
                                                                                        <asp:TemplateField HeaderText="D.No.">
                                                                                            <ItemTemplate>
                                                                                                <a id="angrHyperdispatch" runat="server">
                                                                                                    <%# Eval("NoteCode")%>
                                                                                                    <asp:Label ID="lblredeid" runat="server" Visible="false" Text='<%# Eval("RE_DE_ID")%>'></asp:Label>
                                                                                                    <asp:Label ID="lblNoteCode" runat="server" Visible="false" Text='<%# Eval("NoteCode")%>'></asp:Label>
                                                                                                </a>
                                                                                            </ItemTemplate>
                                                                                        </asp:TemplateField>
                                                                                        <asp:TemplateField HeaderText="Shipped">
                                                                                            <ItemTemplate>
                                                                                                <a id="angrHypership" runat="server">
                                                                                                    <asp:Label ID="lblship" runat="server" Text="Generate" Target="_blank"></asp:Label></a>
                                                                                            </ItemTemplate>
                                                                                            <ItemStyle HorizontalAlign="Center" />
                                                                                        </asp:TemplateField>
                                                                                        <asp:TemplateField HeaderText="Invoice">
                                                                                            <ItemTemplate>
                                                                                                <a id="grdAnchorInvoice" runat="server" rel="gb_page_center[1000,800]">
                                                                                                    <asp:Label ID="lblinvoice" runat="server"></asp:Label>
                                                                                                </a>
                                                                                            </ItemTemplate>
                                                                                            <ItemStyle HorizontalAlign="Center" />
                                                                                        </asp:TemplateField>
                                                                                        <asp:TemplateField HeaderText="Receiving Note">
                                                                                            <ItemTemplate>
                                                                                                <a id="angrHyperrev" runat="server">
                                                                                                    <asp:Label ID="HpyLinkofReceiving" runat="server" Text="Generate"></asp:Label></a>
                                                                                            </ItemTemplate>
                                                                                            <ItemStyle HorizontalAlign="Center" />
                                                                                        </asp:TemplateField>
                                                                                        <asp:TemplateField HeaderText="Status">
                                                                                            <ItemTemplate>
                                                                                                <asp:Label ID="lblstatus" runat="server" Text='<%# Eval("Status") %>'></asp:Label>
                                                                                            </ItemTemplate>
                                                                                            <ItemStyle HorizontalAlign="Center" />
                                                                                        </asp:TemplateField>
                                                                                    </Columns>
                                                                                    <FooterStyle CssClass="repEven" />
                                                                                    <HeaderStyle CssClass="repHeader" Wrap="False" />
                                                                                    <RowStyle CssClass="repOdd" />
                                                                                    <AlternatingRowStyle CssClass="repEven" />
                                                                                </asp:GridView>
                                                                            </td>
                                                                        </tr>
                                                                    </tbody>
                                                                </table>
                                                            </td>
                                                        </tr>
                                                    </table>
                                                </td>
                                            </tr>
                                            <asp:Literal ID="Literal1" runat="server" Visible="false"></asp:Literal>
                                            <asp:Label ID="Toltips" runat="server" Visible="false"></asp:Label>
                                        </td>
                                    </tr>
                                    <tr>
                                        <td align="center" colspan="6">
                                            &nbsp;<asp:Label ID="Label1" Font-Size="12px" runat="server" ForeColor="#C00000"
                                                EnableViewState="false"></asp:Label>
                                        </td>
                                    </tr>
                                    <tr>
                                        <td align="center" colspan="6">
                                            <asp:ValidationSummary ID="ValidationSummary1" runat="server" ShowMessageBox="True"
                                                ShowSummary="False" ValidationGroup="g1" />
                                        </td>
                                    </tr>
                                </table>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>

</asp:Content>

