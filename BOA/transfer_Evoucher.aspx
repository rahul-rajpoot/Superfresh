<%@ Page Title="" Language="C#" MasterPageFile="~/BOA/adminDynamic.master" AutoEventWireup="true"
    CodeFile="transfer_Evoucher.aspx.cs" Inherits="BOA_transfer_Evoucher" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server">
    <!-- PAGE SPECIFIC SCRIPTS -->
    <link href="../assets/fancybox/source/jquery.fancybox.css" rel="stylesheet" />
    <link rel="stylesheet" type="text/css" href="../assets/gritter/css/jquery.gritter.css" />
    <link rel="stylesheet" type="text/css" href="../assets/uniform/css/uniform.default.css" />
    <link rel="stylesheet" type="text/css" href="../assets/chosen-bootstrap/chosen/chosen.css" />
    <link rel="stylesheet" type="text/css" href="../assets/bootstrap-datepicker/css/datepicker.css" />
    <link rel="stylesheet" href="../assets/data-tables/DT_bootstrap.css" />
    <!--- PAGE SPECIFIC SCRIPTS ENDS -->
    <!--  LOGIC SCRIPTS -->
    <script src="../Controler%20JS/transfer_Evoucher.js" type="text/javascript"></script>
    <!--  LOGIC SCRIPTS END -->
    <script>
        var CurrencyCode = '<%= Session["A_CurrencyCode"] %>';
        var CurrencyRate = '<%= Session["A_CurrencyRate"] %>';
        var CurrencySymbol = '<%= Session["A_CurrencySymbol"] %>';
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
                    <!-- BEGIN THEME CUSTOMIZER
                   <div id="theme-change" class="hidden-phone">
                       <i class="icon-cogs"></i>
                        <span class="settings">
                            <span class="text">Theme:</span>
                            <span class="colors">
                                <span class="color-default" data-style="default"></span>
                                <span class="color-gray" data-style="gray"></span>
                                <span class="color-purple" data-style="purple"></span>
                                <span class="color-navy-blue" data-style="navy-blue"></span>
                            </span>
                        </span>
                   </div>-->
                    <!-- END THEME CUSTOMIZER-->
                    <h3 class="page-title">
                        Card Transfer  <small></small>
                    </h3>
                    <ul class="breadcrumb">
                        <li><a href="Default.aspx"><i class="icon-home"></i></a><span class="divider">&nbsp;</span></li>
                        <li><a href="transfer_Evoucher.aspx">Card Manager</a> <span class="divider">&nbsp;</span></li>
                        <li><a href="transfer_Evoucher.aspx">Card Transfer</a><span class="divider-last">&nbsp;</span></li>
                    </ul>
                </div>
            </div>
            <!-- END PAGE HEADER-->
            <!-- BEGIN PAGE CONTENT-->
            <!-- BEGIN FORM-->
            <div class="form-horizontal">
                <!-- USER DETAILS -->
                <div class="row-fluid">
                    <div class="span12">
                        <div class="widget">
                            <div class="widget-title">
                                <h4>
                                    <i class="icon-user"></i>Merchant Details</h4>
                                <span class="tools"><a href="javascript:;" class="icon-chevron-down"></a></span>
                            </div>
                            <div id="errorDiv">
                            </div>
                            <div id="errorT" runat="server">
                            </div>
                            <div class="widget-body">
                                <div class="span6">
                                    <div class="control-group">
                                        <label class="control-label">
                                            User Name</label>
                                        <div class="controls">
                                            <div class="input-append">
                                                <label class="control-label" id="username">
                                                </label>
                                            </div>
                                        </div>
                                    </div>
                                   <%-- <div class="control-group">
                                        <label class="control-label">
                                            Sponsor Username</label>
                                        <div class="controls">
                                            <div class="input-append">
                                                <label class="control-label" id="susername">
                                                </label>
                                            </div>
                                        </div>
                                    </div>--%>
                                    <div class="control-group">
                                        <label class="control-label">
                                            DOR</label>
                                        <div class="controls">
                                            <div class="input-append">
                                                <label class="control-label" id="dateofjoining">
                                                </label>
                                            </div>
                                        </div>
                                    </div>
                                    <%--<div class="control-group" style="display: none;">
                                        <label class="control-label">
                                            Designation</label>
                                        <div class="controls">
                                            <div class="input-append">
                                                <label class="control-label" id="designation">
                                                </label>
                                            </div>
                                        </div>
                                    </div>--%>
                                </div>
                                <div class="span6">
                                    <div class="control-group">
                                        <label class="control-label">
                                            Name</label>
                                        <div class="controls">
                                            <div class="input-append">
                                                <label class="control-label" id="name">
                                                </label>
                                            </div>
                                        </div>
                                    </div>
                                    <%--<div class="control-group">
                                        <label class="control-label">
                                            Sponsor Name</label>
                                        <div class="controls">
                                            <div class="input-append">
                                                <label class="control-label" id="sname">
                                                </label>
                                            </div>
                                        </div>
                                    </div>--%>
                                </div>
                                <br clear="all">
                            </div>
                        </div>
                        <!-- END SAMPLE FORM widget-->
                    </div>
                </div>
                <!-- END USER DETAILS -->
                <!-- EVOUCHER DETAILS -->
                <div class="row-fluid">
                    <div class="span12">
                        <!-- BEGIN SAMPLE FORM widget-->
                        <div class="widget">
                            <div class="widget-title">
                                <h4>
                                    <i class="icon-credit-card"></i>Card Details</h4>
                                <span class="tools"><a href="javascript:;" class="icon-chevron-down"></a></span>
                            </div>
                            <div class="widget-body">
                                <div class="span6">
                                    <div class="control-group">
                                        <label class="control-label">
                                            Card</label>
                                        <div class="controls">
                                            <div class="input-append">
                                                <label class="control-label" id="kit">
                                                </label>
                                            </div>
                                        </div>
                                    </div>
                                    <div class="control-group">
                                        <label class="control-label">
                                            No. of Card</label>
                                        <div class="controls">
                                            <div class="input-append">
                                                <label class="control-label" id="noofevoucher">
                                                </label>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                                <div class="span6">
                                    <div class="control-group">
                                        <label class="control-label">
                                            Amount</label>
                                        <div class="controls">
                                            <div class="input-append">
                                                <label class="control-label" id="amount">
                                                </label>
                                            </div>
                                        </div>
                                    </div>
                                    <div class="control-group">
                                        <label class="control-label">
                                            Price</label>
                                        <div class="controls">
                                            <div class="input-append">
                                                <label class="control-label" id="price">
                                                </label>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                                <br clear="all">
                            </div>
                        </div>
                        <!-- END SAMPLE FORM widget-->
                    </div>
                </div>
                <!-- END EVOUCHER DETAILS -->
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
                                <div class="span6">
                                    <div class="control-group">
                                        <label class="control-label">
                                            Mode of Payment</label>
                                        <div class="controls">
                                            <div class="input-append">
                                                <label class="control-label" id="paymentmode">
                                                </label>
                                            </div>
                                        </div>
                                    </div>
                                    <div class="control-group">
                                        <label class="control-label">
                                            Reference Note</label>
                                        <div class="controls">
                                            <div class="input-append">
                                                <label class="control-label" id="reference">
                                                </label>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                                <div class="span6">
                                    <div class="control-group">
                                        <label class="control-label">
                                            Payment Date</label>
                                        <div class="controls">
                                            <div class="input-append">
                                                <label class="control-label" id="paydate">
                                                </label>
                                            </div>
                                        </div>
                                    </div>
                                    <div class="control-group">
                                        <label class="control-label">
                                            Bank Details</label>
                                        <div class="controls">
                                            <div class="input-append">
                                                <label class="control-label" id="bankdetail">
                                                </label>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                                <br clear="all">
                                <p align="center">
                                    <button type="button" class="btn btn-success" onclick="TransferSubmit();">
                                        <i class="icon-ok icon-white"></i>Transfer
                                    </button>
                                    <asp:Button ID="btnreject" runat="server" Text="Reject" CssClass="btn btn-danger"
                                        OnClick="btnreject_Click" />
                                    <button class="btn btn-danger">
                                        <i class="icon-ban-circle icon-white" onclick="Cancel();"></i>Cancel</button>
                                </p>
                            </div>
                        </div>
                    </div>
                </div>
                <!-- END PAYMENT DETAILS -->
            </div>
            <!-- END FORM-->
            <!-- END PAGE CONTENT-->
        </div>
        <!-- END PAGE CONTAINER-->
    </div>
    <!-- END PAGE -->
</asp:Content>
