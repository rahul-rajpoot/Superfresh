<%@ Page Title="" Language="C#" MasterPageFile="~/BOM/newMaster.master" AutoEventWireup="true" CodeFile="TDSreportM.aspx.cs" Inherits="BOM_newTDSreport" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server">
    <script type="text/javascript">

        var mloginid = '<%= Session["MloginiD"] %>';

        jQuery(document).ready(function () {
            getYearMonth('0');
            getMonth('0');
            if (mloginid != "") {



            }
            else {

            }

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
            var years = 0;
            var table = '<option  value="-1" >--Year--</option>';
            var jsonData = msg.d;
            for (var iCount = 0; iCount < jsonData.length; iCount++) {
                if (iCount == 0) {
                    years = jsonData[iCount].MonthID;
                }


                table += '<option value=' + jsonData[iCount].MonthID + '>' + jsonData[iCount].Year + '</option>';
                year = jsonData[iCount].Year;
            }
            $("#<%=ddYear.ClientID%>").html(table);
            $("#<%=ddYear.ClientID%>").val(years);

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

            //$('#progressdiv').show();
            //$('#progressdiv').html('<img src="../img/progress_loadings.GIF" />');
            setTimeout(function () {
                gettdsReport(mloginid, (maxpayid - 1));
            }, 200);
        }

        function FilterListProductOrder() {
            var YearValue = $("#<%=ddYear.ClientID%>").val();
            var payid = $("#<%=ddmonth.ClientID%>").val();

            $('#progressdiv').show();
            $('#progressdiv').html('<img src="../img/progress_loadings.GIF" />');
            setTimeout(function () {
                gettdsReport(mloginid, payid);
            }, 200);

        }

        //_________________________Bind Member Details______________

        function BindMemberDetails(Result) {
            //  $('#progressbar').html("");
            FillData(Result);
        }


        //________________________________________________Bind Label  _________________________________
        var Regno = 0;
        var fullname = "";

        //_________________________Bind table_________________________
        function gettdsReport(mloginid, payid) {

            $.ajax({
                type: "POST",
                url: "../boa/Payoutreport.asmx/Get_tdsReports",
                data: "{username:'" + mloginid + "',payid:'" + payid + "'}",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: BindActivetionRequest1,
                error: function (xhr, status, error) {

                }

            });
        }
        function BindActivetionRequest1(msg) {

            var table = '';
            var jsonData = msg.d;
            for (var iCount = 0; iCount < jsonData.length; iCount++) {
                var row = '<tr>';
                row += '<td>' + (iCount + 1) + '</td>';
                row += '<td >' + jsonData[iCount].transdate + '</td>';
                row += '<td style="text-align:right" >' + parseFloat(jsonData[iCount].total).toFixed(2) + '</td>';
                row += '<td style="text-align:right" >' + parseFloat(jsonData[iCount].tdsRate).toFixed(2) + '</td>';
                row += '<td style="text-align:right">' + parseFloat(jsonData[iCount].tds).toFixed(2) + '</td>';
                row += '</tr>';
                table += row;
            }
            $('#progressdiv').hide();
            $('#repMsg').html(table);
            $('#example').dataTable().val(table);

        }
        function callPrint() {
            w = window.open("printwelcome.htm?name=TDS Report", "", "location=0,status=1,scrollbars=1,width=1000,height=650");
            w.moveTo(0, 0);
        }
    </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">
    <div class="app-content content">
        <div class="content-wrapper">
            <div class="content-header row">
                <div class="content-header-left col-md-6 col-12 mb-2 breadcrumb-new">
                   <h3 class="content-header-title mb-0 d-inline-block">TDS Report</h3>
                    <div class="row breadcrumbs-top d-inline-block">
                        <div class="breadcrumb-wrapper col-12">
                            <ol class="breadcrumb">
                                <li class="breadcrumb-item"><a href="#">Financial Report </a> </li>
                                <li class="breadcrumb-item active">TDS Report</li>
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
                                                        <label for="donationinput1">Month</label>
                                                        <select data-placeholder="-- Month --" id="ddmonth" class="form-control" runat="server">
                                                        </select>
                                                    </div>
                                                </div>


                                                <div class="col-sm-4">
                                                    <label class="w-100"> &nbsp; &nbsp; &nbsp; &nbsp; </label>
                                                    <button type="button" class="btn btn-success btn-min-width box-shadow-2 mr-1 mb-1" data-original-title="" title="" onclick="return FilterListProductOrder();">
                                                <i class="ft-filter"></i> Apply Filter</button>
                                            <button class="btn btn-danger btn-min-width box-shadow-2 mr-1 mb-1" onclick="return Reset();" id="Button1" type="submit">
<i class="la la-close"></i> Cancel</button>

                                                </div>



                                            </div>
                                        </div>
                                        <div id="progressdiv" style="text-align: center"></div>
                                        <div class="form-actions center">
                                            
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
                                    <h4 class="card-title"><i class="ft-file-text"></i> TDS Report</h4>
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
                                    <div class="table-responsive" id="printT">
                                        <table id="example" class="table table-striped table-bordered" style="width: 100%">
                                            <thead>
                                                <tr role="row">
                                                    <th>#
                                                    </th>
                                                    <th>Cutoff-Month 
                                                    </th>
                                                    <th class="hidden-phone" style="text-align: center">Total Income
                                                    </th>
                                                    <th class="hidden-phone" style="text-align: center">TDS Rate(%)
                                                    </th>
                                                    <th class="hidden-phone" style="text-align: center">TDS Amount (Rs.)
                                                    </th>
                                                </tr>
                                            </thead>
                                            <tbody id="repMsg">
                                            </tbody>
                                            <tfoot>
                                            </tfoot>

                                        </table>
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

