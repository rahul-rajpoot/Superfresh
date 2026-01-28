<%@ Page Language="C#" AutoEventWireup="true" CodeFile="JoinMember_Preview.aspx.cs" Inherits="newJoinMember_Preview" %>

<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="ajax" %>
<!DOCTYPE html>
<!--[if IE 8]> <html lang="en" class="ie8"> <![endif]-->
<!--[if IE 9]> <html lang="en" class="ie9"> <![endif]-->
<!--[if IE 10]> <html lang="en" class="ie10"> <![endif]-->
<!--[if !IE]><!-->
<html lang="en">
<!--<![endif]-->
<!-- BEGIN HEAD -->

<head id="Head1" runat="server">
    <meta charset="utf-8" />

    <meta content="width=device-width, initial-scale=1.0" name="viewport" />
    <meta content="" name="description" />
    <meta content="" name="author" />

    <title><%=ConfigurationManager.AppSettings["titlebar"] %> </title>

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
			/*background: url(https://www.blockchainvalley.com/client/images/icon/bg-pattern-02.jpg) center center/cover no-repeat;*/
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
    <style>
        .column {
  float: left;
  width: 50%;
}

/* Clear floats after the columns */
.row:after {
  content: "";
  display: table;
  clear: both;
}
    </style>
    <script>
        jQuery(document).ready(function () {
            Profile_caption();
        });


        function Profile_caption() {
            $.ajax({
                type: "POST",
                url: "BOA/getdata.asmx/GetprofileCation",
                data: "{username:''}",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: BindProductTextBox,
                error: function (xhr, status, error) {

                    $('html, body').animate({ scrollTop: 0 }, '0.2');
                    $('#errorDiv').show();
                    $('#errorDiv').removeClass().addClass('alert alert-danger ');
                    $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Error , </strong>There are some technical error. Please Try Again.");
                }

            });
        }

        function BindProductTextBox(productResult) {
            //debugger;
            var jsonData = productResult.d;
            if (jsonData[0].keyword == "Sponsor") {
                $("#<%=sponsor_header.ClientID%>").html(jsonData[0].headername);
            }



            if (jsonData[2].keyword == "Sponsoruser") {
                $("#<%=lbl_username.ClientID%>").html(jsonData[2].headername);

            }
           if (jsonData[3].keyword == "SponsorName") {
                $("#<%=lblsponsor_username.ClientID%>").html(jsonData[3].headername);

            }
            if (jsonData[4].keyword == "Side") {
                $("#<%=lbl_placement.ClientID%>").html(jsonData[4].headername);

            }
            if (jsonData[6].keyword == "Personal") {
                $("#<%=personal_header.ClientID%>").html(jsonData[6].headername);

            }
             if (jsonData[7].keyword == "Email") {
                $("#<%=lbl_email_address.ClientID%>").html(jsonData[7].headername);



            }
          /*  if (jsonData[8].keyword == "Pan") {
                $("#<%=lab_pan_NO.ClientID%>").html(jsonData[8].headername);

            }*/
            if (jsonData[9].keyword == "fName") {
                $("#<%=lbl_fname.ClientID%>").html(jsonData[9].headername);

            }
            if (jsonData[10].keyword == "lName") {
                $("#<%=lname.ClientID%>").html(jsonData[10].headername);

            }
            if (jsonData[11].keyword == "gender") {
                $("#<%=lbl_gender.ClientID%>").html(jsonData[11].headername);

            }
            if (jsonData[12].keyword == "Mobile") {
                $("#<%=lb_mobile_No.ClientID%>").html(jsonData[12].headername);

            }
            if (jsonData[13].keyword == "Login") {
                $("#<%=login_header.ClientID%>").html(jsonData[13].headername);

            }

            if (jsonData[14].keyword == "username") {
                $("#<%=lbl_usernamelogin.ClientID%>").html(jsonData[14].headername);

            }
            if (jsonData[15].keyword == "password") {
                $("#<%=lbl_password.ClientID%>").html(jsonData[15].headername);

            }

            if (jsonData[17].keyword == "SecurityPin") {
                $("#<%=lbl_security.ClientID%>").html(jsonData[17].headername);

            }



            if (jsonData[0].sponserlbl == "Deactive") {

                $("#<%=Div_Sponsor_details.ClientID%>").addClass("hidden");

            }
            if (jsonData[2].sponserlbl == "Deactive") {

                $("#<%=div_user.ClientID%>").addClass("hidden");

            }
            if (jsonData[3].sponserlbl == "Deactive") {

                $("#<%=div_sponsorusername.ClientID%>").addClass("hidden");

            }
            if (jsonData[4].sponserlbl == "Deactive") {

                $("#<%=div_placement.ClientID%>").addClass("hidden");

            }
            if (jsonData[6].sponserlbl == "Deactive") {

                $("#<%=Div_personal_details.ClientID%>").addClass("hidden");

            }
            if (jsonData[7].sponserlbl == "Deactive") {

                $("#<%=div1_email.ClientID%>").addClass("hidden");

            }
            if (jsonData[8].sponserlbl == "Deactive") {

                $("#<%=div1_pan.ClientID%>").addClass("hidden");

            }
            if (jsonData[9].sponserlbl == "Deactive") {

                $("#<%=div_border_fname.ClientID%>").addClass("hidden");

            }
            if (jsonData[10].sponserlbl == "Deactive") {

                $("#<%=div_border_lname.ClientID%>").addClass("hidden");

            }
            if (jsonData[11].sponserlbl == "Deactive") {

                $("#<%=div_gender.ClientID%>").addClass("hidden");

            }
            if (jsonData[12].sponserlbl == "Deactive") {

                $("#<%=div1_mo.ClientID%>").addClass("hidden");

            }
            if (jsonData[13].sponserlbl == "Deactive") {

                $("#<%=Div_login_form.ClientID%>").addClass("hidden");

            }
            if (jsonData[14].sponserlbl == "Deactive") {

                $('#div1_username').addClass("hidden");

            }
            if (jsonData[15].sponserlbl == "Deactive") {

                $('#div1_pass').addClass("hidden");

            }
            if (jsonData[17].sponserlbl == "Deactive") {

                $('#divsecurity').addClass("hidden");

            }
           <%-- if (jsonData[16].keyword == "confPassword") {
                $("#<%=lbl_repass.ClientID%>").html(jsonData[16].headername);

            }
            
            if (jsonData[18].keyword == "confSecurityPin") {
                $("#<%=lbl_confirmsecurity.ClientID%>").html(jsonData[18].headername);

            }
            
            if (jsonData[16].sponserlbl == "Deactive") {

                $('#div1_re').addClass("hidden");

            }
            
            if (jsonData[18].sponserlbl == "Deactive") {

                $('#div2').addClass("hidden");

            }--%>
        }
    </script>

