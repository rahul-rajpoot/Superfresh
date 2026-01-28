<%@ Page Title="" Language="C#" MasterPageFile="~/BOA/AdminMaster.master" AutoEventWireup="true" CodeFile="RankList.aspx.cs" Inherits="BOA_RankLists" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server">
    <script>
        var desig = -1;
        var dateMonth = -1;
        var checkqd = 0;
        jQuery(document).ready(function () {

            $('#spdirector').hide();
            $('#chkspan').hide();

            desig = getUrlVars()["id"];
            dateMonth = getUrlVars()["payid"];

            if (dateMonth != undefined && desig != undefined) {
                Getyear(dateMonth);
                GetPayout();
                getPendingdispatch('0', dateMonth, desig, '0');
                $('#progressdiv').html('<img src="../img/progress_loadings.GIF" />');
            } else {
                getYearMonth('0');

            }
            $("#<%=ddmonth.ClientID%>").html('<option  value="-1" >--Cutoff-Month--</option>');
            // getMonth('0');
            getrank('0');
        });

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

        // bind data.. in table...
        function getPendingdispatch(dateYear, dateMonth, desig, qd) {

            $.ajax({
                type: "POST",
                url: "../BOA/getData.asmx/GetRankListGeneration",
                data: "{DateYear:'" + dateYear + "',Payid:'" + dateMonth + "', desig:'" + desig + "', qd:'" + qd + "'}",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: BindActivetionRequest,
                error: function (xhr, status, error) {

                }
            });
        }
        function BindActivetionRequest(msg) {
            debugger;
            var table = '';
            var jsonData = msg.d;
            $('#abcd').dataTable().fnDestroy();
            for (var iCount = 0; iCount < jsonData.length; iCount++) {

                var row = '<tr>';
                row += '<td>' + (iCount + 1) + '</td>';
                row += '<td >' + jsonData[iCount].Username + ' / ' + jsonData[iCount].states + '</td>';
                row += '<td >' + jsonData[iCount].Icon + '</td>';
                row += '<td> ' + jsonData[iCount].Activeclass + '</td>';
                row += '<td> ' + jsonData[iCount].changestatus + '</td>';
                row += '<td> ' + jsonData[iCount].ppm2 + '</td>';
                row += '<td>' + jsonData[iCount].ppm1 + '</td>';
                row += '<td>' + jsonData[iCount].Invoice + '</td>';
                // row += '<td class="hidden-phone">' + jsonData[iCount].LRP + '</td>';
                // row += '<td class="hidden-phone">' + jsonData[iCount].orderdate + '</td>';
                row += '<td class="hidden-phone">' + jsonData[iCount].GBP + '</td>';// ps
                row += '<td class="hidden-phone">' + jsonData[iCount].gp5 + '</td>'; //pgs
                row += '<td class="hidden-phone">' + jsonData[iCount].CashBack + '</td>'; // tgs
                row += '<td class="hidden-phone">' + jsonData[iCount].gp4 + '</td>'; // cgs
                row += '<td class="hidden-phone">' + jsonData[iCount].gp1 + '</td>';
                row += '</tr>';
                table += row;

            }
            $('#repMsg').html(table);
            $('#progressdiv').html("");
            $('#abcd').dataTable().val(table);
        }

        // bind year
        //_______________________Bind Payout Dropdown____________________
        function Getyear(dateMonth) {

            $.ajax({
                type: "POST",
                url: "getData.asmx/getonlyyear",
                data: "{Payid:'" + dateMonth + "'}",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: BuildCategoryDropDownList1,
                error: function (xhr, status, error) {
                    $('html, body').animate({ scrollTop: 0 }, '0.2');
                    $('#errorDiv').show();
                    $('#errorDiv').removeClass().addClass('alert alert-error');
                    $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Error , </strong>There are some technical error. Please Try Again.");
                }

            });
        }

        function BuildCategoryDropDownList1(result) {
            var JoinCtr = 0;
            var RechargeCtr = 0;
            var jsonData = result.d;

            var table = '';

            for (var iCount = 0; iCount < jsonData.length; iCount++) {
                table += '<option value=' + jsonData[iCount].pay + '>' + jsonData[iCount].pay + '</option>';
            }
            $("#<%=ddYear.ClientID%>").html(table);
            //getMonth($("#<%=ddYear.ClientID%>").val());

        }

        // filter
        function FilterListProductOrder() {
            debugger;
            var YearValue = $("#<%=ddYear.ClientID%>").val();
            MonthValue = $("#<%=ddmonth.ClientID%>").val();
            if (MonthValue == null) {
                MonthValue = "0";
            }
            if (YearValue == "-1" || YearValue == "0") {
                $('html, body').animate({ scrollTop: 0 }, '0.2');
                $('#errorDiv').show();
                $('#errorDiv').removeClass().addClass('alert alert-error');
                $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Required , </strong>Please select Year !!");
                return;
            }
            else {
                $('#errorDiv').hide();
            }
            if (MonthValue == "-1" || MonthValue == "0") {
                $('html, body').animate({ scrollTop: 0 }, '0.2');
                $('#errorDiv').show();
                $('#errorDiv').removeClass().addClass('alert alert-error');
                $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Required , </strong>Please select Cutoff-Month !!");
                return;
            }
            else {
                $('#errorDiv').hide();
            }

            var desig = $('#ctl00_ContentPlaceHolder1_Select2').val();

            if (desig == "-1" || desig == "0") {
                $('html, body').animate({ scrollTop: 0 }, '0.2');
                $('#errorDiv').show();
                $('#errorDiv').removeClass().addClass('alert alert-error');
                $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Required , </strong>Please Designation !!");
                return;

            }

            $('#progressdiv').html('<img src="../img/progress_loadings.GIF" />');
            setTimeout(function FilterListProductOrder() { getPendingdispatch(YearValue, MonthValue, desig, checkqd) }, 100);
        }

        //ddl list bind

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

            $("#<%=Select2.ClientID%>").val(desig);
            //getPendingdispatch('0', dateMonth, desig, '0');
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
            maxpayid = parseInt(jsonData.length) + 1;
            table += '<option value=' + maxpayid + '>Current Month</option>';
            $("#<%=ddmonth.ClientID%>").html(table);
            $("#<%=ddmonth.ClientID%>").val(dateMonth);
            //if (orderno != undefined) {
            //    type_value = 'ALL';
            //    $('#progressdiv').html('<img src="../img/progress_loadings.GIF" />');
            //    setTimeout(function FilterListProductOrder() {
            //        getPendingdispatch(reg, ddline, '0', orderno, '0')
            //    }, 100);
            //}
            //else {

            //}
        }

        function callPrint() {
            w = window.open("printwelcome.htm?name=Rank List", "", "location=0,status=1,scrollbars=1,width=1000,height=650");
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
        //_______________________Bind Payout Dropdown____________________
        function GetPayout() {

            $.ajax({
                type: "POST",
                url: "getData.asmx/GetPayout",
                data: "",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: BuildCategoryDropDownList,
                error: function (xhr, status, error) {
                    $('html, body').animate({ scrollTop: 0 }, '0.2');
                    $('#errorDiv').show();
                    $('#errorDiv').removeClass().addClass('alert alert-error');
                    $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Error , </strong>There are some technical error. Please Try Again.");
                }

            });
        }

        function BuildCategoryDropDownList(result) {
            var JoinCtr = 0;
            var RechargeCtr = 0;
            var table = '<option value="0">-- Select Payout ---</option>';
            var jsonData = result.d;

            for (var iCount = 0; iCount < jsonData.length; iCount++) {
                table += '<option value=' + jsonData[iCount].payid + '>' + jsonData[iCount].pay + '</option>';
            }
            $("#<%=ddmonth.ClientID%>").html(table);
            $("#<%=ddmonth.ClientID%>").val(dateMonth);
        }
    </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">
    <!-- Top Bar -->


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
                        <h2>Rank List</h2>
                        <span>View your Rank List.</span>
                    </div>
                </div>
                <div class="col-md-8 column" style="display:none">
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
        <!-- Top Bar Chart -->

        <!-- Panel Content -->

        <div class="panel-content ng-scope">
            <!-- start:breadcrumb -->
            <div id="main-content">
                <!-- BEGIN PAGE HEADER-->

                <div id="errorDiv">
                </div>
                <!-- end:breadcrumb -->
                <div class="row">
                    <div class="col-md-12">
                        <div class="inbox-sec">
                            <div class="row">

                                <div class="col-sm-12">
                                    <div class="inbox-lists">
                                        <div class="inbox-action mainheading">
                                            <h4><i class="fa fa-filter"></i> Filter</h4>
                                        </div>

                                        <div class="mesages-lists">
                                            <div id="searchDir" class="stepsForm sf-theme-red">
                                                <div class="ng-pristine ng-valid">
                                                    <div class="row">
                                                        <div class="col-sm-4">
                                                            <label>
                                                                Select Year
                                                            </label>
                                                            <div class="sf_columns">
                                                                <select data-placeholder="-- Year --" id="ddYear" class="form-control input-sm m-bot15"
                                                                    runat="server" onchange="getMonth(this.value);">
                                                                </select>
                                                            </div>
                                                        </div>

                                                        <div class="col-sm-4">
                                                            <label>
                                                                Select Cut-off
                                                            </label>
                                                            <div class="sf_columns">
                                                                <select data-placeholder="-- Cut-off --" id="ddmonth" class="form-control input-sm m-bot15"
                                                                    runat="server">
                                                                </select>
                                                            </div>
                                                        </div>

                                                        <div class="col-sm-4">
                                                            <label class="control-label span3">
                                                                Designation
                                                            </label>
                                                            <div class="sf_columns">
                                                                <select data-placeholder="-- direct --" id="Select2" onclick="checkQDirector();" class="form-control input-sm m-bot15" runat="server">
                                                                </select>
                                                                <span id="chkspan">
                                                                    <input type="checkbox" class="messageCheckbox1" onclick="checkQD();" name="RMQ" id="RMQ" value="2">
                                                                </span>

                                                                <span id="spdirector">Qualified Director</span>
                                                            </div>
                                                        </div>





                                                        <div id="progressdiv" class="span12" style="margin-left: 0px; text-align: center">
                                                        </div>
                                                        <div class="col-sm-12 text-center textbuttondiv" style="text-align: center">
                                                            <button type="button" class="btn btn-success" data-original-title="" title="" onclick="return FilterListProductOrder();">
                                                                  Apply Filter</button>
                                                            <button type="button" class="btn btn-danger" data-original-title="" title="" onclick="return reset();">
                                                                  Reset</button>
                                                        </div>
                                                    </div>
                                                </div>



                                            </div>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>





                        <div class="inbox-sec">
                            <div class="row">

                                <div class="col-sm-12">
                                    <div class="inbox-lists">
                                        <div class="inbox-action mainheading">
                                            <div class="row">
                                                <div class="col-sm-6">
                                                    <h4><i class="fa fa-list"></i> Team List</h4>
                                                </div>
                                                <div class="col-sm-6">
                                                    <span class="tools"><a href="javascript:;" onclick="tableToExcel('abcd', 'Rank List' , 'Rank List')"
                                                        class="icon-download-alt element" data-original-title="Download" data-toggle="tooltip"
                                                        data-placement="top"></a><a href="javascript:;" class="icon-print element" data-original-title="Print"
                                                            onclick="callPrint();" data-toggle="tooltip" data-placement="top"></a><a href="javascript:;"
                                                                class="icon-chevron-down"></a>
                                                        <!--<a href="javascript:;" class="icon-remove"></a>-->
                                                    </span>
                                                </div>
                                            </div>
                                        </div>


                                        <div class="mesages-lists">

                                            <div class="slimScrollDiv" style="position: relative; overflow: hidden; width: 100%;">


                                                <div class="row1">
                                                    <div class="col-sm-12">
                                                        <div class="table-d">
                                                            <div class="table-responsive" id="printT" style="overflow-x: scroll; overflow-y: hidden; min-height: 340px;">
                                                                <table class="table table-bordered table-hover" id="abcd">
                                                                    <thead>
                                                                        <tr style="background-color: #F0F0F0">
                                                                            <th>#
                                                                            </th>
                                                                            <th>Username / UserID
                                                                            </th>
                                                                            <th style="width: 70px;">Name
                                                                            </th>
                                                                            <th>Sponsor ID
                                                                            </th>
                                                                            <th>Sponsor Name
                                                                            </th>

                                                                            <th>City
                                                                            </th>
                                                                            <th class="hidden-phone">Mobile No.
                                                                            </th>
                                                                            <th class="hidden-phone">Direct
                                                                            </th>
                                                                            <%-- <th class="hidden-phone">QD
                                                    </th>
                                                    <th class="hidden-phone">QD Line
                                                    </th>--%>
                                                                            <th class="hidden-phone">PS
                                                                            </th>
                                                                            <th class="hidden-phone">PGS
                                                                            </th>
                                                                            <th class="hidden-phone">TGS
                                                                            </th>
                                                                            <th class="hidden-phone">CGS
                                                                            </th>
                                                                            <th class="hidden-phone">Total Income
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
    </div>
</asp:Content>
