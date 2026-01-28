<%@ Page Title="" Language="C#" MasterPageFile="~/BOA/AdminMaster.master" AutoEventWireup="true" CodeFile="payoutSummary.aspx.cs" Inherits="BOA_payoutSummary" %>


<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server">
<link rel="stylesheet" type="text/css" href="../assets/gritter/css/jquery.gritter.css" />
    <link rel="stylesheet" type="text/css" href="../assets/uniform/css/uniform.default.css" />
    <link rel="stylesheet" type="text/css" href="../assets/chosen-bootstrap/chosen/chosen.css" />
    <link rel="stylesheet" type="text/css" href="../assets/bootstrap-daterangepicker/daterangepicker.css" />
    <link rel="stylesheet" href="../assets/data-tables/DT_bootstrap.css" />

    <script>
        //________________________________________________Document Ready _________________________________
        var CurrencyCode = '<%= Session["A_CurrencyCode"] %>';
        var CurrencyRate = '<%= Session["A_CurrencyRate"] %>';
        var CurrencySymbol = '<%= Session["A_CurrencySymbol"] %>';
        jQuery(document).ready(function () {
            GetEVoucher('', '', '', '1');
        });

        //_______________________________________________Get All E- Voucher List _________________________________________

        function GetEVoucher(loginid, fromdate, todate, tr_status) {
            
            $.ajax({
                type: "POST",
                url: "PayoutPayment.asmx/PayoutPaidSummary",
                data: "{loginid:'" + loginid + "', solddate_from : '" + fromdate + "',solddate_to : '" + todate + "',status:'" + tr_status + "'}",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: BindListVoucher,
                error: function (xhr, status, error) {
                    alert(xhr.statusText);
                }
            });
        }

        function BindListVoucher(msg) {
            var table = '';
            var jsonData = msg.d;            
            for (var iCount = 0; iCount < jsonData.length; iCount++) {
                var row = '<tr>';
                row += '<td>' + (iCount + 1) + '</td>';
                row += '<td>' + jsonData[iCount].Requesteddate + '</td>';
                row += '<td>' + (parseFloat(jsonData[iCount].Amount) * parseFloat(CurrencyRate)).toFixed(2) + '</td>';                
                row += '</tr>';
                table += row;
            }
            $('#repMsg').html(table);
            $('#example').dataTable().val(table);           
        }


        function FilterListEvoucher() {
            var fromDate = $('#datepicker1').val();
            var toDate= $('#datepicker2').val();
            GetEVoucher('', fromDate, toDate, '1');
        }
        
     function callPrint() {
         w = window.open("printwelcome.htm?name=Requested Payout", "", "location=0,status=1,scrollbars=1,width=1000,height=650");
         w.moveTo(0, 0);
     }
    </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">

    <div class="main-content">
        <div class="breadcrumbs">
            <ul>
                <li><a href="Default.aspx" title="">Home</a></li>
                <li><a href="#/" title="">Financial Manager</a></li>
                <li><a href="#/" title="">Payout Summary Report </a></li>
            </ul>
        </div>
        <div class="heading-sec">
            <div class="row">
                <div class="col-md-4 column">
                    <div class="heading-profile">
                        <h2>Payouts Summary</h2>
                        <span>Payout Summary Consolidated</span>
                    </div>
                </div>
                <div class="col-md-8 column hidden">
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
        <br />
        <!-- Top Bar Chart -->

        <!-- Panel Content -->

        <div class="panel-content ng-scope">
            <div id="main-content">
                
              
                <div class="row">
                    <div class="col-md-12">
                            <div class="inbox-sec">
                                    <div class="row">
                                        <div class="col-sm-12">
                                        <div class="inbox-lists">
                                    <div class="inbox-action mainheading">
                                        <h4><i class="fa fa-search"></i>Filter</h4>
                                        <span class="tools">
                                            <a href="javascript:;" class="icon-chevron-up"></a>
                                        </span>
                                    </div>

                                    <div id="errorDiv"></div>

                                    <div class="mesages-lists">
								<div id="searchDir" class="stepsForm sf-theme-red">
                            <div class="ng-pristine ng-valid">
                                <div class="row">
                                    <div class="col-sm-6">
                                        <label class=" ">
                                            From Date</label>
                                        <div class="sf_columns input-icon">
                                            <input type="date" class="form-control square" id="datepicker1" placeholder="Pay Date From" name="datepicker1" />                                            
                                        </div>
                                    </div>
                                    <div class="col-sm-6">
                                        <label class=" ">
                                            To Date</label>
                                        <div class="sf_columns input-icon">
                                            <input type="date" class="form-control square" id="datepicker2" placeholder="Pay Date To" name="datepicker2" />
                                        </div>
                                    </div>
                                    </div>

                                <div class="text-center textbuttondiv col-sm-12">
                                        <button type="button" class="btn btn-success" onclick="return FilterListEvoucher();">Search</button>
                                        <button class="btn btn-danger" runat="server" type="reset" style="margin-left: 15px;" id="btn_reset" onclick="Reset();">Reset</button>
                                        <div id="progressdiv" class="sf_columns"></div>
                         
                                </div>
                            </div>
                            <br clear="all">
                        </div>
                    </div> 

                               </div>
                    </div>
                    </div>
                </div>
                        </div>
                    </div>


                <div class="row">
                    <div class="col-md-12">
                            <div class="inbox-sec">
                                    <div class="row">
                                        <div class="col-sm-12">
                                        <div class="inbox-lists">
                                            <div class="inbox-action mainheading">
                                                <h4><i class="icon-money"></i>Payouts Summary</h4>
                                                <span class="tools">
                                                    <a href="javascript:;" class="icon-chevron-up"></a>
                                                </span>
                                            </div>
                                             <div class="mesages-lists">
                                                <div class="ng-pristine ng-valid" id="printT">
                                                    <table class="table table-bordered table-hover" id="example">
                                                        <thead>
                                                            <tr style="background-color: #F0F0F0">
                                                                <th>
                                                                    #
                                                                </th>
                                                                <th>
                                                                    Date
                                                                </th>
                                                                <th>
                                                                    Amount(<%= Session["A_CurrencySymbol"]%>)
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
                                    <!-- END EVOUCHER LIST -->
                                    <!-- END PAGE CONTENT-->

                        
                                    </div>
                     </div>
                 </div>
             
         </div>
    </div>
    
</asp:Content>
