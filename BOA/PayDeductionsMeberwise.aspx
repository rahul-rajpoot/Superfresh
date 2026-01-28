<%@ Page Title="" Language="C#" MasterPageFile="~/BOA/AdminMaster.master" AutoEventWireup="true" CodeFile="PayDeductionsMeberwise.aspx.cs" Inherits="BOA_PayouDeductionsMeberwis" %>
<%@ Register Src="~/BOM/UserControl/DistributorDetails.ascx" TagPrefix="UserControl"
    TagName="Distributor" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server">
    <script type="text/javascript">

        var mloginid = '<%= Session["MloginiD"] %>';
        var regno = '<%= Session["MaxReg"] %>';

        jQuery(document).ready(function () {
            GetSponsorList();
            var payid = '0';
            if (payid == '0' && regno == 0) {
                $('#txtgrid').hide();

            }
            else {
                $('#txtgrid').show();

                getPayoutdeduct(payid, regno);
            }

        });

        //_______________________________________________Get All Sponsor List _________________________________________

        function GetSponsorList() {
            var username = '<%=  Session["Mloginid"] %>';

            $.ajax({
                type: "POST",
                url: "getData.asmx/GetSponsorList",
                data: "{loginid:'" + username + "' }",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: BindSponsorList,
                error: function (xhr, status, error) {

                }

            });
        }
        function BindSponsorList(ResultData) {
            var table = '';
            var jsonData = ResultData.d;
            for (var iCount = 0; iCount < jsonData.length; iCount++) {
                var row = '<tr>';
                row += '<td>' + (iCount + 1) + '</td>';
                row += '<td><a onclick="GetAnchorValue(this);"  href="#"  >' + jsonData[iCount].Loginid + '</a>  <span class="hidden-desktop hidden-tablet">on ' + jsonData[iCount].regDate + '</span></td>';
                row += '<td class="hidden-phone">' + jsonData[iCount].fullName + '</td>';
                row += '<td class="hidden-phone">' + jsonData[iCount].regDate + '</td>';
                row += '<td>' + jsonData[iCount].mobileNo + '</td>';
                //                row += '<td>' + jsonData[iCount].BoardName + '</td>';
                row += '<td>' + jsonData[iCount].kitcode + ' - ' + (parseFloat(jsonData[iCount].kitpv) * (parseFloat(CurrencyRate))).toFixed(2) + '</td>';
                row += '<td>' + jsonData[iCount].SponsorCount + '</td>';
                row += '<td><span class="label label-' + jsonData[iCount].colorclass + '">' + jsonData[iCount].statusconf + '</span></td>';
                row += '</tr>';
                table += row;
            }
            $('#repMsg').html(table);
            $('#example').dataTable().val(table);
            $('#DisableDiv').html("");
            // $('#progressicon_text').html("");

        }

        //_________________________Bind Grid_________________________
        function getPayoutdeduct(payid, regno) {

            $.ajax({
                type: "POST",
                url: "Payoutreport.asmx/getPayoutdeductionPayidWise",
                data: "{payid:'" + payid + "',regno:" + regno + "}",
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
                // row += '<td style="text-align:right;">' + jsonData[iCount].TF + '</td>';
                //  row += '<td style="text-align:right;">' + jsonData[iCount].CF + '</td>';
                //  row += '<td style="text-align:right;">' + jsonData[iCount].HF + '</td>';
                //  row += '<td style="text-align:right;">' + jsonData[iCount].YEP + '</td>';
                //   row += '<td style="text-align:right;">' + jsonData[iCount].CGRC + '</td>';
                row += '<td style="text-align:right;">' + jsonData[iCount].totaldeduction + '</td>';
                row += '<td style="text-align:right;">' + jsonData[iCount].netpayable + '</td>';
                row += '</tr>';
                table += row;
            }
            $('#repMsg').html(table);
            $('#example').dataTable().val(table);

        }

        function callPrint() {
            w = window.open("printwelcome.htm?name=Payout Deduction", "", "location=0,status=1,scrollbars=1,width=1000,height=650");
            w.moveTo(0, 0);
        }
        function Reset() {
            window.location = "PayDeductionsmemberwise.aspx";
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
                <div class="container-fluid">
                 
                    <div class="form-horizontal">
                        <!-- EVOUCHER DETAILS -->
                        <div class="row" id="notpayid">
                         	<div class="col-md-12" >
			<div class="inbox-sec">
				<div class="row">
					
					<div class="col-sm-12">
						<div class="inbox-lists">
                                  
                                    <!-- Member Details Status CONTENT -->
                                    <usercontrol:distributor id="Distributroid1" runat="server" />
                          
                                    <div id="error_Div2" runat="server">
                                    </div>
                                    <div id="error_bal">
                                    </div></div></div></div></div>
                                <div class="inbox-sec">
				<div class="row">
					
					<div class="col-sm-12">
                                <div class="inbox-lists" id="txtgrid">
                              
                                                     <div class="inbox-action mainheading">
                                                         <div class="row">
                        <div class="col-sm-6">
                                                <h4>
                                                    <i class="fa fa-list-ol"></i>Payout Deduction List
                                                </h4>	</div>
                            <div class="col-sm-6">
                                                <span class="tools"><a href="#" onclick="tableToExcel('example', 'Payout Deduction' , 'TABLE HEADER ALL LIST')"
                                                    class="icon-download-alt element" data-original-title="Download" data-toggle="tooltip"
                                                    data-placement="top"></a><a href="javascript:;" class="icon-print element" data-original-title="Print"
                                                        onclick="callPrint();" data-toggle="tooltip" data-placement="top"></a><a href="javascript:;"
                                                            class="icon-chevron-down"></a><a href="javascript:;" class="icon-remove"></a></span>
                                            </div>
                                                         </div></div>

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
                                                            <%-- <th class="hidden-phone">
                                                        TF Lock
                                                    </th>
                                                    <th class="hidden-phone">
                                                        CF Lock
                                                    </th>
                                                    <th class="hidden-phone">
                                                        HF Lock
                                                    </th>
                                                    <th class="hidden-phone">
                                                        YEP Lock
                                                    </th>
                                                    <th class="hidden-phone">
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
                        </div></div>
                    </div>
                </div>  </div>
                    </div></div>
                    </div>
                </div>  </div>
                    </div>
                </div>
    </div>
        </div>
</asp:Content>