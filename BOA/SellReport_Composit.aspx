<%@ Page Title="" Language="C#" MasterPageFile="~/BOA/AdminMaster.master" AutoEventWireup="true" CodeFile="SellReport_Composit.aspx.cs" Inherits="BOA_SellReport_Composit" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
 <script src="https://ajax.googleapis.com/ajax/libs/jquery/3.3.1/jquery.min.js"></script>
<link rel="stylesheet" href="d_newdhr/bootstrap.min.css"/>
<link rel="stylesheet" href="../BOM/d_newcss/css/bootstrap-extended.css"/>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">

<div class="main-content">
    
    <div class="breadcrumbs">
            <ul>
                <li><a href="Default.aspx" title="">Home</a></li>
                <li><a href="#/" title="">Reports</a></li>
                <li><a href="#/" title="">Sales Report</a></li>
            </ul>
        </div>

    <div class="heading-sec">
            <div class="row">
                <div class="col-md-4 column">
                    <div class="heading-profile">
                        <h2>Sales Report</h2>
                        <span>Sales Report Codes & Orders</span>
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
    
    <div class="panel-content">
        <div class="row">
            <div class="col-md-12">
                <div class="mini-stats-sec">
                        <div class="row">
                            <div class="col-md-12">
                                <div class="widget">
                                    <!-- Widget Controls -->
                                    <div class="widget-title">
                                        <ul class="nav nav-pills nav-pills-rounded chart-action float-right btn-group" role="group">
                                            <li class="nav-link active show">Daily</li>
                                            <li class="nav-item">Weekly</li>
                                            <li class="nav-item">Monthly</li>
                                            <li class="nav-item">Annual</li>
                                        </ul>
                                    </div>
                                    
                                    <!-- Widget Content -->                                    
                                    <div class="total-sales-sec">
                                        <%--<div class="circle-chart">
                                            <div class="cirlce-chart-detail">
                                                <span><asp:Label ID="lblTTitle" runat="server" Text="TODAY"></asp:Label> </span>
                                                <h5>
                                                    <asp:Label ID="Labelcnfrm2" runat="server" Text="0"></asp:Label>/<asp:Label ID="Labelpndng2" runat="server" Text="0"></asp:Label></h5>
                                            </div>
                                            <p class="data-attributes">
                                                <span data-peity='{ "fill": ["#faa5ff", "#e8edf2"],   "innerRadius": 56, "radius": 70 }'>
                                                    <asp:Label ID="Label7" runat="server" Text="0"></asp:Label>/<asp:Label ID="Label8" runat="server" Text="0"></asp:Label></span>
                                            </p>
                                        </div>
                                        <!-- Circle Chart -->--%>
                                        <div class="total-sales-info">
                                            <span>Daily</span>
                                            <h3><asp:Label ID="Labelcnfrm" runat="server" Text="0"></asp:Label></h3>
                                            <ul>
                                                <li><span>Code Sales</span>
                                                    <h5>
                                                        <asp:Label ID="Labelpending" runat="server" Text="0"></asp:Label></h5>
                                                </li>
                                                <li><span>Product Sales</span>
                                                    <h5>
                                                        <asp:Label ID="Labelcnfrm1" runat="server" Text="0"></asp:Label></h5>
                                                </li>
                                                
                                            </ul>
                                        </div>
                                     </div>
                                </div>
                              </div>
                        </div>
                    </div>
            </div>
            <div class="col-md-6">

            </div>
        </div>
    </div>
    
    <div class="panel-content"></div>

</div>
</asp:Content>

