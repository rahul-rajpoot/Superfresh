<%@ Page Title="" Language="C#" MasterPageFile="~/BOA/adminDynamic.master" AutoEventWireup="true"
    CodeFile="TeamIncomeDetails.aspx.cs" Inherits="BOM_CSS_TeamStatus" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server">
    <link rel="stylesheet" type="text/css" href="../assets/gritter/css/jquery.gritter.css" />
    <link rel="stylesheet" type="text/css" href="../assets/uniform/css/uniform.default.css" />
    <link rel="stylesheet" type="text/css" href="../assets/chosen-bootstrap/chosen/chosen.css" />
    <link rel="stylesheet" href="../assets/data-tables/DT_bootstrap.css" />
    <script type="text/javascript" src="../assets/bootstrap-daterangepicker/date.js"></script>
    <script type="text/javascript" src="../assets/bootstrap-daterangepicker/daterangepicker.js"></script>
    <script type="text/javascript" src="../assets/bootstrap-timepicker/js/bootstrap-timepicker.js"></script>
    <script src="../Controler%20JS/voucher_status.js" type="text/javascript"></script>
    <script src="../assets/bootstrap-inputmask/bootstrap-inputmask.min.js" type="text/javascript"></script>
    <script src="../js/PDFExport/basic.js" type="text/javascript"></script>
    <!-- <script src="../js/PDFExport/jquery-ui-1.8.17.custom.min.js" type="text/javascript"></script>-->
    <script src="../js/PDFExport/jspdf.debug.js" type="text/javascript"></script>
    <script>
        $(function () {
            $("#datepicker").datepicker();
        });
    </script>
    <script>
        $(function () {
            $("#datepicker1").datepicker();
        });
    </script>
   
    <!--- PAGE SPECIFIC SCRIPTS ENDS -->
    <script type="text/javascript">
        var type_value = "noincome";
        var ADID = '<%= Session["MaxReg"] %>';
        jQuery(document).ready(function () {
            getYearMonth('0');
            getMonth('0');
            var orderno = getUrlVars()["id"];
            if (orderno == undefined) {
                GetTeamStatus(ADID, type_value, 'ALL', '0');
                getDirectLine(ADID);
                getGenerationLine(ADID);
            }

        });
        function GetTeamStatus(regno, value, gen, month) {
            $.ajax({
                type: "POST",
                url: "../BOM/GetData_member.asmx/GetteamIncome",
                data: "{regno:'" + regno + "',type:'" + value + "',generation:'" + gen + "',month:'" + month + "'}",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: BindActivetionRequest,
                error: function (xhr, status, error) {

                }
            });
        }
        function BindActivetionRequest(msg) {

            var table = '';
            var jsonData = msg.d;
            $('#example').dataTable().fnDestroy();
            for (var iCount = 0; iCount < jsonData.length; iCount++) {
                var row = '<tr>';
                row += '<td>' + (iCount + 1) + '</td>';
                row += '<td>' + jsonData[iCount].gp1 + '</td>';
                row += '<td>' + jsonData[iCount].Icon + '</td>';
                row += '<td>' + jsonData[iCount].Username + '</td>';
                row += '<td><a href="teamlist.aspx?id=2&regno=' + jsonData[iCount].Username + '"> ' + jsonData[iCount].Invoice + '</a></td>';
                row += '<td><a href="teamlist.aspx?id=3&regno=' + jsonData[iCount].Username + '">' + jsonData[iCount].LRP + '</a></td>';

                row += '</tr>';
                table += row;
            }
            $('#repMsg').html(table);
            $('#progressdiv').html("");
            $('#example').dataTable().val(table);
        }
        function getMonth(year) {

            $.ajax({
                type: "POST",
                url: "../BOA/getData.asmx/getCutoffMonth",
                //Pass the "Count" parameter, via JSON object.
                data: "{YearMonthType:'Month',YearString:'" + year + "'}",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: BuildTableMonth,
                error: function (xhr, status, error) {
                    alert(xhr.statusText);
                }
            });
        }
        function BuildTableMonth(msg) {
            var JoinCtr = 0;
            var RechargeCtr = 0;
            var table = '<option  value="-1" >--Cutoff Month--</option>';
            var jsonData = msg.d;
            for (var iCount = 0; iCount < jsonData.length; iCount++) {
                table += '<option value=' + jsonData[iCount].MonthID + '>' + jsonData[iCount].Year + '</option>';
            }
            $("#<%=ddmonth.ClientID%>").html(table);
        }
        function getYearMonth(yy) {

            $.ajax({
                type: "POST",
                url: "../BOA/getData.asmx/getYearAndMonth",
                //Pass the "Count" parameter, via JSON object.
                data: "{YearMonthType:'Year',YearString:'" + yy + "'}",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: BuildTable,
                error: function (xhr, status, error) {
                    alert(xhr.statusText);
                }
            });
        }
        function BuildTable(msg) {
            var JoinCtr = 0;
            var RechargeCtr = 0;
            var table = '<option  value="-1" >--Year--</option>';
            var jsonData = msg.d;
            for (var iCount = 0; iCount < jsonData.length; iCount++) {
                table += '<option value=' + jsonData[iCount].MonthID + '>' + jsonData[iCount].Year + '</option>';
            }
            $("#<%=ddYear.ClientID%>").html(table);
        }
        function getDirectLine(yy) {
            $.ajax({
                type: "POST",
                url: "../BOM/GetData_member.asmx/getDirectLine",
                //Pass the "Count" parameter, via JSON object.
                data: "{YearString:'" + yy + "'}",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: BuildTable4,
                error: function (xhr, status, error) {
                    alert(xhr.statusText);
                }
            });
        }
        function BuildTable4(msg) {
            var JoinCtr = 0;
            var RechargeCtr = 0;
            var table = '<option  value="-1" >--Direct Line--</option>';
            var jsonData = msg.d;
            for (var iCount = 0; iCount < jsonData.length; iCount++) {
                table += '<option value=' + jsonData[iCount].MonthID + '>' + jsonData[iCount].Year + '</option>';
            }
            $("#<%=Select1.ClientID%>").html(table);
        }
        function getGenerationLine(yy) {
            $.ajax({
                type: "POST",
                url: "../BOM/GetData_member.asmx/getGenerationLine",
                //Pass the "Count" parameter, via JSON object.
                data: "{YearString:'" + yy + "'}",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: BuildTable5,
                error: function (xhr, status, error) {
                    alert(xhr.statusText);
                }
            });
        }
        function BuildTable5(msg) {
            var JoinCtr = 0;
            var RechargeCtr = 0;
            var table = '<option  value="-1" >--Level Depth--</option>';
            var jsonData = msg.d;
            for (var iCount = 0; iCount < jsonData.length; iCount++) {
                table += '<option value=' + jsonData[iCount].MonthID + '>' + jsonData[iCount].Year + '</option>';
            }
            $("#<%=ddgeneration.ClientID%>").html(table);
        }


        function getUrlVars() {
            var vars = [], hash;
            var hashes = window.location.href.slice(window.location.href.indexOf('?') + 1).split('&');
            for (var i = 0; i < hashes.length; i++) {
                hash = hashes[i].split('=');
                vars.push(hash[0]);
                vars[hash[0]] = hash[1];
            }
            return vars;
        }
        function ONEBILL() {
            var free_v = $("#<%= radioAtleast.ClientID%>").val();
            type_value = free_v;

        }
        function NOBILL() {
            var linkto = $("#<%= radioWithout.ClientID%>").val();
            type_value = linkto;
        }




        function getMonth(month) {

            $.ajax({
                type: "POST",
                url: "../BOA/getData.asmx/getCutoffMonth",
                //Pass the "Count" parameter, via JSON object.
                data: "{YearString:'" + month + "'}",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: BuildTableMonth,
                error: function (xhr, status, error) {
                    alert(xhr.statusText);
                }
            });
        }
        function BuildTableMonth(msg) {
            var JoinCtr = 0;
            var RechargeCtr = 0;
            var table = '<option  value="-1" >--Cutoff-Month--</option>';
            var jsonData = msg.d;
            for (var iCount = 0; iCount < jsonData.length; iCount++) {
                table += '<option value=' + jsonData[iCount].MonthID + '>' + jsonData[iCount].Year + '</option>';
            }
            $("#<%=ddmonth.ClientID%>").html(table);
        }

        function FilterListProductOrder() {
            var YearValue = $("#<%=ddYear.ClientID%>").val();
            var MonthValue = $("#<%=ddmonth.ClientID%>").val();
            var generation = $("#<%=ddgeneration.ClientID%>").val();
            $('#progressdiv').html('<img src="../img/progress_loadings.GIF" />');
            setTimeout(function FilterListProductOrder() { GetTeamStatus(ADID, type_value, generation, MonthValue) }, 100);
        }

    </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">
    <!-- start:breadcrumb -->
  
         <div id="main-content">
        <!-- BEGIN PAGE CONTAINER-->
        <div class="container-fluid">
            <!-- BEGIN PAGE HEADER-->
            <div class="row-fluid">
                <div class="span12">
                    <h3 class="page-title">
                        Team Status <small>View your Team Status.</small>
                    </h3>
                    <ul class="breadcrumb">
                        <li><a href="Default.aspx"><i class="icon-home"></i></a><span class="divider">&nbsp;</span><a
                            href="javascript:return;">Network Manager </a><span class="divider">&nbsp;</span><a
                                href="teamlist.aspx">Team Status</a><span class="divider-last">&nbsp;</span></li>
                        <li class="pull-right search-wrap">
                            <form class="hidden-phone" action="MemberSearch.aspx" method="get">
                            <div class="search-input-area">
                                <input id="Quick_member_Serch" class="search-query" type="text" placeholder="Quick Customer Search">
                                <i class="icon-search" id="btn_QuickMemberSearch"></i>
                            </div>
                            </form>
                        </li>
                    </ul>
                    <!-- END PAGE TITLE & BREADCRUMB-->
                </div>
            </div>


    
    <!-- end:breadcrumb -->
    <div class="row-fluid">
        <div class="col-lg-12">
            <div class="col-lg-3">
                <div class="widget">
                    <div class="widget-title">
                        <h4>
                            <i class="icon-filter"></i>Filter
                        </h4>
                        <span class="tools"><a href="javascript:;" class="icon-chevron-down"></a>
                            <!--<a href="javascript:;" class="icon-remove"></a>-->
                        </span>
                    </div>
                    <div class="widget-body">
                        <div class="form-group span2">
                            <select data-placeholder="-- Year --" id="ddYear" class="form-control input-sm m-bot15 span11"
                                runat="server" onchange="getMonth(this.value);" style="height: 27px;  
                               font-size: 12px;">
                            </select>
                        </div>
                        <div class="form-group span2">
                            <select data-placeholder="-- Month --" id="ddmonth" class="form-control input-sm m-bot15 span11"
                                style="height: 27px; padding: 2px 10px; font-size: 12px;" runat="server">
                            </select>
                        </div>
                        <div class="form-group span2" style="display: none;">
                            <select data-placeholder="-- direct --" id="Select1" class="form-control input-sm m-bot15 span11"
                                runat="server">
                            </select>
                        </div>
                        <div class="form-group span2">
                            <select id="ddgeneration" class="form-control input-sm m-bot15 span11" runat="server">
                            </select>
                        </div>
                        <div class="form-group span2">
                            <div class="controls">
                                <label class="radio">
                                    <div class="radio" id="Div2">
                                        <span class="checked">
                                            <input runat="server" checked id="radioWithout" type="radio" name="optionsRadios1"
                                                onclick="NOBILL();" value="noincome" style="opacity: 0;" />
                                        </span>
                                    </div>
                                    Without Incentive
                                </label>
                            </div>
                        </div>
                        <div class="form-group span2">
                            <div class="controls">
                                <label class="radio">
                                    <div class="radio" id="Div1">
                                        <span class="checked">
                                            <input runat="server" id="radioAtleast" type="radio" name="optionsRadios1" onclick="ONEBILL();"
                                                value="income" style="opacity: 0;" />
                                        </span>
                                    </div>
                                    With Incentive
                                </label>
                            </div>
                        </div>
                       
                       <div class="span2">
                        <button type="button" class="btn btn-danger" data-original-title="" title="" onclick="return FilterListProductOrder();"
                            style="font-size: 12px; padding: 5px 10px; text-indent: 4px; font-stretch: extra-expanded;
                            line-height: 13px;">
                            <i class="icon-search"></i>&nbsp; Apply Filter</button>
                            </div>
                             <div class="span12" style="text-align: center;">
                            <div id="progressdiv" class="span6">
                            </div>
                        </div>
                        <br clear="all" />
                    </div>
                </div>
            </div>
            <div class="col-lg-9" style="font-size: 10px;">
                <div class="row-fluid">
                    <div class="span12">
                        <div class="widget">
                            <div class="widget-title">
                                <h4>
                                    <i class="icon-list-ol"></i>Team Status
                                </h4>
                                <span class="tools"><a href="#" onclick="tableToExcel('example', 'Team Status' , 'Team Status')"
                                    class="icon-download-alt element" data-original-title="Download" data-toggle="tooltip"
                                    data-placement="top"></a><a href="javascript:;" class="icon-print element" data-original-title="Print"
                                        onclick="callPrint();" data-toggle="tooltip" data-placement="top"></a><a href="javascript:;"
                                            class="icon-chevron-down"></a>
                                    <!--<a href="javascript:;" class="icon-remove"></a>-->
                                </span>
                            </div>
                            <div class="widget-body" id="printT">
                                <table class="table table-bordered table-hover" id="example" style="max-height: 333px;
                                    overflow-y: scroll;">
                                    <thead>
                                        <tr style="background-color: #F0F0F0">
                                            <th>
                                                #
                                            </th>
                                            <th>
                                                Line
                                            </th>
                                            <th>
                                                User ID
                                            </th>
                                            <th>
                                                Name
                                            </th>
                                            <th>
                                                Mobile No.
                                            </th>
                                            <th>
                                                Income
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
    </div></div>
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
</asp:Content>
