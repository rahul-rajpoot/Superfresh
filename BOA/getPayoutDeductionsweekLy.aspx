<%@ Page Title="" Language="C#" MasterPageFile="~/BOA/AdminMaster.master" AutoEventWireup="true" CodeFile="getPayoutDeductionsweekLy.aspx.cs" Inherits="BOA_getPayoutDeductionsweekLy" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server">
    <script type="text/javascript">

        jQuery(document).ready(function () {
            postfix = document.getElementById("<%=hdfPayoutno.ClientID %>").value;
            //----------------- Get query string
            params = getParams();
            RequestedID = unescape(params["id"]);

            // Hide Query String
            var uri = window.location.toString();
            if (uri.indexOf("?") > 0) {
                var clean_uri = uri.substring(0, uri.indexOf("?"));
                window.history.replaceState({}, document.title, clean_uri);
            }

            $('#txtgrid').show();
            $('#progressdiv').html('<img src="../img/progress_loadings.GIF" />');
            getPayoutIncome(RequestedID);

        });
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
                window.location.assign("getpayids.aspx?id=PD")
            }

            return params;
        }
        function getPayoutIncome(payid) {
            $.ajax({
                type: "POST",
                url: "Payoutreport.asmx/getPayoutdeductionweekly",
                data: "{payid:'" + payid + "'}",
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
                row += '<td >' + (iCount + 1) + '</td>';
                row += '<td>' + jsonData[iCount].Loginid + '</td>';
                row += '<td>' + jsonData[iCount].fullName + '</td>';
                row += '<td style="text-align:right;">' + jsonData[iCount].totalincome + '</td>';
                row += '<td style="text-align:right;">' + jsonData[iCount].tdsrate + '</td>';
                row += '<td style="text-align:right;">' + jsonData[iCount].tdsamount + '</td>';
                row += '<td style="text-align:right;">' + jsonData[iCount].procesingrate + '</td>';
                row += '<td style="text-align:right;">' + jsonData[iCount].procesingamount + '</td>';
                row += '<td style="text-align:right;">' + jsonData[iCount].lockamount + '</td>';
                //  row += '<td style="text-align:right;">' + jsonData[iCount].TF + '</td>';
                // row += '<td style="text-align:right;">' + jsonData[iCount].CF + '</td>';
                // row += '<td style="text-align:right;">' + jsonData[iCount].HF + '</td>';
                //row += '<td style="text-align:right;">' + jsonData[iCount].YEP + '</td>';
                //row += '<td style="text-align:right;">' + jsonData[iCount].CGRC + '</td>';
                row += '<td style="text-align:right;">' + jsonData[iCount].totaldeduction + '</td>';
                row += '<td style="text-align:right;">' + jsonData[iCount].netpayable + '</td>';
                row += '</tr>';
                table += row;
            }
            $('#repMsg').html(table);
            $('#progressdiv').html('');
            $('#example').DataTable().val(table);

        }

        function callPrint() {
            w = window.open("printwelcome.htm?name=Payout Deduction Report", "", "location=0,status=1,scrollbars=1,width=1000,height=650");
            w.moveTo(0, 0);
        }
        function Reset() {
            window.location = "getPayoutDeductionsWeekly.aspx";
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
                        <h2>Payout Deduction</h2>
                        <span>Payout Deduction</span>
                    </div>
                </div>
                <div class="col-md-8 column">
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
            <div id="main-content">
                <!-- BEGIN PAGE CONTAINER-->
                <div class="row">
                    <div class="col-md-12">
                        <div class="inbox-sec">
                            <div class="row">

                                <div class="col-sm-12">
                                    <div class="inbox-lists">
                                        <div class="inbox-action mainheading">
                                            <h4>
                                                <i class="fa fa-edit"></i>Filter</h4>
                                        </div>
                                        <div class="mesages-lists">
                                            <div id="searchDir" class="stepsForm sf-theme-red">
                                                <div class="ng-pristine ng-valid" id="ManageProductBox">
                                                    <div class="row  form-horizontal">
                                                        <div id="div1">
                                                            <div class="col-sm-2">
                                                                <label class="control-label" style="vertical-align: top;">
                                                                    Payout</label>
                                                            </div>
                                                            <div class="col-sm-4">
                                                                <div class="sf_columns">
                                                                    <asp:Label ID="lblPayout" runat="server"></asp:Label>
                                                                    <asp:HiddenField runat="server" ID="hdfPayoutno" />
                                                                </div>
                                                            </div>
                                                        </div>

                                                        <div id="progressdiv" class="span12">
                                                        </div>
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








                                <div class="inbox-sec">
                                    <div class="row">

                                        <div class="col-sm-12">
                                            <div class="inbox-lists">

                                                <div id="txtgrid" style="width: 100%;">

                                                    <div class="inbox-action mainheading">
                                                        <div class="row">
                                                            <div class="col-sm-6">
                                                                <h4><i class="icon-list-ol"></i>Payout Deduction List</h4>
                                                            </div>
                                                            <div class="col-sm-6">
                                                                <span class="tools"><a href="#" onclick="tableToExcel('example', 'Payout Deduction' , 'TABLE HEADER ALL LIST')"
                                                                    class="icon-download-alt element" data-original-title="Download" data-toggle="tooltip"
                                                                    data-placement="top"></a><a href="javascript:;" class="icon-print element" data-original-title="Print"
                                                                        onclick="callPrint();" data-toggle="tooltip" data-placement="top"></a><a href="javascript:;"
                                                                            class="icon-chevron-down"></a><a href="javascript:;" class="icon-remove"></a></span>
                                                            </div>
                                                        </div>
                                                    </div>

                                                    <div class="mesages-lists">

                                                        <div class="slimScrollDiv" style="position: relative; overflow: hidden; width: 100%;">


                                                            <div class="row">
                                                                <div class="col-sm-12">
                                                                    <div class="table-d">
                                                                        <div class="table-responsive" id="printT">
                                                                            <table class="table table-bordered table-hover" id="example">
                                                                                <thead>
                                                                                    <tr style="background-color: #F0F0F0">
                                                                                        <th>#
                                                                                        </th>
                                                                                        <th>Username
                                                                                        </th>
                                                                                        <th class="hidden-phone">Name
                                                                                        </th>
                                                                                        <th class="hidden-phone">Total Amt. (Rs.)
                                                                                        </th>
                                                                                        <th class="hidden-phone">TDS Rate (%)
                                                                                        </th>
                                                                                        <th class="hidden-phone">TDS Amt. (Rs.)
                                                                                        </th>
                                                                                        <th class="hidden-phone">P Rate (%)
                                                                                        </th>
                                                                                        <th class="hidden-phone">P Amt. (Rs.)
                                                                                        </th>
                                                                                        <th class="hidden-phone">Adjust. Lock Amt.
                                                                                        </th>
                                                                                        <%--   <th  class="hidden-phone">
                                                TF Lock
                                            </th>
                                            <th  class="hidden-phone">
                                                CF Lock
                                            </th>
                                            <th  class="hidden-phone">
                                                HF Lock
                                            </th>
                                            <th  class="hidden-phone">
                                                YEP Lock
                                            </th>
                                            <th  class="hidden-phone">
                                                CGRC Lock
                                            </th>--%>
                                                                                        <th class="hidden-phone">Total Deduction (Rs.)
                                                                                        </th>
                                                                                        <th class="hidden-phone">Net Payable (Rs.)
                                                                                        </th>
                                                                                    </tr>
                                                                                </thead>
                                                                                <tbody id="repMsg">
                                                                                </tbody>
                                                                            </table>
                                                                        </div>

                                                                    </div>
                                                                </div>
                                                                <!-- END PAGE CONTAINER-->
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
