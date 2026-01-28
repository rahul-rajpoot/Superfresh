<%@ Page Language="C#" AutoEventWireup="true" CodeFile="500.aspx.cs" Inherits="joinMember"  EnableEventValidation="false" %>
<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="ajax" %>
<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
    <meta name="viewport" content="width=device-width, initial-scale=1"/>
    <link href="https://fonts.googleapis.com/css?family=Open+Sans:300,300i,400,400i,600,600i,700,700i%7CQuicksand:300,400,500,700" rel="stylesheet"/>
    <!-- BEGIN VENDOR CSS-->
    <link rel="stylesheet" type="text/css" href="BOM/d_newcss/css/vendors.css"/>
    <link rel="stylesheet" type="text/css" href="BOM/d_newcss/vendors/css/weather-icons/climacons.min.css"/>
    <link rel="stylesheet" type="text/css" href="BOM/d_newcss/fonts/meteocons/style.css"/>
    <link rel="stylesheet" type="text/css" href="BOM/d_newcss/fonts/font/css/all.css"/>
    <link rel="stylesheet" type="text/css" href="BOM/d_newcss/vendors/css/charts/morris.css"/>
    <link rel="stylesheet" type="text/css" href="BOM/d_newcss/vendors/css/charts/chartist.css"/>
    <link rel="stylesheet" type="text/css" href="BOM/d_newcss/vendors/css/charts/chartist-plugin-tooltip.css"/>
    <!-- END VENDOR CSS-->
    <!-- BEGIN MODERN CSS-->
    <link rel="stylesheet" type="text/css" href="BOM/d_newcss/css/app.css"/>
    <!-- END MODERN CSS-->
    <!-- BEGIN Page Level CSS-->
    <link rel="stylesheet" type="text/css" href="BOM/d_newcss/css/core/menu/menu-types/vertical-menu-modern.css"/>
    <link rel="stylesheet" type="text/css" href="BOM/d_newcss/css/core/colors/palette-gradient.css"/>
    <link rel="stylesheet" type="text/css" href="BOM/d_newcss/fonts/simple-line-icons/style.css"/>
    <link rel="stylesheet" type="text/css" href="BOM/d_newcss/fonts/line-awesome/css/line-awesome.css"/>
    <link rel="stylesheet" type="text/css" href="BOM/d_newcss/css/core/colors/palette-gradient.css"/>
    <link rel="stylesheet" type="text/css" href="BOM/d_newcss/css/pages/timeline.css"/>
    <link rel="stylesheet" type="text/css" href="BOM/d_newcss/css/pages/dashboard-ecommerce.css"/>
    <!-- END Page Level CSS-->
    <!-- BEGIN Custom CSS-->
    <link rel="stylesheet" type="text/css" href="BOM/d_newcss/css/style.css"/>
    <!-- END Custom CSS-->
    <!----JQUERY------->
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
            padding: 17px 58% 16px 0px;
            margin: 0 5%;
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
    </style>
    <style>
div#header {
		   background: #333;
		   background: url(https://www.blockchainvalley.com/client/images/icon/bg-pattern-02.jpg) center center/cover no-repeat;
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
    </style>
</head>
<!-- END HEAD -->
<!-- BEGIN BODY -->
<body class="fixed-top">
<form id="form1" runat="server">
 
  
        <div id="header" class="navbar navbar-inverse navbar-fixed-top">
            <!-- BEGIN TOP NAVIGATION BAR -->
            <div class="navbar-inner w-100">
                <div class="container-fluid">
                    <!-- BEGIN LOGO -->
                    <a class="brand" width="37" href="#">
                         <img src="img/logo/logo.png" height="56" alt="" />
                    </a>
                    <!-- END LOGO -->
                    <!-- BEGIN RESPONSIVE MENU TOGGLER -->
                    <ul class="nav pull-right top-menu">
                        <li class=" mtop7 hidden-phone"><a class="btn btn-success btn-min-width btn-glow mr-1" data-placement="bottom" data-toggle="tooltip" href="index.aspx" data-original-title="Go Back To Home"><i class="icon-home"></i></a></li>
                        <li class="mtop7 hidden-phone"><a href="bom/login.aspx" id="ctl00_addnew" class="btn btn-danger btn-min-width " data-placement="bottom" target="_blank" data-toggle="tooltip" data-original-title="Already a Member">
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



   
   <div class="app-content content">
            <div class="content-wrapper">
                <div class="content-header row"></div>
                <div class="content-body">
                    <div class="row match-height">
                        <div class="col-xl-12 col-lg-12">
                            <div class="card">     
                                <div class="card-header">
                                    <h4 class="card-title" id="hidden-label-square-controls">Error Page</h4>
                                    <a class="heading-elements-toggle"><i class="la la-ellipsis-v font-medium-3"></i></a>
                                    <div class="heading-elements">
                                        
                                    </div>
                                </div>
                                <div class="card-content collpase show">
                                    <div class="card-body card-bodyother">

                                        <!-- END PAGE HEADER-->
                                        <div class="row-fluid">
                 <div class="span12" style="text-align:center;">
                     
                    
                         <div class="error-page" style="min-height: 800px">
                             <asp:Image ID="Image1" ImageUrl="~/img/500.png" runat="server" />
                             <h1>
                                 <strong>500!</strong> <br/>
                                 OOPS! Something went wrong.
                             </h1>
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
                </div>
       </div>

    <script src="assets/bootstrap/js/bootstrap.min.js" type="text/javascript"></script>
    <script src="assets/bootstrap-wizard/jquery.bootstrap.wizard.min.js" type="text/javascript"></script>

    <script src="js/jquery.blockui.js" type="text/javascript"></script>
  
   <!-- ie8 fixes -->
   <!--[if lt IE 9]>
   <script src="js/excanvas.js"></script>
   <script src="js/respond.js"></script>
   <![endif]-->
    <script src="assets/chosen-bootstrap/chosen/chosen.jquery.min.js" type="text/javascript"></script>

    <script src="assets/uniform/jquery.uniform.min.js" type="text/javascript"></script>
 
    <script src="js/scripts.js" type="text/javascript"></script>
    <script src="assets/bootstrap-inputmask/bootstrap-inputmask.min.js" type="text/javascript"></script>
   <script>
       jQuery(document).ready(function () {
           // initiate layout and plugins
           App.init();
       });
   </script>
   <!-- END JAVASCRIPTS -->   

<!-- END BODY -->
</form>
</body></html>