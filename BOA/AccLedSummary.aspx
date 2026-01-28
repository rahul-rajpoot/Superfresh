<%@ Page Title="" Language="C#" MasterPageFile="~/BOA/adminDynamic.master" AutoEventWireup="true" CodeFile="AccLedSummary.aspx.cs" Inherits="BOA_AccLedSummary" %>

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

        var type_value = "SoldButNotJoin";
        //________________________________________________Document Ready _________________________________
        var WH = 0, MSS = 0, DSP = 0, MSP = 0, NSP = 0, SID = 0, CheckValue=0;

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


            GetState('96');
            GetStoreWH(WH);
            GetStoreMSS(MSS);
            GetStoreDSP(DSP);
            GetStoreMSP(MSP);
            //GetStoreNSP(NSP);
            GetInventory();
        });
        //-------------- State --------------------------
        function GetState(s) {
            $.ajax({
                type: "POST",
                url: "getSellerData.asmx/getStateList",
                data: "{CountryId:'" + s + "'}",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: BuildTableState,
                error: function (xhr, status, error) {

                }

            });
        }
        function BuildTableState(msg) {
            var JoinCtr = 0;
            var RechargeCtr = 0;
            var table = '<option  value="" > Select State </option>';
            var jsonData = msg.d;
            for (var iCount = 0; iCount < jsonData.length; iCount++) {
                table += '<option value=' + jsonData[iCount].sid + ' >' + jsonData[iCount].Statename + '</option>';
            }
            $('#ddlState').html(table);
        }
        //-----------------State End ------------------
        //_______________________________________________Store Point Bind _________________________________________
        //-------------- Warehouse --------------------------
        function GetStoreWH(s) {
            $.ajax({
                type: "POST",
                url: "getSellerData.asmx/GetStoreListP",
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
        }
        //-----------------Warehouse End ------------------
        //-------------- MSS/DSS --------------------------
        function GetStoreMSS(s) {
            $.ajax({
                type: "POST",
                url: "getSellerData.asmx/GetStoreListPStateWise",
                data: "{BRID:'0', Franchisee:3,pid:0, SID:'" + SID + "'}",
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
        }
        //-----------------MSS/DSS End ------------------
        //-------------- DSP --------------------------
        function GetStoreDSP(s) {

            $.ajax({
                type: "POST",
                url: "getSellerData.asmx/GetStoreListPStateWise",

                data: "{BRID:'0', Franchisee:'1',pid:'" + s + "' ,SID:'" + SID + "'}",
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
                url: "getSellerData.asmx/GetStoreListPStateWise",

                data: "{BRID:'0', Franchisee:'4',pid:'" + s + "' ,SID:'" + SID + "'}",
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
       /* //-------------- NSP --------------------------
        function GetStoreNSP(s) {
            $.ajax({
                type: "POST",
                //url: "getSellerData.asmx/GetStoreListP",
                url: "getSellerData.asmx/GetStoreListPStateWise",

                data: "{BRID:'0', Franchisee:'4',pid:0 ,SID:'" + SID + "'}",
                // data: "{BRID:'0', Franchisee:'0',pid:0}",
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
        }
        //-----------------NSP End ------------------*/
        //------ On change Store---
        function cheangeMSS(MSID) {
            GetStoreMSP(MSID);
            GetStoreDSP(MSID);
        }
        function cheangeDSP(dsp) {
            GetStoreMSP(dsp);
        }
        function cheangeState(dsp) {
            SID = dsp;
            GetStoreMSS(0);
            GetStoreDSP(0);
            GetStoreMSP(0);
           // GetStoreNSP(0);
            GetInventory();
        }

        //------ End On Change Store---

        //_______________________________________________Get Inventory Report According Search Items _________________________________________
        function Filter() {
           
          //  window.location("AccLedSummary.aspx");
            //$('#ctl00_ContentPlaceHolder1_datepicker').val('');
            //$('#ctl00_ContentPlaceHolder1_datepicker1').val('');

            GetInventory();
        }
        function FilterListEvoucherf() {

            GetInventory();
        }
        var parm = '';
        var statename = '';
        function GetInventory() {

            $('#example').dataTable().fnDestroy();
            var Pname = $("#<%=txtproductname.ClientID%>").val().replace("'", "");

            var calender = $('#ctl00_ContentPlaceHolder1_datepicker').val();
            var calender1 = $('#ctl00_ContentPlaceHolder1_datepicker1').val();

            var StoreID = $('#sel1').val();
            if ($('#ddlMSS').val() != null && $('#ddlMSS').val() != '') {
                MSS = $('#ddlMSS').val();

                //parm = document.getElementById("ddlMSS");
                //statename = parm.options[parm.selectedIndex].text;
            }
            else {
                MSS = '0';
            }
            if ($('#ddlDSP').val() != null && $('#ddlDSP').val() != '') {
                DSP = $('#ddlDSP').val();
                //parm = document.getElementById("ddlDSP");
                //statename = parm.options[parm.selectedIndex].text;
            }
            else {
                DSP = '0';
            }
            if ($('#ddlMSP').val() != null && $('#ddlMSP').val() != '') {
                MSP = $('#ddlMSP').val();
                // parm = document.getElementById("ddlMSP");
                //statename = parm.options[parm.selectedIndex].text;
            }
            else {
                MSP = '0';
            }
           
            CheckValue = $('#chkOnHomeStatus:checked').val() ? 1 : 0;

           
               
            $.ajax({
                type: "POST",
                url: "getSellerData.asmx/GetLedgerSummary",
                data: "{ DateFrom:'" + calender + "', DateTO:'" + calender1 + "', MSSID:'" + MSS + "',DSPID:'" + DSP + "',MSPID:'" + MSP + "',NSPID:'" + NSP + "', Querytype:'LedgerSummary', SID:'" + SID + "', CheckValue:'" + CheckValue + "'}",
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
                row += '<td>' + jsonData[iCount].pBarcode + '</td>';
                row += '<td>' + jsonData[iCount].pName + '</td>';
                row += '<td>' + jsonData[iCount].CommodityName + '</td>';
                row += '<td class="hidden-phone" >' + jsonData[iCount].UnitName + '</td>';
                row += '<td  class="hidden-phone">' + jsonData[iCount].TOName + '</td>';
                row += '<td class="hidden-phone" >' +parseFloat(jsonData[iCount].TotalDmargin).toFixed(2) + '</td>';
                row += '<td class="hidden-phone" >' +parseFloat(jsonData[iCount].TotalDCommission).toFixed(2) + '</td>';
                row += '<td  class="hidden-phone" >' + parseFloat(jsonData[iCount].TotalMRP).toFixed(2) + '</td>';
                row += '<td  class="hidden-phone" >' + parseFloat(jsonData[iCount].TotalBV).toFixed(2) + '</td>';
                row += '<td  class="hidden-phone" >' + parseFloat(jsonData[iCount].TotalME).toFixed(2) + '</td>';
              
                row += '<td class="hidden-phone" >' + parseFloat(jsonData[iCount].TotalDP).toFixed(2) + '</td>';
            


                row += '</tr>';
                table += row;
            }
            $('#lbldatedFrom').html(' From: ' + calender + ' To ' + calender1 + '');

            showDate();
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
            $('#lblTodayDate').html('Dated: ' + dated + '  ');


        }
        //_______________________________________________End Inventory Report_________________________________________
        //_______________________________________________ Print _________________________________________


        function callPrint() {
            w = window.open("printwelcome.htm?name=Ledger Summary", "", "location=0,status=1,scrollbars=1,width=1000,height=650");
            w.moveTo(0, 0);
        }
        // ____________________________________________reset________________________
       

    </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">
    <asp:ScriptManager ID="ScriptManager1" runat="server">
    </asp:ScriptManager>
    <!-- BEGIN PAGE -->
    <div id="main-content">
        <!-- BEGIN PAGE CONTAINER-->
        <div class="container-fluid">
            <!-- BEGIN PAGE HEADER-->
            <div class="row-fluid">
                <div class="span12">

                      <h3 class="page-title">
                        Account Manager <small>Ledger Status</small>
                    </h3>
                    <ul class="breadcrumb">
                        <li><a href="Default.aspx"><i class="icon-home"></i></a><span class="divider">&nbsp;</span></li>
                        <li><a href="#">Account Manager</a> <span class="divider">&nbsp;</span></li>
                        <li><a href="AccLedSummary.aspx">Ledger Status</a><span class="divider-last">&nbsp;</span></li>
                       
                    </ul>
                </div>
            </div>

            <div class="form-horizontal">

                <!-- EVOUCHER DETAILS -->
                <div class="row-fluid">
                    <div class="span12">
                        <div class="widget">
                            <div class="widget-title">
                                <h4>
                                    <i class="icon-credit-card"></i>Stockist List</h4>
                                <span class="tools"><a href="javascript:;" class="icon-chevron-down"></a></span>
                            </div>
                            <div id="errorDiv">
                            </div>
                            <div class="widget-body">
                               <div class="span6">
                                    <div class="control-group">
                                        <label class="control-label span4">
                                            State</label>
                                        <div class="controls span6">
                                            <select data-placeholder="  Select State " class="span15" tabindex="-1" id="ddlState" onchange="cheangeState(this.value);">
                                            </select>
                                        </div>
                                    </div>
                                    <div class="control-group">
                                        <label class="control-label span4">
                                            DSP</label>
                                        <div class="controls span6">
                                            <select data-placeholder="  Select DSP " class="span15" tabindex="-1" id="ddlDSP" onchange="cheangeDSP(this.value);">
                                            </select>
                                        </div>
                                    </div>
                                   
                                    <div class="control-group">

                                        <label class="control-label span4">
                                            Select Date
                                        </label>

                                        <div class="form-group span3" style="margin-bottom: 5px;">
                                            <input type="text" class="form-control m-bot15 span18" placeholder="Date From"
                                                id="datepicker" runat="server" />
                                        </div>
                                        <div class="form-group span3" style="margin-bottom: 5px;">
                                            <input type="text" class="form-control m-bot15 span18" runat="server" placeholder="Date To" id="datepicker1" />
                                        </div>
                                    </div>

                                </div>
                                <div class="span6">
                                    <div class="control-group">
                                        <label class="control-label span4">
                                            MSS/DSS</label>
                                        <div class="controls span6">
                                            <select data-placeholder="  Select MSS/DSS " class="span15" tabindex="-1" id="ddlMSS" onchange="cheangeMSS(this.value);">
                                            </select>
                                        </div>
                                    </div>
                                    <div class="control-group">
                                        <label class="control-label span4">
                                            MSP</label>
                                        <div class="controls span6">
                                            <select data-placeholder="  Select MSP " class="span15" tabindex="-1" id="ddlMSP">
                                            </select>
                                        </div>
                                    </div>
                                    <div class="control-group">
                                        <label class="control-label span4">
                                          Received  </label>
                                        <div class="controls span6">
                                            <input type="checkbox" id="chkOnHomeStatus" tabindex="10" /> &nbsp&nbsp Recevied Amount > 0
                                         <%--   <select data-placeholder="  Select NSP " class="span15"  tabindex="-1" id="ddlNSP">
                                            </select>--%>
                                        </div>

                                    </div>

                                </div>
                                <div class="span12">
                                    <div class="control-group">

                                          <label class="control-label span4">
                                        </label>
                                        <div class="controls span12" style="text-align:center;">
                                            <button type="button" id="btnlistvoucher" onclick="return FilterListEvoucherf();"
                                                class="btn btn-success">
                                                <i class="icon-list"></i>Search</button>&nbsp&nbsp 
                                             <button type="button" id="btnreset" onclick="return Filter();"
                                                class="btn btn-danger">
                                                <i class="icon-refresh"></i>&nbspReset</button>
                                        </div>
                                       
                                      

                                    </div>
                                </div>
                                
                            </div>
                            <div class="widget-body">
                                <div class="span6">
                                    <div class="control-group hidden">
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
                                    <div class="control-group hidden">
                                       <label class="control-label span4">
                                            Warehouse</label>
                                        <div class="controls span6">
                                            <select data-placeholder="  Select Warehouse " class="span15" tabindex="-1" id="sel1">
                                            </select>
                                        </div>
                                    </div>



                                </div>

                            </div>
                            <div class="widget-body">
                                <div class="span4" align="right">
                                    <div class="control-group">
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
                <!-- END EVOUCHER DETAILS -->
            </div>
            <!-- END FORM-->
            <!-- EVOUCHER LIST  -->
            <div class="row-fluid">
                <div class="span12">
                    <div class="widget">
                        <div class="widget-title">
                            <h4>Ledger Status Details
                            </h4>
                            <span class="tools"> <a href="Javascript:;" onclick="tableToExcel('example', 'Ledger Status' , 'Ledger Status')"
                                    class="icon-download-alt element" data-original-title="Download" data-toggle="tooltip"
                                    data-placement="top"></a><a href="javascript:;" class="icon-print element"
                                    data-original-title="Print" onclick="callPrint();" data-toggle="tooltip" data-placement="top"></a><a href="javascript:;" class="icon-chevron-down"></a>
                               
                            </span>
                        </div>
                        <div class="widget-body" style="overflow:auto;" id="printT">
                            <table class="table table-striped table-hover table-bordered" id="example">
                                <thead>
                                    <tr style="background-color: #F0F0F0;">
                                          <td colspan="4" style="font-weight: bold; text-align: left; color: Black" id="lbldatedFrom"></td>
                                         <td colspan="4" style="font-weight: bold; text-align: center; color: Black" id="lblLedger">Ledger Status </td>
                                      
                                           
                                         <td colspan="4" style="font-weight: bold; text-align: right; color: Black" id="lblTodayDate"></td>
                                    </tr>
                                     <tr style="background-color: #F0F0F0">
                                        <th style="width: 2%">#
                                        </th>
                                        <th style="width: 8%">Stockist
                                        </th>
                                        <th style="width: 15%">Stockist Name
                                        </th>
                                        <th style="width: 15%">Under
                                        </th>
                                       
                                        <th  class="hidden-phone" style="width: 8%;">State</th>
                                        <th class="hidden-phone" style="width: 8%">City
                                        </th>
                                        <th class="hidden-phone" style="width: 8%">B/F
                                        </th>
                                        <th class="hidden-phone" style="width: 8%">Received
                                        </th>
                                        <th style="width: 8%">&nbsp;Purchased
                                        </th>
                                            <th style="width: 8%">&nbsp;FOB Retail 
                                        </th>
                                        <th style="width: 8%">&nbsp;Available Balance
                                        </th>
                                       
                                        <th style="width: 8%">&nbsp;Ledger Balance
                                        

                                    </tr>
                                </thead>
                                <tbody id="repMsg">
                                </tbody>
                            </table>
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
    </label>
    </label>
    </label>
</asp:Content>

