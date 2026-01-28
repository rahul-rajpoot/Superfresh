<%@ Page Language="C#" AutoEventWireup="true" CodeFile="TermCondition.aspx.cs" Inherits="newTermCondition" %>

<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="ajax" %>
<html>
<head runat="server">
    <title><%=ConfigurationManager.AppSettings["titlebar"] %></title>
    <link href="https://fonts.googleapis.com/css?family=Open+Sans:300,300i,400,400i,600,600i,700,700i%7CQuicksand:300,400,500,700" rel="stylesheet">
    <!-- BEGIN VENDOR CSS-->
    <link rel="stylesheet" type="text/css" href="BOM/d_newcss/css/vendors.css">
    <link rel="stylesheet" type="text/css" href="BOM/d_newcss/vendors/css/weather-icons/climacons.min.css">
    <link rel="stylesheet" type="text/css" href="BOM/d_newcss/fonts/meteocons/style.css"`>
    <link rel="stylesheet" type="text/css" href="BOM/d_newcss/fonts/font/css/all.css">
    <link rel="stylesheet" type="text/css" href="BOM/d_newcss/vendors/css/charts/morris.css">
    <link rel="stylesheet" type="text/css" href="BOM/d_newcss/vendors/css/charts/chartist.css">
    <link rel="stylesheet" type="text/css" href="BOM/d_newcss/vendors/css/charts/chartist-plugin-tooltip.css">
    <!-- END VENDOR CSS-->
    <!-- BEGIN MODERN CSS-->
    <link rel="stylesheet" type="text/css" href="BOM/d_newcss/css/app.css">
    <!-- END MODERN CSS-->
    <!-- BEGIN Page Level CSS-->
    <link rel="stylesheet" type="text/css" href="BOM/d_newcss/css/core/menu/menu-types/vertical-menu-modern.css">
    <link rel="stylesheet" type="text/css" href="BOM/d_newcss/css/core/colors/palette-gradient.css">
    <link rel="stylesheet" type="text/css" href="BOM/d_newcss/fonts/simple-line-icons/style.css">
    <link rel="stylesheet" type="text/css" href="BOM/d_newcss/fonts/line-awesome/css/line-awesome.css">
    <link rel="stylesheet" type="text/css" href="BOM/d_newcss/css/core/colors/palette-gradient.css">
    <link rel="stylesheet" type="text/css" href="BOM/d_newcss/css/pages/timeline.css">
    <link rel="stylesheet" type="text/css" href="BOM/d_newcss/css/pages/dashboard-ecommerce.css">
    <!-- END Page Level CSS-->
    <!-- BEGIN Custom CSS-->
    <link rel="stylesheet" type="text/css" href="BOM/d_newcss/css/style.css">
    <style>
        div#header {background: #ffffff;
		box-shadow: 1px 0px 17px #ccc;}
        footer{
                position: fixed;
    bottom: 0px;
    width: 100%;
        }

        .right-btn {
            margin-top: 26px;}
    </style>
</head>
<!-- END HEAD -->
<!-- BEGIN BODY -->
<body >
    <form id="form1" runat="server">
        <asp:ScriptManager ID="ScriptManager1" runat="server">
        </asp:ScriptManager>
       <div> <!-- BEGIN HEADER -->
        <div id="header" class="navbar navbar-inverse navbar-fixed-top">
            <!-- BEGIN TOP NAVIGATION BAR -->
            <div class="navbar-inner w-100">
                <div class="container-fluid">
                    <!-- BEGIN LOGO -->
                    <a class="brand" width="37" href="#">
                         <img src="images/logo.png" height="56" alt="" />
                    </a>                    <!-- END LOGO -->
                    <!-- BEGIN RESPONSIVE MENU TOGGLER -->
                    <ul class="nav right-btn   pull-right top-menu">
                        <li class=" mtop7 hidden-phone"><a class="btn btn-success btn-min-width btn-glow mr-1" data-placement="bottom" data-toggle="tooltip" href="index.aspx" data-original-title="Go Back To Home"><i class="icon-home"></i> Home</a></li>
                        <li class="mtop7 hidden-phone"><a href="bom/login.aspx" id="ctl00_addnew" class="btn btn-danger btn-min-width " data-placement="bottom" target="_blank" data-toggle="tooltip" data-original-title="Already a Member">
                            <i class="icon-lock"></i> Login</a></li>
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
        <%--<div id="header" class="navbar navbar-inverse navbar-fixed-top">
            <!-- BEGIN TOP NAVIGATION BAR -->
            <div class="navbar-inner">
                <div class="container-fluid">
                    <!-- BEGIN LOGO -->
                    <a class="brand" href="index.aspx">
                        <img src="img/logo/logo.png" alt="" height="60px" />
                    </a>
                    <!-- END LOGO -->
                    <!-- BEGIN RESPONSIVE MENU TOGGLER -->
                    <a class="btn btn-navbar collapsed" id="main_menu_trigger" data-toggle="collapse"
                        data-target=".nav-collapse"><span class="icon-bar"></span><span class="icon-bar"></span><span class="icon-bar"></span><span class="arrow"></span></a>
                    <!-- END RESPONSIVE MENU TOGGLER -->
                    <!-- END  NOTIFICATION -->
                    <div class="top-nav ">
                        <!-- END TOP NAVIGATION MENU -->
                    </div>
                </div>
            </div>
            <!-- END TOP NAVIGATION BAR -->
        </div>--%>
        <!-- END HEADER -->
        <!-- BEGIN CONTAINER -->


        <div class="app-content content">
  <div class="content-wrapper">
      <div class="content-header row"> </div>
    <div class="content-body"><!-- eCommerce statistic --> 
        <div class="row match-height">
        <div class="col-xl-12 col-lg-12">
          <div class="card">

        <div class="card-header">
              <h4 class="card-title">Terms & Condition</h4>
              <a class="heading-elements-toggle"><i class="la la-ellipsis-v font-medium-3"></i></a>
              <div class="heading-elements" style="display:none">
                <ul class="list-inline mb-0">
                  <li><a data-action="collapse"><i class="ft-minus"></i></a></li>
                  <li><a data-action="reload"><i class="ft-rotate-cw"></i></a></li>
                  <li><a data-action="expand"><i class="ft-maximize"></i></a></li>
                  <li><a data-action="close"><i class="ft-x"></i></a></li>
                </ul>
              </div>
            </div>


        <div id="container" class="row-fluid  sidebar-closed">
            <!-- BEGIN SIDEBAR -->
            <div id="sidebar" class="nav-collapse collapse">
                <!-- BEGIN RESPONSIVE QUICK SEARCH FORM -->
                <div class="navbar-inverse">
                </div>
               
            </div>
            <!-- END SIDEBAR -->
            <!-- BEGIN PAGE -->
            <div id="main-content">
                <!-- BEGIN PAGE CONTAINER-->
                <div class="container-fluid">
                    <!-- BEGIN PAGE HEADER-->
                    
                    <!-- END PAGE HEADER-->
                    <!-- BEGIN PAGE CONTENT-->
                    <div class="row-fluid">
                        <div class="span12">
                            <div class="widget">
                                <div id="errorDiv">
                                </div>
                                <div id="errorT" runat="server">
                                </div>
                                <div class="widget-body">
                                    <div action="#" class="form-horizontal">
                                        <div style="text-align:justify; padding:15px;">
                                            <div>
                                            <label>   
                                                    1. Please note that joining fee is none refundable.</label>
                                            </div>
                                            <div style="display:none">
                                                <label id="lblcompany" runat="server">
                                                   </label>
                                            </div>
                                            <div style="display:none">
                                                <label id="lblcomname" runat="server">
                                                    </label>
                                            </div>
                                           <div>
                                                <label>
                                                    2. By depositing R3 500, you purchasing 100 of our 750ml Everlasting dishwashing liquid.and at the same time you will get access to our system, and make more money by introducing others.</label>
                                            </div>
                                            <div>
                                                <label>
                                                    3. The shipping of your product will take 10 to 14 working days(2-3 weeks)</label>
                                            </div>
                                            <div>
                                                <label>
                                                    4. Should you be find using the system against our terms and conditions, your userID will be deregistered.</label>
                                            </div>
                                            <div>
                                                <label>
                                                    5. Bonus payments are made immediately after the withdrawal from your wallet. And takes standard bank time 24 to 48 hours. <br />
                                                    Withdrawals that are made over the weekend will only be processed on the next working day.
                                                </label>
                                            </div>
                                            <div >
                                                <label>
                                                    6. To join the business, you first need to register as a client, login to your dashboard, go to shop and buy the R3500 product. Please note that the reference you used when purchasing the product will be the reference you use when depositing.</label>
                                            </div>
                                        </div>
                                        <br clear="all">
                                    </div>
                                    <div class="form-actions center">
                                        <div>
                                            <div>
                                                <asp:Button ID="b1" runat="server" Text="Agree" OnClick="Submit_Click" CssClass="btn btn-success btn-glow mr-1" />
                                                <asp:Button ID="b2" runat="server" Text="Disagree" OnClick="b2_Click" BackColor="Red"
                                                    CssClass="btn btn-danger btn-glow " />
                                            </div>
                                        </div>
                                    </div>
                                </div>
                                <div class="widget-body">
                                    <div id="progressdiv" class="span6">
                                    </div>
                                </div>
                            </div>
                            <!-- END SAMPLE FORM widget-->
                        </div>
                    </div>
                    <!-- END PAGE CONTENT-->
                </div>
                <!-- END PAGE CONTAINER-->
            </div>
            <!-- END PAGE -->
        </div>
        <!-- END CONTAINER -->
        <!-- BEGIN FOOTER -->

              </div>
            </div>
          </div>
        </div>
          </div>
  </div>


        <footer class="footer footer-static footer-light navbar-border navbar-shadow">
            <p class="clearfix blue-grey lighten-2 text-sm-center mb-0 px-2"><span class="float-md-left d-block d-md-inline-block"><%=DateTime.Now.Year %> &copy; <a class="text-bold-800 grey darken-2" href="" target="_blank"><%=ConfigurationManager.AppSettings["titlebar"] %></a>, All rights reserved. </span></p>
        </footer>

           </div>

    </form>
</body>
</html>
