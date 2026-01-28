<%@ Page Title="" Language="C#" MasterPageFile="~/BOA/AdminMaster.master" AutoEventWireup="true" CodeFile="PaymentSummary.aspx.cs" Inherits="BOA_PaymentSummary" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <div class="main-content">
        <div class="breadcrumbs">
            <ul>
              <li><a href="Default.aspx" title="">Dashboard</a></li>
                <li><a href="#" title="">Reports</a></li>
              <li><a href="#" title="">Payout Summary</a></li>
            </ul>
        </div>
        <div class="heading-sec">
            <div class="row">
                <div class="col-md-4 column">
                    <div class="heading-profile">
                        <h2>Payout Summary</h2>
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
                                            <i class="fa fa-edit"></i> Payout Summary</h4>
                                    </div>
                            <div class="mesages-lists">
								<div id="searchDir" class="stepsForm sf-theme-red">
                                     <div class=" ng-pristine ng-valid" action="#">
                                    <div class="row" id="ManageProductBox">

                                        <asp:DropDownList ID="ddlPayType" runat="server" AutoPostBack="True" OnSelectedIndexChanged="ddlPayType_SelectedIndexChanged">
                                            <asp:ListItem Text="Daily" Value="Daily"></asp:ListItem>
                                            <asp:ListItem Text="Weekly" Value="Weekly"></asp:ListItem>
                                            <asp:ListItem Text="Monthly" Value="Monthly"></asp:ListItem>
                                            <asp:ListItem Text="Annual" Value="Annual"></asp:ListItem>
                                        </asp:DropDownList>                                        
                                            <p align="center" id="progressbar">
                                            </p>
                                        
                                    </div>
                                         <div class="row">
                                             <asp:Label ID="lblCap" Font-Bold="true" runat="server"></asp:Label>: <asp:Label ID="lblValue" CssClass="badge green-skin" runat="server" Text="0.00"></asp:Label>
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
                </div>
            </div>
        </div>

</asp:Content>

