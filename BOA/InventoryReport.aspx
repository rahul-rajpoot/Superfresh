<%@ Page Title="" Language="C#" MasterPageFile="~/BOA/AdminMaster.master" AutoEventWireup="true"
    CodeFile="InventoryReport.aspx.cs" Inherits="BOA_InventoryReport" %>

<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="cc1" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server">
    <!-- PAGE SPECIFIC SCRIPTS -->
    <link rel="stylesheet" type="text/css" href="../assets/bootstrap-datepicker/css/datepicker.css" />
    <link rel="stylesheet" type="text/css" href="../assets/gritter/css/jquery.gritter.css" />
    <link rel="stylesheet" type="text/css" href="../assets/uniform/css/uniform.default.css" />
    <link rel="stylesheet" type="text/css" href="../assets/chosen-bootstrap/chosen/chosen.css" />
    <link rel="stylesheet" type="text/css" href="../assets/bootstrap-daterangepicker/daterangepicker.css" />
    <link rel="stylesheet" href="../assets/data-tables/DT_bootstrap.css" />
    <script type="text/javascript" src="https://ajax.googleapis.com/ajax/libs/jquery/2.2.4/jquery.min.js"></script>
    <script src="js/table2excel.js"></script>
    <!--- PAGE SPECIFIC SCRIPTS ENDS -->
    <%--    <script src="../Controler%20JS/list_voucher.aspx.js" type="text/javascript"></script>--%>
    <script>
        $(function () {
            $("#ctl00_ContentPlaceHolder1_datepicker").datepicker();
        });
    </script>
    <script>
        $(function () {
            $("#ctl00_ContentPlaceHolder1_datepicker1").datepicker();
        });
    </script>
    <style type="text/css">
        .completionList {
            border: solid 1px Gray;
            margin: 0px;
            padding: 3px;
            height: 120px;
            overflow: auto;
            font-size: 10px;
            background-color: #FFFFFF;
        }

        .listItem {
            color: #191919;
        }

        .itemHighlighted {
            background-color: #ADD6FF;
        }

        label {
            display: inline-block;
            margin-bottom: 5px;
            padding: 0 10px 10px 10px;
        }
    </style>
    <script>

         function Exportexcel() {
            var temtablem = $('#example').clone();
            $(temtablem).find('tr').each(function (i) {
                $(this).find('th:eq(8)').remove();
                $(this).find('td:eq(8)').remove();
                return;
            });
            $(temtablem).table2excel({
            filename: "Inventory.xls"
        });
     }


        var type_value = "SoldButNotJoin";
        //________________________________________________Document Ready _________________________________
        var WH = 0, MSS = 0, DSP = 0, MSP = 0, NSP = 0;
        var StoreID = 0;
        jQuery(document).ready(function () {
            var sepinid = GetParameterValues('id');

            function GetParameterValues(param) {
                var url = window.location.href.slice(window.location.href.indexOf('?') + 1).split('&');
                for (var i = 0; i < url.length; i++) {
                    var urlparam = url[i].split('=');
                    if (urlparam[0] == param) {
                        return urlparam[1];
                    }
                }
            }

            // EvoucherCountDetails();

            GetStoreWH(WH);
            GetStoreMSS(MSS);
            GetStoreDSP(DSP);
            GetStoreMSP(MSP);
            GetStoreNSP(NSP);
        });

        //_______________________________________________Store Point Bind _________________________________________
        //-------------- Warehouse --------------------------
        function GetStoreWH(s) {
            $.ajax({
                type: "POST",
                url: "getSellerData.asmx/GetStoreListP",
                //Pass the "Count" parameter, via JSON object.
                data: "{BRID:'0', Franchisee:2,pid:0}",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: BuildTable,
                error: function (xhr, status, error) {

                }

            });
        }
        function BuildTable(msg) {
            var JoinCtr = 0;
            var RechargeCtr = 0;
            var table = '';
            var jsonData = msg.d;
            for (var iCount = 0; iCount < jsonData.length; iCount++) {
                table += '<option value=' + jsonData[iCount].storeid + ' >' + jsonData[iCount].Name + ' (' + jsonData[iCount].scatname + ')' + '</option>';
            }
            $('#sel1').html(table);
        }
        //-----------------Warehouse End ------------------
        //-------------- MSS/DSS --------------------------
        function GetStoreMSS(s) {
            $.ajax({
                type: "POST",
                url: "getSellerData.asmx/GetStoreListP",
                //Pass the "Count" parameter, via JSON object.
                data: "{BRID:'0', Franchisee:'3',pid:'0'}",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: BuildTableMSS,
                error: function (xhr, status, error) {

                }

            });
        }
        function BuildTableMSS(msg) {
            var JoinCtr = 0;
            var RechargeCtr = 0;
            var table = '<option  value="0" > Select Business Center </option>';
            var jsonData = msg.d;
            for (var iCount = 0; iCount < jsonData.length; iCount++) {
                table += '<option value=' + jsonData[iCount].storeid + ' >' + jsonData[iCount].Name + ' (' + jsonData[iCount].scatname + ')' + '</option>';
            }
            $('#ddlMSS').html(table);
        }
        //-----------------MSS/DSS End ------------------
        //-------------- DSP --------------------------
        function GetStoreDSP(s) {

            $.ajax({
                type: "POST",
                url: "getSellerData.asmx/GetStoreListP",
                //Pass the "Count" parameter, via JSON object.
                data: "{BRID:'0', Franchisee:'1',pid:'" + s + "'}",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: BuildTableDSP,
                error: function (xhr, status, error) {

                }

            });
        }
        function BuildTableDSP(msg) {
            var JoinCtr = 0;
            var RechargeCtr = 0;
            var table = '<option  value="" > Select DSP </option>';
            var jsonData = msg.d;
            for (var iCount = 0; iCount < jsonData.length; iCount++) {
                table += '<option value=' + jsonData[iCount].storeid + ' >' + jsonData[iCount].Name + ' (' + jsonData[iCount].scatname + ')' + '</option>';
            }
            $('#ddlDSP').html(table);
        }
        //-----------------DSP End ------------------
        //-------------- MSP --------------------------
        function GetStoreMSP(s) {
            $.ajax({
                type: "POST",
                url: "getSellerData.asmx/GetStoreListP",
                //Pass the "Count" parameter, via JSON object.
                data: "{BRID:'0', Franchisee:'4',pid:'" + s + "'}",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: BuildTableMSP,
                error: function (xhr, status, error) {

                }

            });
        }
        function BuildTableMSP(msg) {
            var JoinCtr = 0;
            var RechargeCtr = 0;
            var table = '<option  value="" > Select MSP </option>';
            var jsonData = msg.d;
            for (var iCount = 0; iCount < jsonData.length; iCount++) {
                table += '<option value=' + jsonData[iCount].storeid + ' >' + jsonData[iCount].Name + ' (' + jsonData[iCount].scatname + ')' + '</option>';
            }
            $('#ddlMSP').html(table);
        }
        //-----------------NMSP End ------------------
        //-------------- NSP --------------------------
        function GetStoreNSP(s) {
            $.ajax({
                type: "POST",
                url: "getSellerData.asmx/GetStoreListP",
                //Pass the "Count" parameter, via JSON object.
                data: "{BRID:'0', Franchisee:'4',pid:0}",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: BuildTableNSP,
                error: function (xhr, status, error) {

                }

            });
        }
        function BuildTableNSP(msg) {
            var JoinCtr = 0;
            var RechargeCtr = 0;
            var table = '<option  value="0" > Select Business Center </option>';
            var jsonData = msg.d;
            for (var iCount = 0; iCount < jsonData.length; iCount++) {
                table += '<option value=' + jsonData[iCount].storeid + ' >' + jsonData[iCount].Name + ' (' + jsonData[iCount].scatname + ')' + '</option>';
            }
            $('#ddlNSP').html(table);
        }
        //-----------------NSP End ------------------
        //------ On change Store---
        function cheangeMSS(MSID) {
            GetStoreMSP(MSID);
            GetStoreDSP(MSID);
        }
        function cheangeDSP(dsp) {
            GetStoreMSP(dsp);
        }

        //------ End On Change Store---

        //_______________________________________________Get Inventory Report According Search Items _________________________________________

        function GetEVoucherbysepinid(sepinid) {

            $.ajax({
                type: "POST",
                url: "getData.asmx/ListEVouchersbysepinid",
                data: "{sepinid:'" + sepinid + "'}",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: BindListVoucher,
                error: function (xhr, status, error) {

                }

            });
        }
        function BindListVoucher(msg) {

            var table = '';
            var jsonData = msg.d;
            for (var iCount = 0; iCount < jsonData.length; iCount++) {
                var row = '<tr>';

                row += '<td>' + (iCount + 1) + '</td>';
                row += '<td>' + jsonData[iCount].epinNumber + '</td>';
                row += '<td>' + jsonData[iCount].epincode + '</td>';
                row += '<td>' + jsonData[iCount].kitCode + '</td>';
                row += '<td class="hidden-phone">' + jsonData[iCount].gDate + '</td>';
                row += '<td class="hidden-phone">' + jsonData[iCount].SName + '</td>';
                row += '<td class="hidden-phone">' + jsonData[iCount].SDate + '</td>';
                row += '<td class="hidden-phone">' + jsonData[iCount].SDate + '</td>';
                row += '<td class="hidden-phone">' + jsonData[iCount].SDate + '</td>';
                row += '<td>' + jsonData[iCount].SoldTo + '</td>';

                row += '</tr>';
                table += row;
            }

            $('#repMsg').html(table);

            $('#example').dataTable().val(table);
            $('#progressdiv').html("");
            $('#progressicon_text').html("");
        }
        //_______________________________________________End Inventory Report_________________________________________

        //_______________________________________________ Filter BRID, Product Name   Date on Inventory List Button _________________________________________

        function FilterListEvoucherf() {
            var calender = $('#form-date-range').text();
            var kid = $('#sel1').val();
            var loginid = "";
            var type_value = "";
            GetInventory();
        }
        var parm = '';
        var statename = '';
        function GetInventory() {
            $('#example').dataTable().fnDestroy();
            var Pname = $("#<%=txtproductname.ClientID%>").val().replace("'", "");

            var calender = $('#ctl00_ContentPlaceHolder1_datepicker').val();
            var calender1 = $('#ctl00_ContentPlaceHolder1_datepicker1').val();

            StoreID = $('#sel1').val();
            if ($('#ddlMSS').val() != '') {
                StoreID = $('#ddlMSS').val();
                parm = document.getElementById("ddlMSS");
                statename = parm.options[parm.selectedIndex].text;
            }
            if ($('#ddlDSP').val() != '') {
                StoreID = $('#ddlDSP').val();
                parm = document.getElementById("ddlDSP");
                statename = parm.options[parm.selectedIndex].text;
            }
            if ($('#ddlMSP').val() != '') {
                StoreID = $('#ddlMSP').val();
                parm = document.getElementById("ddlMSP");
                statename = parm.options[parm.selectedIndex].text;
            }
            if ($('#ddlNSP').val() != '') {
                StoreID = $('#ddlNSP').val();
                parm = document.getElementById("ddlNSP");
                statename = parm.options[parm.selectedIndex].text;
            }

            $.ajax({
                type: "POST",
                url: "getSellerData.asmx/GetInventory",
                data: "{Pname:'" + Pname + "', DateFrom:'" + calender + "', DateTO:'" + calender1 + "',StoreID:'" + StoreID + "'}",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: BindListInventory,
                error: function (xhr, status, error) {

                }

            });
        }
        function BindListInventory(msg) {

            var calender = $('#ctl00_ContentPlaceHolder1_datepicker').val();
            var calender1 = $('#ctl00_ContentPlaceHolder1_datepicker1').val();

            var table = '';
            var jsonData = msg.d;
            $('#example').dataTable().fnDestroy();
            for (var iCount = 0; iCount < jsonData.length; iCount++) {
                var row = '<tr>';

                row += '<td>' + (iCount + 1) + '</td>';
                row += '<td>' + jsonData[iCount].SKUNO + '</td>';
                row += '<td>' + jsonData[iCount].Pname + '</td>';
                row += '<td>' + statename + '</td>';
                //                row += '<td  >' + calender + '</td>';
                //                row += '<td  >' + calender1 + '</td>';
                //row += '<td class="hidden-phone" >' + jsonData[iCount].OpenQTY + '</td>';
                row += '<td  class="hidden-phone">' + jsonData[iCount].InQTY + '</td>';
                row += '<td class="hidden-phone" >' + jsonData[iCount].OUTQTY + '</td>';
                row += '<td class="hidden-phone" >' + jsonData[iCount].OnOrder + '</td>';
                row += '<td  class="hidden-phone" > <a target="_blank" href="ProductIvnStatement.aspx?id=' + jsonData[iCount].pid + '&SP=' + StoreID + '">' + jsonData[iCount].StockQTY + '</a></td>';

                row += '</tr>';
                table += row;
            }

            $('#repMsg').html(table);

            //$('#example').dataTable().val(table);
            $('#example').dataTable({ "lengthMenu": [[10, 25, 50, -1], [10, 25, 50, "All"]]   }).val(table);
            $('#progressdiv').html("");
            $('#progressicon_text').html("");
        }

        //_______________________________________________ Print _________________________________________

        function callPrint() {
            w = window.open("printwelcome.htm?name=Inventory List", "", "location=0,status=1,scrollbars=1,width=1000,height=650");
            w.moveTo(0, 0);
        }
    </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">
    <asp:ScriptManager ID="ScriptManager1" runat="server">
    </asp:ScriptManager>
    <!-- BEGIN PAGE -->
    <div class="main-content">
        <div class="breadcrumbs">
            <ul>
                <li><a href="Default.aspx" title="">Home</a></li>
                <li><a href="#" title="">Store Manager</a></li>
                <li><a href="#" title="">Inventory Report</a></li>
            </ul>
        </div>
        <div class="heading-sec">
            <div class="row">
                <div class="col-md-4 column">
                    <div class="heading-profile">
                        <h2>Inventory Report</h2>
                        <span>Inventory Report List</span>
                    </div>
                </div>
                <div class="col-md-8 column hidden">
                    <div class="top-bar-chart">
                        <div class="quick-report">
                            <div class="quick-report-infos">
                                <p>Total Business</p>
                                <h3><%= Session["A_CurrencySymbol"]%>
                                    <asp:Label ID="lblTotalAmount" runat="server" Text="XXXXX"></asp:Label></h3>
                            </div>
                            <span class="bar2">5,7,4,6,9,10,13,6,5,4,7,6,5,3</span>
                        </div>
                        <div class="quick-report">
                            <div class="quick-report-infos">
                                <p>Amount Distributed</p>
                                <h3><%= Session["A_CurrencySymbol"]%>
                                    <asp:Label ID="lblAmountDistributed" runat="server" Text="XXXXX"></asp:Label></h3>
                            </div>
                            <span class="bar">2,3,7,4,6,9,5,4,3,4,6,4,2</span>
                        </div>
                    </div>
                    <!-- Top Bar Chart -->
                </div>
            </div>
        </div>
        <div id="main-content">
            <!-- BEGIN PAGE CONTAINER-->
            <div class="containe">
                <!-- BEGIN PAGE HEADER-->

                <div class="panel-content ng-scope">
                    <div class="row">
                        <div class="col-md-12">
                            <div class="inbox-sec">
                                <div class="row">

                                    <div class="col-sm-12">
                                        <div class="inbox-lists">
                                            <div class="inbox-action mainheading">
                                                <h4><i class="fa fa-filter"></i>Filter</h4>
                                            </div>
                                            <div id="errorDiv">
                                            </div>

                                            <div class="mesages-lists">
                                                <div id="searchDir" class="stepsForm sf-theme-red">
                                                    <div class=" ng-pristine ng-valid">
                                                        <div class="row">

                                                            <div class="col-sm-3 hidden">
                                                                <label class="control-label span4">
                                                                    Warehouse</label>
                                                                <div class="controls span6">
                                                                    <select data-placeholder="  Select Warehouse " class="span15" tabindex="-1" id="sel1">
                                                                    </select>
                                                                </div>
                                                            </div>
                                                            <div class="col-sm-3" style="display: none">
                                                                <label class="control-label span4">
                                                                    DSP</label>
                                                                <div class="controls span6">
                                                                    <select data-placeholder="  Select DSP " class="span15" tabindex="-1" id="ddlDSP" onchange="cheangeDSP(this.value);">
                                                                    </select>
                                                                </div>
                                                            </div>
                                                            <div class="col-sm-4">

                                                                <label class="control-label span4">
                                                                    Business Center</label>
                                                                <div class="controls span6">
                                                                    <select data-placeholder="  Select NSP " class="span15" tabindex="-1" id="ddlNSP">
                                                                    </select>
                                                                </div>
                                                            </div>

                                                            <div class="span6" style="display: none">
                                                                <div class="col-sm-3">
                                                                    <label class="control-label span4">
                                                                        MSS/DSS</label>
                                                                    <div class="controls span6">
                                                                        <select data-placeholder="  Select MSS/DSS " class="span15" tabindex="-1" id="ddlMSS" onchange="cheangeMSS(this.value);">
                                                                        </select>
                                                                    </div>
                                                                </div>
                                                                <div class="col-sm-3">
                                                                    <label class="control-label">
                                                                        MSP</label>
                                                                    <div class="controls span6">
                                                                        <select data-placeholder="  Select MSP " class="span15" tabindex="-1" id="ddlMSP">
                                                                        </select>
                                                                    </div>
                                                                </div>
                                                            </div>

                                                            <div class="col-sm-4">
                                                                <label class="control-label">
                                                                    Select Date
                                                                </label>

                                                                <div class="form-group span3" style="margin-bottom: 5px;">
                                                                    <input type="text" class="form-control mobile-phone50" placeholder="Date From"
                                                                        id="datepicker" runat="server" />

                                                                    <input type="text" class="form-control mobile-phone50 " runat="server" placeholder="Date To" id="datepicker1" />
                                                                </div>
                                                            </div>

                                                            <div class="col-sm-4">
                                                                <label class="control-label span4">
                                                                    Product Name</label>
                                                                <div class="controls span6">
                                                                    <asp:TextBox ID="txtproductname" runat="server" placeholder="Type Product Name" CssClass="form-control m-bot15 span30"></asp:TextBox>
                                                                    <cc1:AutoCompleteExtender ID="AutoCompleteExtender6" runat="server" TargetControlID="txtproductname"
                                                                        MinimumPrefixLength="1" EnableCaching="true" CompletionSetCount="1" CompletionInterval="1000"
                                                                        ServiceMethod="GetPname" CompletionListCssClass="completionList" CompletionListHighlightedItemCssClass="itemHighlighted"
                                                                        CompletionListItemCssClass="listItem">
                                                                    </cc1:AutoCompleteExtender>
                                                                </div>
                                                            </div>
                                                            <div class="col-sm-12" style="text-align: center;">
                                                                <div class="controls" style="text-align: center; width: 100%;">
                                                                    <button type="button" id="btnlistvoucher" onclick="return FilterListEvoucherf();"
                                                                        class="btn btn-success">
                                                                        Search</button>
                                                                </div>
                                                            </div>

                                                            <div id="progressdiv" class="span6">
                                                            </div>
                                                        </div>
                                                    </div>
                                                </div>
                                            </div>
                                        </div>
                                    </div>
                                    <!-- Inbox lists -->
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
                <!-- END FORM-->
                <!-- EVOUCHER LIST  -->
                <div class="row">
                    <div class="col-md-12">
                        <div class="inbox-sec">
                            <div class="row">

                                <div class="col-sm-12">
                                    <div class="inbox-lists">

                                        <div class="inbox-action mainheading">
                                            <div class="row">
                                                <div class="col-sm-6">

                                                    <h4><i class="fa fa-list"></i>Inventory Details</h4>
                                                </div>
                                                <div class="col-md-6" align="right" style="padding: 10px 60px 0px 0px;">
                                                    <button id="btCreate21" type="button" value="Create" class="btn btn-sm btn-danger" onclick="Exportexcel();" style="padding: 10px 15px!important;"><i class="fa fa-file-excel" aria-hidden="true"></i>Export to Excel</button></div>
                                            </div>
                                        </div>

                                        <div class="mesages-lists">

                                            <div class="slimScrollDiv" style="position: relative; overflow: hidden; width: 100%;">

                                                <div class="rowa">
                                                    <div class="col-sm-12">
                                                        <div class="table-d">
                                                            <div class="table-responsive">

                                                                <div class="widget-body" id="printT">
                                                                    <table class="table table-bordered table-hover" id="example">
                                                                        <thead>
                                                                            <tr style="background-color: #F0F0F0">
                                                                                <th style="width: 2%">#
                                                                                </th>
                                                                                <th style="width: 8%">SKU No.
                                                                                </th>
                                                                                <th style="width: 20%">Product Name
                                                                                </th>
                                                                                <th style="width: 18%">Store-Name
                                                                                </th>
                                                                                <%--<th class="hidden-phone" style="width: 10%">
                                            From Date
                                        </th>--%>
                                                                                <%-- <th class="hidden-phone" style="width: 10%">
                                            To Date
                                        </th>--%>
                                                                                <%--  <th class="hidden-phone" style="width: 8%">Opening Qty.
                                                                                </th>--%>
                                                                                <th class="hidden-phone" style="width: 8%">In Qty.
                                                                                </th>
                                                                                <th class="hidden-phone" style="width: 8%">Out Qty.
                                                                                </th>
                                                                                <th class="hidden-phone" style="width: 8%">On Order Qty.
                                                                                </th>
                                                                                <th style="width: 8%">&nbsp;Current Qty.
                                                                                </th>
                                                                            </tr>
                                                                        </thead>
                                                                        <tbody id="repMsg">
                                                                        </tbody>
                                                                    </table>
                                                                </div>
                                                            </div>
                                                        </div>
                                                    </div>
                                                </div>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
                <!-- END EVOUCHER LIST -->
                <!-- END PAGE CONTENT-->
            </div>
            <!-- END PAGE CONTAINER-->
        </div>
        <!-- END PAGE -->
    </div>
    <!-- BEGIN JAVASCRIPTS -->
    <!-- Load javascripts at bottom, this will reduce page load time -->
    <!-- ie8 fixes -->
    <!--[if lt IE 9]>
   <script src="js/excanvas.js"></script>
   <script src="js/respond.js"></script>
   <![endif]-->
    <script type="text/javascript" src="../assets/chosen-bootstrap/chosen/chosen.jquery.min.js"></script>
    <script type="text/javascript" src="../assets/uniform/jquery.uniform.min.js"></script>
    <script type="text/javascript" src="../assets/data-tables/jquery.dataTables.js"></script>
    <script type="text/javascript" src="../assets/data-tables/DT_bootstrap.js"></script>
    <script type="text/javascript" src="../assets/bootstrap-datepicker/js/bootstrap-datepicker.js"></script>
    <script type="text/javascript" src="../assets/bootstrap-daterangepicker/date.js"></script>
    <script type="text/javascript" src="../assets/bootstrap-daterangepicker/daterangepicker.js"></script>
    <script src="../js/scripts.js"></script>
    <script type="text/javascript" src="../assets/chosen-bootstrap/chosen/chosen.jquery.min.js"></script>
    <script type="text/javascript" src="../assets/uniform/jquery.uniform.min.js"></script>
    <script type="text/javascript" src="../assets/data-tables/jquery.dataTables.js"></script>
    <script src="../js/scripts.js"></script>
    <!-- END JAVASCRIPTS -->
</asp:Content>
