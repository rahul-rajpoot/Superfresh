<%@ Page Title="" Language="C#" MasterPageFile="~/BOM/CustomerMaster.master" AutoEventWireup="true"
    CodeFile="TeamStatus.aspx.cs" Inherits="BOM_CSS_TeamStatus" %>

<%@ Register Src="~/BOM/UserControl/DistributorDetails.ascx" TagPrefix="UserControl"
    TagName="Distributor" %>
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
    <style type="text/css">
        #printT
        {
            padding: 5px 15px !important;
            height: 340px !important;
        }
        #example_wrapper
        {
            height: 333px !important;
            overflow-y: scroll;
            padding-right: 2px;
            margin-top: 8px;
        }
    </style>
    <!--- PAGE SPECIFIC SCRIPTS ENDS -->
    <script type="text/javascript">
        var type_value = 0;
        var ADID = '<%= Session["MaxReg"] %>';
        var maxpayid = '0';
        var orderno = '';
        jQuery(document).ready(function () {
            orderno = getUrlVars()["id"];
            $('#progressdiv').html('<img src="../img/progress_loadings.GIF" />');
            setTimeout(function FilterListProductOrder() {
                GetTeamStatus(ADID, '0')
            }, 100);
            getYearMonth('0');
            getMonth('0');



        });
        function GetTeamStatus(regno, month) {
            $.ajax({
                type: "POST",
                url: "../BOA/getData.asmx/getteamstatus",
                data: "{regno:'" + regno + "',month:'" + month + "'}",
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
                row += '<td style="display:none;">' + (iCount + 1) + '</td>';
                row += '<td>' + jsonData[iCount].Activeclass + '</td>';
                row += '<td class="hidden-phone">' + jsonData[iCount].Invoice + '</td>';
                row += '<td>' + jsonData[iCount].orderno + '</td>';
                row += '<td>1</td>';
                row += '<td><a href="teamlist.aspx?id=1&regno=' + jsonData[iCount].Username + '"> ' + jsonData[iCount].Icon + '</a></td>';
                row += '<td><a href="teamlist.aspx?id=2&regno=' + jsonData[iCount].Username + '">' + jsonData[iCount].LRP + '</a></td>';
                row += '<td class="hidden-phone"><a href="teamlist.aspx?id=3&regno=' + jsonData[iCount].Username + '">' + jsonData[iCount].noofitems + '</a></td>';
                row += '<td><a href="teamlist.aspx?id=4&regno=' + jsonData[iCount].Username + '">' + jsonData[iCount].orderdate + '</a></td>';
                var a = parseInt(jsonData[iCount].Paydate) + parseInt(1)
                row += '<td class="hidden-phone">' + a + '</td>';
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
            var table = '<option  value="-1" >--Cutoff-Month--</option>';
            var jsonData = msg.d;
            for (var iCount = 0; iCount < jsonData.length; iCount++) {
                table += '<option value=' + jsonData[iCount].MonthID + '>' + jsonData[iCount].Year + '</option>';
            }
            maxpayid = parseInt(jsonData.length) + 1
            table += '<option value=' + maxpayid + '>Current Month</option>';
            $("#<%=ddmonth.ClientID%>").html(table);
            $("#<%=ddmonth.ClientID%>").val(maxpayid);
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
        function Reset() {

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
            $('#progressdiv').html('<img src="../img/progress_loadings.GIF" />');
            setTimeout(function FilterListProductOrder() { GetTeamStatus(ADID, MonthValue) }, 100);
        }
        function callPrint() {
            w = window.open("printwelcome.htm?name=Team Count", "", "location=0,status=1,scrollbars=1,width=1300,height=650");
            w.moveTo(0, 0);
        }
        function Reset() {
            $("#<%=ddYear.ClientID%>").val(0);
            $("#<%=ddmonth.ClientID%>").val(0);
        }
    </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">
    <!-- start:breadcrumb -->
    <ol class="breadcrumb">
        <li><a href="Default.aspx"><i class="icon-home"></i></a><span class="divider">&nbsp;</span>
                        </li>
        <li><a href="JAVASCRIPT:;">Network Manager</a><span class="divider">&nbsp;</span> </li>
        <li><a href="TeamStatus.aspx">Team Count</a><span class="divider-last">&nbsp;</span></li>
    </ol>
    <UserControl:Distributor ID="Distributroid1" runat="server" />
    <!-- end:breadcrumb -->
    <div class="row">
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
                        <div class="form-group">
                            <select data-placeholder="-- Year --" id="ddYear" class="form-control input-sm m-bot15"
                                runat="server" onchange="getMonth(this.value);" style="height: 27px; padding: 2px 10px;
                                margin-top: 10px; font-size: 12px;">
                            </select>
                        </div>
                        <div class="form-group">
                            <select data-placeholder="-- Month --" id="ddmonth" class="form-control input-sm m-bot15"
                                style="height: 27px; padding: 2px 10px; font-size: 12px;" runat="server">
                            </select>
                        </div>
                        <div class="span12" style="text-align: center;">
                            <div id="progressdiv" class="span6">
                            </div>
                        </div>
                        <hr>
                        <button type="button" class="btn btn-success" data-original-title="" title="" onclick="return FilterListProductOrder();"
                            style="font-size: 12px; padding: 5px 10px; text-indent: 4px; font-stretch: extra-expanded;
                            line-height: 13px;">
                            <i class="icon-search"></i>&nbsp; Apply Filter</button>
                        <button type="button" class="btn btn-danger" data-original-title="" title="" onclick="return Reset();"
                            id="Button1" style="font-size: 12px; padding: 5px 10px; text-indent: 4px;
                            font-stretch: extra-expanded; line-height: 13px;"><i class="icon-refresh"></i>
                            Reset</button>
                    </div>
                </div>
            </div>
            <div class="col-lg-9" style="font-size: 10px;">
                <div class="row-fluid">
                    <div class="span12">
                        <div class="widget">
                            <div class="widget-title">
                                <h4>
                                    <i class="icon-list-ol"></i>Team Count
                                </h4>
                                <span class="tools"><a href="javascript:;" onclick="tableToExcel('example', 'Team Count' , 'List Of Team Count')"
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
                                            <th style="width: 100px; display: none;">
                                                #
                                            </th>
                                            <th style="width: 100px;">
                                                Direct Line No.
                                            </th>
                                            <th>
                                                User Name
                                            </th>
                                            <th>
                                                Name
                                            </th>
                                            <th>
                                                L1
                                            </th>
                                            <th>
                                                L2
                                            </th>
                                            <th>
                                                L3
                                            </th>
                                            <th>
                                                L4
                                            </th>
                                            <th>
                                                L5
                                            </th>
                                            <th class="hidden-phone" style="width: 80px;">
                                                Total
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
