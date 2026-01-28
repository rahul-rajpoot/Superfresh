<%@ Page Title="" Language="C#" MasterPageFile="~/BOA/adminDynamic.master" AutoEventWireup="true"
    CodeFile="payout_paywise.aspx.cs" Inherits="BOA_payout_paywise" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server">
    <!-- PAGE SPECIFIC SCRIPTS -->
    <link rel="stylesheet" type="text/css" href="../assets/gritter/css/jquery.gritter.css" />
    <link rel="stylesheet" type="text/css" href="../assets/uniform/css/uniform.default.css" />
    <link rel="stylesheet" type="text/css" href="../assets/chosen-bootstrap/chosen/chosen.css" />
    <link rel="stylesheet" type="text/css" href="../assets/bootstrap-daterangepicker/daterangepicker.css" />
    <link rel="stylesheet" href="../assets/data-tables/DT_bootstrap.css" />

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
                // row += '<td>' + jsonData[iCount].fullName + '</td>';
                row += '<td style="text-align:right;">' + jsonData[iCount].CFlpv + '</td>';
                row += '<td style="text-align:right;">' + jsonData[iCount].CFRpv + '</td>';
                row += '<td style="text-align:right;">' + jsonData[iCount].llpv + '</td>';
                row += '<td style="text-align:right;">' + jsonData[iCount].rpv + '</td>';
                row += '<td style="text-align:right;">' + jsonData[iCount].APVR + '</td>';
                row += '<td style="text-align:right;">' + jsonData[iCount].BPVR + '</td>';
                row += '<td style="text-align:right;">' + parseFloat(jsonData[iCount].paidpv).toFixed(2) + '</td>';
                // row += '<td style="text-align:right;">' + jsonData[iCount].PVIncome + '</td>';
                // row += '<td style="text-align:right;">' + jsonData[iCount].pclbincome + '</td>';

                row += '<td style="text-align:right;">' + jsonData[iCount].PVIncome + '</td>';
                // row += '<td style="text-align:right;">' + jsonData[iCount].DirectIncome + '</td>';
                row += '<td style="text-align:right;">' + jsonData[iCount].MatrixPoolIncome + '</td>';
                row += '<td style="text-align:right;">' + jsonData[iCount].totalincome + '</td>';
       
                row += '<td style="text-align:right;">' + jsonData[iCount].DMR + '</td>';
                row += '<td style="text-align:right;">' + jsonData[iCount].YEPbonus + '</td>';
                //row += '<td style="text-align:right;">0.00</td>';
                //row += '<td style="text-align:right;">' + jsonData[iCount].singlelegroyalty + '</td>';

                row += '<td style="text-align:right;">' + jsonData[iCount].RepurchaseIncome + '</td>';
                //row += '<td><input type="checkBox" name="check_list2"  value=' + jsonData[iCount].Loginid + '></td>';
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
            window.location = "PayoutReport.aspx";
        }

    </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">
    <!-- BEGIN PAGE -->
    <div id="main-content">
        <!-- BEGIN PAGE CONTAINER-->
        <div class="container-fluid">
            <!-- BEGIN PAGE HEADER-->
            <div class="row-fluid">
                <div class="span12">
                    <h3 class="page-title">Payout Report <small></small>
                    </h3>
                </div>
            </div>
            <!-- END PAGE HEADER-->
            <!-- BEGIN PAGE CONTENT-->
            <!-- BEGIN FORM-->
            <div class="form-horizontal">
                <!-- EVOUCHER DETAILS -->
                <div class="row-fluid">
                    <div class="span12">
                        <div class="widget">
                            <div class="widget-title">
                                <h4>
                                    <i class="icon-edit"></i>Payout Report</h4>
                                <%-- <input type="button" id="btnExport" onclick="tableToExcel('example', ' Payout Report', 'Payout Report');" value=" Export" />--%>
                                <span class="tools"><a href="javascript:;" id="A1" class="icon-chevron-down"></a>
                                </span>
                            </div>
                            <div class="widget-body">
                                <div class="span6" style="width:360px;">
                                    <div class="control-group">
                                        <label class="control-label" style="text-align: right; padding: 0px;">
                                            Payout No.</label>
                                        <div class="controls">
                                            <asp:Label ID="lblPayout" runat="server"></asp:Label>
                                        </div>
                                    </div>
                                </div>
                                <div class="span6" id="replink" runat="server" visible="false">
                                    <div class="control-group">
                                        <div class="control-label" style="padding:0px;">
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
                    <!-- END Enter Evoucher -->
                    <br clear="all">
                    <div id="error_Div2" runat="server">
                    </div>
                    <div id="error_bal">
                    </div>
                </div>
                <div class="row-fluid" id="txtgrid">
                    <div class="span12">
                        <div class="widget">
                            <div class="widget-title">
                                <h4>
                                    <i class="icon-list-ol"></i>Payout Report 
                                </h4>
                                <span class="tools"><a href="#" class="icon-download-alt element" data-original-title="Download" onclick="tableToExcel('example', ' Payout Report', 'Payout Report');" data-toggle="tooltip" data-placement="top"></a><a href="#" class="icon-print element"
                                    data-original-title="Print" onclick="callPrint();" data-toggle="tooltip" data-placement="top"></a><a href="javascript:;" class="icon-chevron-down"></a>
                                    <!--<a href="javascript:;" class="icon-remove"></a>-->
                                </span>
                            </div>
                            <div class="widget-body" style="overflow-x: scroll; overflow-y: hidden;" id="printT">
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
                                            <th rowspan="2" class="hidden-phone">PV Matching Income
                                            </th>
											<th rowspan="2" class="hidden-phone">Billionaire Club
                                            </th>
                                             <th rowspan="2" class="hidden-phone">Total Income
                                            </th>
                                            
                                            <th style="text-align: center;" colspan="2" class="hidden-phone">Deduction
                                            </th>
                                           
                                         
                                           
                                             <th rowspan="2" class="hidden-phone">Payable Income
                                            </th>
                                        </tr>
                                        <tr>
                                            <th class="hidden-phone">Leg L
                                            </th>
                                            <th class="hidden-phone">Leg R
                                            </th>
                                            <th class="hidden-phone">PV-L
                                            </th>
                                            <th class="hidden-phone">PV-R
                                            </th>
                                            <th class="hidden-phone">TOTAL PV-L
                                            </th>
                                            <th class="hidden-phone">TOTAL PV-R
                                            </th>
                                            <th class="hidden-phone">TDS
                                            </th>
                                             <th class="hidden-phone">Admin Charges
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
                </div>
            </div>
            <!-- END PAGE CONTAINER-->
        </div>
        <script type="text/javascript" src="../assets/chosen-bootstrap/chosen/chosen.jquery.min.js"></script>
        <script type="text/javascript" src="../assets/uniform/jquery.uniform.min.js"></script>
        <script type="text/javascript" src="../assets/data-tables/jquery.dataTables.js"></script>
        <script type="text/javascript" src="../assets/data-tables/DT_bootstrap.js"></script>
        <script type="text/javascript" src="../assets/bootstrap-datepicker/js/bootstrap-datepicker.js"></script>
        <script type="text/javascript" src="../assets/bootstrap-daterangepicker/date.js"></script>
        <script type="text/javascript" src="../assets/bootstrap-daterangepicker/daterangepicker.js"></script>
        <script src="../js/scripts.js"></script>
        <!-- END JAVASCRIPTS -->
    </div>
</asp:Content>
