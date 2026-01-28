<%@ Page Title="" Language="C#" MasterPageFile="~/BOA/adminDynamic.master" AutoEventWireup="true"
    CodeFile="ViewStarterPool.aspx.cs" Inherits="BOA_ViewStartPage1" %>

<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="ajax" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server">
    <!-- PAGE SPECIFIC SCRIPTS -->
    <link href="https://ajax.googleapis.com/ajax/libs/jqueryui/1.8.1/themes/base/jquery-ui.css"
        rel="stylesheet" type="text/css" />
    <script type="text/javascript" src="https://ajax.googleapis.com/ajax/libs/jqueryui/1.8.1/jquery-ui.min.js"></script>
    <link href="../assets/fancybox/source/jquery.fancybox.css" rel="stylesheet" />
    <link rel="stylesheet" type="text/css" href="../assets/gritter/css/jquery.gritter.css" />
    <link rel="stylesheet" type="text/css" href="../assets/uniform/css/uniform.default.css" />
    <link rel="stylesheet" type="text/css" href="../assets/chosen-bootstrap/chosen/chosen.css" />

    <%--<link rel="stylesheet" href="../BOM/css/style.css">--%>
    <!--- PAGE SPECIFIC SCRIPTS ENDS -->
    <link href="css/jquery.easy-pie-chart.css" rel="stylesheet">
    <link rel="stylesheet" href="css/owl.carousel.css">
    <link rel="stylesheet" type="text/css" href="css/owl.theme.css">
    <link rel="stylesheet" type="text/css" href="css/owl.transitions.css">
    <link href="tree-style.css" rel="stylesheet" />
    <link href="animate.css" rel="stylesheet" />
    <script type="text/javascript" src='js/jquery.js'></script>
    <script type="text/javascript" charset="utf-8">
        $(document).ready(function () {

            // when user clicks inside the container...
            $('.curtain_wrapper').click(function () {

                //..animate the description div by changing it's left position to it's width (but as negative number)...
                $(this).children('.description').animate({ 'left': -1 * $(this).width() });
                //...animate the 2 curtain images to width of 50px with duration of 2 seconds...
                $(this).children('img.curtain').animate({ width: 50 }, { duration: 2000 });
                //...show the content behind the curtains with fadeIn function (2 seconds)
                $(this).children('.content').fadeIn(2000);

            });


        });


    </script>

    <style type="text/css">
        .style1 {
            border-left: 4px solid #07507A;
            border-bottom: 2px solid #07507A;
            height: 25px;
        }

        .style2 {
            border-bottom: 2px solid #07507A;
            border-left: 4px solid #07507A;
            height: 26px;
        }

        .style3 {
            border-left: 4px solid #07507A;
            border-bottom: 2px solid #07507A;
            height: 28px;
        }
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">
    <div id="main-content">
        <!-- BEGIN PAGE CONTAINER-->
        <div class="container-fluid">
            <!-- BEGIN PAGE HEADER-->
            <div class="row-fluid">
                <div class="span12">
                    <h3 class="page-title">Level<small></small>
                    </h3>

                    <ul class="breadcrumb">
                        <li><a href="Default.aspx"><i class="icon-home"></i></a><span class="divider">&nbsp;</span></li>
                        <li><a href="GetdistID.aspx?ID=BC">Billionaire Club</a><span class="divider-last">&nbsp;</span></li>
                        <li><a href="#x">Billionaire View</a><span class="divider-last">&nbsp;</span></li>

                        <img src="images/star-90px.png" runat="server" class="image-fade" data-placement="top"
                            data-trigger="hover" style="width: 15px; margin-left: 50px;" />&nbsp;Vacant Star
                         <img src="images/star-blue-90px.png" runat="server" class="infinite bounceIn " data-placement="top"
                             data-trigger="hover" style="width: 15px; margin-left: 20px;" />&nbsp;My Star
                         <img src="images/star.png" runat="server" class="infinite bounceIn " data-placement="top"
                             data-trigger="hover" style="width: 15px; margin-left: 20px;" />&nbsp;Team Star
                    </ul>


                </div>
            </div>
            <!-- END PAGE HEADER-->
            <!-- BEGIN PAGE CONTENT-->
            <!-- BEGIN FORM-->
            <!-- USER DETAILS -->
            <div class="row-fluid">
                <span class="span12">
                    <table class="table table-striped table-bordered table-advance table-hover">
                        <tbody>
                            <tr>
                                <td width="15%" id="tduserid" runat="server">
                                    <strong>Billionaire Club Name</strong>
                                </td>
                                <td width="35%">
                                    <asp:Label ID="lbl_boardname" runat="server" Text="Label"></asp:Label>
                                </td>
                                <td width="15%">
                                    <strong>Entry Date</strong>
                                </td>
                                <td width="35%">
                                    <asp:Label ID="lbl_entrydate" runat="server" Text="Label"></asp:Label>
                                </td>
                            </tr>
                            <tr>
                                <td>
                                    <strong>Member Remaining</strong>
                                </td>
                                <td>
                                    <asp:Label ID="lbl_member" runat="server" Text="Label"></asp:Label>
                                </td>
                                <td>
                                    <strong>Mature Date</strong>
                                </td>
                                <td>
                                    <asp:Label ID="lbl_maturedate" runat="server" Text="Not Mature"></asp:Label>
                                    <asp:HiddenField ID="hdCIM" runat="server" />
                                </td>
                            </tr>
                        </tbody>
                    </table>
                </span>
            </div>
            <div class="row-fluid">

                <div class="span12">
                    <div class="widget">
                        <div class='curtain_wrapper'>
                            <div class="progress progress-striped active">
                                <div id="DivProgress" runat="server" class="bar"></div>
                                <%--<asp:Label ID="lblbIcount" runat="server"></asp:Label>--%>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
        <div class="row-fluid">
            <div class="span12">
                <div class="widget">
                    <div class="panel-body" style="background: url(img/download.png) repeat; padding: 0px;">
                        <div class='curtain_wrapper'>
                            <table width="100%" border="0" cellspacing="0" class="animated fadeIn">
                                <tr>
                                    <td rowspan="9" width="33%">
                                        <p class="mini">
                                            <span class="label label-info" runat="server" id="Contspan11"><i class="icon-group"></i>
                                                <asp:Label ID="Label13" runat="server" Text="0"></asp:Label>
                                            </span>
                                        </p>
                                        <p class="mini" style="float: left; margin-top: 40px;">
                                            <span class="label label-info"><i class="icon-group"></i>
                                                <asp:Label ID="Label12" runat="server" Text="0"></asp:Label></span>
                                        </p>
                                        <div class="one_one">
                                            <a runat="server" id="anch1">
                                                <img src="images/star.png" runat="server" class="infinite bounceIn " data-placement="top"
                                                    data-trigger="hover" id="img1" /></a>

                                        </div>

                                        <p class="bottom">
                                            <span class="label label-info" runat="server" id="Span12" style="float: left"><i class="icon-group"></i>
                                                <asp:Label ID="Label11" runat="server" Text="0"></asp:Label>
                                            </span>
                                        </p>
                                    </td>
                                    <td rowspan="3" width="33%" class="two_one_td">
                                        <p class="mini">
                                            <span class="label label-info" runat="server" id="Span43"><i class="icon-group"></i>
                                                <asp:Label ID="Label43" runat="server" Text="0"></asp:Label></span>
                                        </p>
                                        <p class="mini" style="float: left; margin-top: 40px;">
                                            <span class="label label-info" runat="server" id="Span42"><i class="icon-group"></i>
                                                <asp:Label ID="Label42" runat="server" Text="0"></asp:Label></span>
                                        </p>
                                        <div class="two_one">
                                            <a runat="server" id="anch4" class="popovers" data-placement="top" data-trigger="hover">
                                                <img runat="server" src="images/star-60px.png" id="img4" class="image-fade" /></a>
                                        </div>
                                        <p class="bottom">
                                            <span class="label label-info" runat="server" id="Span41" style="float: left"><i class="icon-group"></i>
                                                <asp:Label ID="Label41" runat="server" Text="0"></asp:Label></span>
                                        </p>
                                    </td>
                                    <td rowspan="1" width="33%" class="four_one_td">
                                        <div class="four_one">
                                            <a runat="server" id="anch13" class="popovers" data-placement="top" data-trigger="hover">
                                                <img runat="server" src="images/star-45px.png" id="img13" class="image-fade" /></a>
                                        </div>
                                    </td>

                                </tr>


                                <tr>
                                    <td rowspan="1" width="33%" class="four_one_td">
                                        <div class="four_one">
                                            <a runat="server" id="anch12" class="popovers" data-placement="top" data-trigger="hover">
                                                <img runat="server" src="images/star-45px.png" id="img12" class="image-fade" /></a>
                                        </div>
                                    </td>

                                </tr>


                                <tr>
                                    <td rowspan="1" width="33%" class="four_one_td">
                                        <div class="four_one">
                                            <a runat="server" id="anch11" class="popovers" data-placement="top" data-trigger="hover">
                                                <img runat="server" src="images/star-45px.png" class="image-fade" id="img11" /></a>
                                        </div>
                                    </td>

                                </tr>


                                <tr>
                                    <td rowspan="3" width="33%" class="two_one_td">
                                        <p class="mini">
                                            <span class="label label-info" runat="server" id="Span33"><i class="icon-group"></i>
                                                <asp:Label ID="Label33" runat="server" Text="0"></asp:Label></span>
                                        </p>
                                        <p class="mini" style="float: left; margin-top: 40px;">
                                            <span class="label label-info" runat="server" id="Span32"><i class="icon-group"></i>
                                                <asp:Label ID="Label32" runat="server" Text="0"></asp:Label></span>
                                        </p>
                                        <div class="two_one">
                                            <a runat="server" id="anch3" class="popovers" data-placement="top" data-trigger="hover">
                                                <img runat="server" src="images/star-60px.png" id="img3" class="image-fade" />
                                            </a>
                                        </div>
                                        <p class="bottom">
                                            <span class="label label-info" runat="server" id="Span31" style="float: left"><i class="icon-group"></i>
                                                <asp:Label ID="Label31" runat="server" Text="0"></asp:Label></span>
                                        </p>
                                    </td>
                                    <td rowspan="1" width="33%" class="four_one_td">
                                        <div class="four_one">
                                            <a runat="server" id="anch10" class="popovers" data-placement="top" data-trigger="hover">
                                                <img runat="server" src="images/star-45px.png" id="img10" class="image-fade" /></a>
                                        </div>
                                    </td>

                                </tr>


                                <tr>
                                    <td rowspan="1" width="33%" class="four_one_td">
                                        <div class="four_one">
                                            <a runat="server" id="anch9" class="popovers" data-placement="top" data-trigger="hover">
                                                <img runat="server" src="images/star-45px.png" class="image-fade" id="img9" /></a>
                                        </div>
                                    </td>

                                </tr>


                                <tr>
                                    <td rowspan="1" width="33%" class="four_one_td">
                                        <div class="four_one">
                                            <a runat="server" id="anch8" class="popovers" data-placement="top" data-trigger="hover">
                                                <img runat="server" src="images/star-45px.png" class="image-fade" id="img8" /></a>
                                        </div>
                                    </td>

                                </tr>



                                <tr>
                                    <td rowspan="3" width="33%" class="two_one_td">
                                        <p class="mini">
                                            <span class="label label-info" runat="server" id="Span23"><i class="icon-group"></i>
                                                <asp:Label ID="Label23" runat="server" Text="0"></asp:Label></span>
                                        </p>
                                        <p class="mini" style="float: left; margin-top: 40px;">
                                            <span class="label label-info" runat="server" id="Span22"><i class="icon-group"></i>
                                                <asp:Label ID="Label22" runat="server" Text="0"></asp:Label></span>
                                        </p>
                                        <div class="two_two">
                                            <a runat="server" id="anch2" class="popovers" data-placement="top" data-trigger="hover">
                                                <img runat="server" class="image-fade" id="img2" src="images/star-60px.png" /></a>
                                        </div>
                                        <p class="bottom">
                                            <span class="label label-info" runat="server" id="Span21" style="float: left"><i class="icon-group"></i>
                                                <asp:Label ID="Label21" runat="server" Text="0"></asp:Label></span>
                                        </p>
                                    </td>
                                    <td rowspan="1" width="33%" class="four_one_td">
                                        <!--  <p class="mini">
                                                <span class="label label-info" runat="server" id="Span72"><i class="icon-group"></i>
                                                    <asp:Label ID="Label72" runat="server" Text="0"></asp:Label></span>
                                            </p>-->
                                        <div class="four_one">
                                            <a runat="server" id="anch7" class="popovers" data-placement="top" data-trigger="hover">
                                                <img runat="server" src="images/star-45px.png" id="img7" class="image-fade" />
                                            </a>
                                        </div>
                                        <!--  <p class="bottom">
                                                <span class="label label-info" runat="server" id="Span71"><i class="icon-group"></i>
                                                    <asp:Label ID="Label71" runat="server" Text="0"></asp:Label></span>
                                            </p>-->
                                    </td>

                                </tr>


                                <tr>
                                    <td rowspan="1" width="33%" class="four_one_td">
                                        <!--  <p class="mini">
                                                <span class="label label-info" runat="server" id="Span62"><i class="icon-group"></i>
                                                    <asp:Label ID="Label62" runat="server" Text="0"></asp:Label></span>
                                            </p>-->
                                        <div class="four_one">
                                            <a runat="server" id="anch6" class="popovers" data-placement="top" data-trigger="hover">
                                                <img runat="server" src="images/star-45px.png" id="img6" class="image-fade" /></a>
                                        </div>
                                        <!-- <p class="bottom">
                                                <span class="label label-info" runat="server" id="Span61"><i class="icon-group"></i>
                                                    <asp:Label ID="Label61" runat="server" Text="0"></asp:Label></span>
                                            </p>-->
                                    </td>

                                </tr>


                                <tr>
                                    <td rowspan="1" width="33%" class="four_one_td">
                                        <!--  <p class="mini">
                                                <span class="label label-info" runat="server" id="Span52"><i class="icon-group"></i>
                                                    <asp:Label ID="Label52" runat="server" Text="0"></asp:Label></span>
                                            </p>-->
                                        <div class="four_one">
                                            <a runat="server" id="anch5" class="popovers" data-placement="top" data-trigger="hover">
                                                <img runat="server" src="images/star-90px.png" id="img5" class="image-fade" /></a>
                                        </div>
                                        <!-- <p class="bottom">
                                                <span class="label label-info" runat="server" id="Span51"><i class="icon-group"></i>
                                                    <asp:Label ID="Label51" runat="server" Text="0"></asp:Label></span>
                                            </p>-->
                                    </td>

                                </tr>


                            </table>
                        </div>
                    </div>
                </div>
            </div>
        </div>
        <!-- END USER DETAILS -->
        <!-- EVOUCHER DETAILS -->
        <!-- END EVOUCHER DETAILS -->
        <!-- END FORM-->
        <!-- END PAGE CONTENT-->
    </div>
    <!-- END PAGE CONTAINER-->

    </div>
    <script type="text/javascript" src="../assets/chosen-bootstrap/chosen/chosen.jquery.min.js"></script>
    <script type="text/javascript" src="../assets/uniform/jquery.uniform.min.js"></script>
    <asp:HiddenField ID="hfKitCode" runat="server" />
    <script src="https://idearewardCard.com/js/scripts.js"></script>
</asp:Content>
