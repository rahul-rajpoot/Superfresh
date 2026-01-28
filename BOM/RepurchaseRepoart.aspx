<%@ Page Title="" Language="C#" MasterPageFile="~/BOM/CustomerMaster.master" AutoEventWireup="true" CodeFile="RepurchaseRepoart.aspx.cs" Inherits="BOM_RepurchaseRepoart" %>

<%@ Register Src="~/BOM/UserControl/DistributorDetails.ascx" TagPrefix="UserControl"
    TagName="Distributor" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server">
    <!-- PAGE SPECIFIC SCRIPTS -->

    <!--- PAGE SPECIFIC SCRIPTS ENDS -->
    <style type="text/css">
        #printT {
            padding: 5px 15px !important;
            height: 340px !important;
        }

        #printT {
            height: 333px !important;
            overflow-y: scroll;
            padding-right: 2px;
            margin-top: 8px;
        }
    </style>

    <script type="text/javascript">
        var regno = '';
        var loginid = '<%=  Session["Mloginid"] %>';
        if (loginid == null) {
            window.location = "login.aspx";
        }
        regno = '<%= Session["MaxReg"] %>';


        jQuery(document).ready(function () {

            getYearMonth('0');
            getMonth('0');
            //  getPayoutIncome(loginid, '1');

            //



        });
        //___________________ get query string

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
        var year = 0;
        function BuildTable(msg) {
            var JoinCtr = 0;
            var RechargeCtr = 0;
            var yearss = 0;
            var table = '<option  value="-1" >--Year--</option>';
            var jsonData = msg.d;
            for (var iCount = 0; iCount < jsonData.length; iCount++) {
                if (iCount == 0)
                    yearss = jsonData[iCount].MonthID
                table += '<option value=' + jsonData[iCount].MonthID + '>' + jsonData[iCount].Year + '</option>';
                year = jsonData[iCount].Year;
            }
            $("#<%=ddYear.ClientID%>").html(table);
            $("#<%=ddYear.ClientID%>").val(yearss);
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
            $("#<%=ddmonth.ClientID%>").val((maxpayid - 1));
            $('#progressdiv').show();
            $('#progressdiv').html('<img src="../img/progress_loadings.GIF" />');
            getPayoutIncome(loginid, (maxpayid - 1));
        }

        function FilterListProductOrder() {
            var YearValue = $("#<%=ddYear.ClientID%>").val();
            var payid = "<%= getpayid() %>";


            $('#progressdiv').show();
            $('#progressdiv').html('<img src="../img/progress_loadings.GIF" />');
            getPayoutIncome(loginid, payid);
        }

        //_________________________Bind Grid_________________________
        function getPayoutIncome(Loginid, payid) {
            $.ajax({
                type: "POST",
                url: "../BOA/Payoutreport.asmx/getPayoutIncomeMemberWiseRep",
                data: "{Loginid:'" + Loginid + "',payid:'" + payid + "'}",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: BindActivetionRequest1,
                error: function (xhr, status, error) {

                }

            });
        }
        function BindActivetionRequest1(msg) {
            //,mp.travelBonus,mp.YEPbonus,mp.carFund,mp.houseFund,mp.chairmanGlobalFund , mp.carfundRate ,mp.Yepbrate   ,mp.travelbonusRate    ,mp.housefundRate     ,mp.chairmanGFlevel,chairmanGFPoint
            var table = '';
            $('#repMsg').html('');
            var jsonData = msg.d;
            for (var iCount = 0; iCount < jsonData.length; iCount++) {
                var row = '<tr>';
                row += '<td >' + (iCount + 1) + '</td>';
                row += '<td>' + jsonData[iCount].Loginid + '</td>';
                row += '<td>' + jsonData[iCount].fullName + '</td>';
                row += '<td style="text-align:right;">' + jsonData[iCount].WeeklyIncome + '</td>';
                row += '<td style="text-align:right;">' + jsonData[iCount].AGBV + '</td>';
                row += '<td style="text-align:right;">' + jsonData[iCount].PBV + '</td>';
                row += '<td style="text-align:right;">' + jsonData[iCount].TBV + '</td>';
                row += '<td style="text-align:right;">' + jsonData[iCount].GBV + '</td>';
                row += '<td style="text-align:right;">' + jsonData[iCount].Rank + '</td>';
                row += '<td style="text-align:right;">' + jsonData[iCount].YEPbonus + '</td>';
                row += '<td style="text-align:right;">0.00</td>';
                row += '<td style="text-align:right;">' + jsonData[iCount].leadershipincome + '</td>';
                row += '<td style="text-align:right;">' + jsonData[iCount].bmoincome + '</td>';
                row += '<td style="text-align:right;">' + jsonData[iCount].houseFund + '</td>';
                row += '<td style="text-align:right;">' + jsonData[iCount].carFund + '</td>';
                row += '<td style="text-align:right;">0.00</td>';
                row += '<td style="text-align:right;">0.00</td>';
                row += '<td style="text-align:right;">0.00</td>';
                row += '<td style="text-align:right;">' + jsonData[iCount].totalincome + '</td>';

                //                row += '<td><input type="checkBox" name="check_list2"  value=' + jsonData[iCount].Loginid + '></td>';
                row += '</tr>';
                table += row;
            }
            $('#progressdiv').hide();
            $('#hide').hide();
            $('#lblpayoutDate').html(' Payout date:' + jsonData[0].payid + '-' + jsonData[iCount - 1].payid + '');
            $('#repMsg').html(table);
            $('#example').dataTable().val(table);
            $('#progressdiv').html('');


        }

        function callPrint() {
            w = window.open("printwelcome.htm?name=E-Voucher List", "", "location=0,status=1,scrollbars=1,width=1000,height=650");
            w.moveTo(0, 0);
        }

    </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">
    <ol class="breadcrumb">
        <li><a href="#">Financial Report</a></li>
        <li class="active">Repurchase Report</li>
    </ol>
    <UserControl:Distributor ID="Distributroid1" runat="server" />
    <div class="row">
        <div class="col-lg-12">
            <div class="col-lg-3" style="display:none;">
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
                                runat="server" onchange="getMonth(this.value);" style="height: 27px; padding: 2px 10px; margin-top: 10px; font-size: 12px;">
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
                        <button type="button" class="btn btn-danger" data-original-title="" title="" onclick="return FilterListProductOrder();"
                            style="font-size: 12px; padding: 5px 10px; text-indent: 4px; font-stretch: extra-expanded; line-height: 13px;">
                            <i class="icon-search"></i>&nbsp; Apply Filter</button>
                    </div>
                </div>
            </div>
            <div class="col-lg-12">
                <div class="row" id="txtgrid">
                    <div class="span12">
                        <div class="widget">
                            <div class="widget-title">
                                <h4>
                                    <i class="icon-list-ol"></i>Repurchase Report
                                </h4>
                                <span class="tools"><a href="javascript:;" class="icon-download-alt element" data-original-title="Download" onclick="excel()"
                                    data-toggle="tooltip" data-placement="top"></a><a href="#" class="icon-print element"
                                        data-original-title="Print" onclick="callPrint();" data-toggle="tooltip" data-placement="top"></a><a href="javascript:;" class="icon-chevron-down"></a>
                                    <!--<a href="javascript:;" class="icon-remove"></a>-->
                                </span>
                            </div>
                            <div class="widget-body" id="printT">
                                <table class="table table-bordered table-hover" id="example">

                                    <thead>
                                        <tr style="background-color: #F0F0F0;" id="hide">
                                            <td colspan="30" id="lblpayoutDate"></td>
                                        </tr>
                                        <tr style="background-color: #F0F0F0">
                                            <th rowspan="2">#
                                            </th>
                                            <th rowspan="2">Username/UniqueId
                                            </th>
                                            <th rowspan="2" class="hidden-phone">Name
                                            </th>
                                            <th rowspan="2" class="hidden-phone">Weekly Income
                                            </th>
                                            <th rowspan="2" class="hidden-phone">Activation GBV
                                            </th>
                                            <th style="text-align: center;" colspan="3" class="hidden-phone">Repurchase BV
                                            </th>
                                            <th rowspan="2" class="hidden-phone">Rank
                                            </th>
                                            <th rowspan="2" class="hidden-phone">Performance Bonus
                                            </th>
                                            <th rowspan="2" class="hidden-phone">Check Match Bonus
                                            </th>
                                            <th rowspan="2" class="hidden-phone">Leadership Bonus
                                            </th>
                                            <th rowspan="2" class="hidden-phone">BMO</th>
                                            <th rowspan="2" class="hidden-phone">House Fund (L)</th>
                                            <th rowspan="2" class="hidden-phone">Car Found (L)</th>
                                            <th rowspan="2" class="hidden-phone">Education Fund (L)</th>
                                            <th rowspan="2" class="hidden-phone">Tour & Traval Found</th>
                                            <th rowspan="2" class="hidden-phone">Royalty</th>
                                            <th rowspan="2" class="hidden-phone">Total Income
                                            </th>
                                        </tr>
                                        <tr>
                                            <th class="hidden-phone">PBV
                                            </th>
                                            <th class="hidden-phone">TBV
                                            </th>
                                            <th class="hidden-phone">GBV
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
        <!-- END PAGE CONTAINER-->
    </div>

    <!-- END JAVASCRIPTS -->

</asp:Content>

