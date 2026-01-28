<%@ Page Title="" Language="C#" MasterPageFile="~/BOA/adminDynamic.master" AutoEventWireup="true"
    CodeFile="TeamBusiness.aspx.cs" Inherits="BOA_TeamBusiness" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server">
    <link rel="stylesheet" type="text/css" href="../assets/gritter/css/jquery.gritter.css" />
    <link rel="stylesheet" type="text/css" href="../assets/uniform/css/uniform.default.css" />
    <link rel="stylesheet" type="text/css" href="../assets/chosen-bootstrap/chosen/chosen.css" />
    <link rel="stylesheet" type="text/css" href="../assets/bootstrap-daterangepicker/daterangepicker.css" />
    <link rel="stylesheet" type="text/css" href="../assets/bootstrap-datepicker/css/datepicker.css" />
    <link rel="stylesheet" href="../assets/data-tables/DT_bootstrap.css" />
    <script type="text/javascript" src="../assets/bootstrap-datepicker/js/bootstrap-datepicker.js"></script>
    <script type="text/javascript" src="../assets/bootstrap-daterangepicker/date.js"></script>
    <script type="text/javascript" src="../assets/bootstrap-daterangepicker/daterangepicker.js"></script>
    <script type="text/javascript" src="../assets/bootstrap-timepicker/js/bootstrap-timepicker.js"></script>
    <script src="../Controler%20JS/voucher_status.js" type="text/javascript"></script>
    <script src="../assets/bootstrap-inputmask/bootstrap-inputmask.min.js" type="text/javascript"></script>
    <!--- PAGE SPECIFIC SCRIPTS ENDS -->
    <style>
        .BoxClose
        {
            display: none;
        }
    </style>
    <script type="text/javascript">
        var type_value = 0;
        var type = '0';
        var orderno = '<%= Session["MaxReg"] %>';
        jQuery(document).ready(function () {
            if (orderno != undefined) {
                getPendingdispatch(orderno, '1', '0', '', '0', '0', '');
                getYearMonth('0');
                getBind('0');
                getMonth('0');
            }

        });

        //_________________________Bind Grid_________________________
        function getPendingdispatch(loginid, type, ID, YearValue, MonthValue, generation, cardno) {
            $.ajax({
                type: "POST",
                url: "../BOA/getData.asmx/GetteamBusiness",
                data: "{regno:'" + orderno + "',type:'" + type + "',ID:'" + ID + "',YearValue:'" + YearValue + "',MonthValue:'" + MonthValue + "',generation:'" + generation + "', cardno:'" + cardno + "'}",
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
                row += '<td class="hidden-phone">' + jsonData[iCount].Username + '</td>';
                row += '<td> ' + jsonData[iCount].Icon + '</td>';
                row += '<td><a target="_blank" href="MemberInvoice.aspx?id=' + jsonData[iCount].changestatus + '">' + jsonData[iCount].Invoice + '</a></td>';
                row += '<td class="hidden-phone">' + jsonData[iCount].orderdate + '</td>';
                row += '<td class="hidden-phone">' + jsonData[iCount].GBP + '</td>';
                row += '<td class="hidden-phone">' + jsonData[iCount].CashBack + '</td>';
                row += '<td class="hidden-phone">' + jsonData[iCount].LRP + '</td>';
                row += '</tr>';
                table += row;
            }
            $('#repMsg').html(table);
            $('#progressdiv').html("");
            $('#example').dataTable().val(table);
        }

        //_______________________________________________ Filter Kid, Username and Sale Date on List Evoucher Button _________________________________________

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
            $("#<%=ddmonth.ClientID%>").html(table);
        }
        function getBind(year) {
            type = year;
            $.ajax({
                type: "POST",
                url: "../BOA/getData.asmx/Getlist",
                //Pass the "Count" parameter, via JSON object.
                data: "{type:'" + year + "'}",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: BuildTableMonth1,
                error: function (xhr, status, error) {
                    alert(xhr.statusText);
                }
            });
        }
        function BuildTableMonth1(msg) {
            var JoinCtr = 0;
            var RechargeCtr = 0;
            var jsonData = msg.d;
            var table = '<option  value="-1" >--Select--</option>';
            if (type == "1") {
                var table = '<option  value="-1" >--Idea Voucher--</option>';
            }
            else if (type == "2") {
                var table = '<option  value="-1" >--Merchant--</option>';
            }
            else {
                var table = '<option  value="-1" >--Select--</option>';
            }

            for (var iCount = 0; iCount < jsonData.length; iCount++) {
                table += '<option value=' + jsonData[iCount].Year + '>' + jsonData[iCount].MonthID + '</option>';
            }
            $("#<%=Select3.ClientID%>").html(table);
        }
        function FilterListProductOrder() {
            var YearValue = $("#<%=ddYear.ClientID%>").val();
            var MonthValue = $("#<%=ddmonth.ClientID%>").val();
            var cardno = $("#<%=txtorderno.ClientID%>").val();
            var ID = $("#<%=Select3.ClientID%>").val();
            var type = $("#<%=Select2.ClientID%>").val();
            var generation = $("#<%=Select1.ClientID%>").val();

            $('#progressdiv').html('<img src="../img/progress_loadings.GIF" />');
            setTimeout(function FilterListProductOrder() { getPendingdispatch(orderno, type, ID, YearValue, MonthValue, generation, cardno) }, 100);
        }

        //---------------------------------------for printing-------------------------
        function callPrint() {
            w = window.open("printwelcome.htm?name=Team Business Report", "", "location=0,status=1,scrollbars=1,width=1000,height=650");
            w.moveTo(0, 0);
        }

        function Reset() {
            window.location = "TeamBusiness.aspx";
        }
    </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">
    <div id="main-content">
        <!-- BEGIN PAGE CONTAINER-->
        <div class="container-fluid">
            <!-- BEGIN PAGE HEADER-->
            <div class="row-fluid">
                <div class="span12">
                    <h3 class="page-title">
                        Team Business <small>Team business report customer wise</small>
                    </h3>
                    <ul class="breadcrumb">
                        <li><a href="Default.aspx"><i class="icon-home"></i></a><span class="divider">&nbsp;</span></li>
                        <li><a href="#">Network Manager</a> <span class="divider">&nbsp;</span></li>
                        <li><a href="teambusiness.aspx">Team Business</a><span class="divider-last">&nbsp;</span></li>
                        <li class="pull-right search-wrap">
                            <form class="hidden-phone" action="MemberSearch.aspx" method="get">
                            <div class="search-input-area">
                                <input id="Quick_member_Serch" class="search-query" type="text" placeholder="Quick Customer Search">
                                <i class="icon-search" id="btn_QuickMemberSearch"></i>
                            </div>
                            </form>
                        </li>
                    </ul>
                </div>
            </div>
            <!-- END PAGE HEADER-->
            <!-- BEGIN PAGE CONTENT-->
            <!-- BEGIN FORM-->
            <div class="form-horizontal">
                <!-- EVOUCHER DETAILS -->
                <div class="row-fluid" id="txtsearch">
                    <div class="span12">
                        <div class="widget">
                            <div class="widget-title">
                                <h4>
                                    <i class="icon-filter"></i>&nbsp;Filter</h4>
                                <span class="tools"><a href="javascript:;" class="icon-chevron-down"></a></span>
                            </div>
                            <div>
                            </div>
                            <div class="widget-body">
                                <div class="span6">
                                    <div class="control-group">
                                        <label class="control-label">
                                            Select</label>
                                        <div class="controls">
                                            <select data-placeholder="-- Select --" id="Select2" runat="server" onchange="getBind(this.value);">
                                                <option value="0">--Idea Market Place--</option>
                                                <option selected="selected" value="1">Voucher Centre</option>
                                                <option value="2">Loyalty Merchants</option>
                                            </select>
                                        </div>
                                    </div>
                                </div>
                                <div class="span6">
                                    <div class="control-group">
                                        <label class="control-label">
                                            Select
                                        </label>
                                        <div class="controls">
                                            <select data-placeholder="" id="Select3" runat="server">
                                            </select>
                                        </div>
                                    </div>
                                </div>
                            </div>
                            <div class="widget-body">
                                <div class="span6">
                                    <div class="control-group">
                                        <label class="control-label">
                                            Year</label>
                                        <div class="controls input-icon">
                                            <select data-placeholder="-- Year --" id="ddYear" class="form-control input-sm m-bot15"
                                                runat="server" onchange="getMonth(this.value);">
                                            </select>
                                        </div>
                                    </div>
                                </div>
                                <div class="span6">
                                    <div class="control-group">
                                        <label class="control-label">
                                            Cut-off Month
                                        </label>
                                        <div class="controls">
                                            <select data-placeholder="--Cutoff Month --" id="ddmonth" class="form-control input-sm m-bot15"
                                                runat="server">
                                            </select>
                                        </div>
                                    </div>
                                </div>
                            </div>
                            <div class="widget-body">
                                <div class="span6">
                                    <div class="control-group">
                                        <label class="control-label">
                                            Generation</label>
                                        <div class="controls input-icon">
                                            <select data-placeholder="-- Generation --" id="Select1" class="form-control input-sm m-bot15"
                                                runat="server">
                                                <option value="--Generation--">--Generation--</option>
                                                <option value="1">Generation-1 </option>
                                                <option value="2">Generation-2 </option>
                                                <option value="3">Generation-3 </option>
                                                <option value="4">Generation-4 </option>
                                                <option value="5">Generation-5 </option>
                                            </select>
                                        </div>
                                    </div>
                                </div>
                                <div class="span6">
                                    <div class="control-group">
                                        <label class="control-label">
                                            Idea Card No.
                                        </label>
                                        <div class="controls">
                                            <input class="form-control m-bot15" type="text" id="txtorderno" runat="server" placeholder="Card No." />
                                        </div>
                                    </div>
                                </div>
                            </div>
                            <div class="widget-body">
                                <div id="progressdiv" class="span12" align="center">
                                </div>
                                <div class="span12" align="center" style="padding-right: 250px;">
                                    <div class="control-group">
                                        <div class="controls right">
                                            <button type="button" id="btnlistvoucher" onclick="return FilterListProductOrder();"
                                                class="btn btn-success">
                                                <i class="icon-search"></i>&nbsp;Apply Filter</button>
                                        </div>
                                    </div>
                                </div>
                                <br clear="all">
                            </div>
                        </div>
                    </div>
                    <!-- END EVOUCHER DETAILS -->
                </div>
                <div class="row-fluid" id="txtgrid">
                    <div class="span12">
                        <div class="widget">
                            <div class="widget-title">
                                <h4>
                                    <i class="icon-list-ol"></i>Team Business
                                </h4>
                                <span class="tools"><a href="#" onclick="tableToExcel('example', 'Team Business' , 'Team Business Report')"
                                    class="icon-download-alt element" data-original-title="Download" data-toggle="tooltip"
                                    data-placement="top"></a><a href="javascript:;" class="icon-print element" data-original-title="Print"
                                        onclick="callPrint();" data-toggle="tooltip" data-placement="top"></a><a href="javascript:;"
                                            class="icon-chevron-down"></a>
                                    <!--<a href="javascript:;" class="icon-remove"></a>-->
                                </span>
                            </div>
                            <div class="widget-body" id="printT">
                                <table class="table table-bordered table-hover" id="example">
                                    <thead>
                                        <tr style="background-color: #F0F0F0">
                                            <th>
                                                #
                                            </th>
                                            <th>
                                                Vouchers/Merchant
                                            </th>
                                            <th>
                                                Card No.
                                            </th>
                                            <th>
                                                INV No.
                                            </th>
                                            <th>
                                                INV Date
                                            </th>
                                            <th>
                                                GBP
                                            </th>
                                            <th class="hidden-phone">
                                                Cashback
                                            </th>
                                            <th class="hidden-phone">
                                                LRP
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
                <!-- END EVOUCHER LIST -->
                <!-- END PAGE CONTENT-->
            </div>
            <!-- END PAGE CONTAINER-->
        </div>
        <script type="text/javascript" src="../assets/chosen-bootstrap/chosen/chosen.jquery.min.js"></script>
        <script type="text/javascript" src="../assets/uniform/jquery.uniform.min.js"></script>
        <script type="text/javascript" src="../assets/data-tables/jquery.dataTables.js"></script>
        <script type="text/javascript" src="../assets/data-tables/DT_bootstrap.js"></script>
        <script type="text/javascript" src="../assets/bootstrap-datepicker/js/bootstrap-datepicker.js"></script>
        <script type="text/javascript" src="../assets/bootstrap-daterangepicker/date.js"></script>
        <script type="text/javascript" src="../assets/bootstrap-daterangepicker/daterangepicker.js"></script>
        <script src="../js/scripts.js"></script>
        <!-- END JAVASCRIPTS -->
    </div>
</asp:Content>
