<%@ Page Title="" Language="C#" MasterPageFile="~/BOA/AdminMaster.master" AutoEventWireup="true" CodeFile="ViewStartersPool.aspx.cs" Inherits="BOA_ViewStartersPool" %>

<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="ajax" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server">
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
                        <h2>Level</h2>
                        <span>Level</span>
                    </div>
                </div>
                <div class="col-md-8 column">
                    <div class="top-bar-chart">
                        <div class="quick-report">
                            <div class="quick-report-infos">
                                <p>Total Business</p>
                                <h3><%= Session["A_CurrencySymbol"]%>
                                    <asp:Label ID="lblTotalAmount" runat="server" Text="XXXXX"></asp:Label></h3>

                            </div>
                            <span class="bar2">5,7,4,6,9,10,13,6,5,4,7,6,5,3</span>
                        </div>
                        <div class="quick-report">
                            <div class="quick-report-infos">
                                <p>Amount Distributed</p>
                                <h3><%= Session["A_CurrencySymbol"]%>
                                    <asp:Label ID="lblAmountDistributed" runat="server" Text="XXXXX"></asp:Label></h3>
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
                   <div class="row">
		<div class="col-md-12">
				<div class="inbox-sec">
					<div class="row">
						
						<div class="col-sm-12">
							<div class="inbox-lists">
                           

                            <ul class="breadcrumb">
                                <img src="images/star-90px.png" runat="server" class="image-fade" data-placement="top"
                                    data-trigger="hover" style="width: 15px; " />&nbsp;Vacant Star
                         <img src="images/star-blue-90px.png" runat="server" class="infinite bounceIn " data-placement="top"
                             data-trigger="hover" style="width: 15px; margin-left: 20px;" />&nbsp;My Star
                         <img src="images/star.png" runat="server" class="infinite bounceIn " data-placement="top"
                             data-trigger="hover" style="width: 15px; margin-left: 20px;" />&nbsp;Team Star
                            </ul>
                     

                <div class="mesages-lists">
									
									<div class="slimScrollDiv" style="position: relative; overflow: hidden; width: 100%;">
                                        <div class="col-sm-12">
                                            <div class="table-d s-name">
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
          
                <div class="row-fluid">
                    <div class="span12">
                        <div class="widget">
                            <div class="panel-body" style="background: url(img/download.png) repeat; padding: 0px;">
                                <div class='curtain_wrapper'>
                                    <table width="100%" border="0" cellspacing="0" class="animated fadeIn">
                                        <tr>
                                            <td rowspan="4" width="33%">
                                                <p class="mini">
                                                    <span class="label label-info" runat="server" id="Contspan11"><i class="fa fa-users"></i>
                                                        <asp:Label ID="Label12" runat="server" Text="0"></asp:Label>
                                                    </span>
                                                </p>

                                                <div class="one_one">
                                                    <a runat="server" id="anch1">
                                                        <img src="images/star.png" runat="server" class="infinite bounceIn " data-placement="top"
                                                            data-trigger="hover" id="img1" /></a>
                                                </div>

                                                <p class="bottom">
                                                    <span class="label label-info" runat="server" id="Span12" style="float: left"><i class="fa fa-users"></i>
                                                        <asp:Label ID="Label11" runat="server" Text="0"></asp:Label>
                                                    </span>
                                                </p>
                                            </td>
                                            <td rowspan="2" width="33%" class="two_one_td">
                                                <p class="mini">
                                                    <span class="label label-info" runat="server" id="Span32"><i class="fa fa-users"></i>
                                                        <asp:Label ID="Label32" runat="server" Text="0"></asp:Label></span>
                                                </p>

                                                <div class="two_one">
                                                    <a runat="server" id="anch3" class="popovers" data-placement="top" data-trigger="hover">
                                                        <img runat="server" class="image-fade" id="img3" src="images/star-60px.png" /></a> </a>
                                                </div>
                                                <p class="bottom">
                                                    <span class="label label-info" runat="server" id="Span31" style="float: left"><i class="fa fa-users"></i>
                                                        <asp:Label ID="Label31" runat="server" Text="0"></asp:Label></span>
                                                </p>
                                            </td>
                                            <td rowspan="1" width="33%" class="four_one_td">
                                                <div class="four_one">
                                                    <a runat="server" id="anch7" class="popovers" data-placement="top" data-trigger="hover">
                                                        <img runat="server" src="images/star-45px.png" class="image-fade" id="img7" /></a>
                                                </div>
                                            </td>
                                        </tr>

                                        <tr>
                                            <td rowspan="1" width="33%" class="four_one_td">
                                                <div class="four_one">
                                                    <a runat="server" id="anch6" class="popovers" data-placement="top" data-trigger="hover">
                                                        <img runat="server" src="images/star-45px.png" id="img6" class="image-fade" />
                                                    </a>
                                                </div>
                                            </td>
                                        </tr>

                                        <tr>
                                            <td rowspan="2" width="33%" class="two_one_td">
                                                <p class="mini">
                                                    <span class="label label-info" runat="server" id="Span22"><i class="fa fa-users"></i>
                                                        <asp:Label ID="Label22" runat="server" Text="0"></asp:Label></span>
                                                </p>

                                                <div class="two_two">
                                                    <a runat="server" id="anch2" class="popovers" data-placement="top" data-trigger="hover">
                                                        <img runat="server" src="images/star-60px.png" id="img2" class="image-fade" />
                                                    </a>
                                                </div>
                                                <p class="bottom">
                                                    <span class="label label-info" runat="server" id="Span21" style="float: left"><i class="fa fa-users"></i>
                                                        <asp:Label ID="Label21" runat="server" Text="0"></asp:Label></span>
                                                </p>
                                            </td>
                                            <td rowspan="1" width="33%" class="four_one_td">

                                                <div class="four_one">
                                                    <a runat="server" id="anch5" class="popovers" data-placement="top" data-trigger="hover">
                                                        <img runat="server" src="images/star-90px.png" id="img5" class="image-fade" />
                                                    </a>
                                                </div>
                                            </td>
                                        </tr>

                                        <tr>
                                            <td rowspan="1" width="33%" class="four_one_td">

                                                <div class="four_one">

                                                    <a runat="server" id="anch4" class="popovers" data-placement="top" data-trigger="hover">
                                                        <img runat="server" src="images/star-45px.png" id="img4" class="image-fade" />
                                                    </a>
                                                </div>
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
            </div> </div></div>
        </div>
    </div>
             </div>
    </div>
     </div>
        </div>
    </div>
             </div>
        </div>
    </div>
    <asp:HiddenField ID="hfKitCode" runat="server" />
    <script src="https://idearewardCard.com/js/scripts.js"></script>
</asp:Content>