</head>
<!-- END HEAD -->
<!-- BEGIN BODY -->
<body>
    <form id="form1" runat="server">
        <asp:ScriptManager ID="ScriptManager1" runat="server">
        </asp:ScriptManager>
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

        <div class="app-content content">
            <div class="content-wrapper">

                <div class="content-header row">
                    <div class="content-header-left col-md-8 col-12 mb-2 breadcrumb-new">
                        <h3 class="content-header-title mb-0 d-inline-block">Registration for new member </h3>
                        <div class="row breadcrumbs-top d-inline-block">
                            <div class="breadcrumb-wrapper col-12">
                                <ol class="breadcrumb">
                                    <li class="breadcrumb-item"><a href="#">Registration for new member </a></li>
                                    <li class="breadcrumb-item active"> Step 3</li>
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

                        <div id="container" class="row-fluid  sidebar-closed">
                            <!-- END SIDEBAR -->
                            <!-- BEGIN PAGE -->
                            <div id="main-content">
                                <!-- BEGIN PAGE CONTAINER-->

                                <!-- BEGIN PAGE HEADER-->

                                <!-- END PAGE HEADER-->
                                <!-- BEGIN PAGE CONTENT-->
                                <%--<asp:UpdatePanel ID="UpdatePanel1" runat="server">
                                    <ContentTemplate>--%>
                                        <div class="row-fluid">
                                            <div class="span12">
                                                <div class="widget box blue w-100" id="form_wizard_1">
                                                    <div class="row">
                                                        <div class="widget-body form w-100">
                                                            <div action="#" class="form-horizontal">
                                                                <div class="form-wizard">

                                                                    <div class="col-xl-12 col-lg-12">
                                                                        <div class="card w-100">
                                                                            <div class="card-header">
                                                                                <h4 class="card-title">Registration Process - Step 3 of 4</h4>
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
                                                                                    <div class="navbar steps ">
                                                                                        <div class="navbar-inner w-100">
                                                                                            <ul class="row-fluid nav nav-pills">
                                                                                                <li class="col-sm-3 done">
                                                                                                    <a href="#tab1" data-toggle="tab" class="step active">
                                                                                                        <span class="number">1</span>
                                                                                                        <span class="desc"><i class="icon-ok"></i>Step 1</span>
                                                                                                    </a>
                                                                                                </li>
                                                                                                <li class="col-sm-3 done">
                                                                                                    <a href="#tab2" data-toggle="tab" class="step active">
                                                                                                        <span class="number">2</span>
                                                                                                        <span class="desc"><i class="icon-ok"></i>Step 2</span>
                                                                                                    </a>
                                                                                                </li>

                                                                                                <li class="col-sm-3 active">
                                                                                                    <a href="#tab4" data-toggle="tab" class="step">
                                                                                                        <span class="number">3</span>
                                                                                                        <span class="desc"><i class="icon-ok"></i> Step 3</span>
                                                                                                    </a>
                                                                                                </li>
                                                                                                 <li class="col-sm-3">
                                                                                                    <a href="#tab2" data-toggle="tab" class="step active">
                                                                                                        <span class="number">4</span>
                                                                                                        <span class="desc"><i class="icon-ok"></i>Final Step</span>
                                                                                                    </a>
                                                                                                </li>
                                                                                            </ul>
                                                                                        </div>
                                                                                    </div>
                                                                                  
                                                                                     
                                                                                    <div id="bar" class="progress progress-striped">
                                                                       <div class="bar progress-bar bg-primary bar progress-bar-striped" style="width:75%;">
																		75%
																	</div>

                                                                                </div>
                                                                            
                                                                        </div>
                                                                    </div>
                                                                </div>
                                                            </div>
                                                        <div id="div_error" runat="server">
                                                        </div>
                                                            <div id="errorDiv_Step1"></div>

                                                                            <div id="errorDiv_Step2"></div>

                                                                            <div id="errorDiv_Step3"></div>
                                                                                <div class="tab-content col-xl-12 col-lg-12">                                                              
                                                                                    <div class="tab-pane" id="tab4" style="display: block">
                                                                                <div class="row match-height">
                                                                                     <div class="col-xl-12 col-lg-12" id="Div_Sponsor_details" runat="server">
                                                                                    <div class="card">
                                                                                          <div class="card-header">
                                                                    <h4 class="card-title" id="sponsor_header" runat="server"> Introducer Details</h4>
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
                                                                    <div class="card-body card-bodyother pt-0">

                                                                        <div class="row">
                                                                            <div class="col-sm-12">
                                                                                <div class="row">
                                                                                <div  class="form-group mb-2 col-sm-6" id="div_user" runat="server" >
                                                                                        <!--Border Color-->
                                                                                        <label class="control-label" id="lbl_username" runat="server" >Username</label>
                                                                                <div class="input-icon">

                                                                                           
                                                                                            <asp:Label ID="lblsponsorname" class="form-control" runat="server"></asp:Label>
                                                                                        </div>
                                                                                    </div>
                                                                                <div  class="form-group mb-2 col-sm-6" id="div_sponsorusername" runat="server" >
                                                                                        <!--Border Color-->
                                                                                        <label class="control-label" id="lblsponsor_username" runat="server" >Name </label>
                                                                                <div class="input-icon">

                                                                                           
                                                                                            <asp:Label ID="sname" CssClass="form-control" runat="server"></asp:Label>
                                                                                        </div>
                                                                                    </div>                                                                            
                                                                                <div  class="form-group mb-2 col-sm-6" id="div_placement" runat="server">
                                                                                        <!--Border Color-->
                                                                                        <label class="control-label" id="lbl_placement" runat="server" >Placement On</label>
                                                                                <div class="input-icon">

                                                                                           
                                                                                            <asp:Label ID="sside" class="form-control" runat="server"></asp:Label>
                                                                                        </div>
                                                                                    </div>
                                                                                    </div>
                                                                            </div>
                                                                            <div class="col-sm-6 hidden">
                                                                                   <div  class="form-group mb-2 col-sm-12" id="div1" runat="server" >
                                                                                        <!--Border Color-->
                                                                                        <label class="control-label" id="Label3" runat="server" >Username</label>
                                                                                        <div class="input-icon">
                                                                                            <asp:Label ID="puser" CssClass="form-control" runat="server"></asp:Label>
                                                                                        </div>
                                                                                    </div>
                                                                                    <div  class="form-group mb-2 col-sm-12" id="div2" runat="server" >
                                                                                        <!--Border Color-->
                                                                                        <label class="control-label" id="Label5" runat="server" >Name </label>
                                                                                        <div class="input-icon">
                                                                                            <asp:Label ID="pname" CssClass="form-control" runat="server"></asp:Label>
                                                                                        </div>
                                                                                    </div>                                                                            
                                                                                </div>
                                                                            </div>
                                                                                    </div>
                                                                               
                                                                                    </div>
                                                                                    </div>
                                                                                         </div>
                                                                                    <div class="col-xl-12 col-lg-12" id="Div_personal_details" runat="server">
                                                                                    <div class="card">
                                                                                          <div class="card-header">
                                                                    <h4 class="card-title" id="personal_header" runat="server"> Personal Details</h4>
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
                                                                    <div class="card-body card-bodyother pt-0">

                                                                        <div class="row">
                                                                            <div  class="form-group mb-2 col-sm-6" id="div1_email" runat="server" >
                                                                                        <!--Border Color-->
                                                                                        <label class="control-label" id="lbl_email_address" runat="server" >Email </label>
                                                                                <div class="input-icon">

                                                                                           
                                                                                            <asp:Label ID="lblemail" class="form-control" runat="server"></asp:Label>
                                                                                        </div>
                                                                                    </div>
                                                                            <div  class="form-group mb-2 col-sm-6" id="div4" runat="server" >
                                                                                   <!--Border Color-->
                                                                                   <label class="control-label" id="Label6" runat="server">PAN no </label>
                                                                           <div class="input-icon">

              
                                                                                       <asp:Label ID="lblPan" class="form-control" runat="server"></asp:Label>
                                                                                   </div>
                                                                               </div>
                                                                            <div  class="form-group mb-2 col-sm-6 hidden" id="div1_pan" runat="server" >
                                                                                        <!--Border Color-->
                                                                                        <label class="control-label" id="lab_pan_NO" runat="server">Package</label>
                                                                                <div class="input-icon">

                                                                                           
                                                                                            <asp:Label ID="lblpanno" class="form-control" runat="server"></asp:Label>
                                                                                        </div>
                                                                                    </div>
                                                                            <div  class="form-group mb-2 col-sm-6" id="div_border_fname" runat="server" >
                                                                                        <!--Border Color-->
                                                                                        <label class="control-label" id="lbl_fname" runat="server" >First </label>
                                                                                <div class="input-icon">

                                                                                           
                                                                                            <asp:Label ID="lblfname" class="form-control" runat="server"></asp:Label>
                                                                                        </div>
                                                                                    </div>
                                                                             <div  class="form-group mb-2 col-sm-6 hidden" id="div3" runat="server" >
                                                                                        <!--Border Color-->
                                                                                        <label class="control-label" id="Label4" runat="server">Middle Name </label>
                                                                                <div class="input-icon">

                                                                                           
                                                                                            <asp:Label ID="lblMName" class="form-control" runat="server"></asp:Label>
                                                                                        </div>
                                                                                    </div>
                                                                            <div  class="form-group mb-2 col-sm-6" id="div_border_lname" runat="server" >
                                                                                        <!--Border Color-->
                                                                                        <label class="control-label" id="lname" runat="server">Last </label>
                                                                                <div class="input-icon">

                                                                                           
                                                                                            <asp:Label ID="lbllname" class="form-control" runat="server"></asp:Label>
                                                                                        </div>
                                                                                    </div>
                                                                             
                                                                            <div  class="form-group mb-2 col-sm-6" id="div_gender" runat="server" >
                                                                                        <!--Border Color-->
                                                                                        <label class="control-label" id="lbl_gender" runat="server" >Genr</label>
                                                                                <div class="input-icon">

                                                                                           
                                                                                            <asp:Label ID="lblgender" class="form-control" runat="server"></asp:Label>
                                                                                        </div>
                                                                                    </div>
                                                                            <div  class="form-group mb-2 col-sm-6" id="div1_mo" runat="server" >
                                                                                        <!--Border Color-->
                                                                                        <label class="control-label" id="lb_mobile_No" runat="server" >Mobile No.</label>
                                                                                <div class="input-icon">

                                                                                           <%--<asp:Label ID="lblmobilecode" CssClass="form-control" runat="server"></asp:Label>--%>
                                                                                            <asp:Label ID="lblmobile" CssClass="form-control" runat="server"></asp:Label>
                                                                                        </div>
                                                                                    </div>
                                                                        </div>
                                                                    

                                                                          

                                                                    
                                                                              
                                                                                    </div>
                                                                               
                                                                                    </div>
                                                                                    </div>
                                                                                         </div>
                                                                                    <div class="col-xl-12 col-lg-12" id="Div_login_form" runat="server">
                                                                                    <div class="card">
                                                                                          <div class="card-header">
                                                                    <h4 class="card-title" id="login_header" runat="server"> Login Details</h4>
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
                                                                    <div class="card-body card-bodyother pt-0">

                                                                        <div class="row">
                                                                            <div  class="form-group mb-2 col-sm-6" id="div1_username" >
                                                                                        <!--Border Color-->
                                                                                        <label class="control-label" id="lbl_usernamelogin" runat="server" >User Name<span class="text-error" runat="server" visible="false" id="Span10">*</span></label>
                                                                                <div class="input-icon">

                                                                                           
                                                                                            <asp:Label ID="lblusername" class="form-control" runat="server"></asp:Label>
                                                                                        </div>
                                                                                    </div>
                                                                            <div  class="form-group mb-2 col-sm-6" id="div1_pass" >
                                                                                        <!--Border Color-->
                                                                                        <label class="control-label" id="lbl_password" runat="server" >Password<span class="text-error" runat="server" visible="false" id="Span11">*</span></label>
                                                                                <div class="input-icon">

                                                                                           
                                                                                            <asp:Label ID="lblpassword" CssClass="form-control" runat="server"></asp:Label>
                                                                                        </div>
                                                                                    </div>
                                                                            <div  class="form-group mb-2 col-sm-6" id="divsecurity" >
                                                                                        <!--Border Color-->
                                                                                        <label class="control-label" id="lbl_security" runat="server" >Security Pin<span class="text-error" runat="server" visible="false" id="Span12">*</span></label>
                                                                                <div class="input-icon">

                                                                                           
                                                                                            <asp:Label ID="lbltransactioncode" class="form-control" runat="server"></asp:Label>
                                                                                        </div>
                                                                                    </div>
                                                                        </div>
                                                                    

                                                                          

                                                                    
                                                                               
                                                                                    </div>
                                                                               
                                                                                    </div>
                                                                                    </div>
                                                                                         </div>
                                                                                    <div class="col-xl-12 col-lg-12" id="Div5" runat="server">
                                                                                    <div class="card">
                                                                                          <div class="card-header">
                                                                                                <h4 class="card-title" id="H1" runat="server">Address Details</h4>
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
                                                                                                <div class="card-body card-bodyother pt-0">
                                                                                                    <div class="row">

                                                                                                     <div  class="form-group mb-2 col-sm-6">
                                                                                                        <label class="control-label" id="Label13" runat="server" >Country
                                                                                                            <span class="text-error" runat="server" visible="false" id="Span1">*</span></label>
                                                                                                            <div class="input-icon">
                                                                                                                <asp:Label ID="lblcountry" CssClass="form-control" runat="server"></asp:Label>
                                                                                                            </div>
                                                                                                      </div>
                                                                                                        <div  class="form-group mb-2 col-sm-6">
                                                                                                        <label class="control-label" id="Label14" runat="server" >State
                                                                                                            <span class="text-error" runat="server" visible="false" id="Span2">*</span></label>
                                                                                                            <div class="input-icon">
                                                                                                                <asp:Label ID="lblstate" CssClass="form-control" runat="server"></asp:Label>
                                                                                                            </div>
                                                                                                      </div>

                                                                                                    </div>

                                                                                                    <div class="row">

                                                                                                     <div  class="form-group mb-2 col-sm-6">
                                                                                                        <label class="control-label" id="Label15" runat="server" >City
                                                                                                            <span class="text-error" runat="server" visible="false" id="Span3">*</span></label>
                                                                                                            <div class="input-icon">
                                                                                                                <asp:Label ID="lblcity" CssClass="form-control" runat="server"></asp:Label>
                                                                                                            </div>
                                                                                                      </div>
                                                                                                        <div  class="form-group mb-2 col-sm-6">
                                                                                                        <label class="control-label" id="Label17" runat="server" >Address
                                                                                                            <span class="text-error" runat="server" visible="false" id="Span4">*</span></label>
                                                                                                            <div class="input-icon">
                                                                                                                <asp:Label ID="lbladdress" CssClass="form-control" runat="server"></asp:Label>
                                                                                                            </div>
                                                                                                      </div>

                                                                                                    </div>
                                                                                                                                                                                                        <div class="row">

                                                                                                     <div  class="form-group mb-2 col-sm-6">
                                                                                                        <label class="control-label" id="Label16" runat="server" >ZIP Code
                                                                                                            <span class="text-error" runat="server" visible="false" id="Span5">*</span></label>
                                                                                                            <div class="input-icon">
                                                                                                                <asp:Label ID="lblpin" CssClass="form-control" runat="server"></asp:Label>
                                                                                                            </div>
                                                                                                      </div>
                                                                                                        
                                                                                                    </div>




                                                                                                    </div>
                                                                                                </div>
                                                                                            </div>
                                                                                        </div>
                                                                                      <div class="col-md-12 form-actionas center">

                                                    <div class="card p-3 center">
                                                                                    <div class="col-sm-12 text-center">
                                                                                    <label class="control-label"></label>
                                                                                    
                                                                    <button class="btn btn-inverse" id="Update_Button" runat="server" onserverclick="Update_Click"><i class="icon-refresh icon-white"></i>Back</button>
                                                                    <button type="button" id="Submit_Button" class="btn btn-success" runat="server" onserverclick="Submit_Click">
                                                                        <i class="icon-ok icon-white"></i>Submit</button>
                                                                   
                                                                </div>
                                                                                    </div>
                                                                                          </div>
                                                                                    </div>

                                                            
                                                               </div>
                                                                                </div>
                                                                            </div>                                                                                


                                                                                 <table style="font-size: 13px;" class="table table-striped table-bordered table-advance table-hover hidden">
                                                                                    <thead>
                                                                                        <tr>
                                                                                            <th colspan="4"><i class="icon-tag"></i>Placement Details </th>
                                                                                        </tr>
                                                                                    </thead>
                                                                                    <tbody>
                                                                                        <tr>
                                                                                            <td width="15%"><strong>Username</strong></td>
                                                                                            <td width="35%">
                                                                                                
                                                                                            <td width="15%"><strong>Name</strong><span></span></td>
                                                                                            <td width="35%"><span>
                                                                                                 
                                                                                        </tr>

                                                                                          <tr>
                                                                                            <td width="15%"><strong>Group</strong></td>
                                                                                            <td width="35%">
                                                                                                <asp:Label ID="ParentSide" CssClass="control-label" runat="server"></asp:Label></td>
                                                                                          
                                                                                        </tr>

                                                                                    </tbody>
                                                                                </table>
                                                                                
                                                                                <table style="font-size: 13px;" class="table table-striped table-bordered table-advance table-hover hidden">
                                                                                    <thead>
                                                                                        <tr>
                                                                                            <th colspan="4"><i class="icon-tag"></i>Personal Details </th>
                                                                                        </tr>
                                                                                    </thead>
                                                                                    <tbody>

                                                                                        <tr>
                                                                                            <td width="15%"><strong>Email Address </strong></td>
                                                                                            <td width="35%">
                                                                                               <%-- <asp:Label ID="" CssClass="control-label" runat="server"></asp:Label>--%>
                                                                                                   </td>
                                                                                            <td width="15%" style="display:none"><strong>Join as</strong></td>
                                                                                            <td width="35%" style="display:none">
                                                                                                <asp:Label ID="associatetype" CssClass="control-label" runat="server"> </asp:Label>
                                                                                                    </td>
                                                                                            <td width="15%"><strong>PAN</strong></td>
                                                                                            <td width="35%">
                                                                                                <%--<asp:Label ID="" CssClass="control-label" runat="server"></asp:Label>--%>
                                                                                                </td>
                                                                                        </tr>
                                                                                        <tr>
                                                                                            <td width="15%"><strong>First Name</strong></td>
                                                                                            <td width="35%">
                                                                                                <%--<asp:Label ID="" CssClass="control-label" runat="server"> </asp:Label>--%>
                                                                                                    </td>
                                                                                            <td width="15%"><strong>Last Name</strong></td>
                                                                                            <td width="35%">
                                                                                                <%--<asp:Label ID="" CssClass="control-label" runat="server"> </asp:Label>--%>

                                                                                            </td>
                                                                                        </tr>
                                                                                        <tr style="display:none;">
                                                                                            <td width="15%"><strong>Date Of Birth</strong></td>
                                                                                            <td width="35%">
                                                                                                <asp:Label ID="lbldob" runat="server"></asp:Label>
                                                                                                <small class="info-fade">Ex:- DD/MM/YYYY</small></td>
                                                                                            <td width="15%"><strong>
                                                                                                <asp:Label ID="lblfhcaption" CssClass="control-label" runat="server"></asp:Label>
                                                                                            </strong></td>
                                                                                            <td width="35%">
                                                                                                <asp:Label ID="lblfh" CssClass="control-label" runat="server"></asp:Label></td>
                                                                                        </tr>
                                                                                        <tr>
                                                                                            <td width="15%"><strong>Gender</strong></td>
                                                                                            <td width="35%">
                                                                                                <%--<asp:Label ID="" CssClass="control-label" runat="server"> </asp:Label>--%>

                                                                                            </td>

                                                                                            <td width="15%"><strong>Mobile</strong></td>
                                                                                            <td width="5%">
                                                                                                 <asp:Label ID="lblmobilecode" CssClass="control-label" runat="server"></asp:Label>
                                                                                               <%--<asp:Label ID="" CssClass="control-label" runat="server"></asp:Label>--%>

                                                                                            </td>
                                                                                            
                                                                                        </tr>
                                                                                        <tr style="display:none">
                                                                                            <td width="15%"><strong>Nomniee Name</strong></td>
                                                                                            <td width="35%">
                                                                                                <asp:Label ID="lblnomnieename" CssClass="control-label" runat="server"></asp:Label></td>
                                                                                            <td width="15%"><strong>Nomniee Relation </strong></td>
                                                                                            <td width="35%">
                                                                                                <asp:Label ID="lblnomnieeRelation" CssClass="control-label" runat="server"></asp:Label></td>
                                                                                        </tr>
                                                                                        <tr style="display:none">
                                                                                            <td width="15%"><strong>Package</strong></td>
                                                                                            <td width="35%">
                                                                                                <asp:Label ID="lblpackage" CssClass="control-label" runat="server"> </asp:Label>
                                                                                                </td>
                                                                                            <td width="15%"><strong></strong></td>
                                                                                            <td width="35%">
                                                                                                <asp:Label ID="Label2" CssClass="control-label" runat="server" Visible="false"></asp:Label></td>
                                                                                        </tr>
                                                                                    </tbody>
                                                                                </table>
                                                                                
                                                                                
                                                                                

                                                                                <table style="font-size: 13px;" class="table table-striped table-bordered table-advance table-hover hidden">
                                                                                    <thead>
                                                                                        <tr>
                                                                                            <th colspan="4"><i class="icon-question-sign"></i>Login Details </th>
                                                                                        </tr>
                                                                                    </thead>
                                                                                    <tbody>
                                                                                        <tr>
                                                                                            <td width="15%"><strong>User Name</strong></td>
                                                                                            <td width="35%">
                                                                                                <%--<asp:Label ID="" CssClass="control-label" runat="server" Visible="true"></asp:Label>--%>

                                                                                            </td>
                                                                                            <td width="15%"><strong></strong></td>
                                                                                            <td width="35%">
                                                                                                <asp:Label ID="Label1" CssClass="control-label" runat="server" Visible="true"></asp:Label></td>




                                                                                        </tr>
                                                                                        <tr>
                                                                                            <td width="15%"><strong>Password</strong></td>
                                                                                            <td width="35%">
                                                                                                <%--<asp:Label ID="" CssClass="control-label" runat="server"></asp:Label>--%>

                                                                                            </td>

                                                                                            <td width="15%"><strong>Security Pin</strong></td>
                                                                                            <td width="35%">
                                                                                                <%--<asp:Label ID="" CssClass="control-label" runat="server"></asp:Label>--%>
                                                                                                
                                                                                            </td>
                                                                                        </tr>
                                                                                        <tr>

                                                                                            <td width="15%"><strong> </strong></td>
                                                                                            <td width="35%">
                                                                                                <asp:Label ID="lblquestion" runat="server"></asp:Label>
                                                                                                </td>
                                                                                            <td width="15%"><strong></strong></td>
                                                                                            <td width="35%">
                                                                                                <asp:Label ID="lblanswer" CssClass="control-label" runat="server"></asp:Label></td>
                                                                                        </tr>
                                                                                    </tbody>
                                                                                </table>
                                                                                
                                                                                <table style="font-size: 13px;display:none" class="table table-striped table-bordered table-advance table-hover">
                                                                                    <thead>
                                                                                        <tr>
                                                                                            <th colspan="4"><i class="icon-question-sign"></i>Bank Details </th>
                                                                                        </tr>
                                                                                    </thead>
                                                                                    <tbody>
                                                                                        <tr>
                                                                                            <td width="15%"><strong>Bank Name</strong></td>
                                                                                            <td width="35%">
                                                                                                <asp:Label ID="lblbankname" CssClass="control-label" runat="server"></asp:Label></td>

                                                                                            <td width="15%"><strong>Account No. </strong></td>
                                                                                            <td width="35%">
                                                                                                <asp:Label ID="lblaccount" CssClass="control-label" runat="server"></asp:Label></td>


                                                                                        </tr>
                                                                                        <tr>
                                                                                            <td width="15%"><strong>IFSC Code</strong></td>
                                                                                            <td width="35%">
                                                                                                <asp:Label ID="lblifsc" CssClass="control-label" runat="server"></asp:Label></td>

                                                                                            <td width="15%"><strong></strong></td>
                                                                                            <td width="35%">
                                                                                                <asp:Label ID="lblbranchcode" CssClass="control-label" runat="server" Visible="false"></asp:Label></td>
                                                                                        </tr>
                                                                                        <tr>
                                                                                            <td width="15%"><strong>Bank Address</strong></td>
                                                                                            <td width="85%" colspan="3">
                                                                                                <asp:Label ID="lblbankaddress" runat="server"></asp:Label></td>

                                                                                        </tr>
                                                                                    </tbody>
                                                                                </table>
                                                                      
                                                                                <table style="font-size: 13px;" class="table table-striped table-bordered table-advance table-hover hidden">
                                                                                    <thead>
                                                                                        <tr>
                                                                                            <th colspan="4"><i class="icon-question-sign"></i>Card Details </th>
                                                                                        </tr>
                                                                                    </thead>
                                                                                    <tbody>
                                                                                        <tr>
                                                                                            <td width="15%"><strong>Card No</strong></td>
                                                                                            <td width="35%">
                                                                                                <asp:Label ID="lblcardno" CssClass="control-label" runat="server"></asp:Label></td>
                                                                                            <td width="15%"><strong>Card Name</strong></td>
                                                                                            <td width="35%">
                                                                                                <asp:Label ID="lblcardname" CssClass="control-label" runat="server"></asp:Label></td>
                                                                                        </tr>
                                                                                        <tr>
                                                                                            <td width="15%"><strong>valid To</strong></td>
                                                                                            <td width="35%">
                                                                                                <asp:Label ID="lblvalidto" CssClass="control-label" runat="server"></asp:Label></td>
                                                                                            <td width="15%"><strong>Cvv No. </strong></td>
                                                                                            <td width="35%">
                                                                                                <asp:Label ID="lblcvvcno" CssClass="control-label" runat="server"></asp:Label></td>
                                                                                        </tr>
                                                                                    </tbody>
                                                                                </table>



                                                                                
                                                                <div class="span6 text-left">
                                                                    <%--<asp:UpdateProgress ID="UpdateProgress1" AssociatedUpdatePanelID="UpdatePanel1" DisplayAfter="5" runat="server">
                                                                        <ProgressTemplate>
                                                                            <img src="assets/pre-loader/Search%20with%20arrow.gif" />
                                                                        </ProgressTemplate>
                                                                    </asp:UpdateProgress>--%>
                                                                </div>
                                                           

                                                        <div id="div_msg" runat="server">
                                                        </div>
                                                        

                                                    </div>
                                                </div>
                                            </div>
                                        </div>
                                    <%--</ContentTemplate>
                                </asp:UpdatePanel>--%>
                                <!-- END PAGE CONTENT-->

                                <!-- END PAGE CONTAINER-->
                            </div>
                            <!-- END PAGE -->
                        </div>
                    </div>
                    <!--/ Invoices table -->
                </div>
            </div>

        </div>
        </div>
        <!-- END CONTAINER -->
        <!-- BEGIN FOOTER -->
        <footer class="footer footer-static footer-light navbar-border navbar-shadow">
            <p class="clearfix blue-grey lighten-2 text-sm-center mb-0 px-2"><span class="d-block d-md-inline-block"><%=DateTime.Now.Year %>  &copy; <a class="text-bold-800 grey darken-2" href="" target="_blank"><%=Application["Com_name"] %></a>, All rights reserved. </span></p>
        </footer>
        <!-- END FOOTER -->
        <!-- BEGIN JAVASCRIPTS -->
        <!-- Load javascripts at bottom, this will reduce page load time -->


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

    <style>
	    @media screen and (min-width: 100px) and (max-width: 768px) {
	      
	        .form-wizard .steps {
	            padding: 10px 0;
	            margin-bottom: 15px;
	            display: none;
	        }
	    }
</style>
</body>
</html>
