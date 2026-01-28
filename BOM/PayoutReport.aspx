<%@ Page Title="" Language="C#" MasterPageFile="~/BOM/newMaster.master" EnableEventValidation="false" AutoEventWireup="true" CodeFile="Payoutreport.aspx.cs" Inherits="BOM_newPayoutreport" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server">

      <script type="text/javascript">

          $(window).load(function () {
              $('.is-shown15').addClass('active');
              $('.nav-item').removeClass('active');
          });

</script>
    <script type="text/javascript">
        var regno = '';
        var loginid = '<%=  Session["Mloginid"] %>';
        if (loginid == null) {
            window.location = "login.aspx";
        }
        regno = '<%= Session["MaxReg"] %>';


        jQuery(document).ready(function () {
            $("#replink").hide();
            getYearMonth('0');
            
             getPayoutIncome(loginid, '');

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
            $('#progressdiv').show();
            $('#progressdiv').html('<img src="../img/progress_loadings.GIF" />');
            getPayoutIncome(loginid, (maxpayid - 1));
            CheckRep();
        }

        function FilterListProductOrder() {
            var YearValue = $("#<%=ddYear.ClientID%>").val();
            var payid = $("#<%=ddmonth.ClientID%>").val();


            $('#progressdiv').show();
            $('#progressdiv').html('<img src="../img/progress_loadings.GIF" />');
            getPayoutIncome(loginid, payid);
        }

        //_________________________Bind Grid_________________________
        function getPayoutIncome(Loginid, payid) {
            $.ajax({
                type: "POST",
                url: "../BOA/Payoutreport.asmx/getPayoutIncomeMemberWise",
                data: "{Loginid:'" + Loginid + "',payid:'" + payid + "'}",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: BindActivetionRequest1,
                error: function (xhr, status, error) {

                }

            });
        }
        function BindActivetionRequest1(msg) {
            debugger;
            var table = '';
            $('#repMsg').html('');
            var jsonData = msg.d;
            for (var iCount = 0; iCount < jsonData.length; iCount++) {
                var row = '<tr>';
                row += '<td >' + (iCount + 1) + '</td>';
                row += '<td>' + jsonData[iCount].Loginid + '</td>';
                row += '<td style="text-align:right;">' + jsonData[iCount].CFlpv + '</td>';
                row += '<td style="text-align:right;">' + jsonData[iCount].CFRpv + '</td>';
                row += '<td style="text-align:right;">' + jsonData[iCount].llpv + '</td>';
                row += '<td style="text-align:right;">' + jsonData[iCount].rpv + '</td>';
                row += '<td style="text-align:right;">' + jsonData[iCount].APVR + '</td>';
                row += '<td style="text-align:right;">' + jsonData[iCount].BPVR + '</td>';
                row += '<td style="text-align:right;">' + parseFloat(jsonData[iCount].paidpv).toFixed(2) + '</td>';

                row += '<td style="text-align:right;">' + jsonData[iCount].PVIncome + '</td>';                
               // row += '<td style="text-align:right;">' + jsonData[iCount].DirectIncome + '</td>';
               // row += '<td style="text-align:right;">' + jsonData[iCount].MatrixPoolIncome + '</td>';
                row += '<td style="text-align:right;">' + jsonData[iCount].totalincome + '</td>';




                //row += '<td style="text-align:right;">' + jsonData[iCount].DMR + '</td>';
                //row += '<td style="text-align:right;">' + jsonData[iCount].YEPbonus + '</td>';


               // row += '<td style="text-align:right;">' + jsonData[iCount].RepurchaseIncome + '</td>';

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

        function CheckRep() {
            var rep = $("#<%=ddmonth.ClientID%>").val();

            $.ajax({
                type: "POST",
                url: "../BOA/Payoutreport.asmx/CheckRepurchase",
                data: "{Rep:'" + rep + "'}",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: function (r) {
                    if (r.d == 'true') {
                        $("#replink").show();
                    }
                    else {
                        $("#replink").hide();
                    }
                    //window.location.href = Paymentdata.payment_url;
                    // window.location.href = "DepositPayment.aspx?data=" + paymentid + "";
                }
            });

        }

        function redirectRep() {
            window.location.href = "RepurchaseRepoart.aspx?data=" + $("#<%=ddmonth.ClientID%>").val() + "";
        }

        function callPrint() {
            w = window.open("printwelcome.htm?name=E-Voucher List", "", "location=0,status=1,scrollbars=1,width=1000,height=650");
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
                <div class="content-header-left col-md-6 col-12 mb-2 breadcrumb-new">
                    <h3 class="content-header-title mb-0 d-inline-block">Payout Report</h3>
                    <div class="row breadcrumbs-top d-inline-block">
                        <div class="breadcrumb-wrapper col-12">
                            <ol class="breadcrumb">
                                <li class="breadcrumb-item"><a href="#">Financial Report</a> </li>
                                <li class="breadcrumb-item active">Payout Report</li>
                            </ol>
                        </div>
                    </div>
                </div>
            </div>
            <div class="content-header row"></div>
            <div class="content-body">
                <!-- eCommerce statistic -->
                <!-- Basic Horizontal Timeline -->
                <div class="row match-height">
                    <div class="col-xl-12 col-lg-12">
                        <div class="card">
                            <div class="card-header">
                                <h4 class="card-title"><i class="ft-filter"></i> Filter</h4>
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
                                                    <div class="form-group mb-2">
                                                        <label>Year</label>
                                                        <select data-placeholder="-- Year --" id="ddYear" class="form-control" runat="server" onchange="getMonth(this.value);">
                                                        </select>
                                                    </div>
                                                </div>
                                                <div class="col-sm-4">

                                                    <div class="form-group mb-2">
                                                        <label for="donationinput1">Generated Date</label>
                                                     
                                                            <select data-placeholder="-- Month --" id="ddmonth" class="form-control"
                                                                runat="server" onchange="CheckRep();">
                                                            </select>
                                                       
                                                        <div class="form-group" id="replink">
                                                            <a href="#" onclick="redirectRep();">Repurchase Report</a>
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
                                                <i class="la la-check"></i> Submit</button>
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
                                    <div class="table-responsive">
                                        <div class="widget-body" id="printT">
                                        <table id="example" class="table table-striped table-bordered" style="width: 100%">
                                            <thead>
                                                <tr role="row">
                                                    <th rowspan="2">#
                                                    </th>
                                                    <th rowspan="2">Username/UniqueId
                                                    </th>
                                                    <%--  <th rowspan="2" class="hidden-phone">Name
                                            </th>--%>
                                                    <th style="text-align: center;" colspan="2" class="hidden-phone">B/F PV
                                                    </th>
                                                    <th style="text-align: center;" colspan="4" class="hidden-phone">Current PV
                                                    </th>
                                                    <th rowspan="2" class="hidden-phone">Matched PV
                                                    </th>
                                                    <th rowspan="2" class="hidden-phone">Binary Bonus
                                                    </th>
                 <%--                                   <th rowspan="2" class="hidden-phone">Direct Income
                                                    </th>
                                                    <th rowspan="2" class="hidden-phone">Mentor Income
                                                    </th>--%>
                                                    <th rowspan="2" class="hidden-phone">Total Income
                                                    </th>

                                                   <!-- <th style="text-align: center;" colspan="2" class="hidden-phone">Deduction
                                                    </th>-->


                                                   <!-- <th rowspan="2" class="hidden-phone">Payable Income
                                                    </th>-->
                                                </tr>
                                                <tr>
                                                    <th class="hidden-phone">Leg L
                                                    </th>
                                                    <th class="hidden-phone">Leg R
                                                    </th>
                                                    <th class="hidden-phone">Leg-L
                                                    </th>
                                                    <th class="hidden-phone">Leg-R
                                                    </th>
                                                    <th class="hidden-phone">TOTAL Leg-L
                                                    </th>
                                                    <th class="hidden-phone">TOTAL Leg-R
                                                    </th>
                                                    <!--<th class="hidden-phone">TDS
                                                    </th>
                                                    <th class="hidden-phone">Admin Charges
                                                    </th>-->
                                                </tr>

                                            </thead>
                                            <tbody id="repMsg">
                                            </tbody>
                                            <tfoot>
                                            </tfoot>

                                        </table>
                                    </div>
                                        </div>
                                    <!--/ Invoices table -->
                                </div>
                            </div>

                        </div>
                    </div>
                    <!--/ Basic Horizontal Timeline -->

                </div>
            </div>
        </div>
    </div>
    <!-- ////////////////////////////////////////////////////////////////////////////-->

</asp:Content>
<asp:Content ID="Content3" ContentPlaceHolderID="ContentPlaceHolder2" runat="Server">
</asp:Content>

