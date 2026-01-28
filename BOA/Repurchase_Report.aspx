<%@ Page Title="" Language="C#" MasterPageFile="~/BOA/AdminMaster.master" AutoEventWireup="true"
    CodeFile="Repurchase_Report.aspx.cs" Inherits="BOA_Repurchase_Report" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server">
<script type="text/javascript" src="http://ajax.googleapis.com/ajax/libs/jqueryui/1.8.1/jquery-ui.min.js"></script>
    <!--- PAGE SPECIFIC SCRIPTS ENDS -->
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
            $('#progressdiv').html('<div   style="background-color:white;position: absolute;top:0;left:0;width: 100%;height:300%;z-index:100;-moz-opacity: 0.8;opacity:.80;filter: alpha(opacity=80);"><img src="../img/progress_loadings.GIF" style="background-color:#E6E6E6;position:fixed; top:50%; left:55%;"/></div>');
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
                window.location.assign("payoutReport.aspx")
            }

            return params;
        }

        //_________________________Bind Grid_________________________
        function getPayoutIncome(payid) {
            $.ajax({
                type: "POST",
                url: "Payoutreport.asmx/getPayoutIncomePayidWiseRep",
                data: "{payid:'" + payid + "'}",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: BindActivetionRequest1,
                error: function (xhr, status, error) {
                    alert('A');
                }

            });
        }
        function BindActivetionRequest1(msg) {
            var table = '';
            //$('#repMsg').html('');

            var jsonData = msg.d;
            
            for (var iCount = 0; iCount < jsonData.length; iCount++) {
                var row = '<tr>';
                row += '<td >' + (iCount + 1) + '</td>';
                row += '<td>' + jsonData[iCount].Loginid + '</td>';
                row += '<td>' + jsonData[iCount].fullName + '</td>';
                row += '<td style="text-align:right;">' + jsonData[iCount].Rank + '</td>';
                row += '<td>' + jsonData[iCount].state + '</td>';
                row += '<td>' + jsonData[iCount].PAN + '</td>';
                row += '<td>' + jsonData[iCount].Bank + '</td>';
                row += '<td>' + jsonData[iCount].Ac + '</td>';
                row += '<td>' + jsonData[iCount].IFSC + '</td>';
                row += '<td style="text-align:right;">' + jsonData[iCount].PBV + '</td>';
                row += '<td style="text-align:right;">' + jsonData[iCount].GBV + '</td>';
                row += '<td style="text-align:right;">' + jsonData[iCount].pPoint + '</td>';
                row += '<td style="text-align:right;">' + jsonData[iCount].gPoint + '</td>';

                row += '<td style="text-align:right;">' + jsonData[iCount].DirectIncome + '</td>';
                row += '<td style="text-align:right;">' + jsonData[iCount].levelincome + '</td>';
                row += '<td style="text-align:right;">' + jsonData[iCount].silverClubIncome + '</td>';
                row += '<td style="text-align:right;">' + jsonData[iCount].GoldClubIncome + '</td>';
                row += '<td style="text-align:right;">' + jsonData[iCount].PlatinumClubIncome + '</td>';
                row += '<td style="text-align:right;">' + jsonData[iCount].diamondClubBonus + '</td>';
                row += '<td style="text-align:right;">' + jsonData[iCount].diamondOverridingIncome + '</td>';
                row += '<td style="text-align:right;">' + jsonData[iCount].carFund + '</td>';
                row += '<td style="text-align:right;">' + jsonData[iCount].houseFund + '</td>';
                row += '<td style="text-align:right;">' + jsonData[iCount].totalincome + '</td>';
                row += '<td style="text-align:right;">' + jsonData[iCount].tds + '</td>';
                row += '<td style="text-align:right;">' + jsonData[iCount].ELB + '</td>';
                row += '<td style="text-align:right;">' + jsonData[iCount].elbamount + '</td>';
                row += '</tr>';
                table += row;
            }
           // alert(table);
            $('#repMsg').html(table);
            $('#example').dataTable().val(table);
            $('#progressdiv').html('');
              var concat = 'Payout No: ' + '<%= Session["payiddetail"] %>';
           $('#lblpayoutDate').html(concat);

        }



        function callPrint() {
            w = window.open("printwelcome.htm?name=Payout Report", "", "location=0,status=1,scrollbars=1,width=1000,height=650");
            w.moveTo(0, 0);
        }
        function Reset() {
            window.location = "PayoutReport.aspx";
        }

    </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">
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
                        <h2>Commission Report</h2>
                        <span>Commission Report club wise</span>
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

            <div class="form-horizontal">
                <!-- EVOUCHER DETAILS -->
                <div class="row">
                    <div class="col-md-12">
                        <div class="widget">
                            <div class="widget-title">
                                <h4>
                                    <i class="icon-edit"></i>Repurchase Report</h4>
                                <%-- <input type="button" id="btnExport" onclick="tableToExcel('example', ' Payout Report', 'Payout Report');" value=" Export" />--%>
                                <span class="tools"><a href="javascript:;" id="A1" class="icon-chevron-down"></a>
                                </span>
                            </div>
                            <div class="widget-body" id="ManageProductBox">
                                <div class="widget-body  form-horizontal">
                                    <div class="col-md-12">
                                        <div id="div1" class="control-group">
                                            <label class="control-label" style="text-align: right; padding: 0px;">
                                                Payout No. :</label>
                                            <div class="controls" style="padding-top: 2px;">
                                                <asp:Label ID="lblPayout" runat="server"></asp:Label>
                                            </div>
                                        </div>
                                    </div>
                                    <br clear="all">
                                    <asp:Label ID="lblmsg" runat="server"></asp:Label>
                                    <asp:ImageButton ID="imgDonwLoad" OnClick="imgDonwLoad_Click" ToolTip="Click Here To Download Excel" runat="server" ImageUrl="~/images/Excel-32-d.gif"></asp:ImageButton>
                                    <div id="progressdiv" class="col-md-12">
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
                 <div class="inbox-sec">
				<div class="row">
					
					<div class="col-sm-12">

                        <div class="inbox-lists" id="txtgrid">
                            
                                  <div class="inbox-action mainheading">
                        <div class="col-sm-6">
                                        <h4>
                                            <i class="icon-list-ol"></i>Payout Report
                                        </h4>
                                </div>
                                      <div class="col-sm-6">
                                        <span class="tools"><a href="javascript:;" class="icon-download-alt element" onclick="chana();" data-original-title="Download"
                                            data-toggle="tooltip" data-placement="top"></a><a href="javascript:;" class="icon-print element"
                                                data-original-title="Print" onclick="callPrint();" data-toggle="tooltip" data-placement="top"></a><a href="javascript:;" class="icon-chevron-down"></a>
                                            <!--<a href="javascript:;" class="icon-remove"></a>-->
                                        </span>
                                          </div>
                                    </div>

                            <div class="mesages-lists">
								
								<div class="slimScrollDiv" style="position: relative; overflow: hidden; width: 100%;">
                              
                            
                            <div class="row">
                            <div class="col-sm-12">
                            <div class="table-d">
                                    <div class="table-responsive" id="printT" style="overflow:scroll;">

                                <table class="table table-bordered table-hover" id="example">

                                    <thead>
                                        <tr style="background-color: #F0F0F0;">
                                            <td colspan="30" id="lblpayoutDate"></td>
                                        </tr>
                                        <tr style="background-color: #F0F0F0">
                                            <th rowspan="2">#
                                            </th>
                                            <th rowspan="2">Username/UniqueId
                                            </th>
                                            <th rowspan="2" class="hidden-phone">Name
                                            </th>
                                             <th rowspan="2" class="hidden-phone">State
                                            </th>
                                            <th rowspan="2" class="hidden-phone">Rank
                                            </th>
                                            <th rowspan="2" class="hidden-phone">PAN
                                            </th>
                                            <th rowspan="2" class="hidden-phone">Bank
                                            </th>
                                            <th rowspan="2" class="hidden-phone">A/c
                                            </th>
                                            <th rowspan="2" class="hidden-phone">IFSC
                                            </th>
                                            <th style="text-align: center;" colspan="2" class="hidden-phone"> BV
                                            </th>
                                            <th style="text-align: center;" colspan="2" class="hidden-phone">Point
                                            </th>
                                            <th rowspan="2" class="hidden-phone">Activation Bonus
                                            </th>
                                            <th rowspan="2" class="hidden-phone">Performance Bonus
                                            </th>
                                            <th rowspan="2" class="hidden-phone">Silver Club
                                            </th>
                                            <th rowspan="2" class="hidden-phone">Gold Club
                                            </th>
                                            <th rowspan="2" class="hidden-phone">Platinum Club</th>
                                            <th rowspan="2" class="hidden-phone">Diamond Club</th>
                                            <th rowspan="2" class="hidden-phone">Diamond Override</th>
                                            <th rowspan="2" class="hidden-phone">Car Fund(L)</th>
                                            <th rowspan="2" class="hidden-phone">House Found(L)</th>
                                            <th rowspan="2" class="hidden-phone">Total Income
                                            </th>
                                            <th rowspan="2" class="hidden-phone">TDS
                                            </th>
                                            <th rowspan="2" class="hidden-phone">TDS Rate
                                            </th>
                                            <th rowspan="2" class="hidden-phone">Net Amount
                                            </th>
                                        </tr>
                                        <tr>
                                            <th class="hidden-phone">PBV
                                            </th>
                                            <th class="hidden-phone">GBV
                                            </th>
                                            <th class="hidden-phone">P Point
                                            </th>
                                            <th class="hidden-phone">G Point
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
                                        <asp:BoundField DataField="Name" HeaderText="Name"></asp:BoundField>
                                        <asp:BoundField DataField="oState" HeaderText="State"></asp:BoundField>
                                        <asp:BoundField DataField="Designame" HeaderText="Rank"></asp:BoundField>
                                        <asp:BoundField DataField="MemPAN" HeaderText="PAN"></asp:BoundField>
                                        <asp:BoundField DataField="CoreBank" HeaderText="Bank"></asp:BoundField>
                                        <asp:BoundField DataField="AccountNo" HeaderText="A/c"></asp:BoundField>
                                        <asp:BoundField DataField="IFSCCode" HeaderText="IFSC"></asp:BoundField>
                                        <asp:BoundField DataField="PBV" HeaderText="PBV" DataFormatString="{0:f}"></asp:BoundField>
                                        <asp:BoundField DataField="GBV" HeaderText="GBV" DataFormatString="{0:f}"></asp:BoundField>
                                        <asp:BoundField DataField="pPoint" HeaderText="P Point" DataFormatString="{0:f}"></asp:BoundField>
                                        <asp:BoundField DataField="gPoint" HeaderText="G Point" DataFormatString="{0:f}"></asp:BoundField>
                                        <asp:BoundField DataField="DirectIncome" HeaderText="Activation Bonus" DataFormatString="{0:f}"></asp:BoundField>
                                        <asp:BoundField DataField="LevelIncome" HeaderText="Performance Bonus" DataFormatString="{0:f}"></asp:BoundField>
                                        <asp:BoundField DataField="IndirectIncome" HeaderText="Silver Club" DataFormatString="{0:f}"></asp:BoundField>
                                        <asp:BoundField DataField="GoldClubBonus" HeaderText="Gold Club" DataFormatString="{0:f}"></asp:BoundField>
                                        <asp:BoundField DataField="platinumClubBonus" HeaderText="Platinum Club" DataFormatString="{0:f}"></asp:BoundField>
                                        <asp:BoundField DataField="diamondClubBonus" HeaderText="Diamond Club" DataFormatString="{0:f}"></asp:BoundField>
                                        <asp:BoundField DataField="overridingBonus" HeaderText="Diamond Overriding" DataFormatString="{0:f}"></asp:BoundField>
                                        <asp:BoundField DataField="carFund" HeaderText="Car Fund" DataFormatString="{0:f}"></asp:BoundField>
                                        <asp:BoundField DataField="houseFund" HeaderText="House Fund" DataFormatString="{0:f}"></asp:BoundField>
                                        <asp:BoundField DataField="totalincome" HeaderText="Total Income" DataFormatString="{0:f}"></asp:BoundField>
                                        <asp:BoundField DataField="tdsrate" HeaderText="TDS Rate" DataFormatString="{0:f}"></asp:BoundField>
                                        <asp:BoundField DataField="tdsAmount" HeaderText="TDS" DataFormatString="{0:f}"></asp:BoundField>
                                        <asp:BoundField DataField="NetAmount" HeaderText="Net Income" DataFormatString="{0:f}"></asp:BoundField>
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
                                </div>
                                    </div>

                        </div>
                    </div>
                </div>
            </div>
            <!-- END PAGE CONTAINER-->
        </div>
            </div>
         
    </div>
              <script type="text/javascript" src="../assets/chosen-bootstrap/chosen/chosen.jquery.min.js"></script>
    <script type="text/javascript" src="../assets/uniform/jquery.uniform.min.js"></script>
    <script type="text/javascript" src="../assets/bootstrap-datepicker/js/bootstrap-datepicker.js"></script>
    <script type="text/javascript" src="../assets/bootstrap-daterangepicker/date.js"></script>
    <script type="text/javascript" src="../assets/bootstrap-daterangepicker/daterangepicker.js"></script>
    <script src="../js/scripts.js"></script>
</asp:Content>
