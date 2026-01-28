<%@ Page Title="" Language="C#" MasterPageFile="~/BOA/AdminMaster.master" AutoEventWireup="true" CodeFile="PayoutsReportM.aspx.cs" Inherits="BOA_PayoutsReports" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server">


    
    <script type="text/javascript" src="http://ajax.googleapis.com/ajax/libs/jqueryui/1.8.1/jquery-ui.min.js"></script>
    <script type="text/javascript">
        jQuery(document).ready(function () {
            SearchText();

            var id = document.getElementById('ctl00_ContentPlaceHolder1_txtUserName').value;

            if (id == "") {
                $('#txtgrid').hide();
            }
            else {
                $('#txtgrid').show();
            }
        });
        ///_________________________Bind Grid On Change_____________
        function chan() {
            var payid = document.getElementById('ctl00_ContentPlaceHolder1_txtUserName').value;

            if (payid == "") {
                $('#txtgrid').hide();
            }
            else {
                $('#txtgrid').show();
                getPayoutIncome(payid)
            }
        }

        function SearchText() {
            $(".autosuggest1").autocomplete({
                source: function (request, response) {
                    $.ajax({
                        type: "POST",
                        contentType: "application/json; charset=utf-8",
                        url: "getdata.asmx/GetAutoCompleteuser",
                        data: "{'username':'" + document.getElementById('ctl00_ContentPlaceHolder1_txtUserName').value + "'}",
                        dataType: "json",
                        success: function (data) {
                            response(data.d);
                        },
                        error: function (result) {

                        }
                    });
                }
            });
        }

        //_________________________Bind Grid_________________________
        function getPayoutIncome(payid) {
            $.ajax({
                type: "POST",
                url: "Payoutreport.asmx/getPayoutIncomeMemberWise",
                data: "{Loginid:'" + payid + "',payid:''}",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: BindActivetionRequest1,
                error: function (xhr, status, error) {

                }

            });
        }
        function BindActivetionRequest1(msg) {

            //,mp.travelBonus,mp.YEPbonus,mp.carFund,mp.houseFund,mp.chairmanGlobalFund , mp.carfundRate ,mp.Yepbrate   ,mp.travelbonusRate    ,mp.housefundRate     ,mp.chairmanGFlevel,chairmanGFPoint
            var table = '';
            $('#repMsg').html('');
            var jsonData = msg.d;
            for (var iCount = 0; iCount < jsonData.length; iCount++) {
                var row = '<tr>';
                row += '<td >' + (iCount + 1) + '</td>';
                row += '<td>' + jsonData[iCount].payid + '</td>';
                row += '<td style="text-align:right;">' + jsonData[iCount].CFlpv + '</td>';
                row += '<td style="text-align:right;">' + jsonData[iCount].CFRpv + '</td>';
                row += '<td style="text-align:right;">' + jsonData[iCount].llpv + '</td>';
                row += '<td style="text-align:right;">' + jsonData[iCount].rpv + '</td>';
                row += '<td style="text-align:right;">' + jsonData[iCount].APVR + '</td>';
                row += '<td style="text-align:right;">' + jsonData[iCount].BPVR + '</td>';
                row += '<td style="text-align:right;  display:none;">' + parseFloat(jsonData[iCount].paidpv).toFixed(2) + '</td>';
                //row += '<td style="text-align:right;">' + jsonData[iCount].PVIncome + '</td>';
                // row += '<td style="text-align:right;">' + jsonData[iCount].pclbincome + '</td>';
                // row += '<td style="text-align:right;">' + jsonData[iCount].Achvmntbonus + '</td>';
                // row += '<td style="text-align:right;">' + jsonData[iCount].CALB + '</td>';
                row += '<td style="text-align:right;  display:none;">' + jsonData[iCount].DirectIncome + '</td>';
                row += '<td style="text-align:right;">' + jsonData[iCount].PVIncome + '</td>';
                //row += '<td style="text-align:right;">0.00</td>';
                row += '<td style="text-align:right;  display:none; ">' + jsonData[iCount].DMR + '</td>';
                // row += '<td style="text-align:right;">0.00</td>';
                // row += '<td style="text-align:right;">0.00</td>';
                row += '<td style="text-align:right; display:none;">' + jsonData[iCount].singlelegroyalty + '</td>';
                // row += '<td style="text-align:right;">0.00</td>';
                // row += '<td style="text-align:right;">0.00</td>';
                // row += '<td style="text-align:right;">0.00</td>';
                // row += '<td style="text-align:right;">0.00</td>';
                // row += '<td style="text-align:right;">0.00</td>';
                row += '<td style="text-align:right;">' + jsonData[iCount].MatrixPoolIncome + '</td>';
                row += '<td style="text-align:right;">' + jsonData[iCount].totalincome + '</td>';

                //row += '<td><input type="checkBox" name="check_list2"  value=' + jsonData[iCount].Loginid + '></td>';
                row += '</tr>';
                table += row;
            }
            $('#hide').hide();
            //  $('#lblpayoutDate').html(' Payout date:' + jsonData[0].payid + '-' + jsonData[iCount - 1].payid + '');
            $('#repMsg').html(table);
            $('#example').dataTable().val(table);
            $('#progressdiv').html('');

        }

        function chana() {

            var name = 'Payout Roport Of: ' + document.getElementById('ctl00_ContentPlaceHolder1_txtUserName').value;
            tableToExcel('example', 'Payout Roport', name);

        }
        function callPrint() {

            w = window.open("printwelcome.htm?name=Payout Roport", "", "location=0,status=1,scrollbars=1,width=1000,height=650");
            w.moveTo(0, 0);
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
                        <h2>Payout Report</h2>
                        <span>Member Wise Payout Report </span>
                    </div>
                </div>
                <div class="col-md-8 column" style="display:none">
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
          
                  

                    <div class="form-horizontal">
                        <!-- EVOUCHER DETAILS -->
                        <div class="row">
		<div class="col-md-12" >
			<div class="inbox-sec">
				<div class="row">
					
					<div class="col-sm-12">
						<div class="inbox-lists">
                                    <div class="inbox-action mainheading">
								<h4><i class="fa fa-filter"></i> filter</h4>
							</div>

                            <div class="mesages-lists">
								<div id="searchDir" class="stepsForm sf-theme-red">



                                    <div class="ng-pristine ng-valid" id="ManageProductBox">
                                        <div class="row  form-horizontal">
                                                <div id="div1">
                                                    <div class="col-sm-2">
                                                    <label class="label-d-height">
                                                        Username</label>
                                                        </div>
                                                    <div class=" col-sm-4">
                                                    <div class="sf_columns">
                                                        <input type="text" id="txtUserName" class="autosuggest1 span8  classic-search" placeholder="Enter User Name" runat="server" />
                                                        </div>
                                                    </div>
                                                    <div class=" col-sm-2">
                                                    <button class="btn btn-9  sky-skin  sml-btn " type="button" id="SchButton" onclick="chan();" runat="server">
                                                            search
                                                        </button>
                                                        </div>
                                                </div>
                                            


                                            <div class="span6">
                                                <div id="div_border_bcode" class="control-group">
                                                </div>
                                            </div>
                                            <p align="center" id="progressbar">
                                            </p>
                                        </div>
                                    </div>
                                


                            <!-- END Enter Evoucher -->
                            <div id="error_Div2" runat="server">
                            </div>
                            <div id="error_bal">
                            </div>







                            </div>
                            </div> </div>
                            </div>
                    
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
                                    <div class="table-responsive" id="printT">
                                        <table class="table table-bordered table-hover" id="example" style="width:100% !important;">

                                            <thead>
                                                <tr style="background-color: #F0F0F0;" id="hide">
                                                    <td colspan="30" id="lblpayoutDate"></td>
                                                </tr>
                                                <tr style="background-color: #F0F0F0">
                                                    <th rowspan="2">#
                                                    </th>
                                                    <th rowspan="2">PayId
                                                    </th>

                                                    <th style="text-align: center;" colspan="2" class="hidden-phone">B/F PV
                                                    </th>
                                                    <th style="text-align: center;" colspan="4" class="hidden-phone">Current PV
                                                    </th>
                                                    <th rowspan="2" class="hidden-phone" style="display: none;">Matched PV
                                                    </th>
                                                    <th rowspan="2" class="hidden-phone" style="display: none;">Level Income
                                                    </th>
                                                    <th rowspan="2" class="hidden-phone">Pair Matching Imcome
                                                    </th>
                                                    <th rowspan="2" class="hidden-phone" style="display: none;">Downline Matching Income
                                                    </th>
                                                    <th rowspan="2" class="hidden-phone" style="display: none;">Single Leg Royalty
                                                    </th>
                                                    <th rowspan="2" class="hidden-phone">Billionaire Club
                                                    </th>
                                                    <th rowspan="2" class="hidden-phone">Total Income
                                                    </th>
                                                </tr>
                                                <tr>
                                                    <th class="hidden-phone">Group A
                                                    </th>
                                                    <th class="hidden-phone">Group B
                                                    </th>
                                                    <th class="hidden-phone">Group A
                                                    </th>
                                                    <th class="hidden-phone">Group B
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