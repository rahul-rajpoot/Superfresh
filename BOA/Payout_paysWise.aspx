<%@ Page Title="" Language="C#" MasterPageFile="~/BOA/AdminMaster.master" AutoEventWireup="true" CodeFile="Payout_paysWise.aspx.cs" Inherits="BOA_Payout_paysWise" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server">

     <script>

         $(window).load(function () {
             $('#97').addClass('active');
             $('#91').addClass('active1111');
         });

</script>  
    <style>
        .active1111 {
        background-color:#f9f9f9 !important;
        }
    </style> 

    <script type="text/javascript">
        var asd;

        jQuery(document).ready(function () {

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
            $('#progressdiv').fadeTo('slow', .6); //E6E6E6
            $('#progressdiv').html('<div   style="background-color:white;position: absolute;top:0;left:0;width: 100%;height:300%;z-index:100;-moz-opacity: 0.8;opacity:.80;filter: alpha(opacity=80);"><img src="../img/progress_loadings.GIF" style="background-color:#E6E6E6;position:fixed; top:50%; left:55%;" /></div>');
            setTimeout(function FilterListEvoucher() { getPayoutIncome(RequestedID) }, 100);
        });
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
                window.location.assign("payoutReports.aspx")
            }

            return params;
        }

        //_________________________Bind Grid_________________________
        function getPayoutIncome(payid) {
            $.ajax({
                type: "POST",
                url: "Payoutreport.asmx/getPayoutIncomePayidWise",
                data: "{payid:'" + payid + "'}",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: BindActivetionRequest1,
                error: function (xhr, status, error) {

                }

            });
        }
        function BindActivetionRequest1(msg) {
            debugger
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
                //row += '<td style="text-align:right;">' + jsonData[iCount].singlelegroyalty + '</td>';
                row += '<td style="text-align:right;">' + jsonData[iCount].DirectIncome + '</td>';
                row += '<td style="text-align:right;">' + jsonData[iCount].singlelegroyalty + '</td>';
                //row += '<td style="text-align:right;">' + jsonData[iCount].CALB + '</td>';
                //row += '<td style="text-align:right;">0.00</td>';
                //row += '<td style="text-align:right;">0.00</td>';
                //row += '<td style="text-align:right;">0.00</td>';
                //row += '<td style="text-align:right;">0.00</td>';
                //row += '<td style="text-align:right;">0.00</td>';
                //row += '<td style="text-align:right;">0.00</td>';
                row += '<td style="text-align:right;">' + jsonData[iCount].totalincome + '</td>';
                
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
            w = window.open("printwelcome.htm?name=Payout Report", "", "location=0,status=1,scrollbars=1,width=1000,height=650");
            w.moveTo(0, 0);
        }
        function Reset() {
            window.location = "PayoutReports.aspx";
        }
    </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">
    <!-- Top Bar -->

    <div class="main-content">
        <div class="breadcrumbs">
            <ul>
                <li><a href="Default.aspx" title="">Home</a></li>
                <li><a href="#/" title="">Reports</a></li>
                <li><a href="#/" title="">Commission Report</a></li>
            </ul>
        </div>
        <div class="heading-sec">
            <div class="row">
                <div class="col-md-4 column">
                    <div class="heading-profile">
                        <h2>Payout Report</h2>
                        <span>Payout Report</span>
                    </div>
                </div>
                <div class="col-md-8 column hidden">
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
                <!-- BEGIN PAGE HEADER-->

                <!-- END PAGE HEADER-->
                <!-- BEGIN PAGE CONTENT-->
                <!-- BEGIN FORM-->
                <div class="form-horizontal">
                    <!-- EVOUCHER DETAILS -->
                    <div class="row">
                        <div class="col-md-12">
                            <div class="inbox-sec">
                                <div class="row">

                                    <div class="col-sm-12">
                                        <div class="inbox-lists">
                                            <div class="inbox-action mainheading">
                                                <h4><i class="icon-edit"></i>Payout Report</h4>
                                            </div>

                                            <div class="mesages-lists">
                                                <div id="searchDir" class="stepsForm sf-theme-red">
                                                    <div class="ng-pristine ng-valid">
                                                        <div class="row">
                                                            <div class="col-sm-2">
                                                                <label class="label-d-height">
                                                                    Payout No.</label>
                                                            </div>
                                                            <div class="col-sm-3">
                                                                <div class="label-d-height">
                                                                    <asp:Label ID="lblPayout" runat="server"></asp:Label>
                                                                </div>
                                                            </div>
                                                        </div>

                                                        <div class="span6" id="replink" runat="server" visible="false">
                                                            <div class="control-group">
                                                                <div class="control-label" style="padding: 0px;">
                                                                    <a href="Repurchase_Report.aspx?data=<%= getpayid() %>" target="_blank" class="btn btn-link">Repurchase Report</a>
                                                                </div>
                                                            </div>
                                                        </div>
                                                        <div class="space12">
                                                        </div>
                                                        <asp:Label ID="lblmsg" runat="server"></asp:Label>
                                                        <asp:ImageButton Visible="false" ID="imgDonwLoad" OnClick="imgDonwLoad_Click" ToolTip="Click Here To Download Excel" runat="server" ImageUrl="~/images/Excel-32-d.gif"></asp:ImageButton>
                                                        <div id="progressdiv"></div>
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
                                                            <h4>
                                                                <i class="icon-list-ol"></i>Payout Report 
                                                            </h4>
                                                        </div>
                                                        <div class="col-sm-6">
                                                            <span class="tools"><a href="#" class="icon-download-alt element" data-original-title="Download" onclick="tableToExcel('example', ' Payout Report', 'Payout Report');" data-toggle="tooltip" data-placement="top"></a><a href="#" class="icon-print element"
                                                                data-original-title="Print" onclick="callPrint();" data-toggle="tooltip" data-placement="top"></a><a href="javascript:;" class="icon-chevron-down"></a>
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
                                                                                    <tr style="background-color: #F0F0F0;" id="hide">
                                                                                        <td colspan="30" id="lblpayoutDate"></td>
                                                                                    </tr>
                                                                                    <tr style="background-color: #F0F0F0">
                                                                                        <th rowspan="2">#
                                                                                        </th>
                                                                                        <th rowspan="2">Username/UniqueId
                                                                                        </th>

                                                                                        <th style="text-align: center;" colspan="2" class="hidden-phone">B/F PV
                                                                                        </th>
                                                                                        <th style="text-align: center;" colspan="4" class="hidden-phone">Current PV
                                                                                        </th>
                                                                                        <th rowspan="2" class="hidden-phone">Matched PV
                                                                                        </th>
                                                                                        <th rowspan="2" class="hidden-phone">Binary Bonus
                                                                                        </th>
                                                                                        <!--<th rowspan="2" class="hidden-phone">Registration Bonus
                                                                                        </th>-->
                                                                                        <th rowspan="2" class="hidden-phone">Direct Income
                                                                                        </th>
                                                                                        <th rowspan="2" class="hidden-phone">Mentor Bonus
                                                                                        </th>
                                                                                        <!--<th rowspan="2" class="hidden-phone">Leadership Bonus
                                                                                        </th>
                                                                                        <!-- <th rowspan="2" class="hidden-phone">Sales Bonus
                                                                                        </th>
                                                                                        <th rowspan="2" class="hidden-phone">Merit Bonus
                                                                                        </th>
                                                                                        <th rowspan="2" class="hidden-phone">Product Bonus
                                                                                        </th>
                                                                                        <th rowspan="2" class="hidden-phone">Logistics Bonus
                                                                                        </th>
                                                                                        <th rowspan="2" class="hidden-phone">Partnership Bonus
                                                                                        </th>
                                                                                        <th rowspan="2" class="hidden-phone">Retirement Bonus
                                                                                        </th>-->
                                                                                        <th rowspan="2" class="hidden-phone">Total Bonus
                                                                                        </th>

