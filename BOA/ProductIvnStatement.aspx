<%@ Page Title="" Language="C#" MasterPageFile="~/BOA/AdminMaster.master" AutoEventWireup="true" CodeFile="ProductIvnStatement.aspx.cs" Inherits="BOA_ProductIvnStatement" %>

<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="cc1" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server">
    <!-- PAGE SPECIFIC SCRIPTS -->
    <link rel="stylesheet" type="text/css" href="../assets/gritter/css/jquery.gritter.css" />
    <link rel="stylesheet" type="text/css" href="../assets/uniform/css/uniform.default.css" />
    <link rel="stylesheet" type="text/css" href="../assets/chosen-bootstrap/chosen/chosen.css" />
    <link rel="stylesheet" type="text/css" href="../assets/bootstrap-daterangepicker/daterangepicker.css" />
    <link rel="stylesheet" type="text/css" href="../assets/bootstrap-datepicker/css/datepicker.css" />
    <link rel="stylesheet" href="../assets/data-tables/DT_bootstrap.css" />
    <!--- PAGE SPECIFIC SCRIPTS ENDS -->
    <%--    <script src="../Controler%20JS/list_voucher.aspx.js" type="text/javascript"></script>--%>
    <script>
        $(function () {
            var TodateIvn = '<%= Session["TodateIvn"] %>';

            $("#ctl00_ContentPlaceHolder1_datepicker1").datepicker().val(TodateIvn);
        });
    </script>
    <script>
        $(function () {
            var FromdateIvn = '<%= Session["FromdateIvn"] %>';
            $("#ctl00_ContentPlaceHolder1_datepicker").datepicker().val(FromdateIvn);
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

        var type_value = "SoldButNotJoin";
        //________________________________________________Document Ready _________________________________
        var WH = 0, MSS = 0, DSP = 0, MSP = 0, NSP = 0;
        var StoreID = 0, pid = 0;
        jQuery(document).ready(function () {

            pid = GetParameterValues('id');
            StoreID = GetParameterValues('SP');

            function GetParameterValues(param) {
                var url = window.location.href.slice(window.location.href.indexOf('?') + 1).split('&');
                for (var i = 0; i < url.length; i++) {
                    var urlparam = url[i].split('=');
                    if (urlparam[0] == param) {
                        return urlparam[1];
                    }
                }
            }

            GetStoreWH(WH);
            GetStoreMSS(MSS);
            GetStoreDSP(DSP);
            GetStoreMSP(MSP);
            GetStoreNSP(NSP);
            if (pid > 0)
                GetInventory();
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
            var table = '<option  value="" > Select Warehouse </option>';
            var jsonData = msg.d;
            for (var iCount = 0; iCount < jsonData.length; iCount++) {
                table += '<option value=' + jsonData[iCount].storeid + ' >' + jsonData[iCount].Name + ' (' + jsonData[iCount].scatname + ')' + '</option>';
            }
            $('#sel1').html(table);
            $('#sel1').val(StoreID);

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
            var table = '<option  value="" > Select MSS/DSS </option>';
            var jsonData = msg.d;
            for (var iCount = 0; iCount < jsonData.length; iCount++) {
                table += '<option value=' + jsonData[iCount].storeid + ' >' + jsonData[iCount].Name + ' (' + jsonData[iCount].scatname + ')' + '</option>';
            }
            $('#ddlMSS').html(table);
            $('#ddlMSS').val(StoreID);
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
            $('#ddlDSP').val(StoreID);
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
            $('#ddlMSP').val(StoreID);
        }
        //-----------------NMSP End ------------------
        //-------------- NSP --------------------------
        function GetStoreNSP(s) {
            $.ajax({
                type: "POST",
                url: "getSellerData.asmx/GetStoreListP",
                //Pass the "Count" parameter, via JSON object.
                data: "{BRID:'0', Franchisee:'0',pid:0}",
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
            var table = '<option  value="" > Select NSP </option>';
            var jsonData = msg.d;
            for (var iCount = 0; iCount < jsonData.length; iCount++) {
                table += '<option value=' + jsonData[iCount].storeid + ' >' + jsonData[iCount].Name + ' (' + jsonData[iCount].scatname + ')' + '</option>';
            }
            $('#ddlNSP').html(table);
            $('#ddlNSP').val(StoreID);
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

        //_______________________________________________End Inventory Report_________________________________________

        //_______________________________________________ Filter BRID, Product Name   Date on Inventory List Button _________________________________________
        var Pname = '';
        function FilterListEvoucherf() {
            var calender = $('#form-date-range').text();
            var kid = $('#sel1').val();
            var loginid = "";
            var type_value = "";
            StoreID = $('#sel1').val();
            if ($('#ddlMSS').val() != '') {
                StoreID = $('#ddlMSS').val();

            }
            if ($('#ddlDSP').val() != '') {
                StoreID = $('#ddlDSP').val();

            }
            if ($('#ddlMSP').val() != '') {
                StoreID = $('#ddlMSP').val();

            }
            if ($('#ddlNSP').val() != '') {
                StoreID = $('#ddlNSP').val();

            }
            Pname = $("#<%=txtproductname.ClientID%>").val().replace("'", "");
            if (Pname == '') {
                $('html, body').animate({ scrollTop: 0 }, '0.2');
                $('#errorDiv').html("Enter Product Name !");
                $('#errorDiv').removeClass().addClass("<button data-dismiss='alert' class='close'>×</button> alert alert-error");
                $('#errorDiv').show();

                return;
            }
            else {
                pid = '';
                $('#errorDiv').hide();
            }
            GetInventory();
        }
        var parm = '';
        var statename = '';
        function GetInventory() {

            var calender = $('#ctl00_ContentPlaceHolder1_datepicker').val();
            var calender1 = $('#ctl00_ContentPlaceHolder1_datepicker1').val();
            if (calender == '' && calender1 == '') {
                $('html, body').animate({ scrollTop: 0 }, '0.2');
                $('#errorDiv').html("Select date !");
                $('#errorDiv').removeClass().addClass("<button data-dismiss='alert' class='close'>×</button> alert alert-error");
                $('#errorDiv').show();

                return;
            }
            else {
                $('#errorDiv').hide();
            }

            $.ajax({
                type: "POST",
                url: "getSellerData.asmx/GetInventoryStatement",
                data: "{Pname:'" + Pname + "',PID:'" + pid + "', DateFrom:'" + calender + "', DateTO:'" + calender1 + "',StoreID:'" + StoreID + "'}",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: BindListInventory11,
                error: function (xhr, status, error) {

                }

            });
        }
        function BindListInventory11(msg) {

            var calender = $('#ctl00_ContentPlaceHolder1_datepicker').val();
            var calender1 = $('#ctl00_ContentPlaceHolder1_datepicker1').val();

            var table = '';
            var jsonData = msg.d;

            for (var iCount = 0; iCount < jsonData.length; iCount++) {
                var row = '<tr>';

                row += '<td>' + (iCount + 1) + '</td>';
                row += '<td>' + jsonData[iCount].SKUNO + '</td>';
                row += '<td>' + jsonData[iCount].Pname + '</td>';

                row += '<td class="hidden-phone" >' + jsonData[iCount].remark + '</td>';
                row += '<td class="hidden-phone" >' + jsonData[iCount].FromDate + '</td>';
                row += '<td  class="hidden-phone">' + jsonData[iCount].InQTY + '</td>';
                row += '<td class="hidden-phone" >' + jsonData[iCount].OUTQTY + '</td>';

                row += '</tr>';

                table += row;
                $('#thAccountName').html('' + jsonData[iCount].StoreName + ' </br> Address: ' + jsonData[iCount].CAddress + '');
            }
            //  $('#thAccountName').html('' + jsonData[iCount].StoreName + ' </br> Address: ' + jsonData[iCount].CAddress + '');
            showDate();

            $('#thshow').html('Dated: ' + calender + ' To ' + calender1 + '   ');
            $('#repMsg').html(table);

            $('#example').dataTable().val(table);
            $('#progressdiv').html("");
            $('#progressicon_text').html("");
        }
        function showDate() {

            var dt = new Date();
            var dd = dt.getDate();
            var mm = dt.getMonth() + 1;
            var yyyy = dt.getFullYear();
            var dated = dd + "/" + mm + "/" + yyyy
            $('#thDated').html('Dated: ' + dated + '  ');

        }
        //_______________________________________________ Print _________________________________________

        function callPrint() {
            w = window.open("printwelcome.htm?name=Inventory Summary List", "", "location=0,status=1,scrollbars=1,width=1000,height=650");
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
                <li><a href="#" title="">Home</a></li>
                <li><a href="#" title="">Product Statement</a></li>
            </ul>
        </div>
        <div class="heading-sec">
            <div class="row">
                <div class="col-sm-3 column">
                    <div class="heading-profile">
                        <h2>Product Statement</h2>
                        <span>Product Statement List</span>
                    </div>
                </div>
                <div class="col-md-8 column ">
                    <div class="top-bar-chart hidden">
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
        <!-- Top Bar Chart -->

        <div id="main-content">
            <!-- BEGIN PAGE CONTAINER-->
            <div class="panel-content ng-scope">
                <!-- BEGIN PAGE HEADER-->
                <div class="row">
                    <div class="col-md-12 hidden">
                        <div class="inbox-sec">
                            <div class="row">

                                <div class="col-sm-12">
                                    <div class="inbox-lists">

                                        <div class="inbox-action mainheading">
                                            <h4>
                                                <i class="icon-credit-card"></i>Stockist List</h4>
                                        </div>

                                        <div class="mesages-lists">
                                            <div id="searchDir" class="stepsForm sf-theme-red">
                                                <div class=" ng-pristine ng-valid" action="#">
                                                    <div class="row">

                                                        <div class="col-sm-3">
                                                            <label class="control-label span4">
                                                                Warehouse</label>

                                                            <select data-placeholder="  Select Warehouse " class="span15" tabindex="-1" id="sel1">
                                                            </select>
                                                        </div>
                                                        <div class="col-sm-3">
                                                            <label class="control-label span4">
                                                                DSP</label>

                                                            <select data-placeholder="  Select DSP " class="span15" tabindex="-1" id="ddlDSP" onchange="cheangeDSP(this.value);">
                                                            </select>
                                                        </div>
                                                        <div class="col-sm-3">

                                                            <label class="control-label span4">
                                                                NSP</label>

                                                            <select data-placeholder="  Select NSP " class="span15" tabindex="-1" id="ddlNSP">
                                                            </select>
                                                        </div>

                                                        <div class="col-sm-3">
                                                            <label class="control-label span4">
                                                                MSS/DSS</label>

                                                            <select data-placeholder="  Select MSS/DSS " class="span15" tabindex="-1" id="ddlMSS" onchange="cheangeMSS(this.value);">
                                                            </select>
                                                        </div>
                                                        <div class="col-sm-3">
                                                            <label class="control-label span4">
                                                                MSP</label>

                                                            <select data-placeholder="  Select MSP " class="span15" tabindex="-1" id="ddlMSP">
                                                            </select>
                                                        </div>

                                                        <div class="col-sm-3">
                                                            <label style="width: 100%;">
                                                                Select Date
                                                            </label>

                                                            <input type="text" class="form-control mobile-phone50" placeholder="Date From"
                                                                id="datepicker" runat="server" />

                                                            <input type="text" class="form-control mobile-phone50" runat="server" placeholder="Date To" id="datepicker1" />
                                                        </div>

                                                        <div class="col-sm-3">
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
                                                            <label class="control-label" style="text-align: center;">
                                                            </label>
                                                            <div class="controls span6">
                                                                <button type="button" id="btnlistvoucher" onclick="return FilterListEvoucherf();"
                                                                    class="btn btn-success">
                                                                    Search</button>
                                                            </div>
                                                        </div>
                                                    </div>

                                                    <div class="widget-body">
                                                        <div class="span4" align="right">
                                                            <div class="col-sm-3">
                                                                <div class="controls right">
                                                                </div>
                                                            </div>
                                                        </div>
                                                        <div id="progressdiv" class="span6">
                                                        </div>
                                                    </div>
                                                    <br clear="all">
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
            <!-- END FORM-->
            <!-- EVOUCHER LIST  -->
            <div class="row">
                <div class="col-md-12">
                    <div class="inbox-sec">
                        <div class="row">

                            <div class="col-sm-12">
                                <div class="inbox-lists">
                                    <div class="inbox-action mainheading">
                                        <h4>Statement Details
                                        </h4>
                                    </div>

                                    <div class="mesages-lists">

                                        <div class="slimScrollDiv" style="position: relative; overflow: hidden; width: 100%;">
                                            <ul class="message-list message-list2" style="overflow: hidden; width: 100%;">

                                                <div class="row">
                                                    <div class="col-sm-12">
                                                        <div class="table-d">
                                                            <div class="table-responsive" id="printT">
                                                                <table class="table table-bordered table-hover" id="example">

                                                                    <thead>
                                                                        <tr style="background-color: #F0F0F0; font-weight: bold;">
                                                                            <th id="thshow" colspan="2" style="text-align: left; font-weight: bold;"></th>
                                                                            <th colspan="3" style="text-align: center; font-weight: bold;">
                                                                                <label style="font-weight: bold;" id="thAccountName">
                                                                                </label>
                                                                            </th>
                                                                            <th id="thDated" colspan="2" style="text-align: center; font-weight: bold;"></th>
                                                                        </tr>
                                                                        <tr style="background-color: #F0F0F0">
                                                                            <th style="width: 2%">#
                                                                            </th>
                                                                            <th style="width: 8%">SKU No.
                                                                            </th>
                                                                            <th style="width: 20%">Product Name
                                                                            </th>
                                                                            <th style="width: 18%">Paticulars
                                                                            </th>

                                                                            <th class="hidden-phone" style="width: 10%">Transaction Date
                                                                            </th>

                                                                            <th class="hidden-phone" style="width: 8%">In Qty.
                                                                            </th>
                                                                            <th class="hidden-phone" style="width: 8%">Out Qty.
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
    </div>

    <!-- END PAGE CONTAINER-->

    <!-- END PAGE -->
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
    </div>
</asp:Content>