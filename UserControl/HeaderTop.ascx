<%@ Control Language="C#" AutoEventWireup="true" CodeFile="HeaderTop.ascx.cs" Inherits="UserControl_HeaderTop" %>
<style>
    @media (min-width: 768px)
    {
        /*.modal-dialog 
{
    width: 850px;
}*/
        .removetocart
        {
            background: #fff;
            width: 25px;
            height: 25px;
            border-radius: 50%;
            -webkit-border-radius: 50%;
            color: #000;
            display: inline-block;
            text-align: center;
            border: 1px solid #ccc;
            left: 45%;
            bottom: -30px;
        }
        .text-bold
        {
            font-weight: bold;
            color: Black;
        }
    
        .cartfinalamt p
        {
            margin: 6px;
            line-height: 15px;
        }
    
        .alert
        {
            padding: 5px;
            margin-bottom: 0px;
        }
</style>


<div class="modalpopupdiv">
    <div id="myModal" class="modal fade">
        <div class="modal-dialog">
            <div class="modal-content">
                <div class="modal-header">
                    <div class="col-lg-11 col-md-11 col-sm-11 col-xs-11">
                        <div class="col-lg-4 col-md-4 col-sm-4 col-xs-4">
                            <h4 class="modal-title">
                                My Cart(<asp:Label runat="server" ID="mcartno" Text="0"></asp:Label>)</h4>
                        </div>
                        <div class="col-lg-8 col-md-8 col-sm-8 col-xs-8 alertclass">
                            <div id="errorDiv">
                            </div>
                        </div>
                        <div class="clearfix">
                        </div>
                    </div>
                    <div class="col-lg-1 col-md-1 col-sm-1 col-xs-1">
                        <button type="button" class="close" data-dismiss="modal" aria-hidden="true">
                            &times;</button>
                    </div>
                    <div class="clearfix">
                    </div>
                </div>
                <div class="nodata col-lg-12  col-md-12  col-sm-12 col-xs-12 text-center" style="display: none">
                    <img src="img/shoppingbag.png" class="img-responsive" alt="" style="margin: 0 auto" />
                    <p>
                        Opps.. There Is No Item In Yor Cart</p>
                </div>
                <div class="modaldiv" style="max-height:600px;overflow:auto">
                    <div class="modal-body">
                        <table class="table table-hover">
                            <thead>
                                <tr>
                                    <th>
                                        Products
                                    </th>
                                    <th>
                                        Description
                                    </th>
                                    <th>
                                        BV
                                    </th>
                                    <th>
                                    </th>
                                </tr>
                            </thead>
                            <tbody id="RepMsg2">
                            </tbody>
                        </table>
                    </div>
                    <div class="modal-footer">
                        <div class="col-lg-10 col-md-10 col-sm-10 col-xm-10">
                            <%--  <button type="button" class="btn btn-primary" >Continue Shopping</button>
                <button type="button" class="btn btn-success">Proceed To Payment</button>--%>
                            <a href="#" class="btn btn-primary" onclick="continueshoping()">Continue Shopping</a>
                            <%-- <a href="<%=webRoot %>Checkout" class="btn btn-success">CheckOut</a>--%>
                            <%--<a href="#loginModal" class="btn btn-danger" data-toggle="modal" role="button"><i
                                class="icon-ok icon-white"></i>CheckOut </a>--%>

                                <a href="#" class="btn btn-danger" data-toggle="modal" role="button" onclick="showlogin()"><i
                                class="icon-ok icon-white"></i>CheckOut </a>

                                
                        </div>
                        <div class="col-lg-4 col-md-4 col-sm-4 col-xm-4 cartfinalamt " style="display: none">
                            <p>
                                <span>Tax Incl. MRP(RS.) : </span><span class="taxinclmrp text-bold"></span>
                            </p>
                            <p>
                                <span>Saved(RS.) : </span><span class="saved text-bold"></span>
                            </p>
                            <p>
                                <span>BV : </span><span class="totalbv text-bold"></span>
                            </p>
                            <p>
                                <span>Tax Incl. Subtotal(RS.) : </span><span class="taxinclsubtotal text-bold"></span>
                            </p>
                            <p style="display: none">
                                <span>Delivery Charge(RS.) : </span><span class="deliverycharge text-bold"></span>
                            </p>
                            <p>
                                <span><b>Payable Amount(RS.) : </b></span><span class="payableamt text-bold"></span>
                            </p>
                        </div>
                    </div>
                </div>
                <div class="clearfix">
                </div>
            </div>
        </div>
    </div>
    <div id="loginModal" class="modal fade in" aria-hidden="false" style="display: none;">
        <div class="modal-dialog">
            <div class="modal-content">
                <div class="modal-header">

                 <div class="col-lg-11 col-md-11 col-sm-11 col-xs-11 alertclass">
                            <div id="errorDiv2">
                            </div>
                        </div>

                        <div class="col-lg-1 col-md-1 col-sm-1 col-xs-1">
                    <h4>
                        <button type="button" class="close" data-dismiss="modal" aria-hidden="true">
                            ×</button></h4>
                            </div>

                            <div class="clearfix"></div>
                </div>
                <div class="modal-body">
                    <div class="col-lg-9 col-md-9 col-sm-9 col-xs-9 col-lg-offset-1 col-md-offset-1 col-sm-offset-1 col-xs-offset-1">
                        <div class="col-lg-12 col-md-12 col-sm-12 col-xs-12">
                            <h4 class="text-center">
                                Sign In With Member Account
                            </h4>
                            <p class="text-info text-center">
                                <small><a id="FooterBottom_signupbut" href="<%=webLocalRoot %>Term-And-Condition">Don't Have
                                    an Account?</a> </small>
                            </p>
                        </div>
                        <div class="col-lg-12 col-md-12 col-sm-12 col-xs-12">
                            <div class="row">
                                <div class="col-lg-12 col-md-12 col-sm-12 col-xs-12">
                                    <div class="form-horizontal">
                                        <div class="form-group">
                                            <div class="input-group">
                                                <span class="input-group-addon"><span class=" fa fa-user"></span></span>
                                                <input name="logintext" type="text" id="logintext" class="form-control"
                                                    placeholder="Username" />
                                               
                                            </div>
                                        </div>
                                        <div class="form-group">
                                            <div class="input-group">
                                                <span class="input-group-addon"><span class=" fa fa-lock"></span></span>
                                                <input name="passtext" type="password" id="passtext" class="form-control"
                                                    placeholder="Password" />
                                            </div>
                                        </div>
                                        <div class="form-group">
                                           <%--  <button type="submit" class="btn-block btn btn-info" onclick="userlogin()">Login In</button>--%>

                                             <a href="#" class="btn-block btn btn-info" onclick="userlogin()">Login In</a>
                                           <%-- <input type="button" id="login_btn" class="btn btn-block btn-info" value="Login"
                                                runat="server" onserverclick="btn_ServerClick" tabindex="3" />--%>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                    <div class="clearfix">
                    </div>
                </div>
            </div>
        </div>
    </div>
</div>

<%--<div class="container-fluid">
    <div class="topmenu row">
        <nav class="col-sm-offset-3 col-md-offset-4 col-lg-offset-4 col-sm-8 col-md-7 col-lg-7">
            <a href="#myModal" data-toggle="modal">My Cart(<span class="cartno" id="cartno">0</span><asp:Label
                runat="server" ID="cartpid" Visible="false" />)<span  id="sessionidhidden" style="display:none" ></span></a> 
                <a href="<%=webLocalRoot %>Term-And-Condition">
                    Join With Us</a> <a href="<%=webLocalRoot %>BOM/Login.aspx">Member Login</a>
            <a href="#">Resources & Certifications</a> <a href="#">Upcoming Events</a>
        </nav>
        <nav class="text-right col-sm-1 col-md-1 col-lg-1">
            <a href="#" style="margin-top:10px"><i class="fa fa-facebook"></i></a><a href="#"><i class="fa fa-google-plus">
            </i></a><a href="#"><i class="fa fa-twitter"></i></a>

             <div class="clearfix"></div>
        </nav>

        <div class="clearfix"></div>
    </div>
    <div class="row header">
        <div class="col-sm-3 col-md-3 col-lg-3">
            <a href="<%=webRoot %>" id="logo"></a>
        </div>
        <div class="col-sm-offset-1 col-md-offset-1 col-lg-offset-1 col-sm-8 col-md-8 col-lg-8">
            <div class="text-right header-padding">
                <div class="h-block">
                    <span>CALL US</span>044 - 49011111</div>
                <div class="h-block">
                    <span>EMAIL US</span>info@mydivinenoni.com</div>
                <div class="h-block">
                    <span>WORKING HOURS</span>Mon - Sat 9.30AM - 6.30PM</div>
                <a class="btn btn-success" href="<%=webLocalRoot %>Term-And-Condition">Join With Us</a>
            </div>
        </div>
    </div>
    <div id="main-menu-bg">
    </div>
    <a id="menu-open" href="#"><i class="fa fa-bars"></i></a>
    <nav class="main-menu navbar-main-slide">
        <ul class="nav navbar-nav navbar-main">
            <li><a class="border-hover-color1" href="<%=webRoot %>">HOME </a></li>
            <li class="dropdown"><a data-toggle="dropdown" class="dropdown-toggle border-hover-color1"
                href="#">OUR COMPANY <i class="fa fa-angle-down"></i></a>
                <ul class="dropdown-menu">
                    <li><a href="<%=webRoot %>about.html">ABOUT US</a></li>
                    <li><a href="<%=webRoot %>chairman.html">Our Chairman</a></li>
                    <li><a href="<%=webRoot %>Health-india-lab.html">Health India Laboratory</a></li>
                    <li><a href="<%=webRoot %>social-responsibilty.html">Corporate Social Responsibility</a></li>
                    <li><a href="<%=webRoot %>cultivation.html">Our Cultivation</a></li>
                    <li><a href="<%=webRoot %>world-noni-research.html">World Noni Research Foundation</a></li>
                </ul>
            </li>
            <li><a class="border-hover-color1" href="<%=webRoot %>noni.html">About Noni</a>
            </li>
            <li><a class="border-hover-color1" href="<%=webLocalRoot %>AllProduct">OUR PRODUCT</a>
            </li>
            <li><a class="border-hover-color1" href="<%=webRoot %>research.html">Our Research</a>
            </li>
           <li class="dropdown">
								<a data-toggle="dropdown" class="dropdown-toggle border-hover-color1" href="#">News<i class="fa fa-angle-down"></i></a>
								<ul class="dropdown-menu">
									<li><a href="<%=webRoot %>news.html">News English</a></li>
									<li><a href="<%=webRoot %>newst.html">தமிழ் செய்திகள்</a></li>
								</ul>
							</li>
            <li><a class="border-hover-color1" href="#">Photo Gallery</a> </li>
            <li><a class="border-hover-color1" href="<%=webRoot %>contact.html">CONTACT US</a>
            </li>
            <li><a class="btn_header_search" href="#"><i class="fa fa-search"></i></a></li>
        </ul>
        <div class="search-form-modal transition">
            <form class="navbar-form header_search_form">
            <i class="fa fa-times search-form_close"></i>
            <div class="form-group">
                <input type="text" class="form-control" placeholder="Search">
            </div>
            <button type="submit" class="btn btn_search customBgColor">
                Search</button>
            </form>
        </div>
    </nav>
    <a id="menu-close" href="#"><i class="fa fa-times"></i></a>
</div>--%>



 <div class="preloader"></div>

        <!-- Main Header-->
        <header class="main-header">
            <!-- Header Top -->
            <div class="header-top">
                <div class="auto-container">
                    <div class="clearfix">

                        <!--Top Left-->
                        <div class="top-left pull-left">
                            <ul>
                                <li><span class="styled-font">Have any question? </span></li>
                                <li><span class="fa fa-phone"></span> Phone +123-456-7890</li>
                                <li><span class="fa fa-envelope-o"></span> Mail@thehealthiest.com</li>
                                <li><span class="fa fa-globe"></span> Street No 10, New Delhi, 110001, India</li>
                            </ul>
                        </div>

                        <!--Top Right-->
                        <div class="top-right pull-right">
                            <a href="#" class="theme-btn">Join With Us</a>
                        </div>

                    </div>

                </div>
            </div><!-- Header Top End -->
            <!-- Main Box -->
            <div class="main-box">
                <div class="auto-container">
                    <div class="outer-container clearfix">
                        <!--Logo Box-->
                        <div class="logo-box">
                            <div class="logo"><a href="index.html"><img src="images/logo.png" width="300" alt=""></a></div>
                        </div>

                        <!--Nav Outer-->
                        <div class="nav-outer clearfix">
                            <!-- Main Menu -->
                            <nav class="main-menu">
                                <div class="navbar-header">
                                    <!-- Toggle Button -->
                                    <button type="button" class="navbar-toggle" data-toggle="collapse" data-target=".navbar-collapse">
                                        <span class="icon-bar"></span>
                                        <span class="icon-bar"></span>
                                        <span class="icon-bar"></span>
                                    </button>
                                </div>

                                <div class="navbar-collapse collapse clearfix">
                                    <ul class="navigation clearfix">
                                        <li class="current"><a href="index.html">Home</a></li>
                                        <li><a href="#">About Us</a></li>
                                        <li class="dropdown">
                                            <a href="#">Our Product</a>
                                            <ul>
                                                <li><a href="#">Product Name</a></li>
                                                <li><a href="#">Product Name</a></li>
                                                <li><a href="#">Product Name</a></li>
                                                <li><a href="#">Product Name</a></li>
                                                <li><a href="#">Product Name</a></li>
                                                <li><a href="#">Product Name</a></li>
                                                <li><a href="#">Product Name</a></li>
                                            </ul>
                                        </li>
                                        <li><a href="#">Opportunity</a></li>
                                        <li><a href="#">Download</a></li>



                                        <li><a href="contact.html">Contact Us</a></li>

                                    </ul>
                                </div>
                            </nav><!-- Main Menu End-->

                        </div><!--Nav Outer End-->
                        <!-- Hidden Nav Toggler -->
                        <div class="nav-toggler">
                            <button class="hidden-bar-opener"><span class="icon fa fa-bars"></span></button>
                        </div><!-- / Hidden Nav Toggler -->
                        <!--Cart Btn-->
                        <a href="#" class="cart-btn-outer cart-btn" title="Member Login"><span class="fa fa-lock"></span></a>

                    </div>
                </div>
            </div>

        </header>
        <!--End Main Header -->
        <!-- Hidden Navigation Bar -->
        <section class="hidden-bar right-align">

            <div class="hidden-bar-closer">
                <button class="btn"><i class="fa fa-close"></i></button>
            </div>

            <!-- Hidden Bar Wrapper -->
            <div class="hidden-bar-wrapper">

                <!-- .logo -->
                <div class="logo text-center">
                    <a href="index.html"><img src="images/logo.png" alt=""></a>
                </div><!-- /.logo -->
                <!-- .Side-menu -->
                <div class="side-menu">
                    <!-- .navigation -->
                    <ul class="navigation">
                        <li class="current"><a href="index.html">Home</a></li>
                        <li>
                            <a href="#">About Us</a>

                        </li>
                        <li class="dropdown">
                            <a href="#">Our Products</a>
                            <ul>
                                <li><a href="#">Product Name</a></li>
                                <li><a href="#">Product Name</a></li>
                                <li><a href="#">Product Name</a></li>
                                <li><a href="#">Product Name</a></li>
                                <li><a href="#">Product Name</a></li>
                                <li><a href="#">Product Name</a></li>
                                <li><a href="#">Product Name</a></li>
                            </ul>
                        </li>
                        <li>
                            <a href="#">Opportunity</a>

                        </li>
                        <li>
                            <a href="#">Download</a>

                        </li>



                        <li><a href="#">Contact</a></li>
                        <li class="dropdown">
                            <a href="#">My Account</a>
                            <ul>
                                <li><a href="../Login.aspx">Member Login</a></li>
                                <li><a href="#">Join With Us</a></li>

                            </ul>
                        </li>
                    </ul>
                </div><!-- /.Side-menu -->

                <div class="social-icons">
                    <ul>
                        <li><a href="#"><i class="fa fa-facebook"></i></a></li>
                        <li><a href="#"><i class="fa fa-twitter"></i></a></li>
                        <li><a href="#"><i class="fa fa-google-plus"></i></a></li>
                        <li><a href="#"><i class="fa fa-linkedin"></i></a></li>
                    </ul>
                </div>

            </div><!-- / Hidden Bar Wrapper -->
        </section>
