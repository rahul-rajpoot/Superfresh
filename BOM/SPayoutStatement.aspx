<%@ Page Title="" Language="C#" MasterPageFile="~/BOM/newMaster.master" AutoEventWireup="true" EnableEventValidation="false" CodeFile="Spayoutstatement.aspx.cs" Inherits="BOM_newSpayoutstatement" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server">
      <script type="text/javascript">

          $(window).load(function () {
              $('.is-shown16').addClass('active');
              $('.nav-item').removeClass('active');
          });

</script>
    <script type="text/javascript">
        var regno = 0;
        jQuery(document).ready(function () {
            getYearMonth('0');
            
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
            $("#<%=ddYear.ClientID%>").html(table);
            $("#<%=ddYear.ClientID%>").val(yearss);
            getMonth(yearss);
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
            var table = '<option  value="-1" >--Select Cutoff-Month--</option>';
            var jsonData = msg.d;
            for (var iCount = 0; iCount < jsonData.length; iCount++) {
                table += '<option value=' + jsonData[iCount].MonthID + '>' + jsonData[iCount].Year + '</option>';
            }
            maxpayid = parseInt(jsonData.length) + 1
            table += '<option value=' + maxpayid + '>Current Month</option>';
            $("#<%=ddmonth.ClientID%>").html(table);
            $("#<%=ddmonth.ClientID%>").val((- 1));

            getPayoutIncome((maxpayid - 1), regno);
        }

        function FilterListProductOrder() {
            var YearValue = $("#<%=ddYear.ClientID%>").val();
            var payid = $("#<%=ddmonth.ClientID%>").val();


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

                ///************add billanior club**************//////
                document.getElementById("lblBillionaire").innerHTML = jsonData[0].MatrixPoolIncome;
                ///************add billanior club end**************//////
                document.getElementById("lblmatching").innerHTML = jsonData[0].pvIncome;
                document.getElementById("lbltdsrate").innerHTML = jsonData[0].TDSRate;
                document.getElementById("lblhandlingRate").innerHTML = jsonData[0].HCRate;
                document.getElementById("lblpayid").innerHTML = jsonData[0].payid;
                //-------paymentdatail 
                document.getElementById("lbltds").innerHTML = jsonData[0].TDSAmount;

                document.getElementById("lbltotaltdsAmt").innerHTML = jsonData[0].totaltdsAmt;

                document.getElementById("lblsinlegincome").innerHTML = jsonData[0].singleIncome;
                document.getElementById("lblhandling").innerHTML = jsonData[0].HCAmount;

                // ----   document.getElementById("lbllevelincome").innerHTML = jsonData[0].Directorbonus;
                document.getElementById("lblsinglelegded").innerHTML = jsonData[0].singleDeduction;
                document.getElementById("lblUplineIncome").innerHTML = jsonData[0].levelIncome;

                document.getElementById("lblfrom").innerHTML = jsonData[0].payFrom;
                document.getElementById("lblto").innerHTML = jsonData[0].payTo;
                document.getElementById("lblNEtincomeinword").innerHTML = jsonData[0].ValueInWord;
                document.getElementById("lbltotalincome").innerHTML = jsonData[0].TotIncome;
                document.getElementById("lbltotetdeduction").innerHTML = jsonData[0].TotDeduction;
                document.getElementById("lblnetincome").innerHTML = jsonData[0].NetIncome;
                document.getElementById("lblmobileno").innerHTML = jsonData[0].mobile;
                //document.getElementById("lbllebelincome").innerHTML = jsonData[0].Directorbonus;
                //document.getElementById("lblSPincome").innerHTML = jsonData[0].totalDirectBinaryIncome;

                //document.getElementById("lblTotalFund").innerHTML = jsonData[0].UplineBonusFund;
                //document.getElementById("lblActiveMember").innerHTML = jsonData[0].noOfActiveMember;
                //document.getElementById("lblperformance").innerHTML = jsonData[0].PerformanceBonus;
                //document.getElementById("lblbmoincome").innerHTML = jsonData[0].bmoincome;
                //document.getElementById("lbonus").innerHTML = jsonData[0].leadreshipincome;
                //document.getElementById("lblcarfund").innerHTML = jsonData[0].carfund;
                //document.getElementById("lblhousefund").innerHTML = jsonData[0].housefund;
            }
            $('#progressdiv').html("");


        }
        function callPrint() {
            w = window.open("payoutstatement.html?name=Payout Statement", "", "location=0,status=1,scrollbars=1,width=1000,height=650");
            w.moveTo(0, 0);
        }





        //_______________________________________________ Print _________________________________________

        function callPrint() {
            w = window.open("printwelcome.htm?name=E-pin List", "", "location=0,status=1,scrollbars=1,width=1300,height=650");
            w.moveTo(0, 0);
        }

        //________________________________________________Cancel   _________________________________
    </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">

    <div class="app-content content">
  <div class="content-wrapper">

     <div class="content-header row">
                <div class="content-header-left col-md-8 col-12 mb-2 breadcrumb-new">
                    <h3 class="content-header-title mb-0 d-inline-block">Payout Statement </h3>
                    <div class="row breadcrumbs-top d-inline-block">
                        <div class="breadcrumb-wrapper col-12">
                            <ol class="breadcrumb">
                                <li class="breadcrumb-item"><a href="#">Financial Report</a> </li>
                                <li class="breadcrumb-item active">Payout Statement </li>
                            </ol>
                        </div>
                    </div>
                </div>
            </div>
    <div class="content-header row"> </div>

          <div class="content-header row"> </div>
    <div class="content-body"><!-- eCommerce statistic --> 


    <div class="row match-height">
        <div class="col-xl-12 col-lg-12">
            <div class="card">
                <div class="card-header">
                    <h4 class="card-title"><i class="la la-filter"></i> Filter</h4>
                    <a class="heading-elements-toggle"><i class="la la-ellipsis-v font-medium-3"></i></a>
                    <div class="heading-elements">
                        <ul class="list-inline mb-0">
                            <li><a data-action="collapse"><i class="ft-minus"></i></a></li>
                            <li><a data-action="reload"><i class="ft-rotate-cw"></i></a></li>
                            <li><a data-action="expand"><i class="ft-maximize"></i></a></li>
                            <li><a data-action="close"><i class="ft-x"></i></a></li>
                        </ul>
                    </div>
                </div>
                <div class="card-content collpase show">
                    <div class="card-body card-bodyother">
                        <form class="form">
                            <div class="form-body">
                                <div class="row">
                                    <div class="col-sm-4">
                                        <div class="form-group col-12 mb-2">
                                            <label>Year</label>
                                            <select data-placeholder="-- Year --" id="ddYear" class="form-control"
                                                runat="server" onchange="getMonth(this.value);">
                                            </select>
                                        </div>
                                    </div>
                                    <div class="col-sm-4">

                                        <div class="form-group col-12 mb-2">
                                            <label for="donationinput1">Generated Date</label>
                                                <select data-placeholder="-- Month --" id="ddmonth" class="form-control" runat="server">
                                                </select>
                                            
                                            <div class="span12" style="text-align: center;">
                                                <div id="Div1" class="span6">
                                                </div>
                                            </div>
                                            <div class="span12" style="text-align: center;">
                                                <div id="progressdiv" class="span6">
                                                </div>
                                            </div>
                                        </div>
                                    </div>

                                    <div class="col-sm-4">
                                        <label class="w-100"> &nbsp; &nbsp; &nbsp; &nbsp; </label>
 <button type="button" class="btn btn-success btn-min-width box-shadow-2 mr-1 mb-1" data-original-title="" title="" onclick="return FilterListProductOrder();">
                                    <i class="ft-filter"></i> Filter</button>
                                <button class="btn btn-danger btn-min-width box-shadow-2 mr-1 mb-1" onclick="return Reset();" id="Button1" type="submit"><i class="la la-close"></i> Cancel</button>

                                    </div>
                                </div>
                            </div>

                           
                        </form>
                    </div>
                </div>
            </div>
        </div>
        <div class="col-md-12 order-md-1">
            <div class="card">
                <div class="card-head">
                    <div class="card-header">
                        <h4 class="card-title"><i class="ft-file-text"></i> Payout Report</h4>
                        <a class="heading-elements-toggle"><i class="la la-ellipsis-v font-medium-3"></i></a>
                        <div class="heading-elements">
                            <ul class="list-inline mb-0">
                                <li><a data-action="collapse"><i class="ft-minus"></i></a></li>
                                <li><a data-action="reload"><i class="ft-rotate-cw"></i></a></li>
                                <li><a data-action="expand"><i class="ft-maximize"></i></a></li>
                                <li><a data-action="download" onclick="tableToExcel('example', 'KYC-PIN List' , 'ALL LIST of KYC-PIN List ');"><i class="ft-download-cloud"></i></a></li>
                                <li><a data-action="printer" onclick="return callPrint();"><i class="ft-printer"></i></a></li>
                                <li><a data-action="close"><i class="ft-x"></i></a></li>
                            </ul>
                        </div>
                    </div>
                </div>
                <div class="card-content">
                    <div class="card-body card-bodyother">
                        <!-- Invoices List table -->
                        <table class="table table-hover" style="border: 1px solid #d3d3d3;" id="printT">
                            <thead>

                                <tr>
                                    <td colspan="3" style="text-align: left; padding-right: 10px;">
                                        <div style="width: 100%; vertical-align: middle; text-align: center;">
                                            <asp:Image AlternateText="Image Not Found"  ID="logo" runat="server" />
                                            <%--<img src="img/logo.png" alt=""  style="margin-top: 10px;" />--%>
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
                                        <div class="widget-title" style="height: 30px; padding-top: 10px; padding-left: 2px; font-size: 14px; font-weight: 700;">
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
                                    <td style="text-align: left; border: none">+91<label id="lblmobileno" style="display: inline">
                                    </label>
                                    </td>
                                </tr>
                        </table>



                        </td>
                                            
                                        </tr>
                                        
                                        
                                        <tr>
                                            <td colspan="3" style="text-align: left; padding-left: 10px;">
                                                <table width="100%" rules="all" style="border: 1px solid lightgrey">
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
                                                        <td>Leg L</td>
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
                                                        <td>Leg R</td>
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

                                <table width="100%" rules="all" style="border:1px solid lightgrey">
                                    <tr style="text-align: center; background: #D3D3D3; font-size: 14px; font-weight: 700;">
                                        <th colspan="3" style="text-align: left; padding-left: 5px">Income
                                        </th>
                                        <th colspan="3" style="text-align: left; padding-left: 5px">Deduction
                                        </th>
                                    </tr>
                                    <tr>
                                        <%--  <td style="width: 150px; text-align: left; padding-left: 5px">Direct Referral
                                                    </td>
                                                    <td style="width: 5px">:
                                                    </td>
                                                    <td style="vertical-align: middle; text-align: right; padding-right: 10px">
                                                        <label id="lbllevelincome">
                                                        </label>
                                                    </td>--%>
                                        <td>PV Matching Income
                                        </td>
                                        <td style="width: 5px">:
                                        </td>
                                        <td style="vertical-align: middle; text-align: right; padding-right: 10px">
                                            <label id="lblmatching">
                                            </label>
                                        </td>
                                        <td style="width: 170px; text-align: left; padding-left: 5px">TDS @(
                                                        <label id="lbltdsrate" style="display: inline"></label>
                                            %) of
                                                        <label id="lbltotaltdsAmt" style="display: inline"></label>
                                        </td>
                                        <td style="width: 5px">:
                                        </td>
                                        <td style="vertical-align: middle; text-align: right; padding-right: 10px">
                                            <label id="lbltds">
                                            </label>
                                        </td>
                                    </tr>
                                    <tr>
                                        <%--           <td>BV Matching Income
                                                    </td>
                                                    <td style="width: 5px">:
                                                    </td>
                                                    <td style="vertical-align: middle; text-align: right; padding-right: 10px">
                                                        <label id="lblmatching">
                                                        </label>
                                                    </td>--%>
                                        <td style="width: 150px; text-align: left; padding-left: 5px">Billionaire Club
                                        </td>
                                        <td style="width: 5px">:
                                        </td>
                                        <td style="vertical-align: middle; text-align: right; padding-right: 10px">
                                            <label id="lblBillionaire">
                                            </label>
                                        </td>

                                        <td style="text-align: left; padding-left: 5px">Admin Charges (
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
                                        <%-- <td colspan="3" style="text-align: left; padding-left: 5px; display:none">Fund :
                                                        <label id="lblTotalFund" style="width: 100px"></label>
                                                        Active Members:
                                                        <label id="lblActiveMember" style="width: 100px"></label>
                                                    </td>
                                                </tr>
                                                <tr>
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
                                        <%--<tr>
                                                    <td style="text-align: left; padding-left: 5px">Retail Profit</td>
                                                    <td style="width: 5px">&nbsp;:</td>
                                                    <td style="vertical-align: middle; text-align: right; padding-right: 10px;">0.00
                                                            &nbsp;</td>
                                                    <td style="text-align: left; padding-left: 5px"></td>
                                                    <td style="width: 5px"></td>
                                                    <td style="vertical-align: middle; text-align: right; padding-right: 10px"></td>

                                                </tr>
                                                <tr>
                                                    <td style="text-align: left; padding-left: 5px">Performance Bonus</td>
                                                    <td style="width: 5px">&nbsp;:</td>
                                                    <td style="vertical-align: middle; text-align: right; padding-right: 10px;">
                                                        <label id="lblperformance">
                                                        </label>
                                                    </td>
                                                    <td style="text-align: left; padding-left: 5px"></td>
                                                    <td style="width: 5px"></td>
                                                    <td style="vertical-align: middle; text-align: right; padding-right: 10px"></td>

                                                </tr>
                                                <tr>
                                                    <td style="text-align: left; padding-left: 5px">Check Match Bonus</td>
                                                    <td style="width: 5px">&nbsp;:</td>
                                                    <td style="vertical-align: middle; text-align: right; padding-right: 10px;">0.00
                                                            &nbsp;</td>
                                                    <td style="text-align: left; padding-left: 5px"></td>
                                                    <td style="width: 5px"></td>
                                                    <td style="vertical-align: middle; text-align: right; padding-right: 10px"></td>

                                                </tr>
                                                <tr>
                                                    <td style="text-align: left; padding-left: 5px">&nbsp;Leadership Bonus</td>
                                                    <td style="width: 5px">&nbsp;:</td>
                                                    <td style="vertical-align: middle; text-align: right; padding-right: 10px;">
                                                        <label id="lbonus">
                                                        </label>
                                                    </td>
                                                    <td style="text-align: left; padding-left: 5px"></td>
                                                    <td style="width: 5px"></td>
                                                    <td style="vertical-align: middle; text-align: right; padding-right: 10px"></td>


                                                </tr>
                                                <tr>
                                                    <td style="text-align: left; padding-left: 5px">BMO</td>
                                                    <td style="width: 5px">&nbsp;:</td>
                                                    <td style="vertical-align: middle; text-align: right; padding-right: 10px;">
                                                        <label id="lblbmoincome">
                                                        </label>
                                                    </td>
                                                    <td style="text-align: left; padding-left: 5px"></td>
                                                    <td style="width: 5px"></td>
                                                    <td style="vertical-align: middle; text-align: right; padding-right: 10px"></td>

                                                </tr>
                                                <tr>
                                                    <td style="text-align: left; padding-left: 5px">House Fund (Locked)</td>
                                                    <td style="width: 5px">&nbsp;:</td>
                                                    <td style="vertical-align: middle; text-align: right; padding-right: 10px;">
                                                        <label id="lblhousefund">
                                                        </label>
                                                    </td>
                                                    <td style="text-align: left; padding-left: 5px"></td>
                                                    <td style="width: 5px"></td>
                                                    <td style="vertical-align: middle; text-align: right; padding-right: 10px"></td>


                                                </tr>
                                                <tr>
                                                    <td style="text-align: left; padding-left: 5px">Car Fund (Locked)</td>
                                                    <td style="width: 5px">&nbsp;:</td>
                                                    <td style="vertical-align: middle; text-align: right; padding-right: 10px;">
                                                        <label id="lblcarfund">
                                                        </label>
                                                    </td>
                                                    <td style="text-align: left; padding-left: 5px"></td>
                                                    <td style="width: 5px"></td>
                                                    <td style="vertical-align: middle; text-align: right; padding-right: 10px"></td>


                                                </tr>
                                                <tr>
                                                    <td style="text-align: left; padding-left: 5px">Education Fund</td>
                                                    <td style="width: 5px">&nbsp;:</td>
                                                    <td style="vertical-align: middle; text-align: right; padding-right: 10px;">0.00
                                                    </td>
                                                    <td style="text-align: left; padding-left: 5px"></td>
                                                    <td style="width: 5px"></td>
                                                    <td style="vertical-align: middle; text-align: right; padding-right: 10px"></td>


                                                </tr>
                                                <tr>
                                                    <td style="text-align: left; padding-left: 5px">Tour & Travel Fund</td>
                                                    <td style="width: 5px">&nbsp;:</td>
                                                    <td style="vertical-align: middle; text-align: right; padding-right: 10px;">0.00
                                                    </td>
                                                    <td style="text-align: left; padding-left: 5px"></td>
                                                    <td style="width: 5px"></td>
                                                    <td style="vertical-align: middle; text-align: right; padding-right: 10px"></td>


                                                </tr>--%>
                                        <tr style="display: none;">
                                            <td style="text-align: left; padding-left: 5px">Royalty</td>
                                            <td style="width: 5px">&nbsp;:</td>
                                            <td style="vertical-align: middle; text-align: right; padding-right: 10px;">0.00
                                            </td>
                                            <td style="text-align: left; padding-left: 5px"></td>
                                            <td style="width: 5px"></td>
                                            <td style="vertical-align: middle; text-align: right; padding-right: 10px"></td>


                                        </tr>

                                        <tr style="display: none;">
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
        <!--/ Invoices table -->
    </div>
    </div>
</div>
</div>
    <style>
        .table th, .table td {
    padding: 0.75rem;
    vertical-align: top;
    border-top: 1px solid #d3d3d3;
}
    </style>
</asp:Content>
<asp:Content ID="Content3" ContentPlaceHolderID="ContentPlaceHolder2" runat="Server">
</asp:Content>

