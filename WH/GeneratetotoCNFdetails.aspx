<%@ Page Title="" Language="C#" MasterPageFile="~/WH/WHdynamic.master" AutoEventWireup="true"
    CodeFile="GeneratetotoCNFdetails.aspx.cs" Inherits="HO_GeneratetotoCNFdetails" %>

<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="cc1" %>
<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">
    <style type="text/css">
        a[bubbletooltip]:link, a[bubbletooltip]:visited
        {
            text-decoration: none;
            position: relative;
        }
        
        a[bubbletooltip]:before
        {
        }
        
        a[bubbletooltip]:after
        {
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
            max-width: 500px;
        }
        
        a[bubbletooltip]:hover:before, a[bubbletooltip]:hover:after
        {
            visibility: visible;
            -moz-transition: visibility 100s linear .3s;
        }
        a[bubbletooltip1]:link, a[bubbletooltip1]:visited
        {
            text-decoration: none;
            position: relative;
        }
        
        a[bubbletooltip1]:before
        {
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
        
        a[bubbletooltip1]:after
        {
            position: absolute;
            content: attr(bubbletooltip1);
            color: #FFF;
            text-align: left; /*top: -35px;
             
            left: -26px;*/
            white-space: pre;
            background: #202020;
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
        
        a[bubbletooltip1]:hover:before, a[bubbletooltip1]:hover:after
        {
            visibility: visible;
            -moz-transition: visibility 100s linear .3s;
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
						{ "sType": 'string-case', "aTargets": [9] }
					],
                "aoColumns": [

                                   

                                 null,
                                    null,
                                null,
                                 null,
                                null, null,
                               null,
                                 null,

                                { "bSortable": false }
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
                    Transfer Order Details
                </div>
            </div>
        </div>
    </div>
    <div class="content_pane_cont" id="contentPane">
        <div align="center" style="width: 100%">
            <br />
            <table width="99%" style="border: 0px solid #389Bc5; height: 25px;" cellspacing="0"
                cellpadding="0">
                <tr>
                    <td align="center" width="40%" style="height: 40px">
                        <asp:HiddenField ID="HFlastStatus" runat="server" />
                    </td>
                    <td>
                    </td>
                    <td rowspan="2">
                    </td>
                    <td rowspan="2">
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
                    <%--   <td style="border-top: 1px solid #389Bc5; border-right: 1px solid #389Bc5; border-bottom: 1px solid #389Bc5;
                        text-align: center">
                        <a id="angerrecved" runat="server" href="#" style="width: auto;">
                            <asp:Label ID="LinkButton4" runat="server" Text="Received" Font-Bold="true" Enabled="false"
                                ForeColor="Gray"></asp:Label></a>
                    </td>
                    <td style="border-top: 1px solid #389Bc5; border-right: 1px solid #389Bc5; border-bottom: 1px solid #389Bc5;
                        text-align: center">
                        <asp:LinkButton ID="HyperLink5" runat="server" Font-Bold="true" Enabled="false" ForeColor="Gray"
                            Text="TO Invoice"></asp:LinkButton>
                    </td>--%>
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
                                                                    <asp:Image ID="conpanylogo" runat="server" Width="100px" Height="100px" />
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
                                                    </td>
                                                    <td align="left" style="width: 30%;">
                                                        <table width="100%" style="background: #FFFFCC; color: Black; font-weight: bold;">
                                                            <tr>
                                                                <td align="left" style="width: 35%;">
                                                                    <span style="color: Red;">*</span> Invoice No.
                                                                </td>
                                                                <td align="center" style="width: 5%;">
                                                                    :
                                                                </td>
                                                                <td align="left" style="width: 60%;">
                                                                    <asp:TextBox ID="txtOrderno" runat="server" Font-Size="10px" Enabled="false">N/A</asp:TextBox>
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
                                                                    <asp:TextBox ID="txtrequiredby" runat="server" Font-Size="10px" Width="100px"></asp:TextBox>
                                                                    <asp:ImageButton ID="ImageButton2" runat="server" ImageUrl="~/images/Calendar.gif"
                                                                        OnClientClick="return false" return="false" />
                                                                    <cc1:CalendarExtender ID="CalendarExtender1" runat="server" Format="MM/dd/yyyy" PopupButtonID="ImageButton2"
                                                                        TargetControlID="txtrequiredby">
                                                                    </cc1:CalendarExtender>
                                                                </td>
                                                            </tr>
                                                            <tr>
                                                                <td align="left" style="width: 35%;">
                                                                    <span style="color: Red;">*</span> Invoice Status
                                                                </td>
                                                                <td align="center" style="width: 5%;">
                                                                    :
                                                                </td>
                                                                <td align="left" style="width: 60%;">
                                                                    New Invoice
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
                                                                                    <asp:DropDownList ID="ddlFromID" runat="server" Width="100px" Font-Size="10px" AutoPostBack="true"
                                                                                        Enabled="False">
                                                                                        <asp:ListItem> -- From --</asp:ListItem>
                                                                                        <asp:ListItem Value="2">Warehouse</asp:ListItem>
                                                                                        <%--<asp:ListItem Value="0">PDP (B)</asp:ListItem>--%>
                                                                                    </asp:DropDownList>
                                                                                </td>
                                                                                <td align="center" style="width: 5%">
                                                                                    :
                                                                                </td>
                                                                                <td align="left" style="width: 65%">
                                                                                    <asp:DropDownList ID="ddTware" runat="server" Font-Size="10px" Width="158px" AutoPostBack="true"
                                                                                        Enabled="False">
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
                                                                            <tr>
                                                                                <td align="left" style="width: 30%">
                                                                                 GSTIN
                                                                                </td>
                                                                                <td align="center" style="width: 5%">
                                                                                    :
                                                                                </td>
                                                                                <td align="left" style="width: 65%">
                                                                                    <asp:Label ID="lblGSTFrom" runat="server">N/A</asp:Label>
                                                                                </td>
                                                                            </tr>
                                                                        </table>
                                                                    </td>
                                                                    <td align="left" style="width: 30%;">
                                                                        <table width="100%" style="height: 70px;">
                                                                            <tr>
                                                                                <td align="left" style="width: 30%">
                                                                                    <asp:Label ID="lblpdptype" runat="server">PDP</asp:Label>
                                                                                </td>
                                                                                <td align="center" style="width: 5%">
                                                                                    :
                                                                                </td>
                                                                                <td align="left" style="width: 65%">
                                                                                    <table width="100%">
                                                                                        <tr>
                                                                                            <td colspan="2" align="left" style="width: 60%">
                                                                                                <asp:DropDownList ID="ddbranch" runat="server" Enabled="false" AutoPostBack="true"
                                                                                                    Font-Size="10px" Width="180px">
                                                                                                </asp:DropDownList>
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
                                                                            <tr>
                                                                                <td align="left" style="width: 30%">
                                                                                 GSTIN
                                                                                </td>
                                                                                <td align="center" style="width: 5%">
                                                                                    :
                                                                                </td>
                                                                                <td align="left" style="width: 65%">
                                                                                    <asp:Label ID="lbltoGST" runat="server">N/A</asp:Label>
                                                                                </td>
                                                                            </tr>
                                                                            <tr>
                                                                                <td align="left" style="width: 30%">
                                                                                    Form
                                                                                </td>
                                                                                <td align="center" style="width: 5%">
                                                                                    :
                                                                                </td>
                                                                                <td align="left" style="width: 65%">
                                                                                    <asp:CheckBox ID="cform" runat="server" AutoPostBack="true" Text="C Form" OnCheckedChanged="cform_CheckedChanged" /><asp:CheckBox ID="FForm" 
                                                                                        runat="server" AutoPostBack="true"   Text="F Form" 
                                                                                           OnCheckedChanged="FForm_CheckedChanged"></asp:CheckBox>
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
                                                                                    <asp:Label ID="lblBCN" runat="server"></asp:Label><br /><br />
                                                                                    <asp:Label ID="txtbillingaddress" runat="server"></asp:Label>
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
                                        <td colspan="3">
                                            <table id="tableaddproduct" runat="server" visible="false" width="100%">
                                                <tr>
                                                    <td align="right" style="padding-right: 5px; width: 10%;">
                                                        BARCODE :
                                                    </td>
                                                    <td align="left" colspan="3" style="width: 20%;">
                                                        <asp:TextBox ID="txtbarcode" runat="server" Font-Size="9px" placeholder="Scan BARCODE"
                                                            Width="150px" onchange="getdetailsB()" Style="text-transform: capitalize;" onkeyup="SetContextKey2()"></asp:TextBox>
                                                        <cc1:AutoCompleteExtender ServiceMethod="GetBARCODEList" MinimumPrefixLength="2"
                                                            CompletionInterval="100" EnableCaching="false" CompletionSetCount="10" TargetControlID="txtbarcode"
                                                            UseContextKey="true" ID="AutoCompleteExtender4" runat="server" FirstRowSelected="false"
                                                            CompletionListCssClass="completionList" CompletionListHighlightedItemCssClass="itemHighlighted"
                                                            CompletionListItemCssClass="listItem">
                                                        </cc1:AutoCompleteExtender>
                                                    </td>
                                                    <td align="right" colspan="1" style="padding-right: 5px; width: 10%;">
                                                        SKU No.:
                                                    </td>
                                                    <td align="left" colspan="1" style="padding-right: 5px; width: 10%;">
                                                        <asp:TextBox ID="txtskuno" runat="server" Font-Size="10px" TabIndex="1" Width="150px"
                                                            onchange="getdetailsSKU()" Style="text-transform: capitalize;" onkeyup="SetContextKey()"
                                                            placeholder="Type SKU No."></asp:TextBox>
                                                        <cc1:AutoCompleteExtender ServiceMethod="GetSKUNOList" MinimumPrefixLength="2" CompletionInterval="100"
                                                            EnableCaching="false" CompletionSetCount="10" TargetControlID="txtskuno" UseContextKey="true"
                                                            ID="AutoCompleteExtender1" runat="server" FirstRowSelected="false" CompletionListCssClass="completionList"
                                                            CompletionListHighlightedItemCssClass="itemHighlighted" CompletionListItemCssClass="listItem">
                                                        </cc1:AutoCompleteExtender>
                                                    </td>
                                                    <td align="right" colspan="1" style="padding-right: 5px; width: 10%;">
                                                        Product Name :
                                                    </td>
                                                    <td colspan="1" align="left" style="width: 40%">
                                                        <asp:TextBox ID="txtproductname" runat="server" Font-Size="9px" onkeyup="SetContextKey1()"
                                                            placeholder="Type Product Name" Width="300px" onchange="getdetailsP()"></asp:TextBox>
                                                        <cc1:AutoCompleteExtender ServiceMethod="getproductList" MinimumPrefixLength="2"
                                                            CompletionInterval="100" EnableCaching="false" CompletionSetCount="10" TargetControlID="txtproductname"
                                                            UseContextKey="true" ID="AutoCompleteExtender3" runat="server" FirstRowSelected="false"
                                                            CompletionListCssClass="completionList" CompletionListHighlightedItemCssClass="itemHighlighted"
                                                            CompletionListItemCssClass="listItem">
                                                        </cc1:AutoCompleteExtender>
                                                    </td>
                                                    <td colspan="1" align="left" style="width: 40%">
                                                        <asp:ImageButton ID="ImageButton3" runat="server" CssClass="button" ImageUrl="~/images/but_add.gif"
                                                            OnClick="ImageButton3_Click" />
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
                                                            OnItemDataBound="StateGrid_ItemDataBound1">
                                                            <HeaderTemplate>
                                                                <table id="tblDataTables" cellpadding="0" cellspacing="0" class="display format"
                                                                    style="width: 100%;">
                                                                    <thead>
                                                                        <tr>
                                                                            <th style="width: 30px">
                                                                                S.No.
                                                                            </th>
                                                                            <th style="width: 100px">
                                                                                Product Name
                                                                            </th>
                                                                            <th style="width: 50px">
                                                                                MRP
                                                                            </th>
                                                                            <th style="width: 50px">
                                                                                DP
                                                                            </th>
                                                                            <th style="width: 50px">
                                                                                Margin(Rs)
                                                                            </th>
                                                                            <th style="width: 50px">
                                                                                C&F Price
                                                                            </th>
                                                                            <th style="width: 50px">
                                                                                TEWP
                                                                            </th>
                                                                            <th style="width: 50px">
                                                                                Tax (%)
                                                                            </th>
                                                                            <th align="center" style="width: 50px">
                                                                                Reqd. Qty.
                                                                            </th>
                                                                            <th style="width: 50px">
                                                                                Accept Qty.
                                                                            </th>
                                                                            <th style="width: 50px">
                                                                                Amount
                                                                            </th>
                                                                            <th align="center" style="width: 50px">
                                                                                ###
                                                                            </th>
                                                                        </tr>
                                                                    </thead>
                                                            </HeaderTemplate>
                                                            <ItemTemplate>
                                                                <tr class="<%= DataUtility.RepeaterCurrentRowCssClass %> ">
                                                                    <td style="width: 30px">
                                                                        <%# Container.ItemIndex + 1%>
                                                                    </td>
                                                                    <td align="left" style="width: 100px">
                                                                        <asp:Label ID="lblproductname" runat="server" Text='<%# Eval("Pname")%>'></asp:Label>
                                                                        <asp:Label ID="lblpid" runat="server" Visible="false" Text='<%# Eval("PID")%>'></asp:Label>
                                                                        <asp:Label ID="lblptcid" runat="server" Visible="false" Text='<%# Eval("PTCID")%>'></asp:Label>
                                                                        <asp:Label ID="lblcomoid" runat="server" Visible="false" Text='<%# Eval("comodity_id")%>'></asp:Label>
                                                                    </td>
                                                                    <td align="right" style="width: 50px">
                                                                        <asp:Label ID="lblMRP" runat="server" Text='<%# Eval("MRP","{0:f}") %>'></asp:Label>
                                                                    </td>
                                                                    <td align="right" style="width: 50px">
                                                                        <asp:Label ID="lbldp" runat="server" Text='<%# Eval("DP","{0:f}") %>'></asp:Label>
                                                                    </td>
                                                                    <td align="right" style="width: 50px">
                                                                        <asp:Label ID="lblmargin" runat="server" Text='<%# Eval("Dmargin","{0:f}") %>'></asp:Label>
                                                                    </td>
                                                                    <td align="right" style="width: 50px">
                                                                        <asp:Label ID="cnfprice" runat="server"></asp:Label>
                                                                    </td>
                                                                    <td align="right" style="width: 50px">
                                                                        <asp:Label ID="lblfp" runat="server" Text='<%# Eval("FP","{0:f}") %>'></asp:Label>
                                                                    </td>
                                                                    <td align="right" style="width: 50px">
                                                                        <asp:Label ID="showTaxType" runat="server" Visible="false">N/A</asp:Label>
                                                                        <asp:Label ID="lbltaxhead" runat="server" Visible="true" Text='<%# Eval("TaxHead") %>'></asp:Label>
                                                                        <asp:Label ID="lbltaxrate" runat="server" Visible="true" Text='<%# Eval("Taxrate","{0:f}") %>'></asp:Label>%
                                                                        <asp:Label ID="lblTaxAmount" runat="server" Visible="false" Text='<%# Eval("taxAmount","{0:f}") %>'></asp:Label>
                                                                    </td>
                                                                    <td align="center" style="width: 50px;">
                                                                        <asp:Label ID="lblquantity" runat="server" Text='<%# Eval("Qty") %>'></asp:Label>
                                                                    </td>
                                                                    <td align="center" style="width: 50px; padding-left: 20px;">
                                                                        <asp:TextBox ID="txtQTY" runat="server" Text='<%# Eval("QTY") %>' AutoPostBack="true"
                                                                            Width="40px" OnTextChanged="txtQTY_TextChanged"></asp:TextBox>
                                                                        <cc1:FilteredTextBoxExtender ID="FilteredTextBoxExtender1" runat="server" TargetControlID="txtQTY"
                                                                            ValidChars="0123456789">
                                                                        </cc1:FilteredTextBoxExtender>
                                                                        <asp:Label ID="lblunitid" runat="server" Visible="false" Text='<%# Eval("UID") %>'></asp:Label>
                                                                        <asp:Label ID="lblunit" runat="server" Visible="false" Text='<%# Eval("UnitType") %>'></asp:Label>
                                                                    </td>
                                                                    <td align="right" style="width: 50px">
                                                                        <asp:Label ID="lblrowMRP" runat="server" Text='<%# Eval("totalMRP","{0:f}") %>'></asp:Label>
                                                                    </td>
                                                                    <td align="center" style="width: 50px">
                                                                        <asp:CheckBox ID="checkrow" runat="server" AutoPostBack="true" Visible="false" Checked="true"
                                                                            OnCheckedChanged="checkrow_CheckedChanged" />
                                                                        <asp:ImageButton ID="DE1" runat="server" CommandArgument='<%# DataBinder.Eval(Container,"ItemIndex")%>'
                                                                            CommandName="Delete" ImageUrl="../Images/images.jpg" />
                                                                    </td>
                                                                </tr>
                                                                <td colspan="10" style="font-size:10px;">
                                                                        <asp:GridView ID="GridView2" runat="server" AutoGenerateColumns="false" ForeColor="#3366CC" OnRowDataBound="GridView2_RowDataBound" ShowFooter="false" ShowHeader="false" Width="100%">
                                                                            <Columns>
                                                                                <asp:TemplateField HeaderText="S.No" HeaderStyle-HorizontalAlign="Center">
                                                                                    <HeaderStyle />
                                                                                    <ItemStyle HorizontalAlign="Left" Width="3%" />
                                                                                    <ItemTemplate>
                                                                                        <asp:Label ID="Label5" runat="server" Text="<%#Container.DataItemIndex+1 %>"></asp:Label>
                                                                                    </ItemTemplate>
                                                                                </asp:TemplateField>

                                                                                 <asp:TemplateField HeaderText="Product Name" HeaderStyle-HorizontalAlign="Left">
                                                                                    <ItemStyle HorizontalAlign="Left" Width="10%" />
                                                                                    <ItemTemplate>
                                                                                        <asp:Label ID="Label6" runat="server" Text='<%# Eval("Pname")%>'></asp:Label>
                                                                                        (<asp:Label ID="Label7" runat="server" Text='<%# Eval("Pcode")%>'></asp:Label>)
                                                                                        
                                                                                    </ItemTemplate>
                                                                                </asp:TemplateField>
                                                                                <asp:TemplateField HeaderText="MRP" HeaderStyle-HorizontalAlign="Left">
                                                                                    <ItemStyle HorizontalAlign="Left" Width="3%" />
                                                                                    <ItemTemplate>
                                                                                        <asp:Label ID="Label8" runat="server" Text='<%# Eval("CMRP","{0:f}") %>'></asp:Label>
                                                                                    </ItemTemplate>
                                                                                </asp:TemplateField>
                                                                                  <asp:TemplateField HeaderText="DP" HeaderStyle-HorizontalAlign="Left">
                                                                                    <ItemStyle HorizontalAlign="Left" Width="3%" />
                                                                                    <ItemTemplate>
                                                                                         <asp:Label ID="lblDP" runat="server" Text='<%# Eval("DP","{0:f}") %>'></asp:Label>
                                                                                    </ItemTemplate>
                                                                                </asp:TemplateField>
                                                                               <asp:TemplateField HeaderText="Margin" HeaderStyle-HorizontalAlign="Left">
                                                                                    <ItemStyle HorizontalAlign="Left" Width="3%" />
                                                                                    <ItemTemplate>
                                                                                          
                                                                                        <asp:Label ID="lblGmargin" runat="server" Text='<%# Eval("CMargin","{0:f}")%>'></asp:Label>
                                                                                    </ItemTemplate>
                                                                                </asp:TemplateField>
                                                                                <asp:TemplateField HeaderText="CNF Margin" HeaderStyle-HorizontalAlign="Left">
                                                                                    <ItemStyle HorizontalAlign="Left" Width="3%" />
                                                                                    <ItemTemplate>
                                                                                          <asp:Label ID="lblcnfmarginG" runat="server">0.00</asp:Label>                                                                                          
                                                                                        <%--  <asp:Label ID="lblcomoid" runat="server" Text='<%# Eval("COMOID") %>' Visible="false"></asp:Label>--%>
                                                                                    </ItemTemplate>
                                                                                </asp:TemplateField>
                                                                                 <asp:TemplateField HeaderText="TEVP" HeaderStyle-HorizontalAlign="Left">
                                                                                    <ItemStyle HorizontalAlign="Left" Width="3%" />
                                                                                    <ItemTemplate>
                                                                                          <asp:Label ID="lblTEWP" runat="server" Text='<%#Eval("TEWPSP","{0:f}") %>' >0.00</asp:Label>
                                                                                    </ItemTemplate>
                                                                                </asp:TemplateField>

                                                                                <asp:TemplateField HeaderText="Tax(%)" HeaderStyle-HorizontalAlign="Left">
                                                                                    <ItemStyle HorizontalAlign="Left" Width="5%" />
                                                                                    <ItemTemplate>
                                                                                          <asp:Label ID="lbltaxheadG" runat="server" Text='<%#Eval("TaxHead")%>' Visible="true"></asp:Label>
                                                                                          <asp:Label ID="lbltaxrateG" runat="server" Text='<%#Eval("TaxRate","{0:f}") %>' Visible="true"></asp:Label>                                                                                          
                                                                                        <%--<asp:Label ID="showTaxType" runat="server" Text='<%#Eval("Showtax") %>'></asp:Label>--%>
                                                                                            <asp:Label ID="lblGtaxAmount" runat="server" Text='<%#Eval("TaxAmount","{0:f}") %>' Visible="false"></asp:Label>                                                                                        
                                                                                    </ItemTemplate>
                                                                                </asp:TemplateField>
                                                                                    <%--<asp:TemplateField HeaderText="Tax Amount" HeaderStyle-HorizontalAlign="Left">
                                                                                    <ItemStyle HorizontalAlign="Left" Width="5%" />
                                                                                    <ItemTemplate>                                                                                     
                                                                                          <asp:Label ID="lblGtaxAmount" runat="server" Text='<%#Eval("TaxAmount","{0:f}") %>' Visible="true"></asp:Label>                                                                                        
                                                                                    </ItemTemplate>
                                                                                </asp:TemplateField>--%>
                                                                                <asp:TemplateField HeaderText="Qty" HeaderStyle-HorizontalAlign="Left">
                                                                                    <ItemStyle HorizontalAlign="Left" Width="5%" />
                                                                                    <ItemTemplate>
                                                                                          <asp:Label ID="lblquantityG" runat="server" Text='<%# Eval("quantity")%>'></asp:Label>                                                                                    
                                                                                    </ItemTemplate>
                                                                                </asp:TemplateField>
                                                                                 <asp:TemplateField HeaderText="Net Amount" HeaderStyle-HorizontalAlign="Left">
                                                                                    <ItemStyle HorizontalAlign="Left" Width="5%" />
                                                                                    <ItemTemplate>                                                                                         
                                                                                        <asp:Label ID="Netamount" runat="server">0.00</asp:Label>
                                                                                    </ItemTemplate>
                                                                                </asp:TemplateField>                                                                                                                                                             
                                                                            </Columns>


                                                                        </asp:GridView>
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
                                                        <table cellpadding="0" cellspacing="0" id="TABFOOTER" runat="server" visible="false"
                                                            width="100%">
                                                            <tr class="footer">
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
                                                            </tr>
                                                        </table>
                                                    </td>
                                                </tr>
                                                <tr>
                                                    <td align="center">
                                                        <asp:Label ID="Label1" Font-Size="12px" runat="server" ForeColor="#C00000" EnableViewState="false"></asp:Label>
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
                                                                <td align="left" colspan="3" style="border-bottom: 1px solid #4DA7C4;">
                                                                    Transfer Value Details :
                                                                </td>
                                                                <td align="right" colspan="3" style="border-bottom: 1px solid #4DA7C4;">
                                                                    Tax Exclusive Wholesale Price (TEWP)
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
                                                                                        <td align="right" style="width: 50%; height: 25px">
                                                                                            <strong>Total TEWP(Rs.)</strong>
                                                                                        </td>
                                                                                        <td align="left" axis="left" style="width: 2%;">
                                                                                            :
                                                                                        </td>
                                                                                        <td align="right" colspan="2" style="width: 18%;">
                                                                                            <asp:Label ID="lblSubT" runat="server" Text="0.00"></asp:Label>
                                                                                        </td>
                                                                                    </tr>
                                                                                    <tr>
                                                                                        <td align="right" class="auto-style2">
                                                                                            <strong>(+) Tax Amount (Rs.)</strong>
                                                                                        </td>
                                                                                        <td align="left" axis="left" style="width: 2%;">
                                                                                            :
                                                                                        </td>
                                                                                        <td align="left" class="auto-style1">
                                                                                        </td>
                                                                                        <td align="right">
                                                                                            <asp:Label ID="lbltax1" runat="server">0.00</asp:Label>
                                                                                        </td>
                                                                                    </tr>
                                                                                    <tr>
                                                                                        <td align="right" style="width: 50%; height: 20px">
                                                                                            <strong style="color: Blue;">Total Net&nbsp;(Rs.) </strong>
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
                                                                                            <strong>Shipping Charge&nbsp;(Rs.) </strong>
                                                                                        </td>
                                                                                        <td style="width: 2%;" axis="left" align="left">
                                                                                            :
                                                                                        </td>
                                                                                        <td align="center" colspan="0" class="auto-style1">
                                                                                            <asp:TextBox ID="lblhandling" runat="server" Width="71px" Font-Size="10px" AutoPostBack="true"
                                                                                                OnTextChanged="lblhandling_TextChanged">0.00</asp:TextBox>
                                                                                            <cc1:FilteredTextBoxExtender ID="FilteredTextBoxExtender2" TargetControlID="lblhandling"
                                                                                                ValidChars=".0123456789" runat="server">
                                                                                            </cc1:FilteredTextBoxExtender>
                                                                                        </td>
                                                                                        <td align="right">
                                                                                            <asp:Label ID="lblshipcharge" runat="server">0.00</asp:Label>
                                                                                        </td>
                                                                                    </tr>
                                                                                    <tr>
                                                                                        <td align="right" style="width: 50%; height: 5px">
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
                                                                                                <tr style="background: #DDDDD7; border: 1px solid #DDDDD7; height: 25px; font-weight: bold;">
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
                                                                                                        <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="false" GridLines="Both"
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
                                                                    &nbsp;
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
                                            </table>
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
