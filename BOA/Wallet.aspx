<%@ Page Title="" Language="C#" MasterPageFile="~/BOA/AdminMaster.master" AutoEventWireup="true" CodeFile="Wallet.aspx.cs" Inherits="BOA_Wallet" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">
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
                        <h2>Wallet</h2>
                        <span>Wallet Summary</span>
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


        <div class="panel-content ng-scope">
            <div id="main-content">
                <!-- BEGIN PAGE CONTAINER-->

                <!-- BEGIN PAGE HEADER-->

                <div class="form-horizontal">



                    <!-- EVOUCHER DETAILS -->

                    <div class="row">
                        <div class="col-md-12">
                            <div class="inbox-sec">
                                <div class="row">

                                    <div class="col-sm-12">
                                        <div class="inbox-lists">

                                            <div class="inbox-action mainheading">
                                                <h4><i class="fa fa-credit-card"></i>Wallet Type </h4>
                                            </div>
                                         <%--   <div id="errorDiv">
                                                <asp:Label ID="error" runat="server" Style="color: green; margin-left: 35%"></asp:Label>
                                            </div>--%>
                                            <div class="mesages-lists">
                                                <div id="searchDir" class="stepsForm sf-theme-red">
                                                    <div class="ng-pristine ng-valid">
                                                        <div class="row">
                                                            <div class="col-sm-6">
                                                                <label class=" ">
                                                                    Select Wallet</label>
                                                                <div class="controls">
                                                                    <asp:DropDownList ID="ddlwallet" runat="server" class="form-control" TabIndex="-1"
                                                        data-placement="right" data-original-title="Select Wallet"  OnSelectedIndexChanged="ddltitle_SelectedIndexChanged" AutoPostBack="true">
                                                       <asp:ListItem Value="NULL">-- Select Wallet --</asp:ListItem>
                                                        <asp:ListItem Value="0">Wallet 1(Commissions)</asp:ListItem>
                                                        <asp:ListItem Value="1">Wallet 2(Token)</asp:ListItem>                                                        
                                                       </asp:DropDownList>
                                                        
                                                                </div>
                                                            </div>
                                                            
                                                        </div>
                                                    </div>
                                                  
                                                </div>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                                <!-- END EVOUCHER DETAILS -->
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>









    </div>


</asp:Content>

