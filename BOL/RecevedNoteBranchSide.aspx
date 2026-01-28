<%@ Page Title="" Language="C#" MasterPageFile="~/BOL/Locmaster.master" AutoEventWireup="true"
    CodeFile="RecevedNoteBranchSide.aspx.cs" Inherits="LOC_RecevedNoteBranchSide" %>

<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="cc1" %>
<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">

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
                "aoColumns": [

                                null,
                                null,
                                null,
                                null,
                                null,
                                null,
                                null,
                                null,
                                { "bSortable": false }
                ]
            });
        });

    </script>
    <script type="text/javascript" language="javascript">

        function checklenth() {
            if (document.getElementById("ctl00_ContentPlaceHolder1_txtscanbc").value != "") {
                // alert(document.getElementById("ctl00_ContentPlaceHolder1_txtscanbc").value);
                document.getElementById("ctl00_ContentPlaceHolder1_txtbarcode").value = document.getElementById("ctl00_ContentPlaceHolder1_txtscanbc").value;
            }

        }



        function valid2() {

            if (document.getElementById('<%=ddlstatus.ClientID %>').selectedIndex == 0) {
                alert("Please Select Status !");
                document.getElementById('<%=ddlstatus.ClientID %>').focus();
                return false;
            }
            if (document.getElementById('<%=txtAWB.ClientID%>').value == "") {
                alert("Please Enter Remarks !!");
                document.getElementById('<%=txtAWB.ClientID%>').focus();
                return false;
            }
        }
    </script>

    <div class="content_pane_top">
        <div class="content_pane_top_right">
            <div class="content_pane_mid">
                <div class="content_pane_top_head">
                </div>
                <div class="content_pane_top_status">
                  Bill To MSS/DSS Details
                </div>
                <div class="content_pane_top_sep">
                </div>
            </div>
        </div>
    </div>
    <div class="widget-body" id="ManageProductBox">
                            <div align="center" style="width: 100%">
                                <table width="99%" style="border: 0px solid #389Bc5; height: 25px;" cellspacing="0"
                                    cellpadding="0">
                                    <tr>
                                        <td width="40%" style="height: 40px">
                                            <asp:HiddenField ID="HFlastStatus" runat="server" />
                                        </td>
                                        <td>
                                        </td>
                                        <td>
                                        </td>
                                        <td>
                                        </td>
                                    </tr>
                                </table>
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
                                        <td style="border-top: 1px solid #389Bc5; border-right: 1px solid #389Bc5; border-bottom: 1px solid #389Bc5;
                                            text-align: center">
                                            <asp:LinkButton ID="HyperLink6" runat="server" Font-Bold="true" Enabled="false" ForeColor="Gray"
                                                Text="Return Items"></asp:LinkButton>
                                        </td>
                                    </tr>
                                </table>
                                <table border="0" cellpadding="0" cellspacing="0" width="100%">
                                    <tr>
                                        <td align="center">
                                            <asp:UpdateProgress ID="UpdateProgress1" runat="server" AssociatedUpdatePanelID="UpdatePanel1">
                                                <ProgressTemplate>
                                                    <img src="../image/progress new.gif" />
                                                </ProgressTemplate>
                                            </asp:UpdateProgress>
                                            <asp:UpdatePanel ID="UpdatePanel1" runat="server">
                                                <ContentTemplate>
                                                    <table border="0" cellpadding="0" cellspacing="0" width="100%" style="text-align: center;">
                                                        <tr>
                                                            <td align="left" style="padding-left: 25px; height: 35px;">
                                                                &nbsp;
                                                            </td>
                                                        </tr>
                                                        <tr>
                                                            <td align="center">
                                                                <table id="Table1" runat="server" class="infoTable" style="width: 100%; box-shadow: inset 0px 0px 8px #90B6D8;
                                                                    border-radius: 10px;">
                                                                    <tr>
                                                                        <td align="center" style="width: 20%;">
                                                                            <table width="100%">
                                                                                <tr>
                                                                                    <td align="left" style="padding-left: 15px;">
                                                                                        <asp:Image ID="conpanylogo" runat="server" visible="false" Width="100px" Height="60px" />
                                                                                                <img src="../images/logo.png" style="height: 50px; padding: 13px 0px 20px 12px;" />
                                                                                    </td>
                                                                                </tr>
                                                                                <tr>
                                                                                    <td align="left" style="padding-left: 15px;">
                                                                                        <asp:Label ID="lblcompanyaddress" runat="server" visible="false"></asp:Label>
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
                                                                                        <asp:ImageButton ID="ImageButton2" runat="server" ImageUrl="~/images/Calendar.gif"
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
                                                                                                        <asp:DropDownList ID="ddlFromID" runat="server" Width="100px" AutoPostBack="true"
                                                                                                            OnSelectedIndexChanged="ddlFromID_SelectedIndexChanged">
                                                                                                            <asp:ListItem> -- From --</asp:ListItem>
                                                                                                            <asp:ListItem Value="2">Warehouse</asp:ListItem>
                                                                                                            <asp:ListItem Value="0">PDP (B)</asp:ListItem>
                                                                                                        </asp:DropDownList>
                                                                                                    </td>
                                                                                                    <td align="center" style="width: 5%">
                                                                                                        :
                                                                                                    </td>
                                                                                                    <td align="left" style="width: 65%">
                                                                                                        <asp:DropDownList ID="ddTware" runat="server" Width="200px" AutoPostBack="true" OnSelectedIndexChanged="ddTware_SelectedIndexChanged">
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
                                                                                                        <table width="100%">
                                                                                                            <tr>
                                                                                                                <td align="left" style="width: 80%">
                                                                                                                    <asp:DropDownList ID="ddbranch" runat="server" AutoPostBack="true" Width="220px"
                                                                                                                        OnSelectedIndexChanged="ddbranch_SelectedIndexChanged">
                                                                                                                    </asp:DropDownList>
                                                                                                                </td>
                                                                                                                <td align="center" style="width: 20%">
                                                                                                                    <asp:CheckBox ID="cform" runat="server" Text="F Form" />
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
                                                                                    <table id="tblDataTables" cellpadding="0" cellspacing="0" style="width: 100%;"  class="display format">
                                                                                        <thead>
                                                                                            <tr>
                                                                                                <tr style="background-color: #F0F0F0">
                                                                                                    <th>
                                                                                                        S.No. </th>
                                                                                                        <th style="width: 200px">
                                                                                                            Product Name
                                                                                                        </th>
                                                                                                        <th style="width: 50px">
                                                                                                            MRP
                                                                                                        </th>
                                                                                                        <th style="width: 50px">
                                                                                                            DP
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
                                                                                                            Shipped Qty.
                                                                                                        </th>
                                                                                                        <th style="width: 50px">
                                                                                                            Net Amount
                                                                                                        </th>
                                                                                                </tr>
                                                                                        </thead>
                                                                                </HeaderTemplate>
                                                                                <ItemTemplate>
                                                                                    <tr >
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
                                                                                            <asp:Label ID="lblMRP" runat="server" Text='<%# Eval("MRP","{0:f}") %>'></asp:Label>
                                                                                        </td>
                                                                                        <td align="right" style="width: 50px">
                                                                                            <asp:Label ID="Label5" runat="server" Text='<%# Eval("DP","{0:f}") %>'></asp:Label>
                                                                                        </td>
                                                                                        <td align="right" style="width: 50px">
                                                                                            <asp:Label ID="lblFP" runat="server" Text='<%# Eval("FP","{0:f}") %>'></asp:Label>
                                                                                        </td>
                                                                                        <td align="right" style="width: 50px">
                                                                                            <asp:Label ID="lbltaxheadshow" runat="server" Text='<%# Eval("TaxHeadSHOW") %>'></asp:Label>
                                                                                            <asp:Label ID="lbltaxhead" runat="server" Visible="false" Text='<%# Eval("TaxHead") %>'></asp:Label>
                                                                                            <asp:Label ID="lbltaxrate" runat="server" Visible="false" Text='<%# Eval("Taxrate","{0:f}") %>'></asp:Label>
                                                                                        </td>
                                                                                        <td align="right" style="width: 50px">
                                                                                            <asp:Label ID="lblTaxAmount" runat="server" Text='<%# Eval("TaxAmount","{0:f}") %>'></asp:Label>
                                                                                        </td>
                                                                                        <td align="right" style="width: 100px">
                                                                                            <asp:Label ID="lblbarcode" runat="server" Visible="false" Text='<%# Eval("barcode")%>'></asp:Label>
                                                                                            <asp:Label ID="lblUID" runat="server" Visible="false" Text='<%# Eval("UID")%>'></asp:Label>
                                                                                            <asp:Label ID="lblptcidR" runat="server" Visible="false" Text='<%# Eval("PTCID")%>'></asp:Label>
                                                                                            <asp:Label ID="lblcomoidR" runat="server" Visible="false" Text='<%# Eval("commodity_id")%>'></asp:Label>
                                                                                            <asp:TextBox ID="txtreceiveQty" runat="server" AutoPostBack="true" Enabled="false"
                                                                                                Text='<%# Eval("QTY") %>' Width="40px"></asp:TextBox>
                                                                                            <asp:Label ID="lblToUnit" runat="server" Text='<%# Eval("U_code")%>'></asp:Label>
                                                                                        </td>
                                                                                        <td align="right" style="width: 50px">
                                                                                            <asp:Label ID="lblrowMRP" runat="server" Text='<%# Eval("totalMRP","{0:f}") %>'></asp:Label>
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
                                                                                        &nbsp;<asp:Label ID="Label2" Font-Size="12px" runat="server" ForeColor="#C00000"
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
                                                                                    <td colspan="2" align="right">
                                                                                        TEWP : Tax Exclusive Whosale Price
                                                                                    </td>
                                                                                </tr>
                                                                                            <tr>
                                                                                                <td align="center" style="width: 45%;">
                                                                                                    <table width="99%" style="border: 0px solid #389Bc5; height: 25px;" cellspacing="0"
                                                                                                        cellpadding="0">
                                                                                                        <tr>
                                                                                                            <td style="border-top: 1px solid #389Bc5; border-right: 0px solid #389Bc5; border-bottom: 1px solid #389Bc5;
                                                                                                                border-left: 1px solid #389Bc5; text-align: center; height: 35px;">
                                                                                                                Status <span style="color: #CC3300">*</span> :
                                                                                                                <asp:DropDownList ID="ddlstatus" runat="server" Width="130px">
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
                                                                                                                <asp:HiddenField ID="HiddenField1" runat="server" />
                                                                                                                <asp:ImageButton ID="btnsubmit" runat="server" ImageUrl="~/images/but_submit.gif"
                                                                                                                    OnClick="btnsubmit_Click" OnClientClick="return valid()" Text="Submit" />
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
                                                                                                                <strong>Total TEWP&nbsp; (Rs.)</strong>
                                                                                                            </td>
                                                                                                            <td align="left" axis="left" style="width: 2%;">
                                                                                                                :
                                                                                                            </td>
                                                                                                            <td align="right" colspan="2" style="width: 18%;">
                                                                                                                <asp:Label ID="lblSubT" runat="server" Text="0.00"></asp:Label>
                                                                                                            </td>
                                                                                                        </tr>
                                                                                                            <tr style="display: none;">
                                                                                                            <td align="right" style="width: 50%; height: 25px">
                                                                                                                <asp:Label ID="lblDiscountmsg" runat="server" ForeColor="Red" EnableViewState="false"></asp:Label>
                                                                                                                <strong>(-) Discount (%)</strong>
                                                                                                            </td>
                                                                                                            <td style="width: 2%;" axis="left" align="left">
                                                                                                                :
                                                                                                            </td>
                                                                                                            <td align="left">
                                                                                                                <asp:TextBox ID="txtdiscount" runat="server" Enabled="false" MaxLength="2" Width="75px"
                                                                                                                    Font-Size="10px">0</asp:TextBox>
                                                                                                            </td>
                                                                                                            <td align="right">
                                                                                                                <asp:Label ID="lblDiscount" runat="server" Width="72px">0.00</asp:Label>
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
                                                                                                                <asp:TextBox ID="lblhandling" runat="server" Width="71px" Enabled="false" Font-Size="10px">0.00</asp:TextBox>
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
                                                </ContentTemplate>
                                            </asp:UpdatePanel>
                                        </td>
                                    </tr>
                                </table>
                            </div>
                        </div>


</asp:Content>
