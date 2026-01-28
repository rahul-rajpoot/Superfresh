<%@ Page Title="" Language="C#" MasterPageFile="~/BOA/AdminMaster.master" AutoEventWireup="true" CodeFile="TDSreportsWeekly.aspx.cs" Inherits="BOA_TDSreportsWeekly" %>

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
            setTimeout(function () {
                gettdsReport(RequestedID);
            }, 200);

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
                window.location.assign("getPayids.aspx?id=TDSR")
            }

            return params;
        }

        //_________________________Bind table_________________________
        function gettdsReport(payid) {
            $.ajax({
                type: "POST",
                url: "Payoutreport.asmx/Get_tdsReport_weekly",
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
                row += '<td>' + (iCount + 1) + '</td>';
                row += '<td>' + jsonData[iCount].loginid + '</td>';
                row += '<td>' + jsonData[iCount].PayNo + '</td>';
                row += '<td>' + jsonData[iCount].panno + '</td>';
                row += '<td>' + jsonData[iCount].total + '</td>';
                row += '<td>' + jsonData[iCount].tdsRate + '</td>';
                row += '<td>' + jsonData[iCount].tds + '</td>';
                row += '</tr>';
                table += row;

            }
            $('#example').dataTable().fnDestroy();
            $('#repMsg').html(table);
            $('#example').dataTable().val(table);
            $('#progressdiv').html('');
        }
        function callPrint() {
            w = window.open("printwelcome.htm?name=TDS Deduction", "", "location=0,status=1,scrollbars=1,width=1000,height=650");
            w.moveTo(0, 0);
        }
        var concat = 'Cutoff-month: ' + '<%= Session["payiddetail"] %>';
        function excel() {

            tableToExcel('example', ' TDS Deduction', concat);

        }
        function Reset() {
            window.location = "TDSreportsweekly.aspx";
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
                        <h2>TDS Report</h2>
                        <span>TDS Report</span>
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
                                            <h4><i class="icon-edit"></i>TDS Report</h4>
                                        </div>

                                        <div class="mesages-lists">
                                            <div id="searchDir" class="stepsForm sf-theme-red">
                                                <div class="ng-pristine ng-valid">
                                                    <div class="row" id="ManageProductBox">
                                                        <div id="div1">
                                                            <div class="col-sm-2">
                                                                <label class="label-d-height">
                                                                    Payout</label>
                                                            </div>
                                                            <div class="col-sm-4">
                                                                <div class="label-d-height">
                                                                    <asp:Label ID="lblPayout" runat="server"></asp:Label>
                                                                    <asp:HiddenField runat="server" ID="hdfPayoutno" />
                                                                </div>
                                                            </div>
                                                        </div>


                                                    </div>
                                                </div>
                                            </div>
                                        </div>
                                        <!-- END Enter Evoucher -->
                                        <div id="error_Div2" runat="server">
                                        </div>
                                        <div id="error_bal">
                                        </div>
                                        <div id="progressdiv" align="center">
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>









                        <div id="txtgrid" style="width: 100%;">
                            <div class="inbox-sec">
                                <div class="row">

                                    <div class="col-sm-12">
                                        <div class="inbox-lists">
                                            <div class="inbox-action mainheading">
                                                <div class="row">
                                                    <div class="col-sm-6">
                                                        <h4>
                                                            <i class="fa fa-list"></i> TDS Report
                                                        </h4>
                                                    </div>
                                                    <div class="col-sm-6">
                                                        <span class="tools"><a href="#" onclick="excel()"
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


                                                    <div class="row">
                                                        <div class="col-sm-12">
                                                            <div class="table-d">

                                                                <div class="table-responsive" id="printT">
                                                                    <table class="table table-bordered table-hover" id="example">
                                                                        <thead>
                                                                            <tr style="background-color: #F0F0F0">
                                                                                <th>#
                                                                                </th>
                                                                                <th>User Name
                                                                                </th>
                                                                                <th>Name
                                                                                </th>
                                                                                <th>Pan No.
                                                                                </th>
                                                                                <th class="hidden-phone">Total Income (Rs.)
                                                                                </th>
                                                                                <th class="hidden-phone">TDS Rate (%)
                                                                                </th>
                                                                                <th class="hidden-phone">TDS Amount (Rs.)
                                                                                </th>
                                                                                <%-- <th class="hidden-phone">
                                              Net Payble
                                            </th>--%>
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
                    <!-- END PAGE CONTAINER-->
                </div>
                <!-- END JAVASCRIPTS -->
            </div>
        </div>
    </div>
</asp:Content>
