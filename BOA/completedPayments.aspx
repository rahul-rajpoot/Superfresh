<%@ Page Title="" Language="C#" MasterPageFile="~/BOA/AdminMaster.master" AutoEventWireup="true" CodeFile="completedPayments.aspx.cs" Inherits="BOA_completedPayments" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server">
    <link rel="stylesheet" type="text/css" href="../assets/gritter/css/jquery.gritter.css" />
    <link rel="stylesheet" type="text/css" href="../assets/uniform/css/uniform.default.css" />
    <link rel="stylesheet" type="text/css" href="../assets/chosen-bootstrap/chosen/chosen.css" />
    <link rel="stylesheet" type="text/css" href="../assets/bootstrap-daterangepicker/daterangepicker.css" />
    <link rel="stylesheet" href="../assets/data-tables/DT_bootstrap.css" />
        <script type="text/javascript" src="https://ajax.googleapis.com/ajax/libs/jquery/2.2.4/jquery.min.js"></script>
    <script src="js/table2excel.js"></script>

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
                url: "getData.asmx/PayoutRequested",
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
                row += '<td class="hidden-phone" ><a target="_blank" href="paymentRequestDetails.aspx?id=' + jsonData[iCount].Encrypacid + '">' + jsonData[iCount].Requestedid + '</a></td>';
                row += '<td>' + jsonData[iCount].Requesteddate + '</td>';
                row += '<td >' + jsonData[iCount].username + '</td>';
                row += '<td class="hidden-phone">' + jsonData[iCount].Mobileno + '</td>';
                row += '<td>' + (parseFloat(jsonData[iCount].Amount) * parseFloat(CurrencyRate)).toFixed(2) + '</td>';
                row += '<td >' + jsonData[iCount].Remarks + '</td>';

                if (jsonData[iCount].Status == "Pending") {
                    row += '<td >N/A</td>';
                }
                else {
                    row += '<td >' + jsonData[iCount].appDate + '</td>';
                }
                row += '<td><span class="label label-' + jsonData[iCount].StatusCode + '">' + jsonData[iCount].Status + '</span></td>';

                //row += '<td><a href="WDeatil.aspx?data=' + jsonData[iCount].Encrypacid + '"  disabled="' + jsonData[iCount].sCode + '" style="text-decoration:none;"><i class="icon-pencil"></i><span class="hidden-phone"> Approve</span> </a> | <a href="WDeatil.aspx?data=' + jsonData[iCount].Encrypacid + '"  disabled="' + jsonData[iCount].sCode + '" style="text-decoration:none;"><i class="icon-remove"></i><span class="hidden-phone"> Reject</span> </a></td>';
                row += '</tr>';
                table += row;
            }

            $('#repMsg').html(table);
            $('#example').dataTable({ "lengthMenu": [[10, 25, 50, -1], [10, 25, 50, "All"]] }).val(table);
            $('#DisableDiv').html("");
            $('#progressicon_text').html("");
        }

        //___________ Edit
        function AppWithdraw(requestID) {
            // alert(requestID);
            $.ajax({
                type: "POST",
                url: "getData.asmx/editWithdraw",
                data: "{requestID:'" + requestID + "', qType:'1'}",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: function () {
                    alert("Approved");
                    GetEVoucher('', '', '', '');
                },
                error: function (xhr, status, error) {
                    alert(xhr.statusText);
                }

            });

        }
        //___________ Edit
        function RejWithdraw(requestID) {

            $.ajax({
                type: "POST",
                url: "getData.asmx/editWithdraw",
                data: "{requestID:'" + requestID + "', qType:'2'}",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: function () {
                    alert("Rejected");
                },
                error: function (xhr, status, error) {
                    alert(xhr.statusText);
                }

            });

        }
        function Exportexcel() {
            var temtablem = $('#example').clone();
            $(temtablem).find('tr').each(function (i) {
                $(this).find('th:eq(8)').remove();
                $(this).find('td:eq(8)').remove();
                return;
            });
            $(temtablem).table2excel({
                filename: "PayoutList.xls"
            });
        }
       
     //_______________________________________________ Print _________________________________________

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
                <li><a href="#/" title="">Payouts</a></li>
            </ul>
        </div>
        <div class="heading-sec">
            <div class="row">
                <div class="col-md-4 column">
                    <div class="heading-profile">
                        <h2>Payouts</h2>
                        <span>Completed Payouts</span>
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

                                                

                                 <div class="row">
                                <div class="col-md-6"><h4><i class="icon-money"></i>Payouts</h4> <span class="tools"><a href="javascript:;" class="icon-chevron-up"></a> </span>    </div>
                                <div class="col-md-6" align="right" style="padding: 5px 40px 0px 0px;" >  <button id="btCreate1" type="button" value="Create" class="btn btn-sm btn-warning" onclick="Exportexcel();"><i class="fa fa-export"></i> Export to Excel</button></div>                                                   
                            </div>



                                            </div>
                                             <div class="mesages-lists">
                                                <div class="widget-body" id="printT">
                                                    <table class="table table-bordered table-hover" id="example">
                                                        <thead>
                                                            <tr style="background-color: #F0F0F0">
                                                                <th>#
                                                                </th>
                                                                <th class="hidden-phone">Requested ID
                                                                </th>
                                                                <th>Requested Date
                                                                </th>
                                                                <th>Username
                                                                </th>
                                                                <th class="hidden-phone">Mobile
                                                                </th>
                                                                <th>Amount(<%= Session["A_CurrencySymbol"]%>)
                                                                </th>
                                                                <th class="hidden-phone">Remarks
                                                                </th>
                                                                <th class="hidden-phone">Approve Date
                                                                </th>
                                                                <th>Status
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
    </div>
    
</asp:Content>
