<%@ Page Title="" Language="C#" MasterPageFile="~/BOL/Locmaster.master" AutoEventWireup="true"
    CodeFile="receiveVendorPO.aspx.cs" Inherits="HO_receiveVendorPO" %>

<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="cc1" %>
<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">
    <style type="text/css">
        .leftspace {
            padding-left: 17px;
        }

        .rightspace {
            padding-right: 17px;
        }
    </style>
    <style type="text/css">
        .completionList {
            border: solid 1px Gray;
            margin: 0px;
            padding: 3px; /*height: 120px;*/
            overflow: auto;
            font-size: 12px;
            background-color: #FFFFFF;
            font-family: Verdana;
        }

        .listItem {
            color: #191919;
        }

        .itemHighlighted {
            background-color: #ADD6FF;
        }

        .btn-success {
            background: #87bb33;
        }

        .mail-btn .btn-group > .btn + .btn {
            margin-left: 0;
        }

        .ajax__calendar_container {
            z-index: 1000;
        }
    </style>
    <style type="text/css">
        a[bubbletooltip]:link, a[bubbletooltip]:visited {
            text-decoration: none;
            position: relative;
        }

        td {
            font-size: 11px;
        }

        a[bubbletooltip]:before {
            /* content: "";
            position: absolute;
            border-top: 12px solid #000000;
            border-left: 12px solid transparent;
            border-right: 12px solid transparent;
            visibility: hidden;
            top: -13px;-ms-filter: "progid:DXImageTransform.Microsoft.Alpha(Opacity=50)";
            filter: alpha(opacity=70);
            -moz-opacity: 0.7;
            -khtml-opacity: 0.7; 
            opacity: 0.7;*/ /*left: -12px;*/
        }

        a[bubbletooltip]:after {
            position: absolute;
            content: attr(bubbletooltip);
            color: #FFF;
            text-align: left; /*top: -35px;
             
            left: -26px;*/
            white-space: pre;
            background: #67ADFC;
            padding: 5px 10px;
            -moz-border-radius: 6px;
            -webkit-border-radius: 6px;
            -khtml-border-radius: 6px;
            border-radius: 6px;
            visibility: hidden;
            max-width: 500px; /* -ms-filter: "progid:DXImageTransform.Microsoft.Alpha(Opacity=50)";  IE 8
            filter: alpha(opacity=70); 
            -moz-opacity: 0.7; 
            -khtml-opacity: 0.7; 
            opacity: 0.7; */
        }

        a[bubbletooltip]:hover:before, a[bubbletooltip]:hover:after {
            visibility: visible;
            -moz-transition: visibility 0s linear .3s;
        }

        .style1 {
            color: #FF0000;
        }

        .Panel {
            position: relative;
            float: right;
            padding-right: 5%;
        }

        .modalBackground {
            background-color: Gray;
            filter: alpha(opacity=80);
            opacity: 0.2;
            z-index: 10000;
        }
    </style>
    <script type="text/javascript" charset="utf-8">
        jQuery.fn.dataTableExt.oSort['string-case-asc'] = function (x, y) {
            return ((x < y) ? -1 : ((x > y) ? 1 : 0));
        };

        jQuery.fn.dataTableExt.oSort['string-case-desc'] = function (x, y) {
            return ((x < y) ? 1 : ((x > y) ? -1 : 0));
        };

        $(document).ready(function () {
            hscroll = "useMinHeight";
            $('#tblDataTables').dataTable({
                "bJQueryUI": true,
                "bProcessing": true,
                "sPaginationType": "full_numbers",
                "aaSorting": [[0, 'asc']],
                "aoColumnDefs": [
						{ "sType": 'string-case', "aTargets": [7] }
                ],
                "aoColumns": [{ "bSortable": false },
                                { "bSortable": false },
                                { "bSortable": false },
                                { "bSortable": false },
                                { "bSortable": false },
                                { "bSortable": false },
                                { "bSortable": false },
                                { "bSortable": false },

                ]
            });
        });

    </script>
    <div class="content_pane_top">
        <div class="content_pane_top_right">
            <div class="content_pane_mid">
                <div class="content_pane_top_head">
                </div>
                <div class="content_pane_top_status">
                   Receive PO
                </div>
                <div class="content_pane_top_sep">
                </div>
            </div>
        </div>
    </div>
    <div class="content_pane_cont" id="contentPane">
        <div class="div_form" style="max-height: 600px;">
                                <table border="0" cellpadding="0" cellspacing="0" width="100%">
                                    <tr>
                                        <td align="center" style="height: 20px">
                                            <asp:UpdateProgress ID="UpdateProgress1" runat="server" AssociatedUpdatePanelID="UpdatePanel12">
                                                <ProgressTemplate>
                                                    <img src="../image/progress new.gif" />
                                                </ProgressTemplate>
                                            </asp:UpdateProgress>
                                        </td>
                                    </tr>
                                    <tr>
                                        <td align="center">
                                            <asp:UpdatePanel ID="UpdatePanel12" runat="server">
                                                <ContentTemplate>
                                                    <table width="99%" style="border: 0px solid #389Bc5; height: 25px;" cellspacing="0"
                                                        cellpadding="0">
                                                        <tr>
                                                            <td style="border-top: 1px solid #389Bc5; border-right: 1px solid #389Bc5; border-bottom: 1px solid #389Bc5;
                                                                border-left: 1px solid #389Bc5; text-align: center">
                                                                <strong>Status : </strong>
                                                            </td>
                                                            <td style="border-top: 1px solid #389Bc5; border-right: 1px solid #389Bc5; border-bottom: 1px solid #389Bc5;
                                                                text-align: center">
                                                                <a id="angrApprove" runat="server" href="#">
                                                                    <asp:Label ID="lblApprove" runat="server" ForeColor="Gray" Font-Bold="true" Enabled="false">Approved</asp:Label>
                                                                </a>
                                                            </td>
                                                            <td style="border-top: 1px solid #389Bc5; border-right: 1px solid #389Bc5; border-bottom: 1px solid #389Bc5;
                                                                text-align: center">
                                                                <a id="angerSend" runat="server" href="#">
                                                                    <asp:Label ID="HyperLink1" runat="server" Text="Sent" Font-Bold="true" Enabled="false"
                                                                        ForeColor="Gray"></asp:Label></a>
                                                            </td>
                                                            <td style="border-top: 1px solid #389Bc5; border-right: 1px solid #389Bc5; border-bottom: 1px solid #389Bc5;
                                                                text-align: center">
                                                                <a id="angerShip" runat="server" href="#">
                                                                    <asp:Label ID="HyperLink2" runat="server" Text="Shipped" Font-Bold="true" Enabled="false"
                                                                        ForeColor="Gray"></asp:Label></a>
                                                            </td>
                                                            <td style="border-top: 1px solid #389Bc5; border-right: 1px solid #389Bc5; border-bottom: 1px solid #389Bc5;
                                                                text-align: center">
                                                                <a id="angerpartiallyShip" runat="server" href="#">
                                                                    <asp:Label ID="HyperLink3" runat="server" Text="Partially Received" Font-Bold="true"
                                                                        Enabled="false" ForeColor="Gray"></asp:Label></a>
                                                            </td>
                                                            <td style="border-top: 1px solid #389Bc5; border-right: 1px solid #389Bc5; border-bottom: 1px solid #389Bc5;
                                                                text-align: center">
                                                                <a id="angerrecved" runat="server" href="#">
                                                                    <asp:Label ID="LinkButton4" runat="server" Text="Received" Font-Bold="true" Enabled="false"
                                                                        ForeColor="Gray"></asp:Label></a>
                                                            </td>
                                                            <td style="border-top: 1px solid #389Bc5; border-right: 1px solid #389Bc5; border-bottom: 1px solid #389Bc5;
                                                                text-align: center">
                                                                <asp:LinkButton ID="HyperLink5" runat="server" Font-Bold="true" Enabled="false" ForeColor="Gray"
                                                                    Text="PO Invoice"></asp:LinkButton>
                                                            </td>
                                                            <td style="border-top: 1px solid #389Bc5; border-right: 1px solid #389Bc5; border-bottom: 1px solid #389Bc5;
                                                                text-align: center">
                                                                <asp:LinkButton ID="HyperLink6" runat="server" Font-Bold="true" Enabled="false" ForeColor="Gray"
                                                                    Text="Return Items"></asp:LinkButton>
                                                            </td>
                                                        </tr>
                                                    </table>
                                                    <br />
                                                    <table border="0" cellpadding="0" cellspacing="0" width="100%" style="text-align: center;">
                                                        <tr>
                                                            <td align="center">
                                                                <table id="Table1" runat="server" class="infoTable" style="width: 100%; box-shadow: inset 0px 0px 8px #90B6D8;
                                                                    border-radius: 10px;">
                                                                    <tr>
                                                                        <td align="center" style="width: 20%;">
                                                                            <table width="100%">
                                                                                <tr>
                                                                                    <td align="left" style="padding-left: 15px;">
                                                                                        <img src="../images/logo.png" />
                                                                                    </td>
                                                                                </tr>
                                                                                <tr>
                                                                                    <td align="left" style="padding-left: 15px;">
                                                                                        <asp:Label ID="lblcompanyaddress" runat="server"></asp:Label>
                                                                                    </td>
                                                                                </tr>
                                                                            </table>
                                                                        </td>
                                                                        <td align="left" style="width: 50%;">
                                                                            <table width="100%">
                                                                                <tr>
                                                                                    <td align="center">
                                                                                        <asp:Label ID="lblMsg1" Font-Size="12px" runat="server" ForeColor="#C00000" EnableViewState="false"></asp:Label>
                                                                                    </td>
                                                                                </tr>
                                                                            </table>
                                                                        </td>
                                                                        <td align="left" style="width: 30%;">
                                                                            <table width="100%" style="background: #FFFFCC; color: Black; font-weight: bold;">
                                                                                <tr>
                                                                                    <td align="left" style="width: 35%;">
                                                                                        <span style="color: Red;">*</span> SO No.
                                                                                    </td>
                                                                                    <td align="center" style="width: 5%;">
                                                                                        :
                                                                                    </td>
                                                                                    <td align="left" style="width: 60%;">
                                                                                        <asp:TextBox ID="txtOrderno" runat="server" Enabled="false">N/A</asp:TextBox>
                                                                                    </td>
                                                                                </tr>
                                                                                <tr>
                                                                                    <td align="left" style="width: 35%;">
                                                                                        Required By
                                                                                    </td>
                                                                                    <td align="center" style="width: 5%;">
                                                                                        :
                                                                                    </td>
                                                                                    <td align="left" style="width: 60%;">
                                                                                        <asp:TextBox ID="txtrequiredby" runat="server" Width="100px" Enabled="False"></asp:TextBox>
                                                                                    </td>
                                                                                </tr>
                                                                            </table>
                                                                        </td>
                                                                    </tr>
                                                                    <tr>
                                                                        <td colspan="3" align="center">
                                                                            <table width="100%">
                                                                                <thead>
                                                                                    <tr style="background: #DDDDD7; border: 1px solid #DDDDD7; height: 25px; font-weight: bold;">
                                                                                        <td align="center">
                                                                                            <span style="color: Red;">*</span>Consignor Details
                                                                                        </td>
                                                                                        <td align="center">
                                                                                            <span style="color: Red;">*</span>Shipping Address
                                                                                        </td>
                                                                                    </tr>
                                                                                </thead>
                                                                                <tbody>
                                                                                    <tr>
                                                                                        <td align="center" style="width: 30%;">
                                                                                            <table width="100%" style="height: 70px;">
                                                                                                <tr>
                                                                                                    <td align="left" style="width: 30%; padding-left: 15px;">
                                                                                                        Vendor
                                                                                                    </td>
                                                                                                    <td align="center" style="width: 5%">
                                                                                                        :
                                                                                                    </td>
                                                                                                    <td align="left" style="width: 65%">
                                                                                                        <asp:DropDownList ID="ddvendor" runat="server" AutoPostBack="true" Font-Size="10px"
                                                                                                            Width="150px" OnSelectedIndexChanged="ddvendor_SelectedIndexChanged">
                                                                                                        </asp:DropDownList>
                                                                                                    </td>
                                                                                                </tr>
                                                                                                <tr>
                                                                                                    <td align="left" style="width: 30%; padding-left: 15px;">
                                                                                                        Contact Person
                                                                                                    </td>
                                                                                                    <td align="center" style="width: 5%">
                                                                                                        :
                                                                                                    </td>
                                                                                                    <td align="left" style="width: 65%">
                                                                                                        <asp:Label ID="lblVCperson" runat="server">N/A</asp:Label>
                                                                                                    </td>
                                                                                                </tr>
                                                                                                <tr>
                                                                                                    <td align="left" style="width: 30%; padding-left: 15px;">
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
                                                                                                    <td align="left" style="width: 30%; padding-left: 15px;">
                                                                                                        Email Id
                                                                                                    </td>
                                                                                                    <td align="center" style="width: 5%">
                                                                                                        :
                                                                                                    </td>
                                                                                                    <td align="left" style="width: 65%">
                                                                                                        <asp:Label ID="lblvendoremail" runat="server">N/A</asp:Label>
                                                                                                    </td>
                                                                                                </tr>
                                                                                                <tr>
                                                                                                    <td align="left" style="width: 30%; padding-left: 15px;">
                                                                                                        Address
                                                                                                    </td>
                                                                                                    <td align="center" style="width: 5%">
                                                                                                        :
                                                                                                    </td>
                                                                                                    <td align="left" style="width: 65%">
                                                                                                        <asp:Label ID="lblVaddress" runat="server">N/A</asp:Label>
                                                                                                    </td>
                                                                                                </tr>
                                                                                            </table>
                                                                                        </td>
                                                                                        <td align="left" style="width: 30%;">
                                                                                            <table width="100%" style="height: 70px;">
                                                                                                <tr>
                                                                                                    <td align="left" style="width: 30%; padding-left: 15px;">
                                                                                                        Warehouse
                                                                                                    </td>
                                                                                                    <td align="center" style="width: 5%">
                                                                                                        :
                                                                                                    </td>
                                                                                                    <td align="left" style="width: 65%">
                                                                                                        <table width="100%">
                                                                                                            <tr>
                                                                                                                <td align="left" style="width: 60%">
                                                                                                                    <asp:DropDownList ID="ddwarehouse" Enabled="false" Font-Size="10px" runat="server"
                                                                                                                        Width="158px" AutoPostBack="true" OnSelectedIndexChanged="ddwarehouse_SelectedIndexChanged">
                                                                                                                    </asp:DropDownList>
                                                                                                                </td>
                                                                                                                <td align="center" style="width: 50%;">
                                                                                                                    <asp:CheckBox ID="cform" runat="server" Enabled="false" Font-Size="10px" Text="C Form" />
                                                                                                                </td>
                                                                                                            </tr>
                                                                                                        </table>
                                                                                                    </td>
                                                                                                </tr>
                                                                                                <tr>
                                                                                                    <td align="left" style="width: 30%; padding-left: 15px;">
                                                                                                        Contact Person
                                                                                                    </td>
                                                                                                    <td align="center" style="width: 5%">
                                                                                                        :
                                                                                                    </td>
                                                                                                    <td align="left" style="width: 65%">
                                                                                                        <asp:Label ID="lblwarename" runat="server">N/A</asp:Label>
                                                                                                    </td>
                                                                                                </tr>
                                                                                                <tr>
                                                                                                    <td align="left" style="width: 30%; padding-left: 15px;">
                                                                                                        Mobile
                                                                                                    </td>
                                                                                                    <td align="center" style="width: 5%">
                                                                                                        :
                                                                                                    </td>
                                                                                                    <td align="left" style="width: 65%">
                                                                                                        <asp:Label ID="lblwaremobile" runat="server">N/A</asp:Label>
                                                                                                    </td>
                                                                                                </tr>
                                                                                                <tr>
                                                                                                    <td align="left" style="width: 30%; padding-left: 15px;">
                                                                                                        Email Id
                                                                                                    </td>
                                                                                                    <td align="center" style="width: 5%">
                                                                                                        :
                                                                                                    </td>
                                                                                                    <td align="left" style="width: 65%">
                                                                                                        <asp:Label ID="lblwareemail" runat="server">N/A</asp:Label>
                                                                                                    </td>
                                                                                                </tr>
                                                                                                <tr>
                                                                                                    <td align="left" style="width: 30%; padding-left: 15px;">
                                                                                                        Address
                                                                                                    </td>
                                                                                                    <td align="center" style="width: 5%">
                                                                                                        :
                                                                                                    </td>
                                                                                                    <td align="left" style="width: 65%">
                                                                                                        <asp:Label ID="lblwareHaddress" runat="server">N/A</asp:Label>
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
                                                                        <td colspan="3" align="left">
                                                                            &nbsp;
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
                                                                                                <table id="tblDataTables" cellpadding="0" cellspacing="0" class="display format" style="width: 100%;">
                                                                                                    <thead>
                                                                                                        <tr>
                                                                                                            <th style="width: 30px">
                                                                                                                S.No.
                                                                                                            </th>
                                                                                                            <th style="width: 150px">
                                                                                                                Product Name (SKU No.)
                                                                                                            </th>
                                                                                                            <th style="width: 50px">
                                                                                                                TEVP
                                                                                                            </th>
                                                                                                            <th style="width: 50px">
                                                                                                                Tax (%)
                                                                                                            </th>
                                                                                                            <th style="width: 50px">
                                                                                                                Tax Amount
                                                                                                            </th>
                                                                                                            <th style="width: 50px">
                                                                                                                PO Qty.
                                                                                                            </th>
                                                                                                            <th style="width: 50px">
                                                                                                                Received Qty.
                                                                                                            </th>
                                                                                                            <th style="width: 50px">
                                                                                                                Recieve
                                                                                                            </th>
                                                                                                        </tr>
                                                                                                    </thead>
                                                                                            </HeaderTemplate>
                                                                                            <ItemTemplate>
                                                                                                <tr id="row" runat="server">
                                                                                                    <td style="width: 30px">
                                                                                                        <%# Container.ItemIndex + 1%>
                                                                                                    </td>
                                                                                                    <td align="left" style="width: 150px">
                                                                                                        <asp:Label ID="lblproductname" runat="server" Text='<%# Eval("Pname")%>'></asp:Label>(
                                                                                                        <asp:Label ID="lblpcode" runat="server" Text='<%# Eval("pcode")%>'></asp:Label>)
                                                                                                        <asp:Label ID="lblmrp" runat="server" Visible="false" Text='<%# Eval("MRP","{0:f}")%>'></asp:Label>
                                                                                                        <asp:Label ID="lblbarcode" runat="server" Visible="false" Text='<%# Eval("barcode")%>'></asp:Label>
                                                                                                    </td>
                                                                                                    <td align="center" style="width: 50px">
                                                                                                        <asp:Label ID="lblVCost" runat="server" Text='<%# Eval("UnitPrice","{0:f}") %>'></asp:Label>
                                                                                                    </td>
                                                                                                    <td align="right" style="width: 50px">
                                                                                                        <asp:Label ID="showTaxType" runat="server" Text='<%# Eval("ShowTax") %>'></asp:Label>
                                                                                                        <asp:Label ID="lbltaxHead" runat="server" Visible="false" Text='<%# Eval("TaxHead") %>'></asp:Label>
                                                                                                        <asp:Label ID="lbltaxrate" runat="server" Visible="false" Text='<%# Eval("taxRATE","{0:f}") %>'></asp:Label>
                                                                                                    </td>
                                                                                                    <td align="right" style="width: 50px">
                                                                                                        <asp:Label ID="lblTaxAmount" runat="server" Text='<%# Eval("TaxAmount","{0:f}") %>'></asp:Label>
                                                                                                    </td>
                                                                                                    <td align="right" style="width: 50px">
                                                                                                        <asp:TextBox ID="txtPOqty" runat="server" AutoPostBack="true" Enabled="false" Text='<%# Eval("QTY") %>'
                                                                                                            Width="40px"></asp:TextBox>
                                                                                                        <cc1:FilteredTextBoxExtender ID="FilteredTextBoxExtender6" runat="server" TargetControlID="txtPOqty"
                                                                                                            ValidChars="0123456789">
                                                                                                        </cc1:FilteredTextBoxExtender>
                                                                                                        <asp:Label ID="lblU_Code" runat="server" Visible="true" Text='<%# Eval("U_Code") %>'></asp:Label>
                                                                                                    </td>
                                                                                                    <td align="right" style="width: 50px">
                                                                                                        <asp:Label ID="lblpid" runat="server" Visible="false" Text='<%# Eval("pid")%>'></asp:Label>
                                                                                                        <asp:TextBox ID="lblREQTY" runat="server" AutoPostBack="true" Enabled="false" Text='<%# Eval("QTY") %>'
                                                                                                            Width="40px"></asp:TextBox><asp:Label ID="lbltotaovencost" runat="server" Visible="false"></asp:Label>
                                                                                                        <asp:Label ID="lblreceivedQTY" runat="server" Visible="true" Text='<%# Eval("U_Code") %>'></asp:Label>
                                                                                                    </td>
                                                                                                    <td align="right" style="width: 50px">
                                                                                                        <asp:ImageButton ID="imageUpdate" runat="server" Width="40px" Height="30px" ToolTip="Dispatch"
                                                                                                            CommandArgument='<%#  Container.ItemIndex%>' CommandName="fetch" OnClick="imageUpdate_Click" />
                                                                                                    </td>
                                                                                                </tr>
                                                                                            </ItemTemplate>
                                                                                            <FooterTemplate>
                                                                                                </tbody> </table>
                                                                                            </FooterTemplate>
                                                                                        </asp:Repeater>
                                                                                    </td>
                                                                                </tr>
                                                                                <tr class="footer">
                                                                                    <td>
                                                                                        <asp:Label ID="lblfootertotal" runat="server" Visible="false" ForeColor="White" Font-Bold="true">0</asp:Label>
                                                                                    </td>
                                                                                </tr>
                                                                                <tr>
                                                                                    <td align="center">
                                                                                        <br />
                                                                                        <br />
                                                                                    </td>
                                                                                </tr>
                                                                                <tr id="trmodalpopup" runat="server">
                                                                                    <td align="center">
                                                                                        <asp:Button ID="btnShowPopup" runat="server" Style="display: none" />
                                                                                        <cc1:ModalPopupExtender ID="ModalPopupExtender1" runat="server" PopupControlID="ModalPanel"
                                                                                            CancelControlID="ImageButton4" BackgroundCssClass="modalBackground" TargetControlID="btnShowPopup" />
                                                                                        <asp:Panel ID="ModalPanel" runat="server" Width="50%" BackColor="White" ForeColor="Black"
                                                                                            Style="border: 1px solid #00C9FF;">
                                                                                            <table width="100%" style="border: #00C9FF;">
                                                                                                <tr>
                                                                                                    <td align="center">
                                                                                                        <table width="100%">
                                                                                                            <tr>
                                                                                                                <td align="center" colspan="2">
                                                                                                                    <asp:Label ID="lblpanelmessage" runat="server" Font-Size="11px" EnableViewState="False"
                                                                                                                        ForeColor="Red"></asp:Label>
                                                                                                                </td>
                                                                                                            </tr>
                                                                                                            <tr>
                                                                                                                <td align="right" style="width: 35%">
                                                                                                                    Product name: &nbsp;
                                                                                                                </td>
                                                                                                                <td align="left" style="width: 65%">
                                                                                                                    <asp:Label ID="lblpanelpname" runat="server" Font-Size="11px">Pname</asp:Label>
                                                                                                                    &nbsp;(<asp:Label ID="lblpanrlpcode" runat="server" Font-Size="11px">PCode</asp:Label>)
                                                                                                                    <asp:HiddenField ID="hf_pid" runat="server" />
                                                                                                                </td>
                                                                                                            </tr>
                                                                                                            <tr>
                                                                                                                <td align="right">
                                                                                                                    Barcode: &nbsp;
                                                                                                                </td>
                                                                                                                <td align="left" height="25px">
                                                                                                                    <asp:TextBox ID="txtbarcode" runat="server" Font-Size="11px" placeholder="Scan/Enter BARCODE"
                                                                                                                        Style="text-transform: uppercase;" Width="160px"></asp:TextBox>
                                                                                                                    <span id="Span1" style="color: Red; display: none">* Special Characters not allowed
                                                                                                                    </span>
                                                                                                                    <script type="text/javascript">
                                                                                                                        var specialKeys = new Array();
                                                                                                                        specialKeys.push(8); //Backspace
                                                                                                                        specialKeys.push(9); //Tab
                                                                                                                        specialKeys.push(46); //Delete
                                                                                                                        specialKeys.push(36); //Home
                                                                                                                        specialKeys.push(35); //End
                                                                                                                        specialKeys.push(37); //Left
                                                                                                                        specialKeys.push(39); //Right
                                                                                                                        function IsAlphaNumeric1(e) {
                                                                                                                            var keyCode = e.keyCode == 0 ? e.charCode : e.keyCode;
                                                                                                                            var ret = ((keyCode >= 48 && keyCode <= 57) || (keyCode >= 65 && keyCode <= 90) || (keyCode >= 97 && keyCode <= 122) || (specialKeys.indexOf(e.keyCode) != -1 && e.charCode != e.keyCode));
                                                                                                                            document.getElementById("Span1").style.display = ret ? "none" : "inline";
                                                                                                                            return ret;
                                                                                                                        }</script>
                                                                                                                </td>
                                                                                                            </tr>
                                                                                                            <tr>
                                                                                                                <td align="right">
                                                                                                                    <span class="style1">*</span>TEVP: &nbsp;
                                                                                                                </td>
                                                                                                                <td align="left" height="25px">
                                                                                                                    <asp:TextBox ID="POPSpCost" runat="server" Width="90px" Enabled="true" Font-Size="11px">0</asp:TextBox>
                                                                                                                    <cc1:FilteredTextBoxExtender ID="FilteredTextBoxExtender4" runat="server" TargetControlID="POPSpCost"
                                                                                                                        ValidChars=".0123456789">
                                                                                                                    </cc1:FilteredTextBoxExtender>
                                                                                                                </td>
                                                                                                            </tr>
                                                                                                            <tr>
                                                                                                                <td align="right">
                                                                                                                    Manuf. date: &nbsp;
                                                                                                                </td>
                                                                                                                <td align="left" height="25px">
                                                                                                                    <input type="text" class="form-control m-bot15 span6" placeholder="Manufactured Date"
                                                                                                                        id="datepickerMD" runat="server" />
                                                                                                                    dd/mm/yyyy
                                                                                                                </td>
                                                                                                            </tr>
                                                                                                            <tr>
                                                                                                                <td align="right">
                                                                                                                    Expiry date: &nbsp;
                                                                                                                </td>
                                                                                                                <td align="left" height="25px">
                                                                                                                    <input type="text" class="form-control m-bot15 span6" placeholder="Expiry Date" id="datepickerED"
                                                                                                                        runat="server" />dd/mm/yyyy
                                                                                                                </td>
                                                                                                            </tr>
                                                                                                            <tr runat="server" id="tr1">
                                                                                                                <td align="right">
                                                                                                                    Batch no.: &nbsp;
                                                                                                                </td>
                                                                                                                <td align="left" height="25px">
                                                                                                                    <asp:TextBox ID="txbatchno" runat="server" Width="160px" Font-Size="11px">0</asp:TextBox>
                                                                                                                </td>
                                                                                                            </tr>
                                                                                                            <tr>
                                                                                                                <td align="right">
                                                                                                                    <span class="style1">*</span>Receive quantity: &nbsp;
                                                                                                                </td>
                                                                                                                <td align="left" height="25px">
                                                                                                                    <asp:TextBox ID="txtAvailableQty" runat="server" Width="65px" Font-Size="11px">0</asp:TextBox>/<asp:Label
                                                                                                                        ID="LBLPOqty" runat="server">0</asp:Label>
                                                                                                                    <cc1:FilteredTextBoxExtender ID="FilteredTextBoxExtender5" runat="server" TargetControlID="txtAvailableQty"
                                                                                                                        ValidChars="-0123456789">
                                                                                                                    </cc1:FilteredTextBoxExtender>
                                                                                                                </td>
                                                                                                            </tr>
                                                                                                            <tr>
                                                                                                                <td align="center" colspan="2">
                                                                                                                    <asp:ImageButton ID="ImageButton3" runat="server" CssClass="button" ImageUrl="~/images/but_add.gif"
                                                                                                                        OnClick="ImageButton3_Click" />
                                                                                                                    &nbsp;<asp:ImageButton ID="ImageButton4" runat="server" ImageUrl="~/images/but_cancel.gif" />
                                                                                                                </td>
                                                                                                            </tr>
                                                                                                            <tr>
                                                                                                                <td align="center" colspan="2">
                                                                                                                    <asp:Label ID="taxrt" runat="server" Visible="false"></asp:Label>
                                                                                                                    <asp:Label ID="taxamt" runat="server" Visible="false"></asp:Label>
                                                                                                                    <asp:Label ID="taxhead" runat="server" Visible="false"></asp:Label>
                                                                                                                    <asp:Label ID="netamount" runat="server" Visible="false"></asp:Label>
                                                                                                                    <asp:Label ID="mrp" runat="server" Visible="false"></asp:Label>
                                                                                                                </td>
                                                                                                            </tr>
                                                                                                        </table>
                                                                                                    </td>
                                                                                                </tr>
                                                                                            </table>
                                                                                        </asp:Panel>
                                                                                    </td>
                                                                                </tr>
                                                                                <tr>
                                                                                    <td align="center">
                                                                                        <asp:Label ID="Label1" runat="server" ForeColor="#C00000" EnableViewState="false"></asp:Label>
                                                                                    </td>
                                                                                </tr>
                                                                                <tr>
                                                                                    <td align="center">
                                                                                        <br />
                                                                                        <br />
                                                                                        <asp:GridView ID="grdNewRECEIVED" runat="server" AutoGenerateColumns="false" Width="100%"
                                                                                            OnRowCommand="grdNewRECEIVED_RowCommand" OnRowDataBound="grdNewRECEIVED_RowDataBound"
                                                                                            OnRowDeleting="grdNewRECEIVED_RowDeleting" HeaderStyle-CssClass="display format"
                                                                                            ShowFooter="true" FooterStyle-CssClass="footer">
                                                                                            <Columns>
                                                                                                <asp:TemplateField HeaderText="SL.No.">
                                                                                                    <ItemTemplate>
                                                                                                        <%# Eval("SNo")%>
                                                                                                    </ItemTemplate>
                                                                                                    <ItemStyle HorizontalAlign="Left" Width="2%" />
                                                                                                    <HeaderStyle HorizontalAlign="Center" />
                                                                                                </asp:TemplateField>
                                                                                                <asp:TemplateField HeaderText="Batch No.">
                                                                                                    <ItemTemplate>
                                                                                                        <asp:Label ID="lblBATCHNO" runat="server" Text='<%# Eval("BATCHNO")%>'></asp:Label>
                                                                                                    </ItemTemplate>
                                                                                                    <ItemStyle HorizontalAlign="Center" Width="5%" />
                                                                                                    <HeaderStyle HorizontalAlign="Center" />
                                                                                                </asp:TemplateField>
                                                                                                <asp:TemplateField HeaderText="Barcode">
                                                                                                    <ItemTemplate>
                                                                                                        <asp:Label ID="lblBARCODE" runat="server" Text='<%# Eval("BARCODE")%>'></asp:Label>
                                                                                                    </ItemTemplate>
                                                                                                    <ItemStyle HorizontalAlign="Center" Width="8%" />
                                                                                                    <HeaderStyle HorizontalAlign="Center" />
                                                                                                </asp:TemplateField>
                                                                                                 <asp:TemplateField HeaderText="Manf. Date">
                                                                                                    <ItemTemplate>
                                                                                                        <asp:Label ID="lblManufacturerDate" runat="server" Text='<%# Eval("ManufacturerDate")%>'></asp:Label>
                                                                                                    </ItemTemplate>
                                                                                                    <ItemStyle HorizontalAlign="Right" Width="5%" />
                                                                                                    <HeaderStyle HorizontalAlign="Center" />
                                                                                                </asp:TemplateField>
                                                                                                <asp:TemplateField HeaderText="Exp. Date">
                                                                                                    <ItemTemplate>
                                                                                                        <asp:Label ID="lblExpiryDate" runat="server" Text='<%# Eval("ExpiryDate")%>'>ExpiryDate</asp:Label>
                                                                                                        <asp:Label ID="lblnaexpiry" runat="server" Visible="false" Text="N/A"></asp:Label>
                                                                                                    </ItemTemplate>
                                                                                                    <ItemStyle HorizontalAlign="Right" Width="5%" />
                                                                                                    <HeaderStyle HorizontalAlign="Center" />
                                                                                                </asp:TemplateField>
                                                                                                <asp:TemplateField HeaderText="Product Name (SKU No.)">
                                                                                                    <ItemTemplate>
                                                                                                        <asp:Label ID="lblpname" runat="server" Text='<%# Eval("pname")%>'></asp:Label>
                                                                                                        (<asp:Label ID="lblpcode" runat="server" Text='<%# Eval("PCODE")%>'></asp:Label>)
                                                                                                        <asp:Label ID="lblpid" runat="server" Visible="false" Text='<%# Eval("pid")%>'></asp:Label>
                                                                                                    </ItemTemplate>
                                                                                                    <ItemStyle HorizontalAlign="Left" Width="20%" />
                                                                                                    <HeaderStyle HorizontalAlign="Center" />
                                                                                                </asp:TemplateField>
                                                                                                <asp:TemplateField HeaderText="MRP">
                                                                                                    <ItemTemplate>
                                                                                                        <asp:Label ID="lblMRP" runat="server" Text='<%# Eval("MRP","{0:f}")%>'>MRP</asp:Label>
                                                                                                    </ItemTemplate>
                                                                                                    <ItemStyle HorizontalAlign="Right" Width="5%" />
                                                                                                    <HeaderStyle HorizontalAlign="right" />
                                                                                                </asp:TemplateField>
                                                                                                <asp:TemplateField HeaderText="TEVP">
                                                                                                    <ItemTemplate>
                                                                                                        <asp:Label ID="lblUnitRate" runat="server" Text='<%# Eval("FP","{0:f}")%>'>UnitRate</asp:Label>
                                                                                                    </ItemTemplate>
                                                                                                    <ItemStyle HorizontalAlign="Right" Width="5%" />
                                                                                                    <HeaderStyle HorizontalAlign="Center" />
                                                                                                </asp:TemplateField>
                                                                                                <asp:TemplateField HeaderText="Tax (%)">
                                                                                                    <ItemTemplate>
                                                                                                        <asp:Label ID="lbltaxHead" runat="server" Text='<%# Eval("TaxHead") %>'></asp:Label>
                                                                                                        <asp:Label ID="lbltaxrate" runat="server" Text='<%# Eval("taxRATE","{0:f}") %>'></asp:Label>%
                                                                                                    </ItemTemplate>
                                                                                                    <ItemStyle HorizontalAlign="Center" Width="10%" />
                                                                                                    <HeaderStyle HorizontalAlign="Center" />
                                                                                                </asp:TemplateField>
                                                                                                <asp:TemplateField HeaderText="Tax Amount">
                                                                                                    <ItemTemplate>
                                                                                                        <asp:Label ID="lbltaxAmountG" runat="server" Text='<%# Eval("TaxAmount","{0:f}") %>'></asp:Label>
                                                                                                    </ItemTemplate>
                                                                                                    <ItemStyle HorizontalAlign="right" Width="5%" />
                                                                                                    <HeaderStyle HorizontalAlign="Center" />
                                                                                                </asp:TemplateField>
                                                                                               
                                                                                                <asp:TemplateField HeaderText="R.Qty.">
                                                                                                    <ItemTemplate>
                                                                                                        <asp:Label ID="lblreceivedqty" runat="server" Text='<%# Eval("Qty")%>'>receivedqty</asp:Label>&nbsp;&nbsp;
                                                                                                    </ItemTemplate>
                                                                                                    <ItemStyle HorizontalAlign="center" Width="5%" />
                                                                                                    <HeaderStyle HorizontalAlign="Center" />
                                                                                                </asp:TemplateField>
                                                                                                <asp:TemplateField HeaderText="Amount">
                                                                                                    <ItemTemplate>
                                                                                                        <asp:Label ID="lbltotalAmount" runat="server"></asp:Label>
                                                                                                    </ItemTemplate>
                                                                                                    <ItemStyle HorizontalAlign="right" Width="5%" />
                                                                                                    <HeaderStyle HorizontalAlign="Center" />
                                                                                                </asp:TemplateField>
                                                                                                <asp:TemplateField HeaderText="Remove">
                                                                                                    <ItemTemplate>
                                                                                                        <asp:Button ID="DE1" runat="server" OnClientClick="return confirm('Are you sure want to Remove this product?');"
                                                                                                            CommandArgument='<%# Eval("SNo")%>' CommandName="Delete" Text="Remove" />
                                                                                                    </ItemTemplate>
                                                                                                    <ItemStyle HorizontalAlign="Center" Width="10%" />
                                                                                                </asp:TemplateField>    
                                                                                                <asp:TemplateField>
                                                                    <ItemTemplate>
                                                                        <tr id="trcombo" runat="server">
                                                                            <td colspan="13" style="font-size: 10px; width:100%">
                                                                                <asp:GridView ID="GridView2" runat="server" AutoGenerateColumns="false" ForeColor="#3366CC" OnRowDataBound="GridView2_RowDataBound" ShowFooter="false" ShowHeader="false" Width="100%">
                                                                                    <Columns>
                                                                                        <asp:TemplateField HeaderText="S.No" HeaderStyle-HorizontalAlign="Center">
                                                                                            <HeaderStyle />
                                                                                            <ItemStyle HorizontalAlign="Left" Width="3%" />
                                                                                            <ItemTemplate>
                                                                                                <asp:Label ID="lblsno" runat="server" Text="<%#Container.DataItemIndex+1 %>"></asp:Label>
                                                                                            </ItemTemplate>
                                                                                        </asp:TemplateField>

                                                                                        <asp:TemplateField HeaderText="Batch No.">
                                                                                            <ItemTemplate>
                                                                                                <%--<asp:Label ID="lblBATCHNO" runat="server" Text='<%# Eval("BATCHNO")%>'></asp:Label>--%>
                                                                                            </ItemTemplate>
                                                                                            <ItemStyle HorizontalAlign="Center" Width="6%" />
                                                                                            <HeaderStyle HorizontalAlign="Center" Font-Size="12px" Font-Bold="false" />
                                                                                        </asp:TemplateField>
                                                                                         <asp:TemplateField HeaderText="BARCODE">
                                                                                            <ItemTemplate>
                                                                                                <asp:Label ID="Label3" runat="server" Text='<%# Eval("pcode")%>'></asp:Label>
                                                                                            </ItemTemplate>
                                                                                            <ItemStyle HorizontalAlign="Left" Width="8%" />
                                                                                            <HeaderStyle HorizontalAlign="Center" Font-Size="12px" Font-Bold="false" />
                                                                                        </asp:TemplateField>
                                                                                        <asp:TemplateField HeaderText="Expiry Date">
                                                                                            <ItemTemplate>
                                                                                                <%--<asp:Label ID="lblExpiryDate" runat="server" Text='<%# Eval("ExpiryDate")%>'>ExpiryDate</asp:Label>--%>
                                                                                                <asp:Label ID="Label2" runat="server" Visible="true">N/A</asp:Label>
                                                                                            </ItemTemplate>
                                                                                            <ItemStyle HorizontalAlign="Right" Width="6%" />
                                                                                            <HeaderStyle HorizontalAlign="Center" Font-Size="12px" Font-Bold="false" />
                                                                                        </asp:TemplateField>

                                                                                        <asp:TemplateField HeaderText="SKU No.">
                                                                                            <ItemTemplate>
                                                                                                <%--(<asp:Label ID="lblKuno" runat="server" Text='<%# Eval("pcode")%>'></asp:Label>)--%>
                                                                                                <asp:Label ID="lbblpid" runat="server">N/A</asp:Label>
                                                                                            </ItemTemplate>
                                                                                            <ItemStyle HorizontalAlign="Left" Width="6%" />
                                                                                            <HeaderStyle HorizontalAlign="Center" Font-Size="12px" Font-Bold="false" />
                                                                                        </asp:TemplateField>

                                                                                        <asp:TemplateField HeaderText="Product Name" HeaderStyle-HorizontalAlign="Left">
                                                                                            <ItemStyle HorizontalAlign="Left" Width="22%" />
                                                                                            <ItemTemplate>
                                                                                                <asp:Label ID="Label4" runat="server" Text='<%# Eval("Pname")%>'></asp:Label>
                                                                                                (<asp:Label ID="lblsKuno" runat="server" Text='<%# Eval("Pcode")%>'></asp:Label>)                                                                                        
                                                                                            </ItemTemplate>
                                                                                        </asp:TemplateField>
                                                                                        <asp:TemplateField HeaderText="MRP" HeaderStyle-HorizontalAlign="Left">
                                                                                            <ItemStyle HorizontalAlign="right" Width="5%" />
                                                                                            <ItemTemplate>
                                                                                                <asp:Label ID="Label5" runat="server" Text='<%# Eval("CMRP","{0:f}") %>'></asp:Label>
                                                                                            </ItemTemplate>
                                                                                        </asp:TemplateField>
                                                                                      <%--  <asp:TemplateField HeaderText="DP" HeaderStyle-HorizontalAlign="Left">
                                                                                            <ItemStyle HorizontalAlign="Left" Width="7%" />
                                                                                            <ItemTemplate>
                                                                                                <asp:Label ID="lbldp" runat="server" Text='<%# Eval("DP","{0:f}") %>'></asp:Label>
                                                                                            </ItemTemplate>
                                                                                        </asp:TemplateField>--%>
                                                                                        <%-- <asp:TemplateField HeaderText="Margin" HeaderStyle-HorizontalAlign="Left">
                                                                                            <ItemStyle HorizontalAlign="Left" Width="50px" />
                                                                                            <ItemTemplate>

                                                                                                <asp:Label ID="lblGmargin" runat="server" Text='<%# Eval("CMargin","{0:f}")%>'></asp:Label>
                                                                                            </ItemTemplate>
                                                                                        </asp:TemplateField>--%>
                                                                                        <%--<asp:TemplateField HeaderText="CNF Margin" HeaderStyle-HorizontalAlign="Left">
                                                                                            <ItemStyle HorizontalAlign="Left" Width="50px" />
                                                                                            <ItemTemplate>
                                                                                                <asp:Label ID="lblcnfmarginG" runat="server">0.00</asp:Label>
                                                                                                
                                                                                            </ItemTemplate>
                                                                                        </asp:TemplateField>--%>
                                                                                        <asp:TemplateField HeaderText="TEWP" HeaderStyle-HorizontalAlign="Left">
                                                                                            <ItemStyle HorizontalAlign="right" Width="6%" />
                                                                                            <ItemTemplate>
                                                                                                <asp:Label ID="lblTEWP" runat="server" Text='<%#Eval("TEWPSP","{0:f}") %>'>0.00</asp:Label>
                                                                                            </ItemTemplate>
                                                                                        </asp:TemplateField>

                                                                                        <asp:TemplateField HeaderText="Tax(%)" HeaderStyle-HorizontalAlign="Left">
                                                                                            <ItemStyle HorizontalAlign="center" Width="11%" />
                                                                                            <ItemTemplate>
                                                                                                <asp:Label ID="lbltaxheadG" runat="server" Text='<%#Eval("TaxHead")%>' Visible="true"></asp:Label>
                                                                                                <asp:Label ID="lbltaxrateG" runat="server" Text='<%#Eval("TaxRate","{0:f}") %>' Visible="true"></asp:Label>
                                                                                                <asp:Label ID="lblGtaxAmount" runat="server" Text='<%#Eval("TaxAmount","{0:f}") %>' Visible="false"></asp:Label>
                                                                                                <%--<asp:Label ID="showTaxType" runat="server" Text='<%#Eval("Showtax") %>'></asp:Label>--%>
                                                                                            </ItemTemplate>
                                                                                        </asp:TemplateField>
                                                                                        <asp:TemplateField HeaderText="Tax Amount">
                                                                                            <ItemTemplate>
                                                                                                <asp:Label ID="Label6" runat="server" Text='<%# Eval("TaxAmount","{0:f}")%>'>N/A</asp:Label>
                                                                                            </ItemTemplate>
                                                                                            <ItemStyle HorizontalAlign="right" Width="6%" />
                                                                                            <HeaderStyle HorizontalAlign="Center" Font-Size="12px" Font-Bold="false" />
                                                                                        </asp:TemplateField>
                                                                                        <asp:TemplateField HeaderText="Qty" HeaderStyle-HorizontalAlign="Left">
                                                                                            <ItemStyle HorizontalAlign="center" Width="6%" />
                                                                                            <ItemTemplate>
                                                                                                <asp:Label ID="lblquantityG" runat="server" Text='<%# Eval("quantity")%>'></asp:Label>
                                                                                            </ItemTemplate>
                                                                                        </asp:TemplateField>
                                                                                        <asp:TemplateField HeaderText="Net Amount" HeaderStyle-HorizontalAlign="Left">
                                                                                            <ItemStyle HorizontalAlign="right" Width="6%" />
                                                                                            <ItemTemplate>
                                                                                                <asp:Label ID="NetAmount" runat="server">0.00</asp:Label>
                                                                                            </ItemTemplate>
                                                                                        </asp:TemplateField>
                                                                                          <asp:TemplateField HeaderText="Margin" HeaderStyle-HorizontalAlign="Left">
                                                                                            <ItemStyle HorizontalAlign="Left" Width="50px" />
                                                                                            <ItemTemplate>

                                                                                            <%--    <asp:Label ID="lblGmargin" runat="server" Text='<%# Eval("CMargin","{0:f}")%>'></asp:Label>--%>
                                                                                            </ItemTemplate>
                                                                                        </asp:TemplateField>
                                                                                         
                                                                                    </Columns>


                                                                                </asp:GridView>
                                                                            </td>
                                                                        </tr>
                                                                    </ItemTemplate>
                                                                </asp:TemplateField>                                                                                            
                                                                                            </Columns>
                                                                                        </asp:GridView>
                                                                                    </td>
                                                                                </tr>
                                                                                <tr>
                                                                                    <td style="height: 30px;">
                                                                                        <table id="FIELDSET1" runat="server" style="width: 100%;">
                                                                                            <tr>
                                                                                                <td style="border-bottom: #389Bc5 1px solid; width: 1000px;">
                                                                                                    &nbsp; &nbsp;
                                                                                                </td>
                                                                                            </tr>
                                                                                            <tr>
                                                                                                <td style="border-bottom: #389Bc5 1px solid;">
                                                                                                    Receipt Order Details :
                                                                                                </td>
                                                                                            </tr>
                                                                                            <tr>
                                                                                                <td align="center" style="width: 100%;">
                                                                                                    <table width="100%">
                                                                                                        <tr>
                                                                                                            <td align="left" style="width: 35%; display: none;">
                                                                                                                <table id="Table2" cellpadding="0" cellspacing="0" runat="server" style="width: 100%;
                                                                                                                    font-family: Verdana; font-size: x-small;">
                                                                                                                    <tr>
                                                                                                                        <td align="right" style="width: 20%; height: 25px">
                                                                                                                            <span style="color: Red;">*</span>Term &amp; Condition
                                                                                                                        </td>
                                                                                                                        <td style="width: 2%;" axis="left" align="left">
                                                                                                                            :
                                                                                                                        </td>
                                                                                                                        <td align="left">
                                                                                                                            <asp:TextBox ID="txtTerms" runat="server" TextMode="MultiLine" Width="200px" Height="80px"
                                                                                                                                Enabled="False"></asp:TextBox>
                                                                                                                        </td>
                                                                                                                    </tr>
                                                                                                                    <tr>
                                                                                                                        <td align="right" style="width: 20%; height: 25px">
                                                                                                                        </td>
                                                                                                                        <td style="width: 2%;" axis="left" align="left">
                                                                                                                        </td>
                                                                                                                        <td align="left">
                                                                                                                        </td>
                                                                                                                    </tr>
                                                                                                                    <tr>
                                                                                                                        <td align="right" style="width: 20%; height: 25px">
                                                                                                                            <span style="color: Red;">*</span>Remark
                                                                                                                        </td>
                                                                                                                        <td style="width: 2%;" align="left">
                                                                                                                            :
                                                                                                                        </td>
                                                                                                                        <td align="left" style="width: 2%;">
                                                                                                                            <asp:TextBox ID="txtremark" runat="server" TextMode="MultiLine" Width="200px" Height="80px"
                                                                                                                                Enabled="False"></asp:TextBox>
                                                                                                                        </td>
                                                                                                                    </tr>
                                                                                                                    <tr>
                                                                                                                        <td align="right" style="width: 20%; height: 25px">
                                                                                                                        </td>
                                                                                                                        <td style="width: 2%;" align="left">
                                                                                                                        </td>
                                                                                                                        <td align="left">
                                                                                                                        </td>
                                                                                                                    </tr>
                                                                                                                </table>
                                                                                                            </td>
                                                                                                            <td align="right" style="width: 65%;">
                                                                                                                <table id="TB1" cellpadding="0" cellspacing="0" runat="server" style="width: 100%;
                                                                                                                    font-family: Verdana; font-size: x-small;">
                                                                                                                    <tr>
                                                                                                                        <td align="right" style="width: 40%; height: 25px">
                                                                                                                            <strong>Total TEVP (Rs.)</strong>
                                                                                                                        </td>
                                                                                                                        <td align="left" axis="left" style="width: 2%;">
                                                                                                                            :
                                                                                                                        </td>
                                                                                                                        <td align="right" colspan="2" style="width: 18%;">
                                                                                                                            <asp:Label ID="lblSubT" runat="server" Text="0.00"></asp:Label>
                                                                                                                        </td>
                                                                                                                    </tr>
                                                                                                                  
                                                                                                                    <tr>
                                                                                                                        <td align="right" style="width: 80%; height: 25px;">
                                                                                                                            <strong>(+) Tax Amount (Rs.)</strong>
                                                                                                                        </td>
                                                                                                                        <td align="left" axis="left" style="width: 2%;">
                                                                                                                            :
                                                                                                                        </td>
                                                                                                                        <td align="left">
                                                                                                                        </td>
                                                                                                                        <td align="right">
                                                                                                                            <asp:Label ID="lblTax" runat="server" Text="0.00"></asp:Label>
                                                                                                                        </td>
                                                                                                                    </tr>
                                                                                                                   
                                                                                                                    <tr>
                                                                                                                        <td align="right" style="width: 80%; height: 25px">
                                                                                                                            <strong style="color: Blue;">Total Net (Rs.)&nbsp; </strong>
                                                                                                                        </td>
                                                                                                                        <td style="width: 2%;" axis="left" align="left">
                                                                                                                            :
                                                                                                                        </td>
                                                                                                                        <td align="right" colspan="2" style="width: 18%;">
                                                                                                                            <asp:Label ID="lbltotalnet" runat="server" Width="71px">0.00</asp:Label>
                                                                                                                        </td>
                                                                                                                    </tr>
                                                                                                                    <tr>
                                                                                                                        <td align="right" style="width: 80%; height: 25px">
                                                                                                                            <strong>Shipping/Handling Charge (Rs.)&nbsp; </strong>
                                                                                                                        </td>
                                                                                                                        <td style="width: 2%;" axis="left" align="left">
                                                                                                                            :
                                                                                                                        </td>
                                                                                                                        <td align="left">
                                                                                                                            <asp:TextBox ID="txthandling" runat="server" AutoPostBack="true" Width="70px" OnTextChanged="txthandling_TextChanged">0</asp:TextBox>
                                                                                                                            <cc1:FilteredTextBoxExtender ID="FilteredTextBoxExtender3" runat="server" TargetControlID="txthandling"
                                                                                                                                ValidChars="01.23456789">
                                                                                                                            </cc1:FilteredTextBoxExtender>
                                                                                                                        </td>
                                                                                                                        <td align="right">
                                                                                                                            <asp:Label ID="lblhandling" runat="server" Text="0.00"></asp:Label>
                                                                                                                        </td>
                                                                                                                    </tr>
                                                                                                                    <tr>
                                                                                                                        <td align="right" style="width: 80%; height: 25px">
                                                                                                                            <strong>Grand Total (Rs.)</strong>
                                                                                                                        </td>
                                                                                                                        <td style="width: 2%;" axis="left" align="left">
                                                                                                                            :
                                                                                                                        </td>
                                                                                                                        <td align="right" colspan="2" style="width: 18%; color: Black">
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
                                                                                                    <asp:Label ID="Toltips" runat="server" Visible="false"></asp:Label>
                                                                                                    &nbsp;<asp:Label ID="lblMsg" Font-Size="12px" runat="server" ForeColor="#C00000"
                                                                                                        EnableViewState="false"></asp:Label>
                                                                                                </td>
                                                                                            </tr>
                                                                                            <tr>
                                                                                                <td id="bttd" runat="server" align="center" style="height: 25px;">
                                                                                                    <asp:HiddenField ID="HiddenField1" runat="server" />
                                                                                                </td>
                                                                                            </tr>
                                                                                            <tr>
                                                                                                <td colspan="3" align="center">
                                                                                                    <table width="99%" style="border: 0px solid #389Bc5; height: 25px;" cellspacing="0"
                                                                                                        cellpadding="0">
                                                                                                        <tr>
                                                                                                            <td width="40%" style="height: 40px">
                                                                                                                <asp:HiddenField ID="HFlastStatus" runat="server" />
                                                                                                            </td>
                                                                                                            <td style="border-top: 1px solid #389Bc5; border-right: 0px solid #389Bc5; border-bottom: 1px solid #389Bc5;
                                                                                                                border-left: 1px solid #389Bc5; text-align: center; height: 35px;">
                                                                                                                Status<span class="style1">*</span> :
                                                                                                                <asp:DropDownList ID="ddlstatus" runat="server" Width="130px">
                                                                                                                </asp:DropDownList>
                                                                                                            </td>
                                                                                                            <td style="border-top: 1px solid #389Bc5; border-right: 0px solid #389Bc5; border-bottom: 1px solid #389Bc5;
                                                                                                                border-left: 1px solid #389Bc5; text-align: center;" rowspan="2">
                                                                                                                Remarks<span class="style1">*</span> :
                                                                                                            </td>
                                                                                                            <td style="border: 1px solid #389Bc5; text-align: center;" rowspan="2">
                                                                                                                <asp:TextBox ID="txtAWB" runat="server" Height="59px" TextMode="MultiLine" Width="183px"></asp:TextBox>
                                                                                                            </td>
                                                                                                        </tr>
                                                                                                        <tr>
                                                                                                            <td style="height: 34px">
                                                                                                                <table width="100%" cellpadding="0" cellspacing="0">
                                                                                                                    <tr>
                                                                                                                        <td align="right" style="width: 20%; height: 25px">
                                                                                                                            <span style="color: Red;">*</span>PO Receipt No.
                                                                                                                        </td>
                                                                                                                        <td style="width: 2%;" align="left">
                                                                                                                            :
                                                                                                                        </td>
                                                                                                                        <td align="left" style="width: 50%; height: 25px">
                                                                                                                            <asp:TextBox ID="txtvendorinvoiceno" runat="server" Width="200px"></asp:TextBox>
                                                                                                                        </td>
                                                                                                                    </tr>
                                                                                                                </table>
                                                                                                            </td>
                                                                                                            <td style="border-right: 0px solid #389Bc5; border-bottom: 1px solid #389Bc5; border-left: 1px solid #389Bc5;
                                                                                                                text-align: center; height: 34px;">
                                                                                                                <asp:ImageButton ID="btnsubmit" runat="server" ImageUrl="~/images/but_submit.gif"
                                                                                                                    OnClick="btnsubmit_Click" OnClientClick="return validate()" Text="Submit" />
                                                                                                                &nbsp; &nbsp;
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
                                                                </table>
                                                            </td>
                                                        </tr>
                                                    </table>
                                                </ContentTemplate>
                                            </asp:UpdatePanel>
                                            <asp:UpdateProgress ID="UpdateProgress2" runat="server" AssociatedUpdatePanelID="UpdatePanel12">
                                                <ProgressTemplate>
                                                    <img src="../image/progress new.gif" />
                                                </ProgressTemplate>
                                            </asp:UpdateProgress>
                                        </td>
                                        <td>
                                            &nbsp;
                                        </td>
                                    </tr>
                                </table>
                            </div>


                   <br />
        </div>
    </div>
</asp:Content>
