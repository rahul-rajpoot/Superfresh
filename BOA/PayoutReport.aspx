<%@ Page Title="" Language="C#" MasterPageFile="~/BOA/AdminMaster.master" AutoEventWireup="true" CodeFile="PayoutReport.aspx.cs" Inherits="BOA_PayoutReports" %>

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
        jQuery(document).ready(function () {
            GetPayout();
            var id = $("#<%=Sel1.ClientID%>").val();
        
        });
        //_______________________Bind Payout Dropdown____________________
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
            var table = '<option value="0">-- Select Payout ---</option>';
            var jsonData = result.d;
            for (var iCount = 0; iCount < jsonData.length; iCount++) {
                table += '<option value=' + jsonData[iCount].payid + '>' + jsonData[iCount].pay + '</option>';
            }
            $("#<%=Sel1.ClientID%>").html(table);
        }
        //_________________________Bind Grid On Change_____________
        function chan() {
            var payid = $("#<%=Sel1.ClientID%>").val();
            //'<%=Session["payiddetail"]%>' = $("#<%=Sel1.ClientID%>").text();
            if (payid == "") {
            }
            else {

                window.location = 'Repurchase_Report.aspx?id=' + payid;
            }
        }
        
        function callPrint() {
            w = window.open("printwelcome.htm?name=E-Voucher List", "", "location=0,status=1,scrollbars=1,width=1000,height=650");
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
                    <!-- BEGIN PAGE HEADER-->

                    <!-- END PAGE HEADER-->
                    <!-- BEGIN PAGE CONTENT-->
                    <!-- BEGIN FORM-->
                    <div class="form-horizontal">
                        <!-- EVOUCHER DETAILS -->
                       	<div class="row">
		<div class="col-md-12" >
			<div class="inbox-sec">
				<div class="row">
					
					<div class="col-sm-12">
						<div class="inbox-lists">
                                    <div class="inbox-action mainheading">
                                        <h4>
                                            <i class="fa fa-edit"></i> Payout Report</h4>
                                    </div>
                            <div class="mesages-lists">
								<div id="searchDir" class="stepsForm sf-theme-red">
                                     <div class=" ng-pristine ng-valid" action="#">
                                    <div class="row" id="ManageProductBox">
                                                <div id="div1" class="col-sm-12">
                                                    <div class="col-sm-2">
                                                    <label class="label-d-height">
                                                        Payout</label>
                                                        </div>
                                                    <div class="col-sm-4">
                                                    <div class="sf_columns input-icon">
                                                        <select data-placeholder="-- Select Payout --" class="span10" tabindex="-1" id="Sel1"
                                                            runat="server" onchange="chan();">
                                                        </select>
                                                    </div>
                                                        </div>
                                                    <div id="div_border_bcode" class="col-sm-2">
                                                    <button class="btn btn-9  sky-skin  sml-btn " runat="server" type="reset" id="btn_reset" onclick="Reset();">
                                                        Reset</button>
                                                </div>
                                                </div>
                                      
                                                
                                           

                                            <p align="center" id="progressbar">
                                            </p>
                                        
                                    </div>
                                </div>
                            </div>
                            <!-- END Enter Evoucher -->
                            <div id="error_Div2" runat="server">
                            </div>
                            <div id="error_bal">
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
    </div></div>
    </div>
</asp:Content>