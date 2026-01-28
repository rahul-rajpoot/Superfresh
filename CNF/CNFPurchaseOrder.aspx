<%@ Page Title="" Language="C#" MasterPageFile="~/CNF/CNFdynamic.master" AutoEventWireup="true" CodeFile="CNFPurchaseOrder.aspx.cs" Inherits="HO_CNFPurchaseOrder" EnableEventValidation="false" %>

<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="cc1" %>
<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">
   
    <script>
        jQuery(document).ready(function () {
            GetVendor('0');
            GetWareHouse('0');
        });
        function SetContextKeyb() {
            $find('<%=AutoCompleteExtender1.ClientID%>').set_contextKey($get("<%=ddvendor.ClientID %>").value);


        }
        function SetContextKey() {
            $find('<%=AutoCompleteExtender2.ClientID%>').set_contextKey($get("<%=ddvendor.ClientID %>").value);
        }
        function SetContextKey2() {
            $find('<%=AutoCompleteExtender4.ClientID%>').set_contextKey($get("<%=ddvendor.ClientID %>").value);
        }
        //_________________________________Vendor___________________________________
        function GetVendor(VID) {
            jQuery.ajax({
                type: "POST",
                url: "WareHouseDetails.asmx/GetVendor",
                data: "{VID:'" + VID + "'}",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: Pdetails,
                error: function (xhr, status, error) {
                }
            });
        }
        function Pdetails(result) {
            var JoinCtr = 0;
            var RechargeCtr = 0;
            var table = '<option value="0">--Select--</option>';
            var jsonData = result.d;
            for (var iCount = 0; iCount < jsonData.length; iCount++) {
                table += '<option value=' + jsonData[iCount].vid + '>' + jsonData[iCount].vname + '</option>';
            }
            jQuery("#<%=ddvendor.ClientID%>").html(table);
        }
        function GetVendorDetails(VID) {
            jQuery.ajax({
                type: "POST",
                url: "WareHouseDetails.asmx/GetVendor",
                data: "{VID:'" + VID + "'}",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: Pdetails1,
                error: function (xhr, status, error) {
                }
            });
            checkAll();
        }
        function Pdetails1(result) {
            var JoinCtr = 0;
            var RechargeCtr = 0;
            var jsonData = result.d;
            jQuery("#<%=lblVCperson.ClientID%>").html(jsonData[0].Vcontactperson);
            jQuery("#<%=lblCmobile.ClientID%>").html(jsonData[0].Vmobile);
            jQuery("#<%=lblvendoremail.ClientID%>").html(jsonData[0].Vemailid);
            jQuery("#<%=lblVaddress.ClientID%>").html(jsonData[0].Vaddress);
            jQuery("#<%=HDVISD.ClientID%>").val(jsonData[0].SID);
           
        }
        //____________________________WareHouse__________________________________
        function GetWareHouse(WID) {
            jQuery.ajax({
                type: "POST",
                url: "WareHouseDetails.asmx/GetWareHouse",
                data: "{WID:'" + WID + "'}",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: Pdetails2,
                error: function (xhr, status, error) {
                }
            });
        }
        function Pdetails2(result) {
            var JoinCtr = 0;
            var RechargeCtr = 0;
            var table = '<option value="0">--Select--</option>';
            var jsonData = result.d;
            for (var iCount = 0; iCount < jsonData.length; iCount++) {
                table += '<option value=' + jsonData[iCount].vid + '>' + jsonData[iCount].vname + '</option>';
            }
            jQuery("#<%=ddwarehouse.ClientID%>").html(table);
        }
        function GetWareHouseDetails(WID) {
            jQuery.ajax({
                type: "POST",
                url: "WareHouseDetails.asmx/GetWareHouse",
                data: "{WID:'" + WID + "'}",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: Pdetails3,
                error: function (xhr, status, error) {
                }
            });
            checkAll();

        }
        function Pdetails3(result) {
            var JoinCtr = 0;
            var RechargeCtr = 0;
            var jsonData = result.d;
            jQuery("#<%=lblwarename.ClientID%>").html(jsonData[0].Vcontactperson);
            jQuery("#<%=lblwaremobile.ClientID%>").html(jsonData[0].Vmobile);
            jQuery("#<%=lblwareemail.ClientID%>").html(jsonData[0].Vemailid);
            jQuery("#<%=lblwareHaddress.ClientID%>").html(jsonData[0].Vaddress);
            jQuery("#<%=HDWHSID.ClientID%>").val(jsonData[0].SID);


        }
        //____________________CHECK DETAILS_____________________
        function checkAll() {
            var VSID = '';
            VSID = document.getElementById('<%= HDVISD.ClientID%>').value; // $get("<%=HDVISD.ClientID %>").value;
            var WHSID = '';
            WHSID = document.getElementById('<%= HDWHSID.ClientID%>').value;
            alert(VSID + 'a', erwe + 'b');
            if (VSID == WHSID) {
              
                $('#<%= cform.ClientID %>').attr("Checked", "false").show();
            }
            else {

                $('#<%= cform.ClientID %>').attr("Checked", "True").show();

            }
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
            text-align: left;
        }
        .listItem
        {
            color: #191919;
        }
        .itemHighlighted
        {
            background-color: #ADD6FF;
        }
        .style1
        {
            color: #FF0000;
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
						{ "sType": 'string-case', "aTargets": [10] }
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
                    Purchase Order</div>
                <div class="content_pane_top_sep">
                </div>
            </div>
        </div>
    </div>
    <div class="content_pane_cont" id="contentPane">
        <div align="center" style="width: 100%; font-size: 10px;">
            <table border="0" cellpadding="0" cellspacing="0" width="100%">
                <tr>
                    <td align="left" style="padding-left: 25px; height: 35px;">
                        <asp:ImageButton ID="tbcreate" runat="server" Visible="false" CssClass="button" ImageUrl="~/images/create.gif"
                            OnClick="tbcreate_Click" />
                    </td>
                </tr>
                <tr>
                    <td align="center">
                        <table border="0" cellpadding="0" cellspacing="0" width="100%" style="text-align: center;">
                            <tr>
                                <td align="center">
                                    <table id="Table1" runat="server" class="infoTable" visible="false" style="width: 100%;
                                        box-shadow: inset 0px 0px 8px #90B6D8; border-radius: 10px;">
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
                                                            <div>
                                                                <asp:HiddenField ID="HDVISD" runat="server" />
                                                                <asp:HiddenField ID="HDWHSID" runat="server" />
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
                                                            <asp:TextBox ID="txtrequiredby" runat="server" Width="100px" AutoPostBack="true"
                                                                OnTextChanged="txtrequiredby_TextChanged"></asp:TextBox>
                                                            <asp:ImageButton ID="ImageButton2" runat="server" ImageUrl="~/images/Calendar.gif"
                                                                OnClientClick="return false" return="false" />
                                                        </td>
                                                    </tr>
                                                    <tr>
                                                        <td align="left" style="width: 35%;">
                                                            PO Status
                                                        </td>
                                                        <td align="center" style="width: 5%;">
                                                            :
                                                        </td>
                                                        <td align="left" style="width: 60%;">
                                                            <asp:Label ID="lblpostatus" runat="server">New PO</asp:Label>
                                                        </td>
                                                    </tr>
                                                </table>
                                            </td>
                                        </tr>
                                        <tr>
                                            <td align="center" colspan="3" style="height:20px">
                                             
                                                <asp:UpdateProgress ID="UpdateProgress1" runat="server" AssociatedUpdatePanelID="up1">
                                                    <ProgressTemplate>
                                                        <img src="../image/progress new.gif" />
                                                    </ProgressTemplate>
                                                </asp:UpdateProgress>
                                                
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
                                                                        <td align="left" style="width: 15%">
                                                                            Vendor
                                                                        </td>
                                                                        <td align="center" style="width: 5%">
                                                                            :
                                                                        </td>
                                                                        <td align="left" style="width: 80%">
                                                                            <asp:DropDownList ID="ddvendor" runat="server" Font-Size="10px" onchange="GetVendorDetails(this.value);"
                                                                                Width="180px">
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
                                                            <td align="left" style="width: 40%;">
                                                                <table width="100%" style="height: 70px;">
                                                                    <tr>
                                                                        <td align="left" style="width: 15%">
                                                                            Ware House
                                                                        </td>
                                                                        <td align="center" style="width: 5%">
                                                                            :
                                                                        </td>
                                                                        <td align="left" style="width: 80%">
                                                                            <table width="100%">
                                                                                <tr>
                                                                                    <td align="left" style="width: 60%">
                                                                                        <asp:DropDownList ID="ddwarehouse" runat="server" Width="170px" Font-Size="10px"
                                                                                            onchange="GetWareHouseDetails(this.value);">
                                                                                        </asp:DropDownList>
                                                                                    </td>
                                                                                    <td align="center" style="width: 50%">
                                                                                        <asp:CheckBox ID="cform"   runat="server" Text="C-Form" /> 
                                                                                      
                                                                                    </td>
                                                                                </tr>
                                                                            </table>
                                                                        </td>
                                                                    </tr>
                                                                    <tr>
                                                                        <td align="left" style="width: 15%">
                                                                            Contact Person
                                                                        </td>
                                                                        <td align="center" style="width: 5%">
                                                                            :
                                                                        </td>
                                                                        <td align="left" style="width: 80%">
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
                                                            <td align="left" style="width: 25%;">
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
                                        <tr>
                                            <td align="center" colspan="3">
                                                <asp:UpdatePanel ID="up1" runat="server">
                                                    <ContentTemplate>
                                                        <table width="100%">
                                                            <thead>
                                                                <tr>
                                                                    <td colspan="6" align="left" style="padding-left: 20px;">
                                                                        <asp:RadioButtonList ID="radioNextOrderStatus" runat="server" CellPadding="0" AutoPostBack="true"
                                                                            CellSpacing="0" RepeatDirection="Horizontal" OnSelectedIndexChanged="radioNextOrderStatus_SelectedIndexChanged">
                                                                            <asp:ListItem Value="VENDORPLIST">Vendor Product List</asp:ListItem>
                                                                            <asp:ListItem Value="GETLASTPOLIST">Same as Previous Order</asp:ListItem>
                                                                             <asp:ListItem Value="Clear">Reset</asp:ListItem>
                                                                        </asp:RadioButtonList>
                                                                    </td>
                                                                </tr>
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
                                                                        <cc1:AutoCompleteExtender ServiceMethod="GetBARCODEList" MinimumPrefixLength="2"
                                                                            CompletionInterval="100" EnableCaching="false" CompletionSetCount="10" TargetControlID="txtbarcode"
                                                                            UseContextKey="true" ID="AutoCompleteExtender4" runat="server" FirstRowSelected="false"
                                                                            CompletionListCssClass="completionList" CompletionListHighlightedItemCssClass="itemHighlighted"
                                                                            CompletionListItemCssClass="listItem">
                                                                        </cc1:AutoCompleteExtender>
                                                                    </td>
                                                                    <td align="center" style="width: 25%;">
                                                                        <asp:TextBox ID="txtskuno" runat="server" Font-Size="10px" TabIndex="1" Width="150px"
                                                                            onchange="getdetailsSKU()" Style="text-transform: capitalize;" onkeyup="SetContextKey()"
                                                                            placeholder="Type SKU No."></asp:TextBox>
                                                                        <cc1:AutoCompleteExtender ServiceMethod="GetSKUNOList" MinimumPrefixLength="2" CompletionInterval="100"
                                                                            EnableCaching="false" CompletionSetCount="10" TargetControlID="txtskuno" UseContextKey="true"
                                                                            ID="AutoCompleteExtender2" runat="server" FirstRowSelected="false" CompletionListCssClass="completionList"
                                                                            CompletionListHighlightedItemCssClass="itemHighlighted" CompletionListItemCssClass="listItem">
                                                                        </cc1:AutoCompleteExtender>
                                                                    </td>
                                                                    <td align="center" style="width: 25%;">
                                                                        <table width="100%">
                                                                            <tr>
                                                                                <td align="center">
                                                                                    <asp:TextBox ID="txtProductname" runat="server" Font-Size="10px"  Width="210px"
                                                                                        onkeyup="SetContextKeyb()" Style="text-transform: uppercase;"  onchange="getdetailsP()"
                                                                                        placeholder="Type Product Name"></asp:TextBox>
                                                                                    <cc1:AutoCompleteExtender ID="AutoCompleteExtender1" runat="server" TargetControlID="txtProductname"
                                                                                        MinimumPrefixLength="1" EnableCaching="true"  CompletionSetCount="10" CompletionInterval="1000"
                                                                                        ServiceMethod="getproductList" CompletionListCssClass="completionList" CompletionListHighlightedItemCssClass="itemHighlighted"
                                                                                        CompletionListItemCssClass="listItem">
                                                                                    </cc1:AutoCompleteExtender>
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
                                                                                    <cc1:FilteredTextBoxExtender ID="FilteredTextBoxExtender4" runat="server" TargetControlID="txtsameQty"
                                                                                        ValidChars="0123456789">
                                                                                    </cc1:FilteredTextBoxExtender>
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
                                                        <br />
                                                        <br />
                                                        <table id="tblStateGrid" runat="server" width="100%">
                                                            <tr>
                                                                <td>
                                                                    <asp:Repeater ID="StateGrid" runat="server" OnItemCommand="StateGrid_ItemCommand">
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
                                                                                        <th style="width: 100px">
                                                                                            Excl. Tax Vendor Price
                                                                                        </th>
                                                                                      <th style="width: 100px">
                                                                                            Tax (%)
                                                                                        </th>
                                                                                        <th style="width: 100px">
                                                                                            Qty.
                                                                                        </th>
                                                                                        <th style="width: 100px">
                                                                                            Unit Type
                                                                                        </th>
                                                                                         
                                                                                        <th style="width: 100px">
                                                                                           Amount
                                                                                        </th>
                                                                                        
                                                                                        <th align="center" style="width: 50px">
                                                                                            Option
                                                                                        </th>
                                                                                    </tr>
                                                                                </thead>
                                                                        </HeaderTemplate>
                                                                        <ItemTemplate>
                                                                            <tr class="<%= DataUtility.RepeaterCurrentRowCssClass %> ">
                                                                                <td style="width: 30px">
                                                                                    <%# Eval("SNo")%>
                                                                                </td>
                                                                                <td align="left" style="width: 100px">
                                                                                    <asp:Label ID="lblproductname" runat="server" Text='<%# Eval("Pname")%>'></asp:Label>
                                                                                </td>
                                                                             
                                                                                <td align="center" style="width: 100px">
                                                                                    <asp:Label ID="lblVCost" runat="server" Text='<%# Eval("vendorcost","{0:f}") %>'></asp:Label>
                                                                                </td>
                                                                               <td align="right" style="width: 100px">
                                                                               <asp:Label ID="showTaxType" runat="server">N/A</asp:Label>
                                                                                    <asp:Label ID="lbltaxrate" runat="server" Visible="false"  Text='<%# Eval("RATE","{0:0}") %>'></asp:Label>
                                                                                </td>
                                                                                <td align="right" style="width: 100px">
                                                                                    <asp:TextBox ID="lblQTY" runat="server" Width="50px" AutoPostBack="true" Font-Size="10px"
                                                                                        Text='<%# Eval("Qty") %>' OnTextChanged="lblQTY_TextChanged"></asp:TextBox>
                                                                                    <cc1:FilteredTextBoxExtender ID="FilteredTextBoxExtender4" runat="server" TargetControlID="lblQTY"
                                                                                        ValidChars="0123456789">
                                                                                    </cc1:FilteredTextBoxExtender>
                                                                                </td>
                                                                                <td align="center" style="width: 100px">
                                                                                    <asp:Label ID="lblpid" runat="server" Visible="false" Text='<%# Eval("pid")%>'></asp:Label>
                                                                                    <asp:Label ID="lblunitid" runat="server" Visible="false" Text='<%# Eval("UID") %>'></asp:Label>
                                                                                    <asp:Label ID="lblunit" runat="server" Text='<%# Eval("UnitType") %>'></asp:Label>
                                                                                </td>
                                                                                
                                                                                <td align="right" style="width: 100px">
                                                                                    <asp:Label ID="lbltaxHead" runat="server" Visible="false" Text='<%# Eval("TAXHEAD") %>'></asp:Label>
                                                                                 
                                                                                    <asp:Label ID="lblCommision" runat="server" Visible="false" Text='<%# Eval("commission","{0:f}") %>'></asp:Label>
                                                                                    <asp:Label ID="lblHandCharge" runat="server" Visible="false" Text='<%# Eval("handlingcharge","{0:f}") %>'></asp:Label>
                                                                                    <asp:Label ID="lbltotalhandingc" runat="server" Visible="false" Text='<%# Eval("TotalHandling","{0:f}") %>'></asp:Label>
                                                                                    <asp:Label ID="lbltotaovencost" runat="server" Text='<%# Eval("Totalvcost","{0:f}") %>'></asp:Label>
                                                                                </td>
                                                                              
                                                                                <td align="center" style="width: 50px">
                                                                                    <asp:ImageButton ID="DE1" runat="server" CommandArgument='<%# DataBinder.Eval(Container,"ItemIndex")%>'
                                                                                        CommandName="Delete" ImageUrl="../Images/images.jpg" />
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
                                                                                <span style="color: White;">Total :</span>
                                                                            </td>
                                                                            <td style="width: 100px">
                                                                            </td>
                                                                            <td style="width: 100px">
                                                                                <asp:Label ID="lblfootertotal" runat="server" ForeColor="White" Font-Bold="true">0</asp:Label>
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
                                                                            <td colspan="6" style="border-bottom: #389Bc5 1px solid; width: 1000px;">
                                                                                &nbsp; &nbsp;
                                                                            </td>
                                                                        </tr>
                                                                        <tr>
                                                                            <td colspan="6" style="border-bottom: 1px solid #4DA7C4;">
                                                                                Purchase Order Details :
                                                                            </td>
                                                                        </tr>
                                                                        <tr>
                                                                            <td colspan="6" align="right" style="width: 100%;">
                                                                                <table width="100%" style="border-bottom: 1px solid;">
                                                                                    <tr>
                                                                                        <td align="left" style="width: 35%;">
                                                                                            <table width="100%">
                                                                                                <tr>
                                                                                                    <td align="right" style="width: 100px; height: 32px">
                                                                                                        <span style="color: Red;">*</span>Remark
                                                                                                    </td>
                                                                                                    <td style="width: 3px; height: 32px">
                                                                                                        :
                                                                                                    </td>
                                                                                                    <td align="left" style="width: 100px; height: 32px">
                                                                                                        <asp:TextBox ID="txtremark" runat="server" TextMode="MultiLine" Width="200px" Height="80px"></asp:TextBox>
                                                                                                    </td>
                                                                                                </tr>
                                                                                                <tr>
                                                                                                    <td align="right" style="height: 5px" colspan="3">
                                                                                                        &nbsp;
                                                                                                    </td>
                                                                                                </tr>
                                                                                                <tr>
                                                                                                    <td align="right" style="width: 150px; height: 32px">
                                                                                                        <span style="color: Red;">*</span>Term &amp; Condition
                                                                                                    </td>
                                                                                                    <td style="width: 3px; height: 32px">
                                                                                                        :
                                                                                                    </td>
                                                                                                    <td align="left" style="width: 100px; height: 32px">
                                                                                                        <asp:TextBox ID="txtTerms" runat="server" TextMode="MultiLine" Width="200px" Height="80px"></asp:TextBox>
                                                                                                    </td>
                                                                                                </tr>
                                                                                            </table>
                                                                                        </td>
                                                                                        <td align="right" style="width: 65%;">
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
                                                                                                        <asp:TextBox ID="txtdiscount" runat="server" MaxLength="2" Width="75px" AutoPostBack="true"
                                                                                                            OnTextChanged="txtdiscount_TextChanged">0</asp:TextBox>
                                                                                                        <cc1:FilteredTextBoxExtender ID="FilteredTextBoxExtender1" runat="server" TargetControlID="txtdiscount"
                                                                                                            ValidChars="0123456789">
                                                                                                        </cc1:FilteredTextBoxExtender>
                                                                                                    </td>
                                                                                                    <td align="right">
                                                                                                        <asp:Label ID="lblDiscount" runat="server" Width="72px">0.00</asp:Label>
                                                                                                    </td>
                                                                                                </tr>
                                                                                                <tr>
                                                                                                    <td align="right" style="width: 50%; height: 25px;">
                                                                                                        <strong>(+) Taxes</strong>
                                                                                                    </td>
                                                                                                    <td align="left" axis="left" style="width: 2%;">
                                                                                                        :
                                                                                                    </td>
                                                                                                    <td align="left">
                                                                                                        <asp:DropDownList ID="ddtax" runat="server" Width="120px" AutoPostBack="true" Font-Size="10px"
                                                                                                            OnSelectedIndexChanged="ddtax_SelectedIndexChanged">
                                                                                                        </asp:DropDownList>
                                                                                                        <span class="style1">*</span></td>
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
                                                                                                        <strong>Shipping Charge&nbsp; </strong>
                                                                                                    </td>
                                                                                                    <td style="width: 2%;" axis="left" align="left">
                                                                                                        :
                                                                                                    </td>
                                                                                                    <td align="right" colspan="2" style="width: 18%;">
                                                                                                        <asp:TextBox ID="lblhandling" runat="server" Width="71px" Font-Size="10px" AutoPostBack="True"
                                                                                                            OnTextChanged="lblhandling_TextChanged">0.00</asp:TextBox>
                                                                                                    </td>
                                                                                                </tr>
                                                                                                <tr>
                                                                                                    <td align="right" style="width: 50%; height: 25px">
                                                                                                        <strong>Price Adjustment&nbsp; </strong>
                                                                                                    </td>
                                                                                                    <td style="width: 2%;" axis="left" align="left">
                                                                                                        :
                                                                                                    </td>
                                                                                                    <td align="left" style="width: 15%;">
                                                                                                        <table width="100%;" style="background: #DDDDD7;">
                                                                                                            <tr>
                                                                                                                <td style="width: 50%;">
                                                                                                                    <asp:TextBox ID="txtpriceadjust" AutoPostBack="true" EnableViewState="true" onpaste="return false"
                                                                                                                        runat="server" Width="75px" Font-Size="10px" OnTextChanged="txtpriceadjust_TextChanged">0</asp:TextBox>
                                                                                                                    <cc1:FilteredTextBoxExtender ID="FilteredTextBoxExtender3" runat="server" TargetControlID="txtpriceadjust"
                                                                                                                        ValidChars="0123456789">
                                                                                                                    </cc1:FilteredTextBoxExtender>
                                                                                                                </td>
                                                                                                                <td style="width: 50%;">
                                                                                                                    &nbsp;
                                                                                                                    <asp:DropDownList ID="ddPM" AutoPostBack="true" runat="server" Font-Size="10px" Width="72px"
                                                                                                                        OnSelectedIndexChanged="ddPM_SelectedIndexChanged">
                                                                                                                        <asp:ListItem Enabled="true" Value="0">+</asp:ListItem>
                                                                                                                        <asp:ListItem Enabled="true" Value="1">-</asp:ListItem>
                                                                                                                    </asp:DropDownList>
                                                                                                                    <%-- &nbsp;&nbsp;<asp:ImageButton ID="imageplus" runat="server" ImageUrl="~/images/closed.gif"
                                                                                                                        OnClick="imageplus_Click" />
                                                                                                                    &nbsp;
                                                                                                                    <asp:ImageButton ID="imageminus" runat="server" ImageUrl="~/images/icon_minus.png"
                                                                                                                        OnClick="imageminus_Click" />--%>
                                                                                                                </td>
                                                                                                            </tr>
                                                                                                        </table>
                                                                                                    </td>
                                                                                                    <td align="right">
                                                                                                        <asp:Label ID="sign" runat="server"></asp:Label><asp:Label ID="lbladjust" runat="server"
                                                                                                            Text="0.00"></asp:Label>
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
                                                                            </td>
                                                                        </tr>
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
                                                                <td align="center" style="height: 25px;">
                                                                    <asp:HiddenField ID="HiddenField1" runat="server" />
                                                                    <asp:ImageButton ID="btnsubmit" runat="server" ImageUrl="~/images/but_submit.gif"
                                                                        OnClick="btnsubmit_Click" OnClientClick="return validate()" Text="Submit" />
                                                                    &nbsp; &nbsp;
                                                                    <asp:ImageButton ID="btncancel1" runat="server" ImageUrl="~/images/but_cancel.gif"
                                                                        OnClick="btncancel1_Click" Text="Cancel" />
                                                                </td>
                                                            </tr>
                                                        </table>
                                                    </ContentTemplate>
                                                </asp:UpdatePanel>
                                            </td>
                                        </tr>
                                        <tr>
                                            <td align="center" colspan="3" style="height:20px">
                                             
                                                <asp:UpdateProgress ID="UpdateProgress11" runat="server" AssociatedUpdatePanelID="up1">
                                                    <ProgressTemplate>
                                                        <img src="../image/progress new.gif" />
                                                    </ProgressTemplate>
                                                </asp:UpdateProgress>
                                                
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
                        <table id="tblpgrid" runat="server" cellpadding="0" align="center" cellspacing="0"
                            style="width: 100%;">
                            <tr>
                                <td align="right" style="padding-right: 40px;">
                                    <asp:ImageButton ID="imageexcel" Style="margin-left: 50px;" runat="server" Visible="false"
                                        ImageUrl="~/images/Excel-32-d.gif" ToolTip="Export To Excel" OnClick="imageexcel_Click" />
                                </td>
                            </tr>
                            <tr>
                                <td style="width: 100%">
                                    <asp:Repeater ID="repeter1" runat="server" OnItemDataBound="repeter1_ItemDataBound">
                                        <HeaderTemplate>
                                            <table id="tblDataTables" cellpadding="0" cellspacing="0" class="display format"
                                                style="width: 100%;">
                                                <thead>
                                                    <tr>
                                                        <th align="center" style="width: 3%">
                                                            S.No.
                                                        </th>
                                                        <th align="center" style="padding-left: 7px; width: 10%">
                                                            PO Number
                                                        </th>
                                                        <th align="center" style="padding-left: 7px; width: 10%">
                                                            Owner Name
                                                        </th>
                                                        <th align="center" style="padding-left: 7px; width: 13%">
                                                            Vendor Name
                                                        </th>
                                                        <th align="center" style="padding-left: 7px; width: 13%">
                                                            Ship To
                                                        </th>
                                                        <th align="right" style="padding-left: 7px; width: 10%">
                                                            PO Date
                                                        </th>
                                                        <th align="right" style="padding-left: 7px; width: 10%">
                                                            Required By
                                                        </th>
                                                        <th align="right" style="padding-left: 7px; width: 8%">
                                                            Amount
                                                        </th>
                                                        <th align="center" style="padding-left: 7px; width: 10%">
                                                            No. of ITEM
                                                        </th>
                                                        <th align="left" style="padding-left: 7px; width: 10%">
                                                            PO Status
                                                        </th>
                                                        <th align="center" style="padding-left: 7px; width: 8%">
                                                            Details
                                                        </th>
                                                    </tr>
                                                </thead>
                                        </HeaderTemplate>
                                        <ItemTemplate>
                                            <tr class="<%= DataUtility.RepeaterCurrentRowCssClass %> input_noborder">
                                                <td>
                                                    <%# Container.ItemIndex + 1 %>
                                                </td>
                                                <td>
                                                    <%# Eval("PONumber")%>
                                                </td>
                                                <td>
                                                    <%# Eval("username")%>
                                                </td>
                                                <td>
                                                    <%# Eval("vname")%>
                                                </td>
                                                <td>
                                                    <%# Eval("brname")%>
                                                </td>
                                                <td>
                                                    <%# Eval("poGeneratedDate","{0:dd/MM/yyyy}")%>
                                                </td>
                                                <td>
                                                    <%# Eval("podate","{0:dd/MM/yyyy}")%>
                                                </td>
                                                <td>
                                                    <%# Eval("Amount", "{0:f}")%>
                                                </td>
                                                <td>
                                                    <asp:Label ID="lblQty" runat="server" Text='<%# Eval("Quantity")%>'></asp:Label>
                                                </td>
                                                <td>
                                                    <asp:Label ID="lblStatus" runat="server" Text='<%# Eval("sstatus")%>' ToolTip='<%# Eval("colorCode","{0}")%>'></asp:Label>
                                                </td>
                                                <td>
                                                    <asp:HyperLink ID="hyp" runat="server" NavigateUrl='<%# Eval("poid","Purchaseorderdetails.aspx?id={0}") %>'
                                                        Text="Details"></asp:HyperLink>
                                                </td>
                                            </tr>
                                        </ItemTemplate>
                                        <FooterTemplate>
                                            </tbody> </table>
                                        </FooterTemplate>
                                    </asp:Repeater>
                                </td>
                            </tr>
                        </table>
                        <div id="div12" runat="server" visible="false">
                            <asp:GridView ID="gridview" runat="server" AutoGenerateColumns="false">
                                <Columns>
                                    <asp:TemplateField HeaderText="S.NO.">
                                        <ItemTemplate>
                                            <asp:Label ID="lblsno" runat="server" Text="<%# Container.DataItemIndex+1 %>"></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="PO Number">
                                        <ItemTemplate>
                                            <asp:Label ID="lbldistid" runat="server" Text='<%# Eval("PONumber")%>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="Owner Name ">
                                        <ItemTemplate>
                                            <asp:Label ID="lbldistid" runat="server" Text='<%# Eval("username")%>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="Vendor Name">
                                        <ItemTemplate>
                                            <asp:Label ID="lbldistid" runat="server" Text='<%# Eval("vname")%>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="Ship To">
                                        <ItemTemplate>
                                            <asp:Label ID="lbldistid" runat="server" Text='<%# Eval("brname")%>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="Purchase Date">
                                        <ItemTemplate>
                                            <asp:Label ID="lbldistid" runat="server" Text='<%# Eval("poGeneratedDate","{0:dd/MM/yyyy}")%>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="Required By">
                                        <ItemTemplate>
                                            <asp:Label ID="lbldistid" runat="server" Text='<%# Eval("podate","{0:dd/MM/yyyy}")%>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="Amount">
                                        <ItemTemplate>
                                            <asp:Label ID="lblname" runat="server" Text='<%# Eval("Amount")%>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="No. of Quantity">
                                        <ItemTemplate>
                                            <asp:Label ID="lblsdistid" runat="server" Text='<%# Eval("Quantity")%>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="Status">
                                        <ItemTemplate>
                                            <asp:Label ID="lblpdistid" runat="server" Text='<%# Eval("sstatus")%>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                </Columns>
                            </asp:GridView>
                        </div>
                    </td>
                </tr>
            </table>
        </div>
    </div>
   
     <script src="../js/jquery-1.8.3.min.js" type="text/javascript"></script>
</asp:Content>
