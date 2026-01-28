<%@ Page Title="" Language="C#" MasterPageFile="~/BOA/AdminMaster.master" AutoEventWireup="true" CodeFile="PayoutPaymentsDetails.aspx.cs" Inherits="BOA_PayoutPaymentsDetails" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server">
    <script type="text/javascript">
        var type_value = 0;
        jQuery(document).ready(function () {
            getPayoutpaymentlist('0');
        });
        //_________________________Bind Grid_________________________
        function getPayoutpaymentlist(payid) {

            $.ajax({
                type: "POST",
                url: "PayoutPayment.asmx/getPayoutpaymentlist",
                data: "{payid:" + payid + "}",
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
            for (var iCount = 0; iCount < jsonData.length; iCount++) {
                var row = '<tr>';
                row += '<td>' + (iCount + 1) + '</td>';
                row += '<td class="hidden-phone">' + jsonData[iCount].batchno + '</td>';
                row += '<td>' + jsonData[iCount].noofmember + '</td>';
                row += '<td>' + jsonData[iCount].batchdate + '</td>';

                row += '<td class="hidden-phone">' + jsonData[iCount].paymentmode + '</td>';
                row += '<td class="hidden-phone">' + jsonData[iCount].bankname + '</td>';
                row += '<td class="hidden-phone">' + jsonData[iCount].batchconfdate + '</td>';
                row += '<td class="hidden-phone">' + jsonData[iCount].transdate + '</td>';
                row += '<td class="hidden-phone">' + jsonData[iCount].netpayable + '</td>';
                row += '<td class="hidden-phone"><a href="javascript:;" onclick="getPayoutlist(' + jsonData[iCount].lid + ');" ><img  src="../images/Excel-32-d.gif" alt="Photo"></a></td>';

                //                if (parseInt(jsonData[iCount].lotstatus) == 1) {
                //                    row += '<td style="text-decoration:none;"><a href="PayoutlistUpdate.aspx?id=' + jsonData[iCount].lid + '&comment=' + jsonData[iCount].lotstatus + '" > <span class="label label-' + jsonData[iCount].Activeclasss + '">' + jsonData[iCount].paysettlement + '</span></a></td>';
                //                }
                //                else {
                row += '<td style="text-decoration:none;"><a href="Payoutlist.aspx?id=' + jsonData[iCount].lid + '&comment=' + jsonData[iCount].lotstatus + '" > <span class="label label-' + jsonData[iCount].Activeclasss + '">' + jsonData[iCount].paysettlement + '</span></a></td>';
                //}
                row += '</tr>';
                table += row;
            }
            $('#repMsg').html(table);
            $('#example').dataTable().val(table);
        }
        function getPayoutlist(payid) {

            $.ajax({
                type: "POST",
                url: "PayoutPayment.asmx/getPayoutlist",
                data: "{payid:" + payid + "}",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: BindProductEvoucher,
                error: function (xhr, status, error) {

                }
            });

        }
        function BindProductEvoucher(Resultmsg) {
            var table = '';
            var jsonData = Resultmsg.d;
            for (var iCount = 0; iCount < jsonData.length; iCount++) {
                var row = '<tr>';
                row += '<td>' + (iCount + 1) + '</td>';
                row += '<td>' + jsonData[iCount].loginid + '</td>';
                row += '<td>' + jsonData[iCount].name + '</td>';
                row += '<td>' + jsonData[iCount].netpayable + '</td>';
                row += '<td>' + jsonData[iCount].accountno + '</td>';
                row += '<td>' + jsonData[iCount].bankname + '</td>';
                row += '<td>' + jsonData[iCount].branchcode + '</td>';
                row += '<td>' + jsonData[iCount].branchcode + '</td>';
                row += '<td>' + jsonData[iCount].branchcode + '</td>';
                row += '<td>' + jsonData[iCount].ifsccode + '</td>';
                row += '</tr>';
                table += row;
            }
            $('#Tbody1').html(table);
            tableToExcel('Table1', 'payout List', 'Lot List');
        }
        function callPrint() {
            w = window.open("printwelcome.htm?name=Payout Payment List", "", "location=0,status=1,scrollbars=1,width=1000,height=650");
            w.moveTo(0, 0);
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
                            <h3 class="page-title">Payout Payment Details <small></small>
                            </h3>
                        </div>
                    </div>
                    <div class="row-fluid" id="txtgrid">
                        <div class="span12">
                            <div class="widget">
                                <div class="widget-title">
                                    <h4>
                                        <i class="icon-list-ol"></i>Payout Payment List
                                    </h4>
                                    <span class="tools"><a href="#" onclick="tableToExcel('example', 'Munna' , 'Payout Payment List')"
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
                                                <th>#
                                                </th>
                                                <th>Lot No.
                                                </th>
                                                <th>Members
                                                </th>
                                                <th>Created On
                                                </th>
                                                <th class="hidden-phone">Payment mode
                                                </th>
                                                <th class="hidden-phone">Payee Bank
                                                </th>
                                                <th class="hidden-phone">Payment Settlement
                                                </th>
                                                <th>Trans. Date
                                                </th>
                                                <th>Payable Amt.
                                                </th>
                                                <th>Export
                                                </th>
                                                <th>Payment Settlement
                                                </th>
                                            </tr>
                                        </thead>
                                        <tbody id="repMsg">
                                        </tbody>
                                    </table>
                                </div>
                                <div class="hidden" id="Div1">
                                    <table class="table table-bordered table-hover" id="Table1">
                                        <thead>
                                            <tr style="background-color: #F0F0F0">
                                                <th>#
                                                </th>
                                                <th>User ID
                                                </th>
                                                <th>Name
                                                </th>
                                                <th>Amount
                                                </th>
                                                <th>Account No
                                                </th>
                                                <th>Bank Name
                                                </th>
                                                <th>Branch Name
                                                </th>
                                                <th>Branch City
                                                </th>
                                                <th>Pincode
                                                </th>
                                                <th>IFSC Code
                                                </th>
                                            </tr>
                                        </thead>
                                        <tbody id="Tbody1">
                                        </tbody>
                                    </table>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
</asp:Content>