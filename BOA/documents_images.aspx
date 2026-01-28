<%@ Page Title="" Language="C#" MasterPageFile="~/BOA/AdminMaster.master" EnableEventValidation="false" AutoEventWireup="true" CodeFile="documents_images.aspx.cs" Inherits="BOA_documents_images" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server">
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
                        <h2>Manage Image</h2>
                        <span>Manage your Image</span>
                    </div>
                </div>
                <div class="col-md-8 column">
                    <div class="top-bar-chart">
                        <div class="quick-report">
                            <div class="quick-report-infos">
                                <p>Total Business</p>
                                <h3><%= Session["A_CurrencySymbol"]%><asp:Label ID="lblTotalAmount" runat="server" Text="XXXXX"></asp:Label></h3>
                            </div>
                            <span class="bar2">5,7,4,6,9,10,13,6,5,4,7,6,5,3</span>
                        </div>
                        <div class="quick-report">
                            <div class="quick-report-infos">
                                <p>Amount Distributed</p>
                                <h3><%= Session["A_CurrencySymbol"]%><asp:Label ID="lblAmountDistributed" runat="server" Text="XXXXX"></asp:Label></h3>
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
                <div class="container-fluid">
                    <!-- BEGIN PAGE HEADER-->
                    <div class="row-fluid">
                        <div class="span12">
                            <h3 class="page-title">Products <small>Manage your Product</small>
                            </h3>
                            <ul class="breadcrumb">
                                <li><a href="Default.aspx"><i class="icon-home"></i></a><span class="divider">&nbsp;</span>
                                </li>
                                <li><a href="#">Product Master</a><span class="divider">&nbsp;</span></li>
                                <li><a href="#">Manage Image</a><span class="divider-last">&nbsp;</span></li>
                                <li class="pull-right search-wrap">
                                    <form class="hidden-phone" action="MemberSearch.aspx" method="get">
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
                    <!-- END PAGE HEADER-->
                    <!--Enter Evoucher -->
                    <div id="errorDiv">
                    </div>
                    <div id="errorT" runat="server">
                    </div>
                    <div class="form-horizontal">
                        <div class="row-fluid">

                            <div class="span12">
                                <div class="widget">
                                    <div class="widget-title">
                                        <h4>
                                            <i class="icon-pencil"></i>Images<asp:Label ID="lblMsg" runat="server" Text="Label"></asp:Label></h4>
                                        <span class="tools"><a href="javascript:;" id="A1" class="icon-chevron-down"></a>
                                        </span>
                                    </div>
                                    <div class="widget-body">
                                        <div class="span3">
                                            <div class="widget text-center">
                                                <asp:HiddenField ID="hf_img_prev" runat="server" />
                                                <img id="img_prev" runat="server" src="../images/camera_icon.png" alt="your image" style="height: 246px; width: 190px" />
                                            </div>
                                            <div class="widget">
                                                <div class="fileupload fileupload-new text-center " data-provides="fileupload">
                                                    <span class="btn btn-inverse btn-file"><span class="fileupload-new"><i class="icon-refresh icon-white"></i>Select image</span> <span class="fileupload-exists"><i class="icon-refresh icon-white"></i>Change</span>
                                                        <input type="file" runat="server" id="fileupload_default" class=" default" onchange="readURL(this);" /></span>
                                                    <a href="#" class="btn btn-danger fileupload-exists" data-dismiss="fileupload"><i class="icon-remove icon-white"></i>Remove</a>
                                                </div>
                                            </div>
                                        </div>

                                        <div class="span9">
                                            <ul class="chats normal-chat">
                                                <li class="in">
                                                    <div class="message ">
                                                        <span class="arrow"></span><a href="#" class="name">Product images style guideline
                                                        </a><span class="body">Choose images that are clear, information-rich, and attractive.
                                                    Images must meet the following requirements
                                                    <br />
                                                            <strong>*</strong> Products must fill at least 85% of the image.
                                                    <br />
                                                            <strong>*</strong> Main images must have a pure white background, must be a photo
                                                    (not a drawing), and must not contain excluded accessories.
                                                    <br />
                                                            <strong>*</strong> Images must be at least 1000 pixels on the longest side and at
                                                    least 500 pixels on the shortest side to be zoom-able.
                                                    <br />
                                                            <strong>*</strong> JPEG and PNG is the preferred image format, but you also may use TIFF
                                                    and GIF files.
                                                    <br />
                                                        </span>
                                                    </div>
                                                </li>
                                            </ul>
                                        </div>
                                    </div>
                                    <br clear="all" />
                                    <div class="widget-body">
                                        <div class="span3">
                                            <div class="widget text-center">
                                                <asp:HiddenField ID="hf_img1" runat="server" />
                                                <img id="img1" runat="server" src="../images/camera_icon.png" alt="your image" style="height: 246px; width: 190px" />
                                            </div>
                                            <div class="widget">
                                                <div class="fileupload fileupload-new text-center " data-provides="fileupload">
                                                    <span class="btn btn-inverse btn-file"><span class="fileupload-new"><i class="icon-refresh icon-white"></i>Select image</span> <span class="fileupload-exists"><i class="icon-refresh icon-white"></i>Change</span>
                                                        <input type="file" runat="server" id="fileupload1" style="width: 130px" onchange="readURL1(this);" /></span>
                                                    <a href="#" class="btn btn-danger fileupload-exists" data-dismiss="fileupload"><i class="icon-remove icon-white"></i>Remove</a>
                                                </div>
                                            </div>
                                        </div>
                                        <div class="span3">
                                            <div class="widget text-center">
                                                <asp:HiddenField ID="hf_img2" runat="server" />
                                                <img id="img2" runat="server" src="../images/camera_icon.png" alt="your image" style="height: 246px; width: 190px" />
                                            </div>
                                            <div class="widget">
                                                <div class="fileupload fileupload-new text-center " data-provides="fileupload">
                                                    <span class="btn btn-inverse btn-file"><span class="fileupload-new"><i class="icon-refresh icon-white"></i>Select image</span> <span class="fileupload-exists"><i class="icon-refresh icon-white"></i>Change</span>
                                                        <input type="file" runat="server" id="fileupload2" style="width: 130px" onchange="readURL2(this);" /></span>
                                                    <a href="#" class="btn btn-danger fileupload-exists" data-dismiss="fileupload"><i class="icon-remove icon-white"></i>Remove</a>
                                                </div>
                                            </div>
                                        </div>
                                        <div class="span3">
                                            <div class="widget text-center">
                                                <asp:HiddenField ID="hf_img3" runat="server" />
                                                <img id="img3" runat="server" src="../images/camera_icon.png" alt="your image" style="height: 246px; width: 190px" />
                                            </div>
                                            <div class="widget">
                                                <div class="fileupload fileupload-new text-center " data-provides="fileupload">
                                                    <span class="btn btn-inverse btn-file"><span class="fileupload-new"><i class="icon-refresh icon-white"></i>Select image</span> <span class="fileupload-exists"><i class="icon-refresh icon-white"></i>Change</span>
                                                        <input type="file" runat="server" id="fileupload3" style="width: 130px" class=" default" onchange="readURL3(this);" /></span>
                                                    <a href="#" class="btn btn-danger fileupload-exists" data-dismiss="fileupload"><i class="icon-remove icon-white"></i>Remove</a>
                                                </div>
                                            </div>
                                        </div>
                                        <div class="span3" style="display: none">
                                            <div class="widget text-center">
                                                <asp:HiddenField ID="hf_img4" runat="server" />
                                                <img id="img4" runat="server" src="../images/camera_icon.png" alt="your image" style="height: 246px; width: 190px" />
                                            </div>
                                            <div class="widget">
                                                <div class="fileupload fileupload-new text-center " data-provides="fileupload">
                                                    <span class="btn btn-inverse btn-file"><span class="fileupload-new"><i class="icon-refresh icon-white"></i>Select image</span> <span class="fileupload-exists"><i class="icon-refresh icon-white"></i>Change</span>
                                                        <input type="file" runat="server" id="fileupload4" style="width: 130px" class=" default" onchange="readURL4(this);" /></span>
                                                    <a href="#" class="btn btn-danger fileupload-exists" data-dismiss="fileupload"><i class="icon-remove icon-white"></i>Remove</a>
                                                </div>
                                            </div>
                                        </div>
                                    </div>

                                    <div class="space15">
                                    </div>
                                    <div class="widget-body">
                                        <div class="span12 center" align="center">
                                            <button class="btn btn-success" type="button" id="btn_add" runat="server" onserverclick="btn_add_ServerClick"
                                                tabindex="10">
                                                <i class=" icon-plus icon-white"></i>Insert Documents</button>
                                            <button class="btn btn-info" type="button" id="btn_update" runat="server" onserverclick="Save_Product_Images"
                                                tabindex="10">
                                                <i class="icon-refresh icon-white"></i>Update Documents</button>

                                            <button class="btn btn-inverse" runat="server" type="reset" id="btn_reset" onclick="Reset();">
                                                <i class="icon-remove icon-white"></i>Reset</button>
                                        </div>
                                    </div>
                                    <div class="space15">
                                    </div>
                                    <br clear="all">
                                </div>
                            </div>
                            <!-- END Enter Evoucher -->
                            <br clear="all">
                            <div id="error_Div2" runat="server">
                            </div>
                            <div id="error_bal">
                            </div>
                            <%--Success Div Begin--%>
                            <%--  Success Div End--%>
                        </div>
                    </div>
                    <!-- END PAGE CONTAINER-->
                </div>
                <!-- END PAGE -->
                <!-- END FOOTER -->
                <!-- BEGIN JAVASCRIPTS -->
                <!-- Load javascripts at bottom, this will reduce page load time -->
                <!-- PAGE SPECIFIC JS ENDS -->

                <!-- END JAVASCRIPTS -->
            </div>
        </div>
    </div>
</asp:Content>