<%--                                                                                        <th style="text-align: center;" colspan="2" class="hidden-phone">Deduction
                                                                                        </th>



                                                                                        <th rowspan="2" class="hidden-phone">Payable Income
                                                                                        </th>--%>
                                                                                    </tr>
                                                                                    <tr>
                                                                                        <th class="hidden-phone">Leg A
                                                                                        </th>
                                                                                        <th class="hidden-phone">Leg B
                                                                                        </th>
                                                                                        <th class="hidden-phone">PV-A
                                                                                        </th>
                                                                                        <th class="hidden-phone">PV-B
                                                                                        </th>
                                                                                        <th class="hidden-phone">TOTAL PV-A
                                                                                        </th>
                                                                                        <th class="hidden-phone">TOTAL PV-B
                                                                                        </th>
                                                                                    </tr>
                                                                                </thead>
                                                                                <tbody id="repMsg">
                                                                                </tbody>
                                                                            </table>
                                                                            <asp:GridView ID="GridStateDetail" Visible="false" runat="server" ForeColor="#404040" GridLines="Horizontal" AllowPaging="True" AutoGenerateColumns="False" PageSize="100000" Width="100%" EmptyDataText="No Plot Found With Selected Parameteres" HorizontalAlign="Left" CellPadding="4" CellSpacing="2">
                                                                                <RowStyle CssClass="grdOdd"></RowStyle>
                                                                                <Columns>
                                                                                    <asp:TemplateField HeaderText="#">
                                                                                        <ItemTemplate>
                                                                                            <asp:Label ID="Label1" runat="server" Text="<%# Container.DataItemIndex+1 %>"></asp:Label>
                                                                                        </ItemTemplate>
                                                                                    </asp:TemplateField>

                                                                                    <asp:BoundField DataField="loginid" HeaderText="Username"></asp:BoundField>
                                                                                    <asp:BoundField DataField="fullname" HeaderText="Name"></asp:BoundField>
                                                                                    <asp:BoundField DataField="designation" HeaderText="Rank"></asp:BoundField>
                                                                                    <asp:BoundField DataField="PS" HeaderText=" PS" DataFormatString="{0:f}"></asp:BoundField>
                                                                                    <asp:BoundField DataField="PGS" HeaderText="PGS" DataFormatString="{0:f}"></asp:BoundField>
                                                                                    <asp:BoundField DataField="TGS" HeaderText="TGS"></asp:BoundField>
                                                                                    <asp:BoundField DataField="directorstatus" HeaderText="QD"></asp:BoundField>
                                                                                    <asp:BoundField DataField="qualifieddleg" HeaderText="QD Line"></asp:BoundField>
                                                                                    <asp:BoundField DataField="firstOrderBonus" HeaderText="FOB"></asp:BoundField>
                                                                                    <asp:BoundField DataField="LevelIncome" HeaderText="APB" DataFormatString="{0:f}"></asp:BoundField>
                                                                                    <asp:BoundField DataField="directorACHbonus" HeaderText=" DAB" DataFormatString="{0:f}"></asp:BoundField>
                                                                                    <asp:BoundField DataField="dabpointvalue" HeaderText=" DAB Rate" DataFormatString="{0:f}"></asp:BoundField>
                                                                                    <asp:BoundField DataField="DIRECTORBONUS" HeaderText="DB" DataFormatString="{0:f}"></asp:BoundField>
                                                                                    <asp:BoundField DataField="directorPoints" HeaderText="DB Point" DataFormatString="{0:f}"></asp:BoundField>
                                                                                    <asp:BoundField DataField="dbpointvalue" HeaderText=" DB Rate" DataFormatString="{0:f}"></asp:BoundField>
                                                                                    <asp:BoundField DataField="leadershipincome" HeaderText="LB" DataFormatString="{0:f}"></asp:BoundField>
                                                                                    <asp:BoundField DataField="leveldesig" HeaderText="LB Rate" DataFormatString="{0:f}"></asp:BoundField>
                                                                                    <asp:BoundField DataField="travelBonus" HeaderText="TBP" DataFormatString="{0:f}"></asp:BoundField>
                                                                                    <asp:BoundField DataField="travelbonusRate" HeaderText="TBP Rate" DataFormatString="{0:f}"></asp:BoundField>

                                                                                    <asp:BoundField DataField="YEPbonus" HeaderText="YPB" DataFormatString="{0:f}"></asp:BoundField>
                                                                                    <asp:BoundField DataField="Yepbrate" HeaderText="YPBP Rate" DataFormatString="{0:f}"></asp:BoundField>
                                                                                    <asp:BoundField DataField="carFund" HeaderText="CF" DataFormatString="{0:f}"></asp:BoundField>
                                                                                    <asp:BoundField DataField="carfundRate" HeaderText=" CFP Rate" DataFormatString="{0:f}"></asp:BoundField>
                                                                                    <asp:BoundField DataField="houseFund" HeaderText="HF" DataFormatString="{0:f}"></asp:BoundField>
                                                                                    <asp:BoundField DataField="housefundRate" HeaderText=" HFP Rate" DataFormatString="{0:f}"></asp:BoundField>
                                                                                    <asp:BoundField DataField="ChairManBonus" HeaderText="CGRC" DataFormatString="{0:f}"></asp:BoundField>
                                                                                    <asp:BoundField DataField="ChairManBonusRate" HeaderText="CGRC Rate" DataFormatString="{0:f}"></asp:BoundField>
                                                                                    <asp:BoundField DataField="chairmanGFPoint" HeaderText="  CGRC Point" DataFormatString="{0:f}"></asp:BoundField>
                                                                                    <asp:BoundField DataField="totalincome" HeaderText="Total Income" DataFormatString="{0:f}"></asp:BoundField>



                                                                                </Columns>
                                                                                <FooterStyle CssClass="grdFooter"></FooterStyle>
                                                                                <PagerSettings FirstPageText="First" LastPageText="Last" Mode="NumericFirstLast" NextPageText="Next" Position="TopAndBottom" PreviousPageText="Previouse" />
                                                                                <PagerStyle HorizontalAlign="Right" CssClass="grdPaging" ForeColor="DarkViolet"></PagerStyle>
                                                                                <HeaderStyle Wrap="false" CssClass="grdHeader"></HeaderStyle>
                                                                                <AlternatingRowStyle CssClass="grdEven"></AlternatingRowStyle>
                                                                            </asp:GridView>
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

        </div>
</asp:Content>
