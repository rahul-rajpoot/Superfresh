<%@ Page Title="" Language="C#" MasterPageFile="~/BOA/AdminMaster.master" AutoEventWireup="true" CodeFile="SpayoutStateMents.aspx.cs" Inherits="BOA_SpayoutStateMents" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server">
    <script type="text/javascript">
        var regno = 0;
        jQuery(document).ready(function () {
            getYearMonth('0');
            getMonth('0');
            //----------------- Get query string

            regno = '<%=Session["MaxReg"] %>'

            if (regno != "") {

            }
            else {

                window.location = "login.aspx"
            }

            // Hide Query String
            //        var uri = window.location.toString();
            //        if (uri.indexOf("?") > 0) {
            //            var clean_uri = uri.substring(0, uri.indexOf("?"));
            //            window.history.replaceState({}, document.title, clean_uri);
            //        }

            //                $('#txtgrid').show();
            //                getPayoutIncome(RequestedID);
        });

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

            getPayoutIncome('<%= Request.QueryString[0]%>', regno);
        }

        function FilterListProductOrder() {

            $('#progressdiv').html('<img src="../img/progress_loadings.GIF" />');
            setTimeout(function () {
                getPayoutIncome(payid, regno);
            }, 200);

        }
        //___________________ get query string

        function getParams() {
            var idx = document.URL.indexOf('?');
            var params = new Array();
            if (idx != -1) {
                var pairs = document.URL.substring(idx + 1, document.URL.length).split('&');
                for (var i = 0; i < pairs.length; i++) {
                    nameVal = pairs[i].split('=');
                    params[nameVal[0]] = nameVal[1];
                }
            }
            else {
                window.location.assign("GetPayid.aspx")
            }

            return params;
        }

        function getPayoutIncome(payid, loginids) {
            $.ajax({
                type: "POST",
                url: "../BOA/payoutreport.asmx/getPayoutStatement",
                data: "{Loginid:'" + loginids + "',payid:'" + payid + "'}",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: BindListPayoutstatement,
                error: function (xhr, status, error) {

                }
            });
        }

        function BindListPayoutstatement(msg) {
            debugger;
            var table = '';
            var jsonData = msg.d;

            if (jsonData.length > 0) {
                document.getElementById("lblname").innerHTML = jsonData[0].Name;
                document.getElementById("lbluname").innerHTML = jsonData[0].Loginid;
                document.getElementById("lbladdress").innerHTML = jsonData[0].Address;
                document.getElementById("lblcity").innerHTML = jsonData[0].ocity;
                document.getElementById("lbldistrict").innerHTML = jsonData[0].district;
                document.getElementById("lblstate").innerHTML = jsonData[0].ostate;
                document.getElementById("lblpincode").innerHTML = jsonData[0].pinCode;
                document.getElementById("lblLandMark").innerHTML = jsonData[0].LandMark;
                document.getElementById("lblLeftBAckF").innerHTML = jsonData[0].bfLeft;
                document.getElementById("lblLeftcurrent").innerHTML = jsonData[0].currentLeft;
                document.getElementById("lblleftTotal").innerHTML = jsonData[0].totalLeft;
                document.getElementById("lblMatched").innerHTML = jsonData[0].matched;
                document.getElementById("lblPaidPV").innerHTML = jsonData[0].paidPV;
                document.getElementById("lblFlushPV").innerHTML = jsonData[0].flushPV;
                document.getElementById("lblcarryfarL").innerHTML = jsonData[0].cfLeft;
                document.getElementById("lblRightBackFar").innerHTML = jsonData[0].bfRight;
                document.getElementById("lblroghtCurrent").innerHTML = jsonData[0].currentRight;
                document.getElementById("lblrighttotal").innerHTML = jsonData[0].totalRight;
                document.getElementById("lblcarryFar").innerHTML = jsonData[0].cfRight;
                document.getElementById("lblmatching").innerHTML = jsonData[0].pvIncome;
                document.getElementById("lbltdsrate").innerHTML = jsonData[0].TDSRate;

                document.getElementById("lbltotaltdsAmt").innerHTML = jsonData[0].totaltdsAmt;
                document.getElementById("lblbillionaryClub").innerHTML = jsonData[0].MatrixPoolIncome;
                document.getElementById("lblhandlingRate").innerHTML = jsonData[0].HCRate;
                document.getElementById("lblpayid").innerHTML = jsonData[0].payid;
                //-------paymentdatail-----------------------
                document.getElementById("lbltds").innerHTML = jsonData[0].TDSAmount;
                document.getElementById("lbltotalincome").innerHTML = jsonData[0].totalIncome;

                document.getElementById("lblsinlegincome").innerHTML = jsonData[0].singleIncome;
                document.getElementById("lblbillionaryClub").innerHTML = jsonData[0].MatrixPoolIncome;
                document.getElementById("lblhandling").innerHTML = jsonData[0].HCAmount;

                //document.getElementById("lbllevelincome").innerHTML = jsonData[0].Directorbonus;
                document.getElementById("lblsinglelegded").innerHTML = jsonData[0].singleDeduction;
                document.getElementById("lblUplineIncome").innerHTML = jsonData[0].levelIncome;

                document.getElementById("lblfrom").innerHTML = jsonData[0].payFrom;
                document.getElementById("lblto").innerHTML = jsonData[0].payTo;
                document.getElementById("lblNEtincomeinword").innerHTML = jsonData[0].ValueInWord;

                document.getElementById("lbltotetdeduction").innerHTML = jsonData[0].TotDeduction;
                document.getElementById("lblnetincome").innerHTML = jsonData[0].NetIncome;
                document.getElementById("lblmobileno").innerHTML = jsonData[0].mobile;
                //document.getElementById("lbllebelincome").innerHTML = jsonData[0].Directorbonus;
                //document.getElementById("lblSPincome").innerHTML = jsonData[0].totalDirectBinaryIncome;

                //  document.getElementById("lblTotalFund").innerHTML = jsonData[0].UplineBonusFund;
                // document.getElementById("lblActiveMember").innerHTML = jsonData[0].noOfActiveMember;
                //document.getElementById("lblperformancebonus").innerHTML = jsonData[0].PerformanceBonus;

                //document.getElementById("lblbmoincome").innerHTML = jsonData[0].bmoincome;
                // document.getElementById("lbonus").innerHTML = jsonData[0].leadreshipincome;
                //document.getElementById("lblcarfund").innerHTML = jsonData[0].carfund;
                //document.getElementById("lblhousefund").innerHTML = jsonData[0].housefund;

            }
            $('#progressdiv').html("");

        }
        function callPrint() {
            w = window.open("payoutstatement.html?name=Payout Statement", "", "location=0,status=1,scrollbars=1,width=1000,height=650");
            w.moveTo(0, 0);
        }
    </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">
    <!-- Top Bar -->
    <header class="side-header light-skin opened-menu">
        <div class="admin-details">
            <span>
                <img src="images/resource/admin.jpg" alt="" /></span>
            <h3>John doe</h3>
            <i>Web CODER</i>
            <h5 class="admin-status online">Online</h5>
        </div>
        <div class="menu-scroll">
            <div class="side-menus">
                <span>MAIN LINKS</span>
                <nav>
                    <ul>
                        <li class=" menu-item-has-children active"><a href="#"><i class="la la-dashboard"></i><span class="menu-title">Dashboard</span></a></li>
                        <li class=" menu-item-has-children"><a href="#"><i class="la la-shopping-cart"></i><span class="menu-title">Shopping</span></a>
                            <ul>
                                <li><a href="#">Order Now</a> </li>
                                <li><a href="#">Purchased List</a> </li>
                                <li><a href="#">Delivery Report</a> </li>
                            </ul>
                        </li>
                        <li class=" menu-item-has-children"><a href="#"><i class="la la-user"></i><span class="menu-title">Profile Manager</span></a>
                            <ul>
                                <li><a href="#">Sponsor New </a></li>
                                <li><a href="#">View Profile </a></li>
                                <li><a href="#">Edit Profile</a></li>
                                <li><a href="#">Welcome Letter</a></li>
                            </ul>
                        </li>
                        <li class=" menu-item-has-children"><a href="#"><i class="la la-sitemap"></i><span class="menu-title">Genealogy</span></a>
                            <ul>
                                <li><a href="#">Personal Tree</a></li>
                                <li><a href="#">Sponsor List</a></li>
                                <li><a href="#">Total Team</a></li>
                            </ul>
                        </li>
                        <li class=" menu-item-has-children"><a href="#"><i class="la la-signal"></i><span class="menu-title">Board Report</span></a>
                            <ul>
                                <li><a href="#">Personal Board</a></li>
                            </ul>
                        </li>
                        <li class=" menu-item-has-children"><a href="#"><i class="la la-money"></i><span class="menu-title">Transaction History</span></a>
                            <ul>
                                <li><a href="#">Payout Request</a></li>
                                <li><a href="#">Transaction History</a></li>
                            </ul>
                        </li>
                        <li class=" menu-item-has-children"><a href="#"><i class="la la-google-wallet"></i><span class="menu-title">Wallet</span></a>
                            <ul>
                                <li><a href="#">E-wallet</a></li>
                                <li><a href="#">C-wallet</a></li>
                                <li><a href="#">Report</a></li>
                            </ul>
                        </li>
                        <li class=" menu-item-has-children"><a href="#"><i class="la la-envelope"></i><span class="menu-title">Message Center</span></a>
                            <ul>
                                <li><a href="#">Inbox</a></li>
                                <li><a href="#">Compose </a></li>
                                <li><a href="#">Sent </a></li>
                            </ul>
                        </li>
                        <li class=" menu-item-has-children"><a href="#"><i class="la la-phone"></i><span class="menu-title">Support Center</span></a></li>
                    </ul>
                </nav>
            </div>
        </div>
        <!-- Menu Scroll -->
    </header>

    VP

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
                            <h3 class="page-title">Payout Statement <small></small>
                            </h3>
                            <ul class="breadcrumb">
                                <li><a href="Default.aspx"><i class="icon-home"></i></a><span class="divider">&nbsp;</span>
                                </li>
                                <li><a href="#">Financial Manager</a><span class="divider">&nbsp;</span></li>
                                <li><a href="DispatchForm.aspx">Payout Statement</a><span class="divider-last">&nbsp;</span></li>
                                <li class="pull-right search-wrap">
                                    <div class="search-input-area">
                                        <input id="Quick_member_Serch" class="search-query" placeholder="Quick Member Search"
                                            type="text">
                                        <i class="icon-search" id="btn_QuickMemberSearch"></i>
                                    </div>
                                </li>
                            </ul>
                        </div>
                    </div>
                    <!-- END PAGE HEADER-->
                    <!-- BEGIN PAGE CONTENT-->
                    <!-- BEGIN FORM-->
                    <div class="form-horizontal">
                        <!-- EVOUCHER DETAILS -->
                        <div class="row-fluid">
                            <div class="span12">
                                <div class="widget">
                                    <div class="widget-title">
                                        <h4></h4>
                                        <span class="tools"><a id="ctl00_ContentPlaceHolder1_hpPrint" href="#" onclick="return callPrint();" target="_blank" style="display: inline-block; width: 25px;">
                                            <img src="../images/print.png" height="10px" alt="Print" style="border-width: 0px;"></a>
                                            <a href="javascript:;" id="A1" class="icon-chevron-down"></a>
                                        </span>
                                    </div>
                                    <div class="widget-body">
                                        <div class="widget-body  form-horizontal">
                                            <div id="progressdiv">
                                            </div>
                                            <table class="table table-hover" style="border: 1px solid #19488E;" id="printT">
                                                <thead>

                                                    <tr>
                                                        <td colspan="3" style="text-align: left; padding-right: 10px;">
                                                            <div style="width: 100%; vertical-align: middle; text-align: left;">
                                                                <img src="images/logo.png" alt="" width="250px" style="margin-top: 10px;" />
                                                            </div>
                                                            <br clear="all" />
                                                        </td>
                                                    </tr>
                                                    <tr>
                                                        <td colspan="3" style="text-align: center; vertical-align: middle">

                                                            <div class="ps" style="width: 100%; font-weight: bold; vertical-align: middle; font-size: 18px; text-decoration: underline;">
                                                                Payout Statement
                                                            </div>
                                                        </td>
                                                    </tr>
                                                    <tr>
                                                        <td colspan="3" style="text-align: left; width: 500px; vertical-align: middle">
                                                            <span style="font-weight: bold">WP No :</span>
                                                            <label id="lblpayid" style="display: inline;"></label>

                                                            <span style="display: inline; font-weight: bold"></span>(<label id="lblfrom" style="display: inline"></label>
                                                            <span style="display: inline; font-weight: bold">To </span>
                                                            <label id="lblto" style="display: inline"></label>
                                                            )
                                                    <br clear="all" />
                                                        </td>
                                                    </tr>
                                                    <tr>
                                                        <th colspan="3">
                                                            <div class="widget-title" style="height: 30px; padding-top: 10px; padding-left: 20px; font-size: 14px; font-weight: 700;">
                                                                Personal Details
                                                            </div>
                                                        </th>
                                                    </tr>
                                                </thead>
                                                <tbody>
                                                    <tr>
                                                        <td colspan="3" style="text-align: left; padding-left: 10px; width: 130px; border-top: none;">
                                                            <table style="border: none; width: 100%" class="space">
                                                                <tr>
                                                                    <td style="font-weight: 700; text-align: left; border: none">Name </td>
                                                                    <td style="border: none; font-weight: 700">:</td>
                                                                    <td style="text-align: left; border: none">
                                                                        <label id="lblname" style="display: inline"></label>
                                                                    </td>
                                                                </tr>
                                                                <tr>
                                                                    <td style="font-weight: 700; text-align: left; border: none"><span style="display: inline">User Name</span> </td>
                                                                    <td style="border: none; font-weight: 700">:</td>
                                                                    <td style="text-align: left; border: none">
                                                                        <label id="lbluname" style="display: inline"></label>
                                                                    </td>
                                                                </tr>
                                                                <tr>
                                                                    <td style="font-weight: 700; text-align: left; border: none">Address </td>
                                                                    <td style="border: none; font-weight: 700">:</td>
                                                                    <td style="text-align: left; border: none">
                                                                        <label id="lbladdress" style="display: inline"></label>
                                                                        <span style="display: inline; font-weight: 500">Land Mark:</span>
                                                                        <label id="lblLandMark" style="display: inline"></label>
                                                                        <br>
                                                                    </td>
                                                                </tr>
                                                                <td style="font-weight: 700; text-align: left; border: none"></td>
                                                                <td style="border: none; font-weight: 700"></td>
                                                                <td style="text-align: left; border: none">
                                                                    <span style="display: inline; font-weight: 500">City: </span>
                                                                    <label id="lblcity" style="display: inline"></label>
                                                                    , <span style="display: inline; font-weight: 500">District: </span>
                                                                    <label id="lbldistrict" style="display: inline"></label>
                                                                    , <span style="display: inline; font-weight: 500">State: </span>
                                                                    <label id="lblstate" style="display: inline"></label>
                                                                    -
                                                    <label id="lblpincode" style="display: inline"></label>
                                                                </td>
                                                    </tr>
                                                    <tr>
                                                        <td style="font-weight: 700; text-align: left; border: none">Mobile No </td>
                                                        <td style="border: none; font-weight: 700">:</td>
                                                        <td style="text-align: left; border: none">+91<label id="lblmobileno" style="display: inline">   </label>
                                                        </td>
                                                    </tr>
                                            </table>
                                            </td>
                                        </tr>

                                        <tr>
                                            <td colspan="3" style="text-align: left; padding-left: 10px;">
                                                <table width="100%" rules="all" style="border: 1px solid black">
                                                    <tr style="text-align: center; background: #D3D3D3; font-size: 14px; font-weight: 700;">
                                                        <th></th>
                                                        <th style="text-align: center">B/F
                                                            PV</th>
                                                        <th style="text-align: center">Current
                                                            PV</th>
                                                        <th style="text-align: center">Total
                                                            PV</th>
                                                        <th style="text-align: center">Matched
                                                            PV</th>
                                                        <th style="text-align: center">Paid PV</th>
                                                        <th style="text-align: center">Flush PV</th>
                                                        <th style="text-align: center">C/F
                                                            PV</th>
                                                    </tr>
                                                    <tr>
                                                        <td>Group A</td>
                                                        <td style="vertical-align: middle; text-align: right; padding-right: 30px">
                                                            <label id="lblLeftBAckF">
                                                            </label>
                                                        </td>
                                                        <td style="vertical-align: middle; text-align: right; padding-right: 30px">
                                                            <label id="lblLeftcurrent"></label>
                                                        </td>
                                                        <td style="vertical-align: middle; text-align: right; padding-right: 30px">
                                                            <label id="lblleftTotal">
                                                            </label>
                                                        </td>
                                                        <td rowspan="2" style="vertical-align: middle; text-align: right; padding-right: 30px">
                                                            <label id="lblMatched">
                                                            </label>
                                                        </td>
                                                        <td rowspan="2" style="vertical-align: middle; text-align: right; padding-right: 30px">
                                                            <label id="lblPaidPV">
                                                            </label>
                                                        </td>
                                                        <td rowspan="2" style="vertical-align: middle; text-align: right; padding-right: 30px">
                                                            <label id="lblFlushPV">
                                                            </label>
                                                        </td>
                                                        <td style="vertical-align: middle; text-align: right; padding-right: 30px">
                                                            <label id="lblcarryfarL">
                                                            </label>
                                                        </td>
                                                    </tr>
                                                    <tr>
                                                        <td>Group B</td>
                                                        <td style="vertical-align: middle; text-align: right; padding-right: 30px">
                                                            <label id="lblRightBackFar">
                                                            </label>
                                                        </td>
                                                        <td style="vertical-align: middle; text-align: right; padding-right: 30px">
                                                            <label id="lblroghtCurrent">
                                                            </label>
                                                        </td>
                                                        <td style="vertical-align: middle; text-align: right; padding-right: 30px">
                                                            <label id="lblrighttotal">
                                                            </label>
                                                        </td>
                                                        <td style="vertical-align: middle; text-align: right; padding-right: 30px">
                                                            <label id="lblcarryFar">
                                                            </label>
                                                        </td>
                                                    </tr>
                                                </table>
                                            </td>
                                        </tr>
                                            <tr>
                                                <td colspan="3" style="height: 10px">&nbsp;</td>
                                            </tr>
                                            <tr>
                                                <td colspan="3" style="padding-bottom: 20px">

                                                    <table width="100%" rules="all" style="border: 1px solid black">
                                                        <tr style="text-align: center; background: #D3D3D3; font-size: 14px; font-weight: 700;">
                                                            <th colspan="3" style="text-align: left; padding-left: 5px">Income
                                                            </th>
                                                            <th colspan="3" style="text-align: left; padding-left: 5px">Deduction
                                                            </th>
                                                        </tr>
                                                        <tr>
                                                            <td>BV Matching Income
                                                            </td>
                                                            <td style="width: 5px">:
                                                            </td>
                                                            <td style="vertical-align: middle; text-align: right; padding-right: 10px">
                                                                <label id="lblmatching">
                                                                </label>
                                                            </td>
                                                            <td style="width: 170px; text-align: left; padding-left: 5px">TDS @(
                                                        <label id="lbltdsrate" style="display: inline;"></label>
                                                                %) of
                                                                <label id="lbltotaltdsAmt" style="display: inline;"></label>
                                                            </td>
                                                            <td style="width: 5px">:
                                                            </td>
                                                            <td style="vertical-align: middle; text-align: right; padding-right: 10px">
                                                                <label id="lbltds">
                                                                </label>
                                                            </td>
                                                        </tr>
                                                        <tr>

                                                            <td style="text-align: left; padding-left: 5px">Billionary Club
                                                            </td>
                                                            <td style="width: 5px">:
                                                            </td>
                                                            <td style="vertical-align: middle; text-align: right; padding-right: 10px">
                                                                <label id="lblbillionaryClub">
                                                                </label>
                                                            </td>

                                                            <td style="text-align: left; padding-left: 5px">Handling (
                                                        <label id="lblhandlingRate" style="display: inline"></label>
                                                                %)
                                                            </td>
                                                            <td style="width: 5px">:
                                                            </td>
                                                            <td style="vertical-align: middle; text-align: right; padding-right: 10px">
                                                                <label id="lblhandling">
                                                                </label>
                                                            </td>
                                                        </tr>

                                                        <tr style="display: none;">

                                                            <td style="text-align: left; padding-left: 5px">Downline Matching Royalty
                                                            </td>
                                                            <td style="width: 5px">:
                                                            </td>
                                                            <td style="vertical-align: middle; text-align: right; padding-right: 10px">
                                                                <label id="lblsinlegincome">
                                                                </label>
                                                            </td>
                                                            <td style="text-align: left; padding-left: 5px"></td>
                                                            <td style="width: 5px"></td>
                                                            <td style="vertical-align: middle; text-align: right; padding-right: 10px">
                                                                <label id="lblsinglelegded">
                                                                </label>
                                                            </td>
                                                        </tr>
                                                        <tr style="display: none;">
                                                            <td style="text-align: left; padding-left: 5px">Single Leg Royalty
                                                            </td>
                                                            <td style="width: 5px">:
                                                            </td>
                                                            <td style="vertical-align: middle; text-align: right; padding-right: 10px">
                                                                <label id="lblUplineIncome">
                                                                </label>
                                                            </td>
                                                            <%--  <td colspan="3" style="text-align: left; padding-left: 5px; display:none">&nbsp;
                                                            Fund :
                                                        <label id="lblTotalFund" style="width: 100px"></label>
                                                        , Active Members:
                                                        <label id="lblActiveMember" style="width: 100px"></label>
                                                    </td>--%>
                                                        </tr>
                                                        <%--   <tr>
                                                    <td style="text-align: left; padding-left: 5px">Direct Sponsoring Income
                                                    </td>
                                                    <td style="width: 5px">:
                                                    </td>
                                                    <td style="vertical-align: middle; text-align: right; padding-right: 10px;">

                                                        <label id="lbllebelincome">
                                                        </label>
                                                    </td>
                                                    <td colspan="3" style="text-align: left; padding-left: 5px">
                                                        <label id="lblSPincome" style="width: 100px">
                                                        </label>
                                                        @10%</td>
                                                </tr>--%>
                                                        <%-- <tr>
                                                    <td style="text-align: left; padding-left: 5px">Retail Profit</td>
                                                    <td style="width: 5px">&nbsp;:</td>
                                                    <td style="vertical-align: middle; text-align: right; padding-right: 10px;">0.00
                                                            &nbsp;</td>
                                                    <td style="text-align: left; padding-left: 5px"></td>
                                                    <td style="width: 5px"></td>
                                                    <td style="vertical-align: middle; text-align: right; padding-right: 10px"></td>
                                                </tr>--%>
                                                        <%-- <tr>
                                                    <td style="text-align: left; padding-left: 5px">Performance Bonus</td>
                                                    <td style="width: 5px">&nbsp;:</td>
                                                    <td style="vertical-align: middle; text-align: right; padding-right: 10px;">
                                                        <label id="lblperformancebonus">
                                                        </label>
                                                    </td>
                                                    <td style="text-align: left; padding-left: 5px"></td>
                                                    <td style="width: 5px"></td>
                                                    <td style="vertical-align: middle; text-align: right; padding-right: 10px"></td>
                                                </tr>--%>

                                                        <%-- <tr>
                                                    <td style="text-align: left; padding-left: 5px">Check Match Bonus</td>
                                                    <td style="width: 5px">&nbsp;:</td>
                                                    <td style="vertical-align: middle; text-align: right; padding-right: 10px;">0.00
                                                            &nbsp;</td>
                                                    <td style="text-align: left; padding-left: 5px"></td>
                                                    <td style="width: 5px"></td>
                                                    <td style="vertical-align: middle; text-align: right; padding-right: 10px"></td>
                                                </tr>--%>
                                                        <%--   <tr>
                                                    <td style="text-align: left; padding-left: 5px">&nbsp;Leadership Bonus</td>
                                                    <td style="width: 5px">&nbsp;:</td>
                                                    <td style="vertical-align: middle; text-align: right; padding-right: 10px;"><label id="lbonus">
                                                        </label></td>
                                                    <td style="text-align: left; padding-left: 5px"></td>
                                                    <td style="width: 5px"></td>
                                                    <td style="vertical-align: middle; text-align: right; padding-right: 10px"></td>
                                                </tr>--%>

                                                        <%-- <tr>
                                                    <td style="text-align: left; padding-left: 5px">BMO</td>
                                                    <td style="width: 5px">&nbsp;:</td>
                                                    <td style="vertical-align: middle; text-align: right; padding-right: 10px;">
                                                        <label id="lblbmoincome">
                                                        </label></td>
                                                    <td style="text-align: left; padding-left: 5px"></td>
                                                    <td style="width: 5px"></td>
                                                    <td style="vertical-align: middle; text-align: right; padding-right: 10px"></td>
                                                </tr>--%>
                                                        <%--<tr>
                                                    <td style="text-align: left; padding-left: 5px">House Fund (Locked)</td>
                                                    <td style="width: 5px">&nbsp;:</td>
                                                    <td style="vertical-align: middle; text-align: right; padding-right: 10px;"><label id="lblhousefund">
                                                        </label></td>
                                                    <td style="text-align: left; padding-left: 5px"></td>
                                                    <td style="width: 5px"></td>
                                                    <td style="vertical-align: middle; text-align: right; padding-right: 10px"></td>
                                                </tr>--%>
                                                        <%-- <tr>
                                                    <td style="text-align: left; padding-left: 5px">Car Fund (Locked)</td>
                                                    <td style="width: 5px">&nbsp;:</td>
                                                    <td style="vertical-align: middle; text-align: right; padding-right: 10px;"><label id="lblcarfund">
                                                        </label></td>
                                                    <td style="text-align: left; padding-left: 5px"></td>
                                                    <td style="width: 5px"></td>
                                                    <td style="vertical-align: middle; text-align: right; padding-right: 10px"></td>
                                                </tr>--%>
                                                        <%--   <tr>
                                                    <td style="text-align: left; padding-left: 5px">Education Fund</td>
                                                    <td style="width: 5px">&nbsp;:</td>
                                                    <td style="vertical-align: middle; text-align: right; padding-right: 10px;">0.00</td>
                                                    <td style="text-align: left; padding-left: 5px"></td>
                                                    <td style="width: 5px"></td>
                                                    <td style="vertical-align: middle; text-align: right; padding-right: 10px"></td>
                                                </tr>--%>
                                                        <%--  <tr>
                                                    <td style="text-align: left; padding-left: 5px">Tour & Travel Fund</td>
                                                    <td style="width: 5px">&nbsp;:</td>
                                                    <td style="vertical-align: middle; text-align: right; padding-right: 10px;">0.00</td>
                                                    <td style="text-align: left; padding-left: 5px"></td>
                                                    <td style="width: 5px"></td>
                                                    <td style="vertical-align: middle; text-align: right; padding-right: 10px"></td>
                                                </tr>--%>
                                                        <%-- <tr>
                                                    <td style="text-align: left; padding-left: 5px">Royalty</td>
                                                    <td style="width: 5px">&nbsp;:</td>
                                                    <td style="vertical-align: middle; text-align: right; padding-right: 10px;">0.00</td>
                                                    <td style="text-align: left; padding-left: 5px"></td>
                                                    <td style="width: 5px"></td>
                                                    <td style="vertical-align: middle; text-align: right; padding-right: 10px"></td>
                                                </tr>--%>

                                                        <tr>
                                                            <td style="text-align: left; padding-left: 5px">Total Income
                                                            </td>
                                                            <td style="width: 5px">:
                                                            </td>
                                                            <td style="vertical-align: middle; text-align: right; padding-right: 10px">
                                                                <label id="lbltotalincome">
                                                                </label>
                                                            </td>
                                                            <td style="text-align: left; padding-left: 5px">Total Deduction
                                                            </td>
                                                            <td style="width: 5px">:
                                                            </td>
                                                            <td style="vertical-align: middle; text-align: right; padding-right: 10px">
                                                                <label id="lbltotetdeduction">
                                                                </label>
                                                            </td>
                                                        </tr>
                                                        <tr style="font-size: 14px; font-weight: 700;">
                                                            <td colspan="3" style="text-align: right; padding-left: 5px">Net Income :
                                                            </td>

                                                            <td colspan="3" style="vertical-align: middle; text-align: right; padding-right: 10px; font-weight: 500">
                                                                <label id="lblnetincome" style="font-weight: 700;">
                                                                </label>
                                                            </td>
                                                        </tr>
                                                        <tr style="font-size: 14px; font-weight: 700;">
                                                            <td colspan="3" style="text-align: right; padding-left: 5px">In Word :
                                                            </td>

                                                            <td colspan="3" style="vertical-align: middle; text-align: right; padding-right: 10px;">
                                                                <label id="lblNEtincomeinword" style="font-weight: 700;">
                                                                </label>
                                                            </td>
                                                        </tr>
                                                    </table>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td colspan="3" style="height: 10px">&nbsp;</td>
                                            </tr>
                                            </tbody>
                                </table>
                                        </div>
                                    </div>
                                </div>
                            </div>
                            <!-- END Enter Evoucher -->
                            <br clear="all">

                            <div id="error_Div2" runat="server">
                            </div>
                            <div id="error_bal">
                            </div>
                        </div>
                    </div>
                    <!-- END PAGE CONTAINER-->
                </div>
            </div>
        </div>
</asp:Content>
