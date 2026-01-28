<%@ Page Title="" Language="C#" MasterPageFile="~/BOA/AdminMaster.master" AutoEventWireup="true" CodeFile="PaymentsRelease.aspx.cs" Inherits="BOA_PaymentsRelease" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server">
    <script>
        var CurrencyCode = '<%= Session["A_CurrencyCode"] %>';
        var CurrencyRate = '<%= Session["A_CurrencyRate"] %>';
        var CurrencySymbol = '<%= Session["A_CurrencySymbol"] %>';
        var ADID = '<%= Session["ADID"] %>';
        //---------------- Get data-------------------//
        jQuery(document).ready(function () {

        });

        // bankbind
        function Getddlbank() {

            $.ajax({
                type: "POST",
                url: "PayoutPayment.asmx/Getddlcombank",
                data: "",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: BuildCategoryDropDownList1,
                error: function (xhr, status, error) {
                    $('html, body').animate({ scrollTop: 0 }, '0.2');
                    $('#errorDiv').show();
                    $('#errorDiv').removeClass().addClass('alert alert-error');
                    $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Error , </strong>There are some technical error. Please Try Again.");
                }

            });
        }
        function BuildCategoryDropDownList1(result) {
            var JoinCtr = 0;
            var RechargeCtr = 0;
            var table = '<option value="0">-- Select Bank --</option>';
            var jsonData = result.d;
            for (var iCount = 0; iCount < jsonData.length; iCount++) {
                table += '<option value=' + jsonData[iCount].PayID + '>' + jsonData[iCount].pay + '</option>';
            }
            $("#<%=bankselect.ClientID%>").html(table);
        }
    </script>
    <script>

        function Reset() {
            window.location = "Payoutpayments.aspx";
        }

        function back() {
            window.location = "Payoutpayments.aspx";
        }
    </script>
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
                        <h2>Manage Brand</h2>
                        <span>Manage your Brand</span>
                    </div>
                </div>
                <div class="col-md-8 column">
                    <div class="top-bar-chart">
                        <div class="quick-report">
                            <div class="quick-report-infos">
                                <p>Total Business</p>
                                <h3>$21,561.21</h3>
                            </div>
                            <span class="bar2">5,7,4,6,9,10,13,6,5,4,7,6,5,3</span>
                        </div>
                        <div class="quick-report">
                            <div class="quick-report-infos">
                                <p>Amount Distributed</p>
                                <h3>17,561</h3>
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
                    <!-- BEGIN PAGE HEADER-->
                    <div class="row-fluid">
                        <div class="span12">
                            <h3 class="page-title">Payment Release <small>Release Payment Of Member</small>
                            </h3>
                            <ul class="breadcrumb">
                                <li><a href="Default.aspx"><i class="icon-home"></i></a><span class="divider">&nbsp;</span></li>
                                <li><a href="#">Finacial Manager</a> <span class="divider">&nbsp;</span></li>
                                <li><a href="sellEpin.aspx">Payment Release</a><span class="divider-last">&nbsp;</span></li>
                                <li class="pull-right search-wrap">
                                    <form class="hidden-phone" action="MemberSearch.aspx" method="get">
                                        <div class="search-input-area">
                                            <input id="Quick_member_Serch" class="search-query" type="text" placeholder="Quick Member Search">
                                            <i class="icon-search" id="btn_QuickMemberSearch"></i>
                                        </div>
                                    </form>
                                </li>
                            </ul>
                        </div>
                    </div>
                    <!-- END PAGE HEADER-->
                    <!-- BEGIN PAGE CONTENT-->
                    <!-- BEGIN FORM-->
                    <!-- USER DETAILS -->
                    <div class="row-fluid">
                        <div class="span12">
                            <div class="widget">
                                <div class="widget-title">
                                    <h4>
                                        <i class="icon-user"></i>Payment Form</h4>
                                    <span class="tools"><a href="javascript:;" class="icon-chevron-down"></a></span>
                                </div>
                                <div id="errorDiv">
                                </div>
                                <div id="successDiv" runat="server" visible="false" class="alert alert-success">
                                    <button data-dismiss="alert" class="close">
                                        ×</button>
                                    <asp:Label ID="lblSuccessText" runat="server" EnableViewState="false"></asp:Label>
                                </div>
                                <div class="widget-body">
                                    <div action="#" class="form-horizontal">
                                        <div class="span6">
                                            <div class="control-group">
                                                <label class="control-label">
                                                    No. Of Person</label>
                                                <div class="controls input-icon">
                                                    <div class="input-append">
                                                        <asp:TextBox ID="txtnomember" runat="server" Enabled="false" CssClass="span6"></asp:TextBox>
                                                    </div>
                                                </div>
                                            </div>
                                            <div class="control-group">
                                                <label class="control-label">
                                                    Net Payble</label>
                                                <div class="controls">
                                                    <asp:TextBox ID="txtnetpayble" runat="server" Enabled="false" CssClass="span10"></asp:TextBox>
                                                </div>
                                            </div>
                                        </div>
                                        <div class="span6">
                                            <div class="control-group">
                                                <label class="control-label">
                                                    Total Amount</label>
                                                <div class="controls">
                                                    <asp:TextBox ID="txtamount" runat="server" Enabled="false" CssClass="span10"></asp:TextBox>
                                                </div>
                                            </div>
                                        </div>
                                        <br clear="all">
                                    </div>
                                </div>
                            </div>
                            <!-- END SAMPLE FORM widget-->
                        </div>
                    </div>
                    <!-- END USER DETAILS -->
                    <!-- PAYMENT DETAILS -->
                    <div class="row-fluid">
                        <div class="span12">
                            <div class="widget">
                                <div class="widget-title">
                                    <h4>
                                        <i class="icon-money"></i>Payment Details</h4>
                                    <span class="tools"><a href="javascript:;" class="icon-chevron-down"></a></span>
                                </div>
                                <div class="widget-body">
                                    <div action="#" class="form-horizontal">
                                        <div class="span6">
                                            <div id="divPaymentmode" class="control-group">
                                                <label class="control-label">
                                                    Mode of Payment</label>
                                                <div class="controls">
                                                    <asp:DropDownList ID="ddlmode" runat="server">
                                                        <asp:ListItem Value="0">--Select--</asp:ListItem>
                                                        <asp:ListItem Value="1">Cash</asp:ListItem>
                                                        <asp:ListItem Value="2">Bank Transfer</asp:ListItem>
                                                        <asp:ListItem Value="3">Cheque</asp:ListItem>
                                                        <asp:ListItem Value="4">Draft</asp:ListItem>
                                                    </asp:DropDownList>
                                                </div>
                                            </div>
                                            <div id="Refdetails" class="control-group">
                                                <label class="control-label">
                                                    Bank Name</label>
                                                <div class="controls">
                                                    <%--<asp:TextBox ID="txtbank" runat="server" CssClass="span10"></asp:TextBox>--%>
                                                    <asp:DropDownList ID="bankselect" runat="server">
                                                    </asp:DropDownList>
                                                </div>
                                            </div>
                                        </div>
                                        <div id="payments" class="span6">
                                            <div class="control-group">
                                                <label class="control-label">
                                                    Payment Date</label>
                                                <div class="controls">
                                                    <asp:TextBox ID="txtdate" CssClass="m-ctrl-medium date-picker span10" runat="server"></asp:TextBox>
                                                </div>
                                            </div>
                                        </div>
                                        <br clear="all">
                                        <p align="center">
                                            <asp:Button ID="Button1" runat="server" CssClass="btn btn-success" Text="Confirm"
                                                OnClick="Button1_Click" />
                                            <button class="btn btn-danger" runat="server" type="button" id="Button2" onclick="Reset();">
                                                <i class="icon-ban-circle icon-white"></i>Back</button>
                                            <button class="btn btn-success" runat="server" type="button" id="Button3" onclick="back();">
                                                <i class="icon-ban-circle icon-white"></i>LOT</button>
                                        </p>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                    <!-- END PAYMENT DETAILS -->
                    <!-- END FORM-->
                    <!-- END PAGE CONTENT-->
                </div>
                <!-- END PAGE CONTAINER-->
            </div>
        </div>
    </div>
</asp:Content>
