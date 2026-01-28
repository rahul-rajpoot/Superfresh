<%@ Page Title="" Language="C#" MasterPageFile="~/BOL/Locmaster.master" AutoEventWireup="true"
    EnableEventValidation="false" CodeFile="Purchaseorderdetails.aspx.cs" Inherits="HO_PurchaseOrder" %>

<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="CC1" %>
<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">
    <script>

        function SetContextKeyb() {
            $find('<%=AutoCompleteExtender1.ClientID%>').set_contextKey($get("<%=ddvendor.ClientID %>").value);

        }
        function SetContextKey() {
            $find('<%=AutoCompleteExtender2.ClientID%>').set_contextKey($get("<%=ddvendor.ClientID %>").value);
        }
        function SetContextKey2() {
            $find('<%=AutoCompleteExtender4.ClientID%>').set_contextKey($get("<%=ddvendor.ClientID %>").value);
        }

        //______________________Product______________________
        function getdetailsP() {
            var BARCODE = '';
            var SKUNO = '';
            var PNAME = document.getElementById('<%= txtProductname.ClientID%>').value;
            var VID = $get("<%=ddvendor.ClientID %>").value;
            getPendingdispatch(BARCODE, SKUNO, PNAME, VID);
        }
        //____________________________________Barcode___________________________________________
        function getdetailsB() {

            var BARCODE = document.getElementById('<%= txtbarcode.ClientID%>').value;
            var SKUNO = '';
            var PNAME = '';
            var VID = $get("<%=ddvendor.ClientID %>").value;
            getPendingdispatch(BARCODE, SKUNO, PNAME, VID);
        }
        //____________________________________SKU No.____________________________________________
        function getdetailsSKU() {

            var BARCODE = '';
            var SKUNO = document.getElementById('<%= txtskuno.ClientID%>').value;
            var PNAME = '';
            var VID = $get("<%=ddvendor.ClientID %>").value;
            getPendingdispatch(BARCODE, SKUNO, PNAME, VID);
        }
        function getPendingdispatch(BARCODE, SKUNO, PNAME, VID) {
            jQuery.ajax({
                type: "POST",
                url: "WareHouseDetails.asmx/GetVendorPDetails",
                data: "{ pName:'" + PNAME + "', brcoDE:'" + BARCODE + "', SKUno:'" + SKUNO + "' , VID:'" + VID + "'}",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: Pdetails4,
                error: function (xhr, status, error) {

                }
            });
        }
        function Pdetails4(result) {
            var jsonData = result.d;
            jQuery("#<%=txtbarcode.ClientID%>").val(jsonData[0].Prbarcode);
            jQuery("#<%=txtskuno.ClientID%>").val(jsonData[0].Prskuno);
            jQuery("#<%=txtProductname.ClientID%>").val(jsonData[0].PrName);
            jQuery("#<%=txtVC.ClientID%>").val(jsonData[0].MRP);

        }
       
    </script>
    <style type="text/css">
        a[bubbletooltip]:link, a[bubbletooltip]:visited
        {
            text-decoration: none;
            position: relative;
            color: red;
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
            -moz-transition: visibility 0s linear .3s;
        }
    </style>
    <style type="text/css">
        .completionList
        {
            border: solid 1px Gray;
            margin: 0px;
            padding: 3px;
            height: 120px;
            overflow: auto;
            font-size: 10px;
            background-color: #FFFFFF;
        }
        
        .listItem
        {
            color: #191919;
        }
        
        .itemHighlighted
        {
            background-color: #ADD6FF;
        }
        </style>
    <script language="javascript" type="text/javascript">
        function isNumberKey(evt) {
            var charCode = (evt.which) ? evt.which : event.keyCode
            if (charCode > 31 && (charCode < 48 || charCode > 57)) {
                alert("Please Enter Only Numeric Value:");
                return false;
            }

            return true;
        }


    </script>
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
						{ "sType": 'string-case', "aTargets": [5] }
					],
                "aoColumns": [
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
                    Purchase Order Details</div>
                <div class="content_pane_top_sep">
                </div>
            </div>
        </div>
    </div>
    <div class="content_pane_cont" id="contentPane">
        <div align="center" style="width: 100%; font-size: 10px;">
            <br />
            <table width="99%" style="border: 0px solid #389Bc5; height: 25px;" cellspacing="0"
                cellpadding="0">
                <tr>
                    <td width="40%" style="height: 40px">
                        <asp:HiddenField ID="HFlastStatus" runat="server" />
                    </td>
                    <td style="border-top: 1px solid #389Bc5; border-right: 0px solid #389Bc5; border-bottom: 1px solid #389Bc5;
                        border-left: 1px solid #389Bc5; text-align: center; height: 35px;">
                        Status :
                        <asp:DropDownList ID="ddlstatus" runat="server" AutoPostBack="true" Width="130px"
                            OnSelectedIndexChanged="ddlstatus_SelectedIndexChanged">
                        </asp:DropDownList>
                    </td>
                    <td style="border-top: 1px solid #389Bc5; border-right: 0px solid #389Bc5; border-bottom: 1px solid #389Bc5;
                        border-left: 1px solid #389Bc5; text-align: center;" rowspan="2">
                        Remarks :
                    </td>
                    <td style="border: 1px solid #389Bc5; text-align: center;" rowspan="2">
                        &nbsp;<asp:TextBox ID="txtAWB" runat="server" Height="59px" TextMode="MultiLine"
                            Width="183px"></asp:TextBox>
                    </td>
                </tr>
                <tr>
                    <td style="height: 34px">
                    </td>
                    <td style="border-right: 0px solid #389Bc5; border-bottom: 1px solid #389Bc5; border-left: 1px solid #389Bc5;
                        text-align: center; height: 34px;">
                        <asp:ImageButton ID="btnsubmit" runat="server" ImageUrl="~/images/but_submit.gif"
                            OnClick="btnsubmit_Click" OnClientClick="return validate()" Text="Submit" Style="height: 17px" />
                        &nbsp;
                        <asp:ImageButton ID="sendMail" runat="server" ImageUrl="../Images/but_sentmail.gif"
                            Visible="false" CausesValidation="False" OnClick="sendMail_Click" ToolTip="Send email to Vendor" />
                        &nbsp;
                        <asp:ImageButton ID="sendSMS" runat="server" ImageUrl="../Images/but_sendSMS.gif"
                            Visible="false" CausesValidation="False" OnClick="sendSMS_Click" ToolTip="Send SMS to Vendor" />
                    </td>
                </tr>
            </table>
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
            <%--   <asp:UpdateProgress ID="UpdateProgress1" runat="server" AssociatedUpdatePanelID="">
                <ProgressTemplate>
                    <img src="../image/progress new.gif" />
                </ProgressTemplate>
            </asp:UpdateProgress>
            <asp:UpdatePanel ID="UpdatePanel2" runat="server">
                <ContentTemplate>--%>
            <table id="Table1" runat="server" width="99%" style="border: 1px solid #389Bc5;"
                cellspacing="0" cellpadding="0">
                <tr>
                    <td align="center" style="width: 20%;">
                        <table width="100%">
                            <tr>
                                <td align="left" style="padding-left: 15px;">
                                    <asp:Image ID="conpanylogo" runat="server" Width="100px" Height="60px" />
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
                                    <span style="color: Red;">*</span> PO No.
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
                                        OnClientClick="return false" return="false" Enabled="false" />
                                    <CC1:CalendarExtender ID="CalendarExtender1" runat="server" Format="MM/dd/yyyy" PopupButtonID="ImageButton2"
                                        TargetControlID="txtrequiredby">
                                    </CC1:CalendarExtender>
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
                                        <span style="color: Red;">*</span>Vendor Details
                                    </td>
                                    <td align="center">
                                        <span style="color: Red;">*</span>Shipping Address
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
                                                    Vendor
                                                </td>
                                                <td align="center" style="width: 5%">
                                                    :
                                                </td>
                                                <td align="left" style="width: 65%">
                                                    <asp:DropDownList ID="ddvendor" runat="server" AutoPostBack="true" Font-Size="11px"
                                                        Width="170px" OnSelectedIndexChanged="ddvendor_SelectedIndexChanged">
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
                                                    <asp:Label ID="lblVCperson" runat="server">N/A</asp:Label>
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
                                                    <asp:Label ID="lblvendoremail" runat="server">N/A</asp:Label>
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
                                                    <asp:Label ID="lblVaddress" runat="server">N/A</asp:Label>
                                                </td>
                                            </tr>
                                        </table>
                                    </td>
                                    <td align="left" style="width: 30%;">
                                        <table width="100%" style="height: 70px;">
                                            <tr>
                                                <td align="left" style="width: 30%">
                                                    Name
                                                </td>
                                                <td align="center" style="width: 5%">
                                                    :
                                                </td>
                                                <td align="left" style="width: 65%">
                                                    <table width="100%">
                                                        <tr>
                                                            <td align="left" style="width: 60%">
                                                                <asp:DropDownList ID="ddwarehouse" runat="server" Width="158px" Font-Size="11px"
                                                                    AutoPostBack="true" OnSelectedIndexChanged="ddwarehouse_SelectedIndexChanged">
                                                                </asp:DropDownList>
                                                            </td>
                                                            <td align="center" style="width: 50%">
                                                                <asp:CheckBox ID="cform" runat="server" Enabled="false" Text="C Form" />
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
                                                    <asp:Label ID="lblwarename" runat="server">N/A</asp:Label>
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
                                                    <asp:Label ID="lblwaremobile" runat="server">N/A</asp:Label>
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
                                                    <asp:Label ID="lblwareemail" runat="server">N/A</asp:Label>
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
                                                    <asp:Label ID="lblwareHaddress" runat="server">N/A</asp:Label>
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
                <tr style="display:none;">
                    <td id="tdAdd" runat="server" visible="false" align="center" colspan="3">
                        <table width="100%">
                            <thead>
                                <tr style="background: #DDDDD7; border: 1px solid #DDDDD7; height: 25px; font-weight: bold;">
                                    <td align="center" style="width: 20%;">
                                        Barcode
                                    </td>
                                    <td align="center" style="width: 25%;">
                                        SKU No.
                                    </td>
                                    <td align="center" style="width: 25%;">
                                        Product
                                    </td>
                                    <td align="center" style="width: 10%;">
                                        Vendor Price
                                    </td>
                                    <td align="center" style="width: 10%;">
                                        Quantity
                                    </td>
                                    <td align="center" style="width: 10%;">
                                    </td>
                                </tr>
                            </thead>
                            <tbody>
                                <tr>
                                    <td colspan="7" align="center">
                                        <asp:Label ID="Label1" runat="server" ForeColor="#C00000" EnableViewState="false"></asp:Label>
                                    </td>
                                </tr>
                                <tr>
                                    <td align="center" style="width: 20%;">
                                        <asp:TextBox ID="txtbarcode" runat="server" Font-Size="9px" placeholder="Scan BARCODE"
                                            Width="150px" onchange="getdetailsB()" Style="text-transform: capitalize;" onkeyup="SetContextKey2()"></asp:TextBox>
                                        <CC1:AutoCompleteExtender ServiceMethod="GetBARCODEList" MinimumPrefixLength="2"
                                            CompletionInterval="100" EnableCaching="false" CompletionSetCount="10" TargetControlID="txtbarcode"
                                            UseContextKey="true" ID="AutoCompleteExtender4" runat="server" FirstRowSelected="false"
                                            CompletionListCssClass="completionList" CompletionListHighlightedItemCssClass="itemHighlighted"
                                            CompletionListItemCssClass="listItem">
                                        </CC1:AutoCompleteExtender>
                                    </td>
                                    <td align="center" style="width: 25%;">
                                        <asp:TextBox ID="txtskuno" runat="server" Font-Size="10px" TabIndex="1" Width="150px"
                                            onchange="getdetailsSKU()" Style="text-transform: capitalize;" onkeyup="SetContextKey()"
                                            placeholder="Type SKU No."></asp:TextBox>
                                        <CC1:AutoCompleteExtender ServiceMethod="GetSKUNOList" MinimumPrefixLength="2" CompletionInterval="100"
                                            EnableCaching="false" CompletionSetCount="10" TargetControlID="txtskuno" UseContextKey="true"
                                            ID="AutoCompleteExtender2" runat="server" FirstRowSelected="false" CompletionListCssClass="completionList"
                                            CompletionListHighlightedItemCssClass="itemHighlighted" CompletionListItemCssClass="listItem">
                                        </CC1:AutoCompleteExtender>
                                    </td>
                                    <td align="center" style="width: 25%;">
                                        <table width="100%">
                                            <tr>
                                                <td align="center">
                                                    <asp:TextBox ID="txtProductname" runat="server" Font-Size="10px" Width="210px" onkeyup="SetContextKeyb()"
                                                        Style="text-transform: uppercase;" onchange="getdetailsP()" placeholder="Type Product Name"></asp:TextBox>
                                                    <CC1:AutoCompleteExtender ID="AutoCompleteExtender1" runat="server" TargetControlID="txtProductname"
                                                        MinimumPrefixLength="1" EnableCaching="true" CompletionSetCount="10" CompletionInterval="1000"
                                                        ServiceMethod="getproductList" CompletionListCssClass="completionList" CompletionListHighlightedItemCssClass="itemHighlighted"
                                                        CompletionListItemCssClass="listItem">
                                                    </CC1:AutoCompleteExtender>
                                                </td>
                                            </tr>
                                        </table>
                                    </td>
                                    <td align="center" style="width: 10%;">
                                        <asp:TextBox ID="txtVC" runat="server" Font-Size="10px" Width="75px">0</asp:TextBox>
                                    </td>
                                    <td align="left" style="width: 10%;">
                                        <table width="100%">
                                            <tr>
                                                <td align="center">
                                                    <asp:TextBox ID="txtsameQty" runat="server" Font-Size="10px" Width="75px" onfocus="javascript:this.value='';">0</asp:TextBox>
                                                    <CC1:FilteredTextBoxExtender ID="FilteredTextBoxExtender4" runat="server" TargetControlID="txtsameQty"
                                                        ValidChars="0123456789">
                                                    </CC1:FilteredTextBoxExtender>
                                                </td>
                                            </tr>
                                        </table>
                                    </td>
                                    <td align="left" style="width: 10%;">
                                        <table width="100%">
                                            <tr>
                                                <td align="center" rowspan="2">
                                                    <asp:ImageButton ID="ImageButton1" runat="server" ImageUrl="~/images/but_add.gif"
                                                        OnClick="ImageButton1_Click" Style="height: 17px" />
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
                                                        <th style="width: 30px">
                                                            S.No.
                                                        </th>
                                                        <th style="width: 200px">
                                                            Product Name  
                                                        </th>
                                                        <th style="width: 50px">
                                                            TEVP
                                                        </th>
                                                        <th style="width: 80px">
                                                            Tax (%)
                                                        </th>
                                                        <th style="width: 60px">
                                                            Tax Amount
                                                        </th>
                                                        <th style="width: 60px">
                                                            No.Of Qty.
                                                        </th>
                                                        <th style="width: 80px">
                                                            Unit Type
                                                        </th>
                                                        <th style="width: 50px">
                                                            Amount
                                                        </th>
                                                        <th style="width: 50px">
                                                            Remove
                                                        </th>
                                                    </tr>
                                                </thead>
                                        </HeaderTemplate>
                                        <ItemTemplate>
                                            <tr class="<%= DataUtility.RepeaterCurrentRowCssClass %> ">
                                                <td style="width: 30px">
                                                    <%# Eval("SNo")%>
                                                </td>
                                                <td align="left" style="width: 200px">
                                                    <asp:Label ID="lblproductname" runat="server" Text='<%# Eval("Pname")%>'></asp:Label>
                                                </td>
                                                <td align="center" style="width: 50px">
                                                    <asp:Label ID="lblVCost" runat="server" Text='<%# Eval("UnitPrice","{0:f}") %>'></asp:Label>
                                                </td>
                                                <td align="right" style="width: 80px">
                                                    <asp:Label ID="lbltaxHead" runat="server" Visible="true" Text='<%# Eval("TAXHEAD") %>'></asp:Label>
                                                    <asp:Label ID="lbltaxrate" runat="server" Visible="true" Text='<%# Eval("RATE","{0:f}") %>'></asp:Label>
                                                </td>
                                                <td align="right" style="width: 50px">
                                                    <asp:Label ID="lblTaxAmount" runat="server" Text='<%# Eval("taxAmount","{0:f}") %>'>0.00</asp:Label>
                                                </td>
                                                <td align="right" style="width: 50px">
                                                    <asp:TextBox ID="lblQTY" runat="server" AutoPostBack="true" Enabled="false"
                                                        Text='<%# Eval("Qty") %>' Width="40px"></asp:TextBox>
                                                    <CC1:FilteredTextBoxExtender ID="FilteredTextBoxExtender1" runat="server" TargetControlID="lblQTY"
                                                        ValidChars="0123456789">
                                                    </CC1:FilteredTextBoxExtender>
                                                </td>
                                                <td align="center" style="width: 80px">
                                                    <asp:Label ID="lblpid" runat="server" Visible="false" Text='<%# Eval("pid")%>'></asp:Label>
                                                    <asp:Label ID="lblunitid" runat="server" Visible="false" Text='<%# Eval("UID") %>'></asp:Label>
                                                    <asp:Label ID="lblunit" runat="server" Text='<%# Eval("U_Code") %>'></asp:Label>
                                                    <asp:HiddenField ID="hfStatus" runat="server" Value='<%# Eval("Status") %>' />
                                                    <asp:HiddenField ID="hfpoStatus" runat="server" Value='<%# Eval("poStatus") %>' />
                                                </td>
                                                <td align="right" style="width: 50px">
                                                    <asp:Label ID="lbltotaovencost" runat="server" Text='<%#Eval("totalMRP","{0:f}") %>'></asp:Label>
                                                </td>
                                                <td align="right" style="width: 50px">
                                                    <asp:ImageButton ID="imgbtn" runat="server" Height="30" ImageUrl="~/images/Remove_icon.png"
                                                        OnClientClick="return confirm('Are you sure want to Remove this product?');"
                                                        CommandName="Delete" CommandArgument='<%# DataBinder.Eval(Container,"ItemIndex")%>' />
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
                                            <td style="width: 100px">
                                                <span style="color: White;"></span>
                                            </td>
                                            <td style="width: 100px">
                                                <asp:Label ID="lblfootertotal" runat="server" ForeColor="White" Visible="false" Font-Bold="true">0</asp:Label>
                                                <asp:Label ID="lbltotalhandlingFooter" runat="server" Visible="false" ForeColor="White"
                                                    Font-Bold="true">0</asp:Label>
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
                                            <td colspan="6" align="right" style="border-bottom: #389Bc5 1px solid; padding-right: 50px;">
                                                TEVP: Tax Exclusive Vendor Price
                                            </td>
                                        </tr>
                                        <tr>
                                            <td style="border-bottom: #389Bc5 1px solid;">
                                                Purchase Order Details :
                                            </td>
                                        </tr>
                                        <tr>
                                            <td align="center" style="width: 100%;">
                                                <table width="100%">
                                                    <tr>
                                                        <td align="left" style="width: 35%;">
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
                                                                        <asp:TextBox ID="txtTerms" runat="server" TextMode="MultiLine" Width="200px" Height="50px"></asp:TextBox>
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
                                                                    <td align="right" style="width: 20%; height: 5px">
                                                                        <span style="color: Red;">*</span>Remark
                                                                    </td>
                                                                    <td style="width: 2%;" align="left">
                                                                        :
                                                                    </td>
                                                                    <td align="left" style="width: 2%;">
                                                                        <asp:TextBox ID="txtremark" runat="server" TextMode="MultiLine" Width="200px" Height="50px"></asp:TextBox>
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
                                                                                                    <td align="right" style="width: 50%; height: 25px">
                                                                                                        <strong>Total TEVP</strong>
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
                                                                                                        <strong>(+) Total Tax Amount</strong>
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
                                                                                                        <strong>Handling Charge&nbsp; </strong>
                                                                                                    </td>
                                                                                                      <td align="left" axis="left" style="width: 2%;">
                                                                                                        :
                                                                                                    </td>
                                                                                                    <td align="left">
                                                                                                     <asp:TextBox ID="lblhandling" runat="server" Width="71px" Font-Size="10px" AutoPostBack="True"
                                                                                                            OnTextChanged="lblhandling_TextChanged">0.00</asp:TextBox>
                                                                                                            <cc1:FilteredTextBoxExtender ID="FilteredTextBoxExtender2" runat="server" TargetControlID="lblhandling"
                                                                                                                        ValidChars=".0123456789">
                                                                                                                    </cc1:FilteredTextBoxExtender>
                                                                                                       
                                                                                                    </td>
                                                                                                       <td align="right">
                                                                                                        <asp:Label ID="lblshippingcahrge" runat="server" Width="72px">0.00</asp:Label>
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
                                                    <tr>
                                                        <td colspan="2" style="border-top: 1px solid black;">
                                                        </td>
                                                    </tr>
                                                </table>
                                            </td>
                                        </tr>
                                        <tr>
                                            <td align="center">
                                                <asp:Label ID="lblMsg" Font-Size="12px" runat="server" ForeColor="#C00000" EnableViewState="false"></asp:Label>
                                                <br />
                                            </td>
                                        </tr>
                                        <tr>
                                            <td align="center">
                                                &nbsp;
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
            <asp:HiddenField ID="HiddenField1" runat="server" />
            <table cellpadding="0" cellspacing="0" class="infoTable" style="width: 100%; box-shadow: inset 0px 0px 8px #90B6D8;
                border-radius: 10px;">
                <tr>
                    <td align="left" style="padding: 2px 20px 5px 20px;">
                        <table width="100%">
                            <thead>
                                <tr>
                                    <td align="center">
                                        <b>Related Documents</b>
                                        <hr />
                                    </td>
                                </tr>
                            </thead>
                            <tbody>
                                <tr>
                                    <td id="lk1" runat="server" visible="false" align="left" style="background: #DDDDD7;
                                        border: 1px solid #DDDDD7; height: 25px; font-weight: bold;">
                                        <asp:HyperLink ID="hypC1" runat="server" Text="Create Receiving Note"></asp:HyperLink>
                                    </td>
                                </tr>
                                <caption>
                                    <tr>
                                        <td align="left" style="width: 30%;">
                                            <asp:DataList ID="datalistreceived" runat="server" RepeatDirection="Vertical" Width="100%">
                                                <ItemTemplate>
                                                    <table cellpadding="0" cellspacing="0">
                                                        <tr>
                                                            <td align="left" style="">
                                                                <asp:HyperLink ID="hyp1" runat="server" NavigateUrl='<%# Eval("RE_DE_ID","ReceivingNoteDetails.aspx?id={0}") %>'
                                                                    Text="Received Note"></asp:HyperLink>
                                                            </td>
                                                        </tr>
                                                    </table>
                                                </ItemTemplate>
                                            </asp:DataList>
                                        </td>
                                    </tr>
                                </caption>
                            </tbody>
                        </table>
                    </td>
                </tr>
            </table>
            <asp:Literal ID="Literal1" runat="server" Visible="false"></asp:Literal>
            <asp:Literal ID="Toltips" runat="server" Visible="false"></asp:Literal>
            <%--     </ContentTemplate>
            </asp:UpdatePanel>--%>
        </div>
    </div>
</asp:Content>
