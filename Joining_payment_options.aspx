<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Joining_payment_options.aspx.cs" Inherits="Joining_payment_options" %>
<html>
<head runat="server">
    <title></title>
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <link href="https://fonts.googleapis.com/css?family=Open+Sans:300,300i,400,400i,600,600i,700,700i%7CQuicksand:300,400,500,700" rel="stylesheet" />
    <link rel="stylesheet" type="text/css" href="BOM/d_newcss/css/vendors.css" />
    <link rel="stylesheet" type="text/css" href="BOM/d_newcss/vendors/css/weather-icons/climacons.min.css" />
    <link rel="stylesheet" type="text/css" href="BOM/d_newcss/fonts/meteocons/style.css" />
    <link rel="stylesheet" type="text/css" href="BOM/d_newcss/fonts/font/css/all.css" />
    <link rel="stylesheet" type="text/css" href="BOM/d_newcss/vendors/css/charts/morris.css" />
    <link rel="stylesheet" type="text/css" href="BOM/d_newcss/vendors/css/charts/chartist.css" />
    <link rel="stylesheet" type="text/css" href="BOM/d_newcss/vendors/css/charts/chartist-plugin-tooltip.css" />
    <!-- END VENDOR CSS-->
    <!-- BEGIN MODERN CSS-->
    <link rel="stylesheet" type="text/css" href="BOM/d_newcss/css/app.css" />
    <!-- END MODERN CSS-->
    <!-- BEGIN Page Level CSS-->
    <link rel="stylesheet" type="text/css" href="BOM/d_newcss/css/core/menu/menu-types/vertical-menu-modern.css" />
    <link rel="stylesheet" type="text/css" href="BOM/d_newcss/css/core/colors/palette-gradient.css" />
    <link rel="stylesheet" type="text/css" href="BOM/d_newcss/fonts/simple-line-icons/style.css" />
    <link rel="stylesheet" type="text/css" href="BOM/d_newcss/fonts/line-awesome/css/line-awesome.css" />
    <link rel="stylesheet" type="text/css" href="BOM/d_newcss/css/core/colors/palette-gradient.css" />
    <link rel="stylesheet" type="text/css" href="BOM/d_newcss/css/pages/timeline.css" />
    <link rel="stylesheet" type="text/css" href="BOM/d_newcss/css/pages/dashboard-ecommerce.css" />
    <!-- END Page Level CSS-->
    <!-- BEGIN Custom CSS-->
    <link rel="stylesheet" type="text/css" href="BOM/d_newcss/css/style.css" />
    <!-- END Custom CSS--><!----JQUERY------->
    <script src="../js/jquery-1.8.2.min.js"></script>
    <style>
        /*Form wizard*/

        .form-wizard .progress {
            margin-bottom: 30px;
        }

        .form-wizard .steps {
            padding: 10px 0;
            margin-bottom: 15px;
        }

            .form-wizard .steps .navbar-inner {
                background-color: #fff !important;
                background-image: none !important;
                filter: none !important;
                border: 0px;
                box-shadow: none !important;
            }

                .form-wizard .steps .navbar-inner li a {
                    background-color: #252525 !important;
                    background-image: none !important;
                    filter: none !important;
                    border: 0px;
                    box-shadow: none !important;
                    border-radius: 30px;
                    -moz-border-radius: 30px;
                    -webkit-border-radius: 30px;
                }

        .navbar .nav > .active > a, .navbar .nav > .active > a:hover, .navbar .nav > .active > a:focus {
            color: #f9f9f9;
        }

        .form-wizard .step:hover {
            text-decoration: none;
        }

            .form-wizard .step:hover .navbar-inner li a {
                color: #f9f9f9;
            }

        .form-wizard .step .number {
            background-color: #ccc;
            display: inline-block;
            font-size: 16px;
            font-weight: 300;
            padding: 12px 25px !important;
            margin-right: 10px;
            -webkit-border-radius: 30px 0 0 30px !important;
            -moz-border-radius: 30px 0 0 30px !important;
            border-radius: 30px 0 0 30px !important;
        }

        .form-wizard .navbar .nav > li > a {
            width: 100%;
            float: left;
        }

        .form-wizard .step .desc {
            display: inline-block;
            font-size: 14px;
            font-weight: 300;
            color: #ccc;
        }

        .form-wizard .active .step .number {
            background-color: #A5D16C;
            color: #fff;
        }

        .form-wizard .active .step .desc {
            font-weight: 400;
            color: #fff;
        }

        .form-wizard .step i {
            display: none;
        }

        .form-wizard .done .step .number {
            background-color: #39C0CD;
            color: #fff;
        }

        .form-wizard .done .step .desc {
            font-weight: 400;
        }

        .form-wizard .done .step i {
            font-size: 12px;
            font-weight: normal;
            color: #999;
            display: inline-block;
        }

        .form-wizard .tab-pane h4 {
            margin-bottom: 20px !important;
        }

        .form-wizard .tab-pane .chzn-container {
            position: absolute !important;
        }

        #header {
            background: #fff;
            box-shadow: 1px 0px 17px #000;
        }

        ul.nav.pull-right.top-menu {
            margin-top: 5px;
        }

            ul.nav.pull-right.top-menu li {
            }

                ul.nav.pull-right.top-menu li a {
                }

        .form-wizard .navbar .nav > li {
            width: 33%;
        }

        .border-dha select {
            border-radius: 0.25rem 0 0 0.25rem;
        }

        .border-dha input {
            border-radius: 0 0.25rem 0.25rem 0;
        }

        #txtmobilecode {
            border-radius: 0.25rem 0 0 0.25rem;
        }
    </style>

   
