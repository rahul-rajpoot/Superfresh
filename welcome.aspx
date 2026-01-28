<%@ Page Language="C#" AutoEventWireup="true" CodeFile="welcome.aspx.cs" Inherits="welcome" %>

<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="ajax" %>
<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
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
    <script src="../js/jquery-1.8.2.min.js"></script> <style>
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
</head>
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
        <!-- BEGIN CONTAINER -->
        <div id="container" class="row-fluid  sidebar-closed">
            <!-- BEGIN SIDEBAR -->

            <!-- END SIDEBAR -->
            <!-- BEGIN PAGE -->
            <div id="main-content">
                <!-- BEGIN PAGE CONTAINER-->
                <div class="container-fluid">
                    <!-- BEGIN PAGE HEADER-->
                    <div class="row-fluid">
                        <div class="span12">

                            <!-- BEGIN PAGE TITLE & BREADCRUMB-->


                            <!-- END PAGE TITLE & BREADCRUMB-->
                        </div>
                    </div>
                    <div class="row" style="margin-top: 42px">
                        <div class="col-md-2 text-left">
                            <a href="BOM/Login.aspx" class="btn btn-success">Proceed To Login</a>, <a href="product.aspx" style="display:none;" class="btn btn-success hidden">Proceed To purchase program </a>
                        </div><div class="col-md-10"><div class="alert alert-info">
                        <button data-dismiss="alert" class="close">×</button>
                        <strong>CONGRATULATIONS, </strong>
                        <asp:Label ID="lblcompname" runat="server">Welcome To </asp:Label>
                    </div></div>
                    </div>
                    <!--BEGIN NOTIFICATION-->
                    
                    <!--END NOTIFICATION-->
                    <!-- BEGIN PAGE CONTENT-->
                    <div class="row-fluid">
                        <div class="span12">
                            <div class="widget">
                                <div class="widget-title" style="background: border-box;">
                                    <span class="tools"><a href="javascript:;" class="icon-chevron-down"></a>
                                        <asp:HyperLink ID="hpPrint" runat="server" Visible="false" Text="Print" Width="40px"
                                            Target="_blank"><img src="../images/print.png" width="20px"  />   </asp:HyperLink>
                                    </span>
                                </div>
                                <div class="widget" id="printT">

                                    <div class="widget-body ">

                                        <div class="span11" style="margin-left: auto;">
                                            <div class="text-left" style="width: 80%; float: left;">
                                                Dear 
                                                <asp:Label ID="lblrname" runat="server"></asp:Label>,<br />
                                                <span style="padding-left: 80px">
                                                    <div>
                                                        <label style="margin-left: 20px;">
                                                            Congratulations <strong><asp:Label ID="lblname" runat="server"></asp:Label></strong>!... your Username is <asp:Label ID="lblUname" runat="server"></asp:Label>.                                                            
                                                        </label>
                                                    </div>
                                            </div>
                                            <div class="text-left" style="width: 80%; float: left; display: none">
                                                <p style="padding-left: 5%;">
                                                    <span id="com_name">
                                                        
                                                    </span>
                                                    <br />
                                                    <span id="com_address">
                                                        <asp:Label ID="lbladdress" runat="server"></asp:Label>
                                                    </span><span id="InvoiceNo"></span>
                                                    <br />
                                                    <span id="P_Landmark">
                                                        <asp:Label ID="lbllandmark" runat="server"></asp:Label>
                                                    </span><span id="P_Pincode">
                                                        <asp:Label ID="lblpincode" Visible="false" runat="server"></asp:Label>
                                                    </span>

                                                    <span id="P_City">
                                                        <asp:Label ID="lblcity" runat="server"></asp:Label>
                                                    </span>, <span id="P_State">
                                                        <asp:Label ID="lblstate" runat="server"></asp:Label>
                                                    </span>
                                                    <br />
                                                    Mob: +233 
                                                            <asp:Label ID="P_Mobile" runat="server" Text="Label"></asp:Label>
                                                    <br />
                                                    <strong>Tel:
                                                            <asp:Label ID="com_phone" runat="server" Text="Label"></asp:Label>
                                                    </strong>
                                                </p>
                                            </div>
                                            <div class="profile-pic text-right" style="float: right; width: 17%;">
                                                <asp:Image ID="profile_long_Image" Visible="false" AlternateText="No Image Found" Width="180px" runat="server" />
                                            </div>


                                        </div>
                                        <br clear="all" />
                                        <div class="span8">
                                            <h4>
                                                <asp:Label ID="lbl_headername" runat="server"></asp:Label>
                                                <br>
                                                <small>Personal Details</small></h4>
													&nbsp&nbsp
												<table class="table table-borderless">
													<tbody>
														<tr>
															<td class="span4" id="namecaption" runat="server">Name :</td>
															<td>
																<asp:Label ID="lbl_fullname" runat="server"></asp:Label>
															</td>
														</tr>
														<tr>
															<td class="span4">Registration Date&nbsp; :</td>
															<td>
																<asp:Label ID="lbl_regname" runat="server"></asp:Label>

															</td>
														</tr>
														<tr>
															<td class="span4">Email :</td>
															<td>
																<asp:Label ID="lbl_email" runat="server"></asp:Label>
															</td>
														</tr>
														<tr>
															<td class="span4">Mobile :</td>
															<td><asp:Label ID="P_Mobilecode" runat="server" Text="91"></asp:Label>
																<asp:Label ID="lbl_mobile" runat="server"></asp:Label></td>
														</tr>
                                                        <tr>
                                                        <td class="span4">Username :</td>
                                                        <td>
                                                            <asp:Label ID="lbl_username" runat="server"></asp:Label></td>
                                                    </tr>
                                                        
													</tbody>
												</table>

                                        </div>
                                        <div class="span3">
										<table class="table table-borderless" id="tb1" runat="server" Visible="false">
													<tbody>
													<tr>
															<td class="span12" colspan="2"><u>Deposit your amount in following bank</u></td>
															
														</tr>
														<tr>
															<td class="span12" colspan="2">
															 <address>
																<img src="images/image_2020_09_22T15_39_15_739Z.png" />
															</address>
															</td>
														</tr>
														
													</tbody>
												</table>
										</div>

                                        <div class="span8 hidden">
                                            <h4>
                                                <br>
                                                <small>Login Details</small></h4>
                                            <table class="table table-borderless">
                                                <tbody>
                                                    


                                                    <tr style="display:none;">
                                                        <td class="span4">Answer :</td>
                                                        <td>
                                                            <asp:Label ID="lbl_answer" runat="server"></asp:Label>
                                                        </td>
                                                    </tr>
                                                    <tr style="display: none">
                                                        <td class="span4">Bank Name :</td>
                                                        <td>
                                                            <asp:Label ID="lbl_bankname" runat="server"></asp:Label>
                                                        </td>
                                                    </tr>
                                                    <tr style="display: none">
                                                        <td class="span4">Branch Code :</td>
                                                        <td>
                                                            <asp:Label ID="lbl_branchcode" runat="server"></asp:Label>
                                                        </td>
                                                    </tr>

                                                    <tr style="display: none">
                                                        <td class="span4">IFSC Code :</td>
                                                        <td>
                                                            <asp:Label ID="lbl_ifsccode" runat="server"></asp:Label>
                                                        </td>
                                                    </tr>
                                                    <tr style="display: none">
                                                        <td class="span4">Account No :</td>
                                                        <td>
                                                            <asp:Label ID="lbl_accountno" runat="server"></asp:Label>
                                                        </td>
                                                    </tr>
                                                    <tr style="display: none">
                                                        <td class="span4">Bank Address :</td>
                                                        <td></td>
                                                    </tr>
                                                </tbody>
                                            </table>

                                        </div>
                                        

                                        <div class="span11" style="display: none">
                                            <h4>Address</h4>
                                            <div class="well">
                                                <address>
                                                    <strong>
                                                        <asp:Label ID="lbl_add_fullname" runat="server"></asp:Label></strong><br>
                                                    <a href="mailto:#">
                                                        <asp:Label ID="lbl_emailID" runat="server"></asp:Label>
                                                    </a>
                                                </address>
                                                <address>
                                                    <asp:Label ID="lbl_address" runat="server"></asp:Label><br />
                                                    <asp:Label ID="landmark" runat="server"></asp:Label><br />
                                                    City :<asp:Label ID="lbl_city" runat="server"></asp:Label><br />
                                                    District :<asp:Label ID="lbl_dist" runat="server"></asp:Label><br />
                                                    State :<asp:Label ID="lbl_state" runat="server"></asp:Label>
                                                    <br />
                                                    Pin Code (<asp:Label ID="lbl_pincode" runat="server"></asp:Label>)
                                                    <br>
                                                    <asp:Label ID="lbl_country" runat="server"></asp:Label><br>
                                                </address>

                                            </div>
                                        </div>
                                        <div class="space5"></div>
                                        <div class="  text-center">
                                            <%--<asp:Button ID="Button2" runat="server" CssClass="btn btn-inverse" Text="Download" onclick="Button2_Click" />--%>
                                        </div>
                                    </div>

                                </div>
                                <div id="myModal3" class="modal hide fade" tabindex="-1" role="dialog" aria-labelledby="myModalLabel2" aria-hidden="true">
                                    <div class="modal-header">
                                        <button type="button" class="close" data-dismiss="modal" aria-hidden="true">
                                            ×</button>
                                        <h4 id="H1">Change Profile Image</h4>
                                    </div>
                                    <div class="modal-body">
                                        <div id="ErrorDiv_Popup2">
                                        </div>

                                        <div class="form-horizontal">

                                            <div id="div1_repassword2" class="control-group">
                                                <!--Border Color-->
                                                <label class="control-label">Select Image </label>
                                                <div class="controls input-icon">
                                                    <!--Icon put within Textbox-->
                                                    <%--      <asp:TextBox ID="txt_p_re2" onkeyup="RepasswordP2();" CssClass="span6 tooltips" TextMode="Password" runat="server"     data-placement="right"  data-original-title="Enter Re-Password"  ></asp:TextBox>--%>
                                                    <asp:FileUpload ID="FileUpload1" runat="server" />
                                                    <span id="span1_repassword2" data-original-title="please write a valid Re-Password">
                                                        <!--Tooltip-->
                                                        <i id="i1_repassword2"></i>
                                                        <!--Icon-->
                                                    </span>
                                                </div>
                                            </div>
                                        </div>

                                    </div>

                                    <div class="modal-footer">
                                        <asp:Label ID="lblMessage" runat="server" ForeColor="Red"
                                            EnableViewState="False"></asp:Label>

                                        <asp:Button ID="button1" runat="server" Text="submit" class="btn btn-success"
                                            OnClick="button1_Click" />
                                        <button class="btn btn-danger" data-dismiss="modal" runat="server" type="button" id="Button4"><i class="icon-ban-circle icon-white"></i>Cancel</button>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
                <!-- END PAGE CONTENT-->

                <!-- END PAGE CONTAINER-->
            </div>
            <!-- END PAGE -->
        </div>
        <!-- END CONTAINER -->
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
