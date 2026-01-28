<%@ Page Title="" Language="C#" MasterPageFile="~/BOL/Locmaster.master" AutoEventWireup="true"
    CodeFile="MSSWITDSPDispatchNote.aspx.cs" Inherits="DSP_DSPWITOMSPDispatchNote" %>

<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="cc1" %>
<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">
    <script src="../js/uplodify/jquery.uploadify.js" type="text/javascript"></script>
    <link rel="stylesheet" href="../assets/data-tables/DT_bootstrap.css" />
    <link href="../assets/fancybox/source/jquery.fancybox.css" rel="stylesheet">
    <script src="../assets/chosen-bootstrap/chosen/chosen.jquery.min.js" type="text/javascript"></script>
    <link rel="stylesheet" type="text/css" href="../assets/chosen-bootstrap/chosen/chosen.css" />
    <link rel="stylesheet" type="text/css" href="../assets/uniform/css/uniform.default.css" />
    <link rel="stylesheet" type="text/css" href="../assets/jquery-ui/jquery-ui-1.10.1.custom.min.css" />
    <script type="text/javascript" src="http://ajax.googleapis.com/ajax/libs/jqueryui/1.8.1/jquery-ui.min.js"></script>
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
						{ "sType": 'string-case', "aTargets": [8] }
                ],
                "aoColumns": [{ "bSortable": false },
                                { "bSortable": false },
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
                   Dispatch Details
                </div>
                <div class="content_pane_top_sep">
                </div>
            </div>
        </div>
    </div>
    <div class="content_pane_cont" id="Div1">
        <div align="center" style="width: 100%">
            <asp:UpdatePanel ID="UpdatePanel1" runat="server" UpdateMode="Conditional">
                <ContentTemplate>
                    <div class="content_pane_cont" id="contentPane">
                        <div align="center" style="width: 100%">
                            <br />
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
                                            <asp:Label ID="lblApprove" runat="server" ForeColor="Gray" Font-Bold="true" Enabled="false"
                                                Text="Approved"></asp:Label></a>
                                    </td>
                                    <td style="border-top: 1px solid #389Bc5; border-right: 1px solid #389Bc5; border-bottom: 1px solid #389Bc5;
                                        text-align: center">
                                        <a id="angerSend" runat="server" href="#">
                                            <asp:Label ID="HyperLink1" runat="server" Text="Dispatch Note" Font-Bold="true" Enabled="false"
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
                                        <a id="angerrecved" runat="server" href="#">
                                            <asp:Label ID="HyperLink3" runat="server" Text="Received" Font-Bold="true" Enabled="false"
                                                ForeColor="Gray"></asp:Label></a>
                                    </td>
                                    <%--<asp:ImageButton ID="imgbtn" runat="server" Height="30" ImageUrl="~/images/Remove_icon.png"
                                                                            OnClientClick="return confirm('Are you sure want to Remove this product?');"
                                                                            CommandName="Delete" CommandArgument='<%# Eval("SNo")%>' OnClick="PartialPostBack"/>--%>
                                    <td style="border-top: 1px solid #389Bc5; border-right: 1px solid #389Bc5; border-bottom: 1px solid #389Bc5;
                                        text-align: center">
                                        <asp:LinkButton ID="HyperLink6" runat="server" Font-Bold="true" Enabled="false" ForeColor="Gray"
                                            Text="Return Items"></asp:LinkButton>
                                    </td>
                                </tr>
                            </table>
                            <table border="0" cellpadding="0" cellspacing="0" width="100%">
                                <tr>
                                    <td align="center" style="height: 25px;">
                                        <asp:UpdateProgress ID="UpdateProgress1" runat="server" AssociatedUpdatePanelID="UpdatePanel1">
                                            <ProgressTemplate>
                                                <img src="../image/progress new.gif" />
                                            </ProgressTemplate>
                                        </asp:UpdateProgress>
                                    </td>
                                </tr>
                                <tr>
                                    <td align="center">
                                        <table border="0" cellpadding="0" cellspacing="0" width="100%" style="text-align: center;">
                                            <tr>
                                                <td align="left" style="padding-left: 25px; height: 35px;">
                                                    &nbsp;
                                                </td>
                                            </tr>
                                            <tr>
                                                <td align="center">
                                                    <table id="Table1" runat="server" class="infoTable" style="width: 100%; box-shadow: inset 0px 0px 1px #90B6D8;
                                                        border-radius: 10px;">
                                                        <tr>
                                                            <td align="center" style="width: 20%;">
                                                                <table width="100%">
                                                                    <tr>
                                                                        <td align="left" style="padding-left: 15px;">
                                                                          <img src="../images/logo.png" style="height: 60px; width:100px; padding: 13px 0px 20px 12px;" />
                                                                           
                                                                        </td>
                                                                    </tr>
                                                                   
                                                                </table>
                                                            </td>
                                                            <td align="left" style="width: 50%;">
                                                                <table width="100%">
                                                                    <tr>
                                                                        <td align="left" rowspan="4">
                                                                            <div align="center">
                                                                                <asp:Label ID="lblMsg1" Font-Size="12px" runat="server" ForeColor="#C00000" EnableViewState="false"></asp:Label>
                                                                            </div>
                                                                        </td>
                                                                    </tr>
                                                                </table>
                                                            </td>
                                                            <td align="left" style="width: 30%;">
                                                                <table width="100%" style="background: #FFFFCC; color: Black; font-weight: bold;">
                                                                    <tr>
                                                                        <td align="left" style="width: 35%;">
                                                                            <span style="color: Red;">*</span> Order No.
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
                                                                            <asp:TextBox ID="txtrequiredby" runat="server" Width="100px"></asp:TextBox>
                                                                            <asp:ImageButton ID="ImageButton2" Enabled="false" runat="server" ImageUrl="~/images/Calendar.gif"
                                                                                OnClientClick="return false" return="false" />
                                                                        </td>
                                                                    </tr>
                                                                </table>
                                                            </td>
                                                        </tr>
                                                        <tr>
                                                            <td colspan="3" align="center">
                                                                <table width="100%">
                                                                    <thead>
                                                                        <tr style="background: #F0F0F0; border: 1px solid #DDDDD7; height: 25px; font-weight: bold;">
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
                                                                            <td align="center" style="width: 30%; padding-top: 5px">
                                                                                <table width="100%" style="height: 70px;">
                                                                                    <tr>
                                                                                        <td align="left" style="width: 30%">
                                                                                            <asp:DropDownList ID="ddlFromID" runat="server" Font-Size="12px" Width="100px" AutoPostBack="true"
                                                                                                OnSelectedIndexChanged="ddlFromID_SelectedIndexChanged">
                                                                                                <asp:ListItem> Franchisee</asp:ListItem>
                                                                                                <asp:ListItem Value="2">Warehouse</asp:ListItem>
                                                                                                <asp:ListItem Value="0">PDP (B)</asp:ListItem>
                                                                                            </asp:DropDownList>
                                                                                        </td>
                                                                                        <td align="center" style="width: 5%">
                                                                                            :
                                                                                        </td>
                                                                                        <td align="left" style="width: 65%">
                                                                                            <asp:DropDownList ID="ddTware" runat="server" Font-Size="12px" Width="200px" AutoPostBack="true"
                                                                                                OnSelectedIndexChanged="ddTware_SelectedIndexChanged">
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
                                                                            <td align="left" style="width: 40%;">
                                                                                <table width="100%" style="height: 70px;">
                                                                                    <tr>
                                                                                        <td align="left" style="width: 20%">
                                                                                            <asp:Label ID="lblpdptype" runat="server"></asp:Label>
                                                                                        </td>
                                                                                        <td align="center" style="width: 5%">
                                                                                            :
                                                                                        </td>
                                                                                        <td align="left" style="width: 75%">
                                                                                        
                                                                                                        <asp:DropDownList ID="ddbranch" runat="server" Font-Size="12px" AutoPostBack="true"
                                                                                                            Width="220px" OnSelectedIndexChanged="ddbranch_SelectedIndexChanged">
                                                                                                        </asp:DropDownList>
                                                                                                  
                                                                                        </td>
                                                                                    </tr>
                                                                                    <tr>
                                                                                        <td align="left" style="width: 20%">
                                                                                            Contact Person
                                                                                        </td>
                                                                                        <td align="center" style="width: 5%">
                                                                                            :
                                                                                        </td>
                                                                                        <td align="left" style="width: 75%">
                                                                                            <asp:Label ID="lblbaranchc" runat="server">N/A</asp:Label>
                                                                                        </td>
                                                                                    </tr>
                                                                                    <tr>
                                                                                        <td align="left" style="width: 20%">
                                                                                            Mobile
                                                                                        </td>
                                                                                        <td align="center" style="width: 5%">
                                                                                            :
                                                                                        </td>
                                                                                        <td align="left" style="width: 75%">
                                                                                            <asp:Label ID="lblbranchmobile" runat="server">N/A</asp:Label>
                                                                                        </td>
                                                                                    </tr>
                                                                                    <tr>
                                                                                        <td align="left" style="width: 20%">
                                                                                            Email Id
                                                                                        </td>
                                                                                        <td align="center" style="width: 5%">
                                                                                            :
                                                                                        </td>
                                                                                        <td align="left" style="width: 75%">
                                                                                            <asp:Label ID="lblbranchEmail" runat="server">N/A</asp:Label>
                                                                                        </td>
                                                                                    </tr>
                                                                                    <tr>
                                                                                        <td align="left" style="width: 20%">
                                                                                            Address
                                                                                        </td>
                                                                                        <td align="center" style="width: 5%">
                                                                                            :
                                                                                        </td>
                                                                                        <td align="left" style="width: 75%">
                                                                                            <asp:Label ID="lblbranchAddress" runat="server">N/A</asp:Label>
                                                                                        </td>
                                                                                    </tr>
                                                                           <tr>
                                                                                        <td align="left" style="width: 20%">
                                                                                            Form
                                                                                        </td>
                                                                                        <td align="center" style="width: 5%">
                                                                                            :
                                                                                        </td>
                                                                                        <td align="left" style="width: 75%">
                                                                                            <asp:CheckBox ID="cform" runat="server" Font-Size="9px" Enabled="false"  Text="C Form" /> <asp:CheckBox ID="FForm" runat="server" Font-Size="9px"  Enabled="false"  Text="F Form" />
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
                                                                                            <asp:Label ID="txtbillingaddress" runat="server" Height="50px"></asp:Label>
                                                                                        </td>
                                                                                    </tr>
                                                                                </table>
                                                                            </td>
                                                                        </tr>
                                                                    </tbody>
                                                                </table>
                                                            </td>
                                                        </tr>
                                                    </table>
                                                    <br />
                                                    <br />
                                                </td>
                                            </tr>
                                            <tr>
                                                <td align="center" colspan="3">
                                                    <table id="tblStateGrid" runat="server" width="100%">
                                                        <tr>
                                                            <td>
                                                                <asp:Repeater ID="StateGrid" runat="server" OnItemCommand="StateGrid_ItemCommand"
                                                                    OnItemDataBound="StateGrid_ItemDataBound">
                                                                    <HeaderTemplate>
                                                                        <table id="tblDataTables" cellpadding="0" cellspacing="0" style="width: 100%;" class="display format">
                                                                            <thead>
                                                                                <tr style="background-color: #F0F0F0">
                                                                                    <th style="width: 30px">
                                                                                        S.No.
                                                                                    </th>
                                                                                    <th style="width: 200px">
                                                                                        Product Name
                                                                                    </th>
                                                                                    <th style="width: 50px">
                                                                                        TEWP
                                                                                    </th>
                                                                                    <th style="width: 50px">
                                                                                        Tax (%)
                                                                                    </th>
                                                                                    <th style="width: 50px">
                                                                                        Tax Amount
                                                                                    </th>
                                                                                    <th style="width: 50px">
                                                                                        Qty.
                                                                                    </th>
                                                                                    <th style="width: 50px">
                                                                                        Received Qty.
                                                                                    </th>
                                                                                    <th style="width: 50px">
                                                                                        Net Amount
                                                                                    </th>
                                                                                    <th style="width: 50px;">
                                                                                        Dispatch
                                                                                    </th>
                                                                                </tr>
                                                                            </thead>
                                                                    </HeaderTemplate>
                                                                    <ItemTemplate>
                                                                        <tr>
                                                                            <td style="width: 30px">
                                                                                <%# Container.ItemIndex + 1%>
                                                                            </td>
                                                                            <td align="left" style="width: 200px">
                                                                                <asp:Label ID="lblavailable" Visible="false" runat="server"></asp:Label>
                                                                                <asp:Label ID="lblproductname" runat="server" Text='<%# Eval("Pname")%>'></asp:Label>&nbsp;(<asp:Label
                                                                                    ID="lblpcode" runat="server" Text='<%# Eval("Pcode")%>'></asp:Label>)
                                                                                <asp:Label ID="lblpid" runat="server" Visible="false" Text='<%# Eval("PID")%>'></asp:Label>
                                                                            </td>
                                                                            <td align="right" style="width: 50px">
                                                                                <asp:Label ID="lblMRP" runat="server" Visible="false" Text='<%# Eval("MRP","{0:f}") %>'></asp:Label>
                                                                                <asp:Label ID="lblFP" runat="server" Text='<%# Eval("FP","{0:f}") %>'></asp:Label>
                                                                            </td>
                                                                            <td align="right" style="width: 50px">
                                                                                <asp:Label ID="lbltaxshow" runat="server" Text='<%# Eval("TaxrateShow") %>'></asp:Label>
                                                                                <asp:Label ID="lbltaxhead" runat="server" Visible="false" Text='<%# Eval("TaxHead") %>'></asp:Label>
                                                                                <asp:Label ID="lbltaxrate" runat="server" Visible="false" Text='<%# Eval("Taxrate") %>'></asp:Label>
                                                                            </td>
                                                                            <td align="right" style="width: 50px">
                                                                                <asp:Label ID="lbltaxamount" runat="server" Text='<%# Eval("TaxAmount","{0:f}") %>'></asp:Label>
                                                                            </td>
                                                                            <td align="right" style="width: 100px">
                                                                                <asp:Label ID="lblbarcode" runat="server" Visible="false" Text='<%# Eval("barcode")%>'></asp:Label>
                                                                                <asp:Label ID="lblUID" runat="server" Visible="false" Text='<%# Eval("UID")%>'></asp:Label>
                                                                                <asp:Label ID="lblptcidR" runat="server" Visible="false" Text='<%# Eval("PTCID")%>'></asp:Label>
                                                                                <asp:Label ID="lblcomoidR" runat="server" Visible="false" Text='<%# Eval("commodity_id")%>'></asp:Label>
                                                                                <asp:TextBox ID="lblQTY" runat="server" AutoPostBack="true" Enabled="false" OnTextChanged="txtbx_TextChanged"
                                                                                    Text='<%# Eval("QTY") %>' Width="40px"></asp:TextBox>
                                                                                <cc1:FilteredTextBoxExtender ID="FilteredTextBoxExtender1" runat="server" TargetControlID="lblQTY"
                                                                                    ValidChars="0123456789">
                                                                                </cc1:FilteredTextBoxExtender>
                                                                                <asp:Label ID="lblToUnit" runat="server" Text='<%# Eval("U_code")%>'></asp:Label>
                                                                            </td>
                                                                            <td align="right" style="width: 100px">
                                                                                <asp:TextBox ID="txtreceiveQty" runat="server" AutoPostBack="true" Enabled="false"
                                                                                    Text='<%# Eval("QTY") %>' Width="40px"></asp:TextBox>
                                                                                <asp:Label ID="lblreceiveunit" runat="server" Text='<%# Eval("U_code")%>'></asp:Label>
                                                                            </td>
                                                                            <td align="right" style="width: 50px">
                                                                                <asp:Label ID="lblrowMRP" runat="server" Text='<%# Eval("totalMRP","{0:f}") %>'></asp:Label>
                                                                            </td>
                                                                            <td align="center" style="width: 50px;">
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
                                                        <tr style="background-color: #F0F0F0">
                                                            <td>
                                                            </td>
                                                        </tr>
                                                        <tr>
                                                            <td align="center">
                                                                <br />
                                                                <br />
                                                            </td>
                                                        </tr>
                                                        <tr id="trmodalpopup" runat="server" visible="false">
                                                            <td align="center">
                                                                <asp:Button ID="btnShowPopup" runat="server" Style="display: none" />
                                                                <cc1:ModalPopupExtender ID="ModalPopupExtender1" runat="server" PopupControlID="ModalPanel"
                                                                    CancelControlID="ImageButton4" BackgroundCssClass="modalBackground" TargetControlID="btnShowPopup" />
                                                                <asp:Panel ID="ModalPanel" runat="server" Width="40%" BackColor="White" ForeColor="Black"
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
                                                                                            <span class="style1">*</span>TEWP: &nbsp;
                                                                                        </td>
                                                                                        <td align="left" height="25px">
                                                                                            <asp:TextBox ID="txtpanelMRP" runat="server" Width="55px" Enabled="true" Font-Size="11px">0</asp:TextBox>
                                                                                            <cc1:FilteredTextBoxExtender ID="FilteredTextBoxExtender2" runat="server" TargetControlID="txtpanelMRP"
                                                                                                ValidChars=".0123456789">
                                                                                            </cc1:FilteredTextBoxExtender>
                                                                                            /<asp:Label ID="lblpanelUnitpieces" runat="server" Font-Size="11px">lblUID</asp:Label><asp:Label
                                                                                                ID="lblpanelunitUID" runat="server" Visible="false" Font-Size="11px"></asp:Label>
                                                                                        </td>
                                                                                    </tr>
                                                                                    <tr>
                                                                                        <td align="right">
                                                                                            <span class="style1">*</span>Available qty.: &nbsp;
                                                                                        </td>
                                                                                        <td align="left" height="25px">
                                                                                            <asp:TextBox ID="txtAvailableQty" runat="server" Width="55px" Enabled="false" Font-Size="11px">0</asp:TextBox>
                                                                                            <cc1:FilteredTextBoxExtender ID="FilteredTextBoxExtender3" runat="server" TargetControlID="txtAvailableQty"
                                                                                                ValidChars="-0123456789">
                                                                                            </cc1:FilteredTextBoxExtender>
                                                                                            <asp:Label ID="lblFPrice" runat="server" Visible="false">0</asp:Label>
                                                                                            <asp:Label ID="lblptcid" runat="server" Visible="false">1</asp:Label>
                                                                                            <asp:Label ID="lblcomoid" runat="server" Visible="false">131</asp:Label>
                                                                                            <asp:Label ID="lbltotalamount" runat="server" Visible="false">131</asp:Label>
                                                                                        </td>
                                                                                    </tr>
                                                                                    <tr runat="server" id="tr1">
                                                                                        <td align="right">
                                                                                            <span class="style1">*</span>Batch No.: &nbsp;
                                                                                        </td>
                                                                                        <td align="left" height="25px">
                                                                                            <asp:TextBox ID="txbatchno" runat="server" Width="160px" Font-Size="11px" OnTextChanged="txtpanelsameQty_TextChanged">0</asp:TextBox>
                                                                                        </td>
                                                                                    </tr>
                                                                                    <tr runat="server" id="trlot" visible="false">
                                                                                        <td align="right">
                                                                                            <span class="style1">*</span>Available Lot No.: &nbsp;
                                                                                        </td>
                                                                                        <td align="left" height="25px">
                                                                                            <asp:DropDownList ID="ddllotno" runat="server" Font-Size="10px" Width="200px">
                                                                                            </asp:DropDownList>
                                                                                        </td>
                                                                                    </tr>
                                                                                    <tr>
                                                                                        <td align="right">
                                                                                            <span class="style1">*</span>Dispatch qty.: &nbsp;
                                                                                        </td>
                                                                                        <td align="left" height="25px">
                                                                                            <asp:TextBox ID="txtpanelsameQty" runat="server" Width="55px" Font-Size="11px" OnTextChanged="txtpanelsameQty_TextChanged">0</asp:TextBox>/<asp:Label
                                                                                                ID="lblrequested" runat="server"></asp:Label>
                                                                                            <cc1:FilteredTextBoxExtender ID="FilteredTextBoxExtender4" runat="server" TargetControlID="txtpanelsameQty"
                                                                                                ValidChars="0123456789">
                                                                                            </cc1:FilteredTextBoxExtender>
                                                                                        </td>
                                                                                    </tr>
                                                                                    <tr>
                                                                                        <td align="center" colspan="2">
                                                                                            <asp:ImageButton ID="ImageButton3" runat="server" ImageUrl="~/images/but_add.gif"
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
                                                            <td align="center" style="height: 25px;">
                                                                <asp:UpdateProgress ID="UpdateProgress2" runat="server" AssociatedUpdatePanelID="UpdatePanel1">
                                                                    <ProgressTemplate>
                                                                        <img src="../image/progress new.gif" />
                                                                    </ProgressTemplate>
                                                                </asp:UpdateProgress>
                                                            </td>
                                                        </tr>
                                                        <tr>
                                                            <td align="center">
                                                                <br />
                                                                <asp:GridView ID="grdNewRECEIVED" runat="server" AutoGenerateColumns="false" Width="100%"
                                                                    OnRowDataBound="grdNewRECEIVED_RowDataBound" HeaderStyle-CssClass="display format"
                                                                    ShowFooter="true" FooterStyle-CssClass="footer" OnRowDeleting="OnRowDeleting">
                                                                    <Columns>
                                                                        <asp:TemplateField HeaderText="Sl.No.">
                                                                            <ItemTemplate>
                                                                                <%# Eval("SNo")%>
                                                                            </ItemTemplate>
                                                                            <ItemStyle HorizontalAlign="Left" Width="5%" />
                                                                            <HeaderStyle HorizontalAlign="Center" Font-Size="12px" Font-Bold="false" />
                                                                        </asp:TemplateField>
                                                                        <asp:TemplateField HeaderText="Batch No.">
                                                                            <ItemTemplate>
                                                                                <asp:Label ID="lblBATCHNO" runat="server" Text='<%# Eval("BATCHNO")%>'></asp:Label>
                                                                                <asp:Label ID="lblBARCODEImageURL" runat="server" Visible="false" Text='<%# Eval("BARCODEImageURL")%>'></asp:Label>
                                                                                <asp:Label ID="lblenablebarcode" runat="server" Visible="false" Text='<%# Eval("ENABLEPRINTBAR")%>'></asp:Label>
                                                                                <asp:Label ID="lblRE_DE_DID" runat="server" Visible="false" Text='<%# Eval("RE_DE_DID")%>'></asp:Label>
                                                                            </ItemTemplate>
                                                                            <ItemStyle HorizontalAlign="Center" Width="10%" />
                                                                            <HeaderStyle HorizontalAlign="Center" Font-Size="12px" Font-Bold="false" />
                                                                        </asp:TemplateField>
                                                                        <asp:TemplateField HeaderText="Barcode">
                                                                            <ItemTemplate>
                                                                                <asp:Label ID="lblExpiryDate" runat="server" Visible="false" Text='<%# Eval("ExpiryDate")%>'>ExpiryDate</asp:Label>
                                                                                <asp:Label ID="lblnaexpiry" runat="server" Visible="false" Text="N/A"></asp:Label>
                                                                                <asp:Label ID="lblpid" runat="server" Visible="false" Text='<%# Eval("pid")%>'></asp:Label>
                                                                                <asp:Label ID="lblBARCODE" runat="server" Text='<%# Eval("BARCODE")%>'></asp:Label>
                                                                            </ItemTemplate>
                                                                            <ItemStyle HorizontalAlign="Left" Width="10%" />
                                                                            <HeaderStyle HorizontalAlign="Center" Font-Size="12px" Font-Bold="false" />
                                                                        </asp:TemplateField>
                                                                        <asp:TemplateField HeaderText="Product Name">
                                                                            <ItemTemplate>
                                                                                <asp:Label ID="lblpname" runat="server" Text='<%# Eval("pname")%>'></asp:Label>
                                                                                (<asp:Label ID="lblpcode" runat="server" Text='<%# Eval("PCODE")%>'></asp:Label>)
                                                                            </ItemTemplate>
                                                                            <ItemStyle HorizontalAlign="Left" Width="20%" />
                                                                            <HeaderStyle HorizontalAlign="Center" Font-Size="12px" Font-Bold="false" />
                                                                        </asp:TemplateField>
                                                                       
                                                                        <asp:TemplateField HeaderText="TEWP">
                                                                            <ItemTemplate>
                                                                                <asp:Label ID="lblMRP" runat="server" Visible="false" Text='<%# Eval("MRP","{0:f}")%>'>MRP</asp:Label>
                                                                                <asp:Label ID="lblUID" runat="server" Visible="false" Text='<%# Eval("UID")%>'></asp:Label>
                                                                                <asp:Label ID="lblPTCIDG" runat="server" Visible="false" Text='<%# Eval("PTCID")%>'></asp:Label>
                                                                                <asp:Label ID="lblCOMOIDG" runat="server" Visible="false" Text='<%# Eval("COMOID")%>'></asp:Label>
                                                                                <asp:Label ID="lblUnitType" runat="server" Visible="false" Text='<%# Eval("UnitType")%>'></asp:Label>
                                                                                <asp:Label ID="lblFPG" runat="server" Text='<%# Eval("FP","{0:f}")%>'>FP</asp:Label>
                                                                            </ItemTemplate>
                                                                            <ItemStyle HorizontalAlign="Right" Width="5%" />
                                                                            <HeaderStyle HorizontalAlign="Center" Font-Size="12px" Font-Bold="false" />
                                                                        </asp:TemplateField>
                                                                        <asp:TemplateField HeaderText="Tax (%)">
                                                                            <ItemTemplate>
                                                                                <asp:Label ID="showTaxType" runat="server"></asp:Label>
                                                                                <asp:Label ID="lbltaxrate" runat="server" Visible="false" Text='<%# Eval("TaxRate","{0:f}")%>'></asp:Label>
                                                                                <asp:Label ID="lbltaxhead" runat="server" Visible="false" Text='<%# Eval("TaxHead" )%>'></asp:Label>
                                                                            </ItemTemplate>
                                                                            <ItemStyle HorizontalAlign="Right" Width="6%" />
                                                                            <HeaderStyle HorizontalAlign="Center" Font-Size="12px" Font-Bold="false" />
                                                                        </asp:TemplateField>
                                                                        <asp:TemplateField HeaderText="Tax Amount">
                                                                            <ItemTemplate>
                                                                                <asp:Label ID="lblTaxAmount" runat="server" Text='<%# Eval("TaxAmount","{0:f}")%>'></asp:Label>
                                                                            </ItemTemplate>
                                                                            <ItemStyle HorizontalAlign="Right" Width="5%" />
                                                                            <HeaderStyle HorizontalAlign="Center" Font-Size="12px" Font-Bold="false" />
                                                                        </asp:TemplateField>
                                                                        <asp:TemplateField HeaderText="Dispatch Qty.">
                                                                            <ItemTemplate>
                                                                                <asp:Label ID="lblreceivedqty" runat="server" Text='<%# Eval("Qty")%>'>receivedqty</asp:Label>&nbsp;&nbsp;
                                                                            </ItemTemplate>
                                                                            <ItemStyle HorizontalAlign="left" Width="5%" />
                                                                            <HeaderStyle HorizontalAlign="Center" Font-Size="12px" Font-Bold="false" />
                                                                        </asp:TemplateField>
                                                                        <asp:TemplateField HeaderText="Net Amount">
                                                                            <ItemTemplate>
                                                                                <asp:Label ID="lbltotalAmount" runat="server" Text='<%# Eval("TotalMRP")%>'> </asp:Label>
                                                                            </ItemTemplate>
                                                                            <ItemStyle HorizontalAlign="Right" Width="5%" />
                                                                            <HeaderStyle HorizontalAlign="Center" Font-Size="12px" Font-Bold="false" />
                                                                        </asp:TemplateField>
                                                                        <asp:CommandField ShowDeleteButton="True" ButtonType="Button" HeaderText="Remove"
                                                                            HeaderStyle-Width="5%" ItemStyle-Width="5%" HeaderStyle-Font-Bold="false" />
                                                                        <asp:TemplateField>
                                                                    <ItemTemplate>
                                                                        <tr id="trcombo" runat="server">
                                                                            <td colspan="14" style="font-size: 10px; width:100%">
                                                                                <asp:GridView ID="GridView2" runat="server" AutoGenerateColumns="false" ForeColor="#3366CC" OnRowDataBound="GridView2_RowDataBound" ShowFooter="false" ShowHeader="false" Width="100%">
                                                                                    <Columns>
                                                                                        <asp:TemplateField HeaderText="S.No" HeaderStyle-HorizontalAlign="Center">
                                                                                            <HeaderStyle />
                                                                                            <ItemStyle HorizontalAlign="Left" Width="5%" />
                                                                                            <ItemTemplate>
                                                                                                <asp:Label ID="lblsno" runat="server" Text="<%#Container.DataItemIndex+1 %>"></asp:Label>
                                                                                            </ItemTemplate>
                                                                                        </asp:TemplateField>

                                                                                        <asp:TemplateField HeaderText="Batch No.">
                                                                                            <ItemTemplate>
                                                                                                <asp:Label ID="lblBATCHNO" runat="server">0</asp:Label>
                                                                                            </ItemTemplate>
                                                                                            <ItemStyle HorizontalAlign="Center" Width="10.5%" />
                                                                                            <HeaderStyle HorizontalAlign="Center" Font-Size="12px" Font-Bold="false" />
                                                                                        </asp:TemplateField>                                                                                        
                                                                                       
                                                                                        <asp:TemplateField HeaderText="BARCODE">
                                                                                            <ItemTemplate>
                                                                                                <asp:Label ID="Label6" runat="server" Text='<%# Eval("pcode")%>'></asp:Label>
                                                                                            </ItemTemplate>
                                                                                            <ItemStyle HorizontalAlign="Left" Width="10%" />
                                                                                            <HeaderStyle HorizontalAlign="Center" Font-Size="12px" Font-Bold="false" />
                                                                                        </asp:TemplateField>

                                                                                        <asp:TemplateField HeaderText="Product Name" HeaderStyle-HorizontalAlign="Left">
                                                                                            <ItemStyle HorizontalAlign="Left" Width="21%" />
                                                                                            <ItemTemplate>
                                                                                                <asp:Label ID="Label7" runat="server" Text='<%# Eval("Pname")%>'></asp:Label>
                                                                                                (<asp:Label ID="lblsKuno" runat="server" Text='<%# Eval("Pcode")%>'></asp:Label>)                                                                                        
                                                                                            </ItemTemplate>
                                                                                        </asp:TemplateField>
                                                                                        <%--<asp:TemplateField HeaderText="MRP" HeaderStyle-HorizontalAlign="Left">
                                                                                            <ItemStyle HorizontalAlign="Left" Width="7%" />
                                                                                            <ItemTemplate>
                                                                                                <asp:Label ID="Label8" runat="server" Text='<%# Eval("CMRP","{0:f}") %>'></asp:Label>
                                                                                            </ItemTemplate>
                                                                                        </asp:TemplateField>--%>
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
                                                                                            <ItemStyle HorizontalAlign="right" Width="5%" />
                                                                                            <ItemTemplate>
                                                                                                <asp:Label ID="lblTEWP" runat="server" Text='<%#Eval("TEWPSP","{0:f}") %>'>0.00</asp:Label>
                                                                                            </ItemTemplate>
                                                                                        </asp:TemplateField>

                                                                                        <asp:TemplateField HeaderText="Tax(%)" HeaderStyle-HorizontalAlign="Left">
                                                                                            <ItemStyle HorizontalAlign="Left" Width="6.5%" />
                                                                                            <ItemTemplate>
                                                                                                <asp:Label ID="lbltaxheadG" runat="server" Text='<%#Eval("TaxHead")%>' Visible="true"></asp:Label>
                                                                                                <asp:Label ID="lbltaxrateG" runat="server" Text='<%#Eval("TaxRate","{0:f}") %>' Visible="true"></asp:Label>
                                                                                                <asp:Label ID="lblGtaxAmount" runat="server" Text='<%#Eval("TaxAmount","{0:f}") %>' Visible="false"></asp:Label>
                                                                                                <%--<asp:Label ID="showTaxType" runat="server" Text='<%#Eval("Showtax") %>'></asp:Label>--%>
                                                                                            </ItemTemplate>
                                                                                        </asp:TemplateField>
                                                                                        <asp:TemplateField HeaderText="Tax Amount">
                                                                                            <ItemTemplate>
                                                                                                <asp:Label ID="lbltaxAmountG" runat="server" Text='<%# Eval("TaxAmount","{0:f}")%>'>N/A</asp:Label>
                                                                                            </ItemTemplate>
                                                                                            <ItemStyle HorizontalAlign="Right" Width="5%" />
                                                                                            <HeaderStyle HorizontalAlign="Center" Font-Size="12px" Font-Bold="false" />
                                                                                        </asp:TemplateField>
                                                                                        <asp:TemplateField HeaderText="Qty" HeaderStyle-HorizontalAlign="Left">
                                                                                            <ItemStyle HorizontalAlign="left" Width="5%" />
                                                                                            <ItemTemplate>
                                                                                                <asp:Label ID="lblquantityG" runat="server" Text='<%# Eval("quantity")%>'></asp:Label>
                                                                                            </ItemTemplate>
                                                                                        </asp:TemplateField>
                                                                                        <asp:TemplateField HeaderText="Net Amount" HeaderStyle-HorizontalAlign="Left">
                                                                                            <ItemStyle HorizontalAlign="right" Width="5%" />
                                                                                            <ItemTemplate>
                                                                                                <asp:Label ID="NetAmount" runat="server">0.00</asp:Label>
                                                                                            </ItemTemplate>
                                                                                        </asp:TemplateField>
                                                                                          <asp:TemplateField HeaderText="Margin" HeaderStyle-HorizontalAlign="Left">
                                                                                            <ItemStyle HorizontalAlign="right" Width="50px" />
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
                                                            <td>
                                                                <table width="100%">
                                                                    <tr>
                                                                        <td style="width: 100px">
                                                                        </td>
                                                                        <td style="width: 100px">
                                                                        </td>
                                                                        <td style="width: 100px">
                                                                        </td>
                                                                        <td style="width: 100px">
                                                                        </td>
                                                                        <td style="width: 100px">
                                                                        </td>
                                                                        <td style="width: 50px">
                                                                        </td>
                                                                        <td style="width: 50px">
                                                                        </td>
                                                                    </tr>
                                                                </table>
                                                            </td>
                                                        </tr>
                                                        <tr>
                                                            <td style="height: 30px;">
                                                                <table id="FIELDSET1" runat="server" style="width: 100%;">
                                                                    <tr>
                                                                        <td align="center" colspan="6">
                                                                            &nbsp;<asp:Label ID="lblMsg" Font-Size="12px" runat="server" ForeColor="#C00000"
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
                                                            </td>
                                                        </tr>
                                                        <tr>
                                                            <td style="height: 30px;">
                                                                <table id="Table2" runat="server" visible="false" style="width: 100%;">
                                                                    <tr>
                                                                        <td align="center" colspan="6">
                                                                            &nbsp;<asp:Label ID="Label2" Font-Size="12px" runat="server" ForeColor="#C00000"
                                                                                EnableViewState="false"></asp:Label>
                                                                        </td>
                                                                    </tr>
                                                                    <tr>
                                                                        <td align="right" colspan="6">
                                                                            <asp:Label ID="lblbalance" visible="false" runat="server">0.00</asp:Label>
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
                                                                                    <td align="center" style="width: 45%;">
                                                                                        <table width="99%" style="border: 0px solid #389Bc5; height: 25px;" cellspacing="0"
                                                                                            cellpadding="0">
                                                                                            <tr>
                                                                                                <td style="border-top: 1px solid #389Bc5; border-right: 0px solid #389Bc5; border-bottom: 1px solid #389Bc5;
                                                                                                    border-left: 1px solid #389Bc5; text-align: center; height: 35px;">
                                                                                                    Status <span style="color: #CC3300">*</span> :
                                                                                                    <asp:DropDownList ID="ddlstatus" runat="server" Font-Size="12px" Width="130px">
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
                                                                                                    <asp:HiddenField ID="HFlastStatus" runat="server" />
                                                                                                    <asp:ImageButton ID="btnsubmit" runat="server" ImageUrl="~/images/but_submit.gif"
                                                                                                        OnClick="btnsubmit_Click" OnClientClick="return valid()" Text="Submit" Style="height: 17px" />
                                                                                                    &nbsp;
                                                                                                </td>
                                                                                            </tr>
                                                                                        </table>
                                                                                    </td>
                                                                                    <td align="right" style="width: 55%;">
                                                                                        <table id="TB1" cellpadding="0" cellspacing="0" runat="server" style="width: 100%;
                                                                                            font-family: Verdana; font-size: x-small;">
                                                                                             <tr>
                                                                                    <td colspan="4" align="right">
                                                                                        TEWP : Tax Exclusive Whosale Price
                                                                                    </td>
                                                                                </tr>
                                                                                            <tr>
                                                                                                <td align="right" style="width: 50%; height: 25px">
                                                                                                    <strong>&nbsp;Total TEWP (Rs.)</strong>
                                                                                                </td>
                                                                                                <td align="left" axis="left" style="width: 2%;">
                                                                                                    :
                                                                                                </td>
                                                                                                <td align="right" colspan="2" style="width: 18%;">
                                                                                                    <asp:Label ID="lblSubT" runat="server" Text="0.00"></asp:Label>
                                                                                                </td>
                                                                                            </tr>
                                                                                           
                                                                                            <tr>
                                                                                                <td align="right" style="width: 50%; height: 25px;">
                                                                                                    <strong>(+) Tax Amount (Rs.)</strong>
                                                                                                </td>
                                                                                                <td align="left" axis="left" style="width: 2%;">
                                                                                                    :
                                                                                                </td>
                                                                                                <td align="left">
                                                                                                </td>
                                                                                                <td align="right">
                                                                                                    <asp:Label ID="lblTax" runat="server">0.00</asp:Label>
                                                                                                </td>
                                                                                            </tr>
                                                                                            <tr>
                                                                                                <td align="right" style="width: 50%; height: 25px">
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
                                                                                                <td align="right" style="width: 50%; height: 25px">
                                                                                                    <strong>Shipping/Handling Charge (Rs.)&nbsp; </strong>
                                                                                                </td>
                                                                                                <td style="width: 2%;" axis="left" align="left">
                                                                                                    :
                                                                                                </td>
                                                                                                <td align="right" colspan="2" style="width: 18%;">
                                                                                                    <asp:TextBox ID="lblhandling" runat="server" Width="71px" Font-Size="10px" AutoPostBack="True"
                                                                                                        OnTextChanged="lblhandling_TextChanged">0.00</asp:TextBox>
                                                                                                    <cc1:FilteredTextBoxExtender ID="FilteredTextBoxExtender6" runat="server" TargetControlID="lblhandling"
                                                                                                        ValidChars=".0123456789">
                                                                                                    </cc1:FilteredTextBoxExtender>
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
                                                                                                    <strong>Grand Total</strong>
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
                                                                            <asp:Literal ID="Literal2" runat="server" Visible="false"></asp:Literal>
                                                                            <asp:Label ID="Label3" runat="server" Visible="false"></asp:Label>
                                                                        </td>
                                                                    </tr>
                                                                    <tr>
                                                                        <td align="center" colspan="6">
                                                                            &nbsp;<asp:Label ID="Label4" Font-Size="12px" runat="server" ForeColor="#C00000"
                                                                                EnableViewState="false"></asp:Label>
                                                                        </td>
                                                                    </tr>
                                                                    <tr>
                                                                        <td align="center" colspan="6">
                                                                            <asp:ValidationSummary ID="ValidationSummary2" runat="server" ShowMessageBox="True"
                                                                                ShowSummary="False" ValidationGroup="g1" />
                                                                        </td>
                                                                    </tr>
                                                                </table>
                                                            </td>
                                                        </tr>
                                                    </table>
                                                    <asp:Literal ID="Literal1" runat="server" Visible="false"></asp:Literal>
                                                    <asp:Label ID="Toltips" runat="server" Visible="false"></asp:Label>
                                                </td>
                                            </tr>
                                        </table>
                                    </td>
                                </tr>
                            </table>
                        </div>
                    </div>
                </ContentTemplate>
                <Triggers>
                    <asp:PostBackTrigger ControlID="ImageButton3" />
                </Triggers>
            </asp:UpdatePanel>
        </div>
</asp:Content>
