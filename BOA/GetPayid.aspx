<%@ Page Title="" Language="C#" MasterPageFile="~/BOA/AdminMaster.master" AutoEventWireup="true" CodeFile="GetPayID.aspx.cs" Inherits="BOA_GetPayIDs" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server">
    <script type="text/javascript">
        jQuery(document).ready(function () {
            params = getParams();
            RequestedID = unescape(params["id"]);

            GetPayout();
            var id = $("#<%=Sel1.ClientID%>").val();

            if (id == undefined) {
                $('#txtgrid').hide();
            }
            else {
                $('#txtgrid').show();
            }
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
                window.location.assign("GetPayids.aspx")
            }

            return params;
        }
        //_______________________Bind Payout Dropdown____________________

        function checkGetPayout(payid, loginids) {

            $.ajax({
                type: "POST",
                url: "getData.asmx/SCGetPayid",
                data: "{Loginid:'" + loginids + "',payid:'" + payid + "'}",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: BindListPayoutstatement,
                error: function (xhr, status, error) {
                    $('html, body').animate({ scrollTop: 0 }, '0.2');
                    $('#errorDiv').show();
                    $('#errorDiv').removeClass().addClass('alert alert-error');
                    $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Error , </strong>There are some technical error. Please Try Again.");
                }

            });
        }
        function BindListPayoutstatement(msg) {

            var table = '';
            var jsonData = msg.d;
            if (jsonData[0].pvIncome > 0) {
                if (RequestedID == 'SPS') {
                    window.location = 'SpayoutStateMents.aspx?id=' + payid;
                }
                if (RequestedID == 'WP') {
                    window.location = 'payout_paywise_weekly.aspx?id=' + payid;
                }
                if (RequestedID == 'TE') {

                    window.location = 'TopEarner.aspx?id=' + payid;
                }

            }
            else {
                $('html, body').animate({ scrollTop: 0 }, '0.2');
                $('#error_bal').show();
                $('#error_bal').removeClass().addClass('alert alert-error');
                $('#error_bal').html("<button data-dismiss='alert' class='close'>×</button> <strong>WARNING, </strong>PAYOUT STATEMEENT NOT GENERATED FOR THIS PAYOUT.");

            }
        }
        function GetPayout() {

            $.ajax({
                type: "POST",
                url: "getData.asmx/GetPayout",
                data: "",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: BuildCategoryDropDownList,
                error: function (xhr, status, error) {
                    $('html, body').animate({ scrollTop: 0 }, '0.2');
                    $('#errorDiv').show();
                    $('#errorDiv').removeClass().addClass('alert alert-error');
                    $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Error , </strong>There are some technical error. Please Try Again.");
                }

            });
        }
        function BuildCategoryDropDownList(result) {
            var JoinCtr = 0;
            var RechargeCtr = 0;
            var table = '<option value="0">--Select Payout ---</option>';
            var jsonData = result.d;
            for (var iCount = 0; iCount < jsonData.length; iCount++) {
                table += '<option value=' + jsonData[iCount].payid + '>' + jsonData[iCount].pay + '</option>';
            }
            $("#<%=Sel1.ClientID%>").html(table);
        }
        //_________________________Bind Grid On Change_____________
        var payid = 0;
        function chan() {
            // debugger;
            payid = $("#<%=Sel1.ClientID%>").val();
            var regno = '<%=Session["MaxReg"] %>'

            //alert(RequestedID);
            if (RequestedID == 'SPS') {
                if (regno != "") {
                    checkGetPayout(payid, regno);
                }
                else {
                    window.location.assign("GetDistrictID.aspx?ID=SPS")
                }
            }
            if (RequestedID == 'WP') {
                //   window.location = 'payout_paywise_weekly.aspx?id=' + payid;
            }
            if (RequestedID == 'PD') {
                window.location = 'getPayoutDeductionsWeekly.aspx?id=' + payid;
            }
            if (RequestedID == 'TDSR') {
                window.location = 'TDSReportsWeekly.aspx?id=' + payid;
            }
            if (RequestedID == 'TE') {
                window.location = 'TopEarners.aspx?id=' + payid;
            }
        }
        //_________________________Bind Grid_________________________
        function getPayoutIncome(payid) {
            $.ajax({
                type: "POST",
                url: "getData.asmx/getPayoutIncomePayidWise",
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
                row += '<td>' + jsonData[iCount].Loginid + '</td>';
                row += '<td>' + jsonData[iCount].fullName + '</td>';
                row += '<td>' + jsonData[iCount].lpv + '</td>';
                row += '<td>' + jsonData[iCount].rpv + '</td>';
                row += '<td>' + jsonData[iCount].paidpv + '</td>';
                row += '<td>' + jsonData[iCount].PVIncome + '</td>';
                row += '<td>' + jsonData[iCount].singleLegIncome + '</td>';
                row += '<td>' + jsonData[iCount].totalincome + '</td>';
                row += '</tr>';
                table += row;
            }
            $('#repMsg').html(table);
            $('#example').dataTable().val(table);

        }

        function callPrint() {
            w = window.open("printwelcome.htm?name=E-Voucher List", "", "location=0,status=1,scrollbars=1,width=1000,height=650");
            w.moveTo(0, 0);
        }
        function Reset() {
            window.location = "getpayids.aspx";
        }
    </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">
    <!-- Top Bar -->
   

    <div class="main-content">
        <div class="breadcrumbs">
            <ul>
                <li><a href="#/" title="">Home</a></li>
                <li><a href="#/" title=""><asp:Label ID="lblSubMain" runat="server"></asp:Label></a></li>
            </ul>
        </div>
        <div class="heading-sec">
            <div class="row">
                <div class="col-md-4 column">
                    <div class="heading-profile">
                        <h2><asp:Label ID="lblMain" runat="server"></asp:Label> </h2>
                        <span>Payout Statement </span>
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
              
                    <!-- BEGIN PAGE HEADER-->
                    
                    <!-- END PAGE HEADER-->
                    <!-- BEGIN PAGE CONTENT-->
                    <!-- BEGIN FORM-->
                    <div class="form-horizontal">
                           <div class="row">
		<div class="col-md-12">
			<div class="inbox-sec">
				<div class="row">
					
					<div class="col-sm-12">
						<div class="inbox-lists">
                                    <div class="inbox-action mainheading">
                                        <h4>
                                            <i class="fa fa-edit"> </i><asp:Label ID="lblPageHead" runat="server"></asp:Label></h4>
                                        <span class="tools"><a href="javascript:;" id="A1" class="icon-chevron-down"></a>
                                        </span>
                                    </div>

                            	<div class="mesages-lists">
								<div id="searchDir" class="stepsForm sf-theme-red">
                                    <div class="ng-pristine ng-valid" id="ManageProductBox" style="min-height: 70px">
                                                <div id="div1" class="col-sm-12">
                                                    <div class="col-sm-2">
                                                    <label class="label-d-height">
                                                        Payout</label>
                                                        </div>
                                                    <div class="col-sm-4">
                                                    <div class="sf_columns">
                                                        <select data-placeholder="-- Cutoff-month --" class="span6" tabindex="-1" id="Sel1"
                                                            runat="server">
                                                        </select>
                                                        </div>
                                                    </div>
                                                     <div id="div_border_bcode" class="col-sm-2">
                                                    <button class="btn btn-9  sky-skin  sml-btn " runat="server" type="reset" id="btn_reset" onclick="chan();">
                                                        Submit</button>
                                                
                                            
                                        
                                    </div>
                                                </div>
                                         
                                               

                                    </div>
                                    </div>
                          
                                <div id="error_bal">
                                </div>
                            </div>
                            <!-- END Enter Evoucher -->

                            <div id="error_Div2" runat="server">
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
</asp:Content>