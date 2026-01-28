<%@ Page Title="" Language="C#" MasterPageFile="~/BOA/AdminMaster.master" AutoEventWireup="true" CodeFile="TeamMonthBusinessReports.aspx.cs" Inherits="BOA_TeamMonthBusinessReports" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server">
    <script type="text/javascript">
        var type_value = "ALLC";
        var ADID = '<%= Session["MaxReg"] %>';
        var MonthValue = "0";
        var maxpayid = '0';
        var orderno = '';
        var ddline = '';
        var checkqd = 0;
        var reg = '<%= Session["MaxReg"] %>';
        jQuery(document).ready(function () {
            $('#spdirector').hide();
            $('#chkspan').hide();
            orderno = getUrlVars()["id"];
            reg = getUrlVars()["regno"];
            ddline = getUrlVars()["l"];
            //            getYearMonth('0');
            $("#<%=ddmonth.ClientID%>").html('<option  value="-1" >--Cutoff-Month--</option>');
            $("#<%=ddYear.ClientID%>").html('<option  value="-1" >--Cutoff-Month--</option>');

            getMonth('0');
            getrank('0');
            if (reg == undefined) {
                reg = '<%= Session["MaxReg"] %>';
            }
            getDirectLine(reg);
            getGenerationLine(reg);
            var uri = window.location.toString();
            if (uri.indexOf("?") > 0) {
                var clean_uri = uri.substring(0, uri.indexOf("?"));
                window.history.replaceState({}, document.title, clean_uri);
            }
        });
        function getPendingdispatch(regno, dateYear, dateMonth, generation, desig, qd, Frompayid) {

            $.ajax({
                type: "POST",
                url: "../BOA/getData.asmx/GetTeamMonthwiseBusiness",
                data: "{regno:'" + regno + "',DateYear:'" + dateYear + "',Payid:'" + dateMonth + "',Generation:'" + generation + "', Condition:'" + type_value + "', desig:'" + desig + "', qd:'" + qd + "', Frompayid:'" + Frompayid + "'}",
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
            $('#abcd').dataTable().fnDestroy();
            for (var iCount = 0; iCount < jsonData.length; iCount++) {

                var row = '<tr>';
                row += '<td>' + (iCount + 1) + '</td>';
                row += '<td class="hidden-phone">' + jsonData[iCount].Activeclass + '</td>';
                row += '<td class="hidden-phone">' + jsonData[iCount].Icon + '</td>';
                row += '<td> ' + jsonData[iCount].Invoice + '</td>';
                row += '<td> ' + jsonData[iCount].ppm2 + '</td>';
                row += '<td> ' + jsonData[iCount].orderdate + '</td>';
                row += '<td>' + jsonData[iCount].changestatus + '</td>';
                row += '<td>' + jsonData[iCount].ppm1 + '</td>';
                row += '<td>' + jsonData[iCount].totppms + '</td>';
                row += '<td style="display:none;">' + jsonData[iCount].orderno + '</td>';
                row += '<td class="hidden-phone">' + jsonData[iCount].gp1 + '</td>';
                row += '<td class="hidden-phone">' + jsonData[iCount].gp2 + '</td>';
                row += '<td class="hidden-phone">' + jsonData[iCount].gp3 + '</td>';
                row += '<td class="hidden-phone">' + jsonData[iCount].GBP + '</td>';
                row += '<td class="hidden-phone">' + jsonData[iCount].gp5 + '</td>';
                row += '<td class="hidden-phone">' + jsonData[iCount].CashBack + '</td>';
                row += '<td class="hidden-phone">' + jsonData[iCount].gp4 + '</td>';
                row += '</tr>';
                table += row;

            }
            $('#repMsg').html(table);
            $('#progressdiv').html("");
            $('#abcd').dataTable().val(table);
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
                url: "../BOM/GetData_member.asmx/getDirectLinememberwise",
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
        function getrank(yy) {
            $.ajax({
                type: "POST",
                url: "../BOM/GetData_member.asmx/getrank",
                //Pass the "Count" parameter, via JSON object.
                data: "{MRegNo:'" + yy + "'}",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: BuildTable8,
                error: function (xhr, status, error) {
                    alert(xhr.statusText);
                }
            });
        }
        function BuildTable8(msg) {
            var JoinCtr = 0;
            var RechargeCtr = 0;
            var table = '<option  value="-1" >--Designation--</option>';
            var jsonData = msg.d;
            for (var iCount = 0; iCount < jsonData.length; iCount++) {
                table += '<option value=' + jsonData[iCount].gbp + '>' + jsonData[iCount].randomid + '</option>';
            }
            $("#<%=Select2.ClientID%>").html(table);
        }
        function getGenerationLine(yy) {
            $.ajax({
                type: "POST",
                url: "../BOM/GetData_member.asmx/getGenerationLinememberwise",
                //Pass the "Count" parameter, via JSON object.
                data: "{YearString:'" + ADID + "'}",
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
            $("#<%=ddYear.ClientID%>").html(table);
            if (orderno != undefined) {
                type_value = 'ALL';
                $('#progressdiv').html('<img src="../img/progress_loadings.GIF" />');
                setTimeout(function FilterListProductOrder() {
                    getPendingdispatch(reg, ddline, '0', orderno, '0')
                }, 100);
            }
            else {

            }
        }

        function ONEBILL() {
            var free_v = $("#<%= radioAtleast.ClientID%>").val();
            type_value = free_v;

        }
        function NOBILL() {
            var linkto = $("#<%= radioWithout.ClientID%>").val();
            type_value = linkto;
        }
        function ALL() {
            var linkto1 = $("#<%= radioAll.ClientID%>").val();
            type_value = linkto1;
        }

        function ALLM() {
            var linkto1 = $("#<%= Rdall.ClientID%>").val();
            type_value = linkto1;

        }

        function FilterListProductOrder() {
            var YearValue = $("#<%=ddYear.ClientID%>").val();
            MonthValue = $("#<%=ddmonth.ClientID%>").val();
            if (MonthValue == null) {
                MonthValue = "0";
            }
            if (YearValue == "-1" || YearValue == "0") {
                $('html, body').animate({ scrollTop: 0 }, '0.2');
                $('#errorDiv').show();
                $('#errorDiv').removeClass().addClass('alert alert-error');
                $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Error , </strong>Please select From Cutoff-Month !!");
                return;
            }
            else {
                $('#errorDiv').hide();
            }
            if (MonthValue == "-1" || MonthValue == "0") {
                $('html, body').animate({ scrollTop: 0 }, '0.2');
                $('#errorDiv').show();
                $('#errorDiv').removeClass().addClass('alert alert-error');
                $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Error , </strong>Please select To Cutoff-Month !!");
                return;
            }
            else {
                $('#errorDiv').hide();
            }

            if (parseInt(MonthValue) < parseInt(YearValue)) {
                $('html, body').animate({ scrollTop: 0 }, '0.2');
                $('#errorDiv').show();
                $('#errorDiv').removeClass().addClass('alert alert-error');
                $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Error , </strong>From Cutoff-Month Will be Less or Equal Than To Cutoff-Month ");
                return;

            }
            if ((parseInt(MonthValue) - parseInt(YearValue)) >= 6) {
                $('html, body').animate({ scrollTop: 0 }, '0.2');
                $('#errorDiv').show();
                $('#errorDiv').removeClass().addClass('alert alert-error');
                $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Error , </strong> Cutoff-Month Difference Will Be Less Than 6 !!");
                return;

            }

            Frompayid = YearValue;
            var generation = $("#<%=ddgeneration.ClientID%>").val();
            var desig = $('#ctl00_ContentPlaceHolder1_Select2').val();
            var line = $("#<%=Select1.ClientID%>").val();

            if ((generation == "-1" || generation == "0") && (desig == "-1" || desig == "0") && (line == "-1" || line == "0")) {
                $('html, body').animate({ scrollTop: 0 }, '0.2');
                $('#errorDiv').show();
                $('#errorDiv').removeClass().addClass('alert alert-error');
                $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Error , </strong>Please select Direct Line or  Level Depth or Designation !!");
                return;
            }

            $('#progressdiv').html('<img src="../img/progress_loadings.GIF" />');
            setTimeout(function FilterListProductOrder() { getPendingdispatch(ADID, line, MonthValue, generation, desig, checkqd, Frompayid) }, 100);
        }
        function callPrint() {
            w = window.open("printwelcome.htm?name=Team List", "", "location=0,status=1,scrollbars=1,width=1000,height=650");
            w.moveTo(0, 0);
        }

        function checkQD() {
            checkqd = $("input[type='checkbox'].messageCheckbox1:checked").val() ? 1 : 0;

        }

        function checkQDirector() {
            var desig = $('#ctl00_ContentPlaceHolder1_Select2').val();
            if (desig >= 7) {
                $('#spdirector').show();
                $('#chkspan').show();
                checkqd = 0;

            }
            else {
                checkqd = 0;

                $('#spdirector').hide();
                $('#chkspan').hide();
                $('#uniform-Checkbox1').removeClass("focus");
                $("#Checkbox1").parent("span").removeClass();
                $("#Checkbox1").removeAttr('checked')
                $('#uniform-ctl00_ContentPlaceHolder1_radio1').removeClass("focus");
                $("#ctl00_ContentPlaceHolder1_radio1").parent("span").removeClass();
                $("#ctl00_ContentPlaceHolder1_radio1").removeAttr('checked')
            }

        }
    </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">

    <div class="main-content">
        <div class="breadcrumbs">
            <ul>
                <li><a href="#/" title="">Home</a></li>
                <li><a href="#/" title="">Dashboard</a></li>
            </ul>
        </div>
        <div class="heading-sec">
            <div class="row">
                <div class="col-md-4 column">
                    <div class="heading-profile">
                        <h2>Manage Brand</h2>
                        <span>Manage your Brand</span>
                    </div>
                </div>
                <div class="col-md-8 column">
                    <div class="top-bar-chart">
                        <div class="quick-report">
                            <div class="quick-report-infos">
                                <p>Total Business</p>
                                <h3>$21,561.21</h3>
                            </div>
                            <span class="bar2">5,7,4,6,9,10,13,6,5,4,7,6,5,3</span>
                        </div>
                        <div class="quick-report">
                            <div class="quick-report-infos">
                                <p>Amount Distributed</p>
                                <h3>17,561</h3>
                            </div>
                            <span class="bar">2,3,7,4,6,9,5,4,3,4,6,4,2</span>
                        </div>
                    </div>
                    <!-- Top Bar Chart -->
                </div>
            </div>
        </div>
        <!-- Top Bar Chart -->

        <!-- Panel Content -->

        <div class="panel-content ng-scope">
            <div id="main-content">
                <!-- BEGIN PAGE CONTAINER-->
                <div class="container-fluid">
                    <!-- BEGIN PAGE HEADER-->
                    <div class="row-fluid">
                        <div class="span12">
                            <h3 class="page-title">Team-Month Business <small>View your Team-Month Business.</small>
                            </h3>
                            <ul class="breadcrumb">
                                <li><a href="Default.aspx"><i class="icon-home"></i></a><span class="divider">&nbsp;</span><a href="javascript:;">Network Manager </a><span class="divider">&nbsp;</span><a href="teamlist.aspx">Team-Month Business</a><span class="divider-last">&nbsp;</span></li>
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
                    <%--<UserControl:Distributor ID="Distributroid1" runat="server" />--%>
                    <div id="errorDiv">
                    </div>
                    <!-- end:breadcrumb -->
                    <div class="row-fluid">
                        <div class="col-lg-12">
                            <div class="col-lg-3" style="font-size: 11px;">
                                <div class="widget">
                                    <div class="widget-title">
                                        <h4>
                                            <i class="icon-search"></i>Filter
                                        </h4>
                                        <span class="tools"><a href="javascript:;" class="icon-chevron-down"></a>
                                            <!--<a href="javascript:;" class="icon-remove"></a>-->
                                        </span>
                                    </div>
                                    <div class="widget-body">
                                        <div class="span12">
                                            <div class="span7">
                                                <div class="form-group">
                                                    <label class="control-label span3">
                                                        From
                                                    </label>
                                                    <div class="controls">
                                                        <select data-placeholder="-- Cut-off --" id="ddYear" class="form-control input-sm m-bot15" runat="server">
                                                        </select>
                                                    </div>
                                                </div>
                                            </div>
                                            <div class="span5">
                                                <label class="control-label span3">
                                                    To
                                                </label>
                                                <div class="form-group">
                                                    <select data-placeholder="-- Cut-off --" id="ddmonth" class="form-control input-sm m-bot15" runat="server">
                                                    </select>
                                                </div>
                                            </div>
                                        </div>
                                        <div class="span12" style="margin-left: 0px">
                                            <div class="span7">
                                                <div class="form-group">
                                                    <label class="control-label span3">
                                                        Direct Line
                                                    </label>
                                                    <select data-placeholder="-- direct --" id="Select1" class="form-control input-sm m-bot15" runat="server">
                                                    </select>
                                                </div>
                                            </div>
                                            <div class="span5">
                                                <div class="form-group">
                                                    <label class="control-label span3">
                                                        Level Depth
                                                    </label>
                                                    <select id="ddgeneration" class="form-control input-sm m-bot15" runat="server">
                                                    </select>
                                                </div>
                                            </div>
                                        </div>
                                        <div class="span12" style="margin-left: 0px">
                                            <div class="span7">
                                                <div class="form-group">
                                                    <label class="control-label span3">
                                                        Designation
                                                    </label>
                                                    <select data-placeholder="-- direct --" id="Select2" onclick="checkQDirector();" class="form-control input-sm m-bot15" runat="server">
                                                    </select><span id="chkspan">
                                                        <input type="checkbox" class="messageCheckbox1" onclick="checkQD();" name="RMQ" id="RMQ" value="2">
                                                    </span><span id="spdirector">Qualified Director</span>
                                                </div>
                                            </div>
                                            <div class="span3">
                                                <div class="form-group">
                                                </div>
                                            </div>
                                        </div>
                                        <div class="span12" style="margin-left: 0px">
                                            <div class="span12">
                                                <div class="form-group">
                                                    <label class="control-label span2">
                                                        Status
                                                    </label>
                                                    <div class="controls">
                                                        <label class="radio">
                                                            <div class="radio" id="Div1">
                                                                <span class="checked">
                                                                    <input runat="server" id="radioAtleast" type="radio" name="optionsRadios1" onclick="ONEBILL();" value="ONEBILL" style="opacity: 0;" />
                                                                </span>
                                                            </div>
                                                            Atleast one purchase
                                                        </label>
                                                        <label class="radio">
                                                            <div class="radio" id="Div2">
                                                                <span class="checked">
                                                                    <input runat="server" id="radioWithout" type="radio" name="optionsRadios1" onclick="NOBILL();" value="NOBILL" style="opacity: 0;" />
                                                                </span>
                                                            </div>
                                                            No purchases
                                                        </label>
                                                        <label class="radio">
                                                            <div class="radio" id="Div3">
                                                                <span class="checked">
                                                                    <input runat="server" checked id="radioAll" type="radio" name="optionsRadios1" onclick="ALL();" value="ALLC" style="opacity: 0;" />
                                                                </span>
                                                            </div>
                                                            Selected Month Joining
                                                        </label>
                                                        <label class="radio">
                                                            <div class="radio" id="Div4">
                                                                <span class="checked">
                                                                    <input runat="server" id="Rdall" type="radio" name="optionsRadios1" onclick="ALLM();" value="ALL" style="opacity: 0;" />
                                                                </span>
                                                            </div>
                                                            All
                                                        </label>
                                                    </div>
                                                </div>
                                            </div>
                                        </div>
                                        <hr style="margin: 0; padding: 0">
                                        <div id="progressdiv" class="span12" style="margin-left: 0px; text-align: center">
                                        </div>
                                        <div class="span12" style="margin-left: 0px; text-align: center">
                                            <button type="button" class="btn btn-danger" data-original-title="" title="" onclick="return FilterListProductOrder();">
                                                Apply Filter</button>
                                        </div>
                                        <br clear="all" />
                                    </div>
                                </div>
                            </div>
                            <div class="col-lg-9" style="font-size: 11px;">
                                <div class="row-fluid">
                                    <div class="span12">
                                        <div class="widget">
                                            <div class="widget-title">
                                                <h4>
                                                    <i class="icon-list-ol"></i>Team-Month Business
                                                </h4>
                                                <span class="tools"><a href="javascript:;" onclick="tableToExcel('abcd', 'Teamlist' , 'List OF Team With Generation')" class="icon-download-alt element" data-original-title="Download" data-toggle="tooltip" data-placement="top"></a><a href="javascript:;" class="icon-print element" data-original-title="Print" onclick="callPrint();" data-toggle="tooltip" data-placement="top"></a><a href="javascript:;" class="icon-chevron-down"></a>
                                                    <!--<a href="javascript:;" class="icon-remove"></a>-->
                                                </span>
                                            </div>
                                            <div class="widget-body" id="printT" style="overflow-x: scroll; overflow-y: hidden; min-height: 340px;">
                                                <table class="table table-bordered table-hover" id="abcd">
                                                    <thead>
                                                        <tr style="background-color: #F0F0F0">
                                                            <th>#
                                                            </th>
                                                            <th>Line
                                                            </th>
                                                            <th style="width: 70px;">Level Depth
                                                            </th>
                                                            <th>User ID
                                                            </th>
                                                            <th>Mobile No.
                                                            </th>
                                                            <th>City
                                                            </th>
                                                            <th>Rank
                                                            </th>

                                                            <th>DB Group
                                                            </th>
                                                            <th>Payout No.
                                                            </th>
                                                            <th style="display: none;">Team
                                                            </th>
                                                            <th class="hidden-phone">Amt.
                                                            </th>
                                                            <th class="hidden-phone">BV
                                                            </th>
                                                            <th class="hidden-phone">PV
                                                            </th>
                                                            <th class="hidden-phone">PS
                                                            </th>
                                                            <th class="hidden-phone">PGS
                                                            </th>
                                                            <th class="hidden-phone">TGS
                                                            </th>
                                                            <th class="hidden-phone">CGS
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
</asp:Content>