</head>
<body>
    <form id="form1" runat="server">
        <asp:ScriptManager ID="ScriptManager1" runat="server"></asp:ScriptManager>
        <div>
           <div id="header" class="navbar navbar-inverse navbar-fixed-top">
                <!-- BEGIN TOP NAVIGATION BAR -->
                <div class="navbar-inner w-100">
                    <div class="container-fluid">
                        <!-- BEGIN LOGO -->
                        <a class="brand" width="37" href="#">
                            <img src="images/logo.png" height="56" alt="" />
                        </a>
                        <!-- END LOGO -->
                        <!-- BEGIN RESPONSIVE MENU TOGGLER -->
                        <ul class="nav pull-right top-menu">
                            <li class=" mtop7 hidden-phone"><a class="btn btn-success btn-min-width btn-glow mr-1" title="Go to homepage" data-placement="bottom" data-toggle="tooltip" href="index.aspx" data-original-title="Go Back To Home"><i class="icon-home"></i></a></li>
                            <li class="mtop7 hidden-phone"><a href="bom/login.aspx" id="ctl00_addnew" title="Already a Member go to login page" class="btn btn-danger btn-min-width " data-placement="bottom" target="_blank" data-toggle="tooltip" data-original-title="Already a Member">
                                <i class="icon-lock"></i></a></li>
                            <!-- BEGIN USER LOGIN DROPDOWN -->

                            <!-- END USER LOGIN DROPDOWN -->
                        </ul>
                        <!-- END RESPONSIVE MENU TOGGLER -->
                        <!-- END  NOTIFICATION -->
                        <div class="top-nav ">
                            <!-- END TOP NAVIGATION MENU -->
                        </div>
                    </div>

                </div>

                <!-- END TOP NAVIGATION BAR -->
            </div>

            <!-- BEGIN CONTAINER -->
            <div class="app-content content">
                <div class="content-wrapper">

                    <div class="content-header row">
                        <div class="content-header-left col-md-8 col-12 mb-2 breadcrumb-new">
                            <h3 class="content-header-title mb-0 d-inline-block">Registration for new member </h3>
                            <div class="row breadcrumbs-top d-inline-block">
                                <div class="breadcrumb-wrapper col-12">
                                    <ol class="breadcrumb">
                                        <li class="breadcrumb-item"><a href="#">Registration Process </a></li>
                                        <li class="breadcrumb-item active">Registration for new member </li>
                                    </ol>
                                </div>
                            </div>
                        </div>
                    </div>
                    <div class="content-header row"></div>
                    <div class="content-body">
                        <!-- eCommerce statistic -->
                        <!-- Basic Horizontal Timeline -->
                        <div class="match-height w-100">

                            <div id="container" class="row-fluid  sidebar-closed w-100">
                                <!-- BEGIN SIDEBAR -->
                                <div id="sidebar" class="nav-collapse collapse">

                                    <div class="navbar-inverse">
                                    </div>
                                </div>
                                <!-- END SIDEBAR -->
                                <!-- BEGIN PAGE -->
                                <div id="main-content" class="w-100">
                                    <!-- BEGIN PAGE HEADER-->

                                    <div class="row" id="form_wizard_1">
                                            <%-- <asp:UpdatePanel ID="UpdatePanel1" runat="server" class="w-100">
                                            <ContentTemplate>--%>

                                        <div class="widget-body form w-100">
                                            <div action="#" class="form-horizontal">
                                                <div class="form-wizard">
                                                    <div class="col-xl-12 col-lg-12">
                                                        <div class="card">
                                                            <div class="card-header">
                                                                <h4 class="card-title">Member Registration - Step 4 of 4</h4>
                                                                <a class="heading-elements-toggle"><i class="la la-ellipsis-v font-medium-3"></i></a>
                                                                <div class="heading-elements">
                                                                    <ul class="list-inline mb-0">
                                                                        <li><a data-action="collapse"><i class="ft-minus"></i></a></li>
                                                                        <li><a data-action="reload"><i class="ft-rotate-cw"></i></a></li>
                                                                        <li><a data-action="expand"><i class="ft-maximize"></i></a></li>
                                                                        <li><a data-action="close"><i class="ft-x"></i></a></li>
                                                                    </ul>
                                                                </div>
                                                            </div>
                                                            <div class="card-content collpase show">
                                                                <div class="card-body card-bodyother">
                                                                    <div class="navbar steps">
                                                                        <div class="navbar-inner w-100">
                                                                            <ul class="row-fluid nav nav-pills">
                                                                                <li class="col-sm-3 done">
                                                                                    <a href="#tab1" data-toggle="tab" class="step active">
                                                                                        <span class="number">1</span>
                                                                                        <span class="desc"><i class="icon-ok"></i>Step 1</span>
                                                                                    </a>
                                                                                </li>
                                                                                <li class="col-sm-3  done">
                                                                                    <a href="#tab2" data-toggle="tab" class="step">
                                                                                        <span class="number">2</span>
                                                                                        <span class="desc"><i class="icon-ok"></i>Step 2</span>
                                                                                    </a>
                                                                                </li>

                                                                                <li class="col-sm-3 done">
                                                                                    <a href="#tab3" data-toggle="tab" class="step">
                                                                                        <span class="number">3</span>
                                                                                        <span class="desc"><i class="icon-ok"></i>Step 3</span>
                                                                                    </a>
                                                                                </li>

                                                                                <li class="col-sm-3 active">
                                                                                    <a href="#tab3" data-toggle="tab" class="step">
                                                                                        <span class="number">3</span>
                                                                                        <span class="desc"><i class="icon-ok"></i>Step 4</span>
                                                                                    </a>
                                                                                </li>
                                                                            </ul>
                                                                        </div>
                                                                    </div>

                                                                    <div id="bar" class="progress progress-striped">
                                                                        <div class="bar" style="width: 100%;"></div>
                                                                    </div>
                                                                </div>
                                                            </div>
                                                        </div>
                                                    </div>


                                                    <div class="tab-content col-xl-12 col-lg-12">
                                                        <div id="errorDiv_Step1"></div>
                                                        <div id="div_msg" runat="server"></div>
                                                        <div id="div_error" runat="server"></div>

                                                        <div id="errorDiv_Step2"></div>
                                                        <div class="tab-pane active" id="tab2">

                                                            <div class="row match-height">
                                                                <div class="col-xl-12 col-lg-12"></div>
                                                                <div class="col-xl-12 col-lg-12">

                                                                
                                                                    <div class="card">
                                                                        <div class="card-header">
                                                                            <h4 class="card-title">Payment Process </h4>
                                                                            <a class="heading-elements-toggle"><i class="la la-ellipsis-v font-medium-3"></i></a>
                                                                            
                                                                        </div>
                                                                        <div class="card-content collpase show">
                                                                            <div class="card-body card-bodyother pt-0">

                                                                                <div class="col-xl-6 col-lg-6">
                                                                                    <div class="row">

                                                                                        <div id="div1_emaile" class="form-group mb-2 col-sm-12">
                                                                                        <!--Border Color-->
                                                                                        <label class="control-label">Select Package<span class="text-error" visible="false" runat="server" id="email_validation">*</span></label>
                                                                                            <div class="input-icon" style="display:flex">
                                                                                            <asp:DropDownList CssClass="form-control col-sm-8" ID="ddlkit" runat="server" AutoPostBack="true" OnSelectedIndexChanged="ddlkit_SelectedIndexChanged"></asp:DropDownList>
                                                                                            <input class="form-control col-sm-4" id="txtamount" runat="server" disabled="disabled" />
                                                                                        </div>
                                                                                    </div>
                                                                                    </div>
                                                                                    <div class="row" style="padding-bottom:20px;">
                                                                                        
                                                                                            <div class="col-md-3"> You Receive</div>
                                                                                            <div class="col-md-9">
                                                                                                <asp:Label ID="lblPackDesc" runat="server"></asp:Label>
                                                                                            </div>
                                                                                        
                                                                                    </div>
                                                                                    <div class="row" style="padding-bottom:20px; display:none;">
                                                                                        
                                                                                            <div class="col-md-3"> BTC Value</div>
                                                                                            <div class="col-md-9">
                                                                                                ₿<asp:Label ID="lblBTC" runat="server"></asp:Label>
                                                                                            </div>
                                                                                        
                                                                                    </div>
                                                                                    
                                                                                    <div class="row">

                                                                                        <div id="div1_email1" class="form-group mb-2 col-sm-12">
                                                                                        <!--Border Color-->
                                                                                        <label class="control-label">Select Payment Mode<span class="text-error" visible="false" runat="server" id="Span1">*</span></label><div class="input-icon">

                                                                                         <asp:DropDownList CssClass="form-control" ID="ddlpaymode" runat="server" OnSelectedIndexChanged="ddlpaymode_SelectedIndexChanged" AutoPostBack="true">
                                                                                             <asp:ListItem Value="0">Select Payment Mode</asp:ListItem>
                                                                                             <asp:ListItem Value="OnlinePayment">Online Payment</asp:ListItem>
                                                                                             <%--<asp:ListItem Value="BTC">BTC</asp:ListItem>--%>
                                                                                             <asp:ListItem Value="Cash">Pay In Bank</asp:ListItem>
																							 <%--<asp:ListItem Value="Wallet">E-Wallet</asp:ListItem>--%>
                                                                                             <asp:ListItem Value="E-Pin">E-Voucher</asp:ListItem>
                                                                                         </asp:DropDownList>
                                                                                        </div>
                                                                                    </div>
                                                                                    </div>
                                                                                    <div class="row" id="div_cash" runat="server" visible="false">
                                                                                        <div id="div1_emB" class="form-group mb-2 col-sm-12">
                                                                                            <!--Border Color-->
                                                                                            <label class="control-label">Beneficiary:</label>
                                                                                                <div class="input-icon">
                                                                                                    <address>
                                                                                                        Global Xchange Ltd.
                                                                                                        Vitosha Blvd. 66 – 4<sup>th</sup> floor
                                                                                                        1000 Sofia, Bulgaria
                                                                                                    </address>
                                                                                               </div>
                                                                                        </div>
                                                                                        <div id="div1_ema" class="form-group mb-2 col-sm-12">
                                                                                            <!--Border Color-->
                                                                                            <label class="control-label">Bank Details:</label>
                                                                                                <div class="input-icon">
                                                                                                    <address>
                                                                                                        <strong>IBAN:</strong> BG19ESPY40040068024738<br />
                                                                                                        <strong>BIC:</strong> ESPYBGS1<br />
                                                                                                        <strong>Bank:</strong> EasyPay AD<br />
                                                                                                        <strong>Reference:</strong> You will get after registration<br />
                                                                                                    </address>
                                                                                               </div>
                                                                                        </div>
                                                                                    </div>
                                                                                    <div class="row" id="div_voucher" runat="server" visible="false">

                                                                                        <div id="div1_emaildsdf" class="form-group mb-2 col-sm-12">
                                                                                        <!--Border Color-->
                                                                                        <label class="control-label">Enter Voucher No.<span class="text-error" visible="false" runat="server" id="Span3">*</span></label><div class="input-icon">

                                                                                           <input class="form-control" id="txtvoucher" runat="server"  />
                                                                                        </div>
                                                                                    </div>
                                                                                    </div>
                                                                                    <div class="row" id="div_wallet" runat="server" visible="false">

                                                                                        <div id="div_user" class="form-group mb-2 col-sm-12">
                                                                                            <!--Border Color-->
                                                                                            <label class="control-label">Enter Username<span class="text-error" visible="false" runat="server" id="Span2">*</span></label>
                                                                                            <div class="input-icon">
                                                                                                <input class="form-control" id="txtUserName" runat="server"  />
                                                                                            </div>
                                                                                        </div>
                                                                                        <div id="div_pass" class="form-group mb-2 col-sm-12">
                                                                                        <!--Border Color-->
                                                                                            <label class="control-label">Enter Password<span class="text-error" visible="false" runat="server" id="Span4">*</span></label>
                                                                                            <div class="input-icon">
                                                                                                <input class="form-control" id="txtPass" type="password" runat="server"  />
                                                                                            </div>
                                                                                          </div>
                                                                                        <div id="div_sec" class="form-group mb-2 col-sm-12">
                                                                                        <!--Border Color-->
                                                                                            <label class="control-label">Enter Security Pin <span class="text-error" visible="false" runat="server" id="Span5">*</span></label>
                                                                                            <div class="input-icon">
                                                                                                <input class="form-control" id="txtSPin" type="password" runat="server"  />
                                                                                            </div>
                                                                                          </div>

                                                                                    </div>


                                                                                    <div class="row">
                                                                                        <div class="form-group mb-2 col-sm-12">
                                                                                            <asp:CheckBox ID="chkTerms" runat="server"  TextAlign="Right"/><a href="TermCondition.aspx" target="_blank"> Accept our Terms & Conditions</a>
                                                                                        </div>
                                                                                        <div id="div1_emaildd" class="form-group mb-2 col-sm-12">
                                                                                        <button id="btnsave" class="btn btn-success"  runat="server" onserverclick="btnsave_ServerClick" tabindex="33"><i class="icon-ok icon-white"></i>Submit</button>
                                                                                        </div>
                                                                                    </div>
                                                                                    
                                                    <%--                                <asp:UpdateProgress ID="upim" runat="server" AssociatedUpdatePanelID="up1">
                                                                                        <ProgressTemplate>
                                                                                            <img src="img/progress_loading.GIF" />
                                                                                        </ProgressTemplate>
                                                                                    </asp:UpdateProgress>--%>
                                                                                    </div>
                                                                                </div>
                                                                         </div>
                                                                        </div>
                                                                
                                                                
                                                                </div>
                                                            </div>
                                                               <div class="col-xl-4 col-lg-4"></div>
                                                            </div>
                                                            <div id="errorDiv_Step3"></div>
                                                        </div>
                                                                            <%--</ContentTemplate>
                                                                </asp:UpdatePanel>--%>

                                                    </div>
                                                </div>
                                            </div>
                                        </div>
                                                <%--</ContentTemplate></asp:UpdatePanel>--%>
                                    </div>
                                </div>
                                </div>
                            </div>
                            <!-- END PAGE -->
                        </div>
                    </div>
                    <!--/ Invoices table -->
         </div>
            
        <footer class="footer footer-static footer-light navbar-border navbar-shadow">
            <p class="clearfix blue-grey lighten-2 text-sm-center mb-0 px-2"><span class="d-block d-md-inline-block"><%=DateTime.Now.Year %> &copy;<a class="text-bold-800 grey darken-2" href="" target="_blank"><%=Application["Com_name"] %> </a>, All rights reserved. </span></p>
        </footer>
<style>

#main_menu_trigger {
    display: none;
}


@media screen and (min-width: 100px) and (max-width: 768px){
.form-wizard .navbar .nav > li > a {
    padding: 0px 0px;
    margin: 0 5%;
    width: 100%;
    float: left;
    margin: 10px 0px;
}
.form-wizard .navbar .nav > li {
    width: 100%;
}
}
</style>
    </form>
</body>
</html>