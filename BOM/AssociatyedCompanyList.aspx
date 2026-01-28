<%@ Page Title="" Language="C#" MasterPageFile="~/BOM/DynamicMember.master" AutoEventWireup="true" CodeFile="AssociatyedCompanyList.aspx.cs" Inherits="BOA_DownLine_Detail" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">
    <link rel="stylesheet" type="text/css" href="../assets/gritter/css/jquery.gritter.css" />
    <link rel="stylesheet" type="text/css" href="../assets/uniform/css/uniform.default.css" />
    <link rel="stylesheet" type="text/css" href="../assets/chosen-bootstrap/chosen/chosen.css" />
    <link rel="stylesheet" href="../assets/data-tables/DT_bootstrap.css" />
    
  
    <div id="main-content">
        <!-- BEGIN PAGE CONTAINER-->
        <div class="container-fluid">
            <!-- BEGIN PAGE HEADER-->
            <div class="row-fluid">
                <div class="span12">
                    <h3 class="page-title">
                        Purchase Retails   <small>Associated Company List</small>
                    </h3>
                    <ul class="breadcrumb">
                        <li><a href="Default.aspx"><i class="icon-home"></i></a><span class="divider">&nbsp;</span> </li>
                        <li><a href="#">Voucher Shoping</a><span class="divider">&nbsp;</span> </li>
                        <li><a href="DownLineList.aspx">Associated Company List</a><span class="divider-last">&nbsp;</span></li>
                        <li class="pull-right search-wrap hidden">
                            <form class="hidden-phone  hidden" action="MemberSearch.aspx" method="get">
                            <div class="search-input-area">
                                <input id="Quick_member_Serch" class="search-query" type="text" placeholder="Quick Member Search">
                                <i class="icon-search" id="btn_QuickMemberSearch"></i>
                            </div>
                            </form>
                        </li>
                    </ul>
                    <!-- END PAGE TITLE & BREADCRUMB-->
           
                </div>
            </div>

                  
        </div>

         <div class="row-fluid">
               <div class="span9">
                  <div class="widget">
                        <div class="widget-title">
                           <h4><i class="icon-edit"></i> Associated Company List</h4>
                           <span class="tools">
                           <a href="javascript:;" class="icon-chevron-down"></a>
                           <a href="javascript:;" class="icon-remove"></a>
                           </span>                    
                        </div>
                        <div class="widget-body">
                            <!--begin blog post-->
                            <div class="row-fluid blog">
                                <div class="span4">
                                    <img src="../img/logoCompanylogo.png" alt="">
                                </div>
                                <div class="span8">
                                    <div class="date">
                                        <p class="day">02</p>
                                        <p class="month">Dec</p>
                                    </div>
                                    <h2>
                                        <a href="#">IdeaRewardsCard</a>
                                    </h2>
                                    <p>
                                        By <a href="javascript:;">ALPS Softech</a>
                                    </p>
                                    <p>
                                        e-mail : info@idearewardscard.com | Tel: 123-456-7890
                                    </p>
                                    <ul>
                                        <li><a href="javascript:;"><i class="icon-comments-alt"></i> State  :- Karnataka</a></li>
                                        <li><a href="javascript:;"><i class="icon-heart"></i> Url : http://idearewardscard.com</a></li>
                                        
                                    </ul>
                                    <a href="http://idearewardscard.com/" class="btn btn-info">Go To Store</a>
                                </div>
                            </div>
                            <hr>
                            <div class="row-fluid blog">
                                <div class="span4">
                                    <img src="../img/CommingsonnCompanylogo.PNG" alt="">
                                </div>
                                <div class="span8">
                                    <div class="date">
                                        <p class="day">02</p>
                                        <p class="month">Dec</p>
                                    </div>
                                    <h2>
                                        <a href="#">Wegmans Food Markets</a>
                                    </h2>
                                    <p>
                                        By <a href="javascript:;">ALPS Softech</a>
                                    </p>
                                    <p>
                                        Nam sed arcu non tellus fringilla fringilla ut vel ipsum. Aliquam ac magna metus. Nam
                                        sed arcu non tellus fringilla fringilla ut vel ipsum. Aliquam ac magna metus.
                                    </p>
                                    <ul>
                                        <li><a href="javascript:;"><i class="icon-comments-alt"></i> State  :- Texas</a></li>
                                        <li><a href="javascript:;"><i class="icon-heart"></i> Url : http://idearewardscard.com</a></li>
                                        
                                    </ul>
                                    <a href="#" class="btn btn-info">Go To Store</a>
                                </div>
                            </div>
                            <hr>
                            <div class="row-fluid blog">
                                <div class="span4">
                                    <img src="../img/CommingsonnCompanylogo.PNG" alt="">
                                </div>
                                <div class="span8">
                                    <div class="date">
                                        <p class="day">02</p>
                                        <p class="month">Dec</p>
                                    </div>
                                    <h2>
                                        <a href="#">Burns & McDonnell</a>
                                    </h2>
                                    <p>
                                        By <a href="javascript:;">ALPS Softech</a>
                                    </p>
                                    <p>
                                        Nam sed arcu non tellus fringilla fringilla ut vel ipsum. Aliquam ac magna metus. Nam
                                        sed arcu non tellus fringilla fringilla ut vel ipsum. Aliquam ac magna metus.
                                    </p>
                                    <ul>
                                        <li><a href="javascript:;"><i class="icon-comments-alt"></i> State  :- Texas</a></li>
                                        <li><a href="javascript:;"><i class="icon-heart"></i> Url : http://idearewardscard.com</a></li>
                                        
                                    </ul>
                                    <a href="#" class="btn btn-info">Go To Store</a>
                                </div>
                            </div>
                            <hr>
                            <div class="row-fluid blog">
                                <div class="span4">
                                    <img src="../img/CommingsonnCompanylogo.PNG" alt="">
                                </div>
                                <div class="span8">
                                    <div class="date">
                                        <p class="day">02</p>
                                        <p class="month">Dec</p>
                                    </div>
                                    <h2>
                                        <a href="#">Southern Ohio Medical Center</a>
                                    </h2>
                                    <p>
                                        By <a href="javascript:;">ALPS Softech</a>
                                    </p>
                                    <p>
                                        Nam sed arcu non tellus fringilla fringilla ut vel ipsum. Aliquam ac magna metus. Nam
                                        sed arcu non tellus fringilla fringilla ut vel ipsum. Aliquam ac magna metus.
                                    </p>
                                    <ul>
                                        <li><a href="javascript:;"><i class="icon-comments-alt"></i> State  :- Texas</a></li>
                                        <li><a href="javascript:;"><i class="icon-heart"></i> Url : http://idearewardscard.com</a></li>
                                        
                                    </ul>
                                    <a href="#" class="btn btn-info">Go To Store</a>
                                </div>
                            </div>
                            <hr>
                            <div class="row-fluid blog">
                                <div class="span4">
                                    <img src="../img/CommingsonnCompanylogo.PNG" alt="">
                                </div>
                                <div class="span8">
                                    <div class="date">
                                        <p class="day">02</p>
                                        <p class="month">Dec</p>
                                    </div>
                                    <h2>
                                        <a href="#"> Kimpton Hotels & Restaurants</a>
                                    </h2>
                                    <p>
                                        By <a href="javascript:;">ALPS Softech</a>
                                    </p>
                                    <p>
                                        Nam sed arcu non tellus fringilla fringilla ut vel ipsum. Aliquam ac magna metus. Nam
                                        sed arcu non tellus fringilla fringilla ut vel ipsum. Aliquam ac magna metus.
                                    </p>
                                    <ul>
                                        <li><a href="javascript:;"><i class="icon-comments-alt"></i> State  :- Texas</a></li>
                                        <li><a href="javascript:;"><i class="icon-heart"></i> Url : http://idearewardscard.com</a></li>
                                      <%--  --%>
                                    </ul>
                                    <a href="#" class="btn btn-info">Go To Store</a>
                                </div>
                            </div>
                           
                            <!--end blog post-->
                        </div>
                  </div>
               </div>
      
               
    </div>
    <!-- BEGIN JAVASCRIPTS -->
    <!-- Load javascripts at bottom, this will reduce page load time -->
    <!-- ie8 fixes -->
    <!--[if lt IE 9]>
   <script src="js/excanvas.js"></script>
   <script src="js/respond.js"></script>
   <![endif]-->
    <script type="text/javascript" src="../assets/chosen-bootstrap/chosen/chosen.jquery.min.js"></script>
    <script type="text/javascript" src="../assets/uniform/jquery.uniform.min.js"></script>
    <script type="text/javascript" src="../assets/data-tables/jquery.dataTables.js"></script>
    <script type="text/javascript" src="../assets/data-tables/DT_bootstrap.js"></script>
    <script src="../js/scripts.js"></script>
    <!-- END JAVASCRIPTS -->
</asp:Content>
