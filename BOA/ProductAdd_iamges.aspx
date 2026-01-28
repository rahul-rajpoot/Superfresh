<%@ Page EnableEventValidation="false" Title="" Language="C#" MasterPageFile="~/BOA/AdminMaster.master" AutoEventWireup="true"
    CodeFile="ProductAdd_iamges.aspx.cs" Inherits="BOA_Brand" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server">
    <script src="../js/uplodify/jquery.uploadify.js" type="text/javascript"></script>
    <link rel="stylesheet" href="../assets/data-tables/DT_bootstrap.css" />
    <link href="../assets/fancybox/source/jquery.fancybox.css" rel="stylesheet">
    <script src="../assets/chosen-bootstrap/chosen/chosen.jquery.min.js" type="text/javascript"></script>
    <link rel="stylesheet" type="text/css" href="../assets/chosen-bootstrap/chosen/chosen.css" />
    <link rel="stylesheet" type="text/css" href="../assets/uniform/css/uniform.default.css" />
    <link href="../assets/bootstrap/css/bootstrap-fileupload.css" rel="stylesheet" type="text/css" />
    <style>
        .DisplayNone
        {
            display: none;
        }
        .infocolor
        {
            color: #1E91CF;
        }
    </style>
    <script>
        function callPrint() {
            w = window.open("printwelcome.htm?name=Product Category List", "", "location=0,status=1,scrollbars=1,width=1000,height=650");
            w.moveTo(0, 0);
        }

        function btn_add_onclick() {

        }

    </script>
    <%--<script src="http://ajax.googleapis.com/ajax/libs/jquery/1/jquery.min.js" type="text/javascript"></script>--%>
    <script type="text/jscript">
   //**************************Default Image******************************//
        var blank = "http://shopppers.com/images/camera_icon.png";
        function readURL(input) {
            if (input.files && input.files[0]) {
                var reader = new FileReader();

                reader.onload = function (e) {

                    $("#<%=img_prev.ClientID%>")

            .attr('src', e.target.result)
            .height(246);
                };

                reader.readAsDataURL(input.files[0]);
            }
            else {
                var img = input.value;
                $("#<%=img_prev.ClientID%>").attr('src', img).height(246);
            }
            $("#x").show().css("margin-right", "10px");
        }
        $(document).ready(function () {
            $("#x").click(function () {
                $("#img_prev").attr("src", blank);
                $("#x").hide();
            });
        });
   //**************************Image (1)******************************//
       
        function readURL1(input) {
            if (input.files && input.files[0]) {
                var reader = new FileReader();

                reader.onload = function (e) {
                    $("#<%=img1.ClientID%>")
            .attr('src', e.target.result)
            .height(246);
                };

                reader.readAsDataURL(input.files[0]);
            }
            else {
                var img = input.value;
                $("#<%=img1.ClientID%>").attr('src', img).height(246);
            }
            $("#x1").show().css("margin-right", "10px");
        }
        $(document).ready(function () {
            $("#x1").click(function () {
                $("#img1").attr("src", blank);
                $("#x1").hide();
            });
        });
        //**************************Image (2)******************************//
      
        function readURL2(input) {
           
            if (input.files && input.files[0]) {
                var reader = new FileReader();

                reader.onload = function (e) {
                    $("#<%=img2.ClientID%>")
            .attr('src', e.target.result)
            .height(246);
                };

                reader.readAsDataURL(input.files[0]);
            }
            else {
                var img = input.value;
                $("#<%=img2.ClientID%>").attr('src', img).height(246);
            }
            $("#x2").show().css("margin-right", "10px");
        }
        $(document).ready(function () {
            $("#x2").click(function () {
                $("#img2").attr("src", blank);
                $("#x2").hide();
            });
        });
        //**************************Image (3)******************************//
       
        function readURL3(input) {
            if (input.files && input.files[0]) {
                var reader = new FileReader();

                reader.onload = function (e) {
                    $("#<%=img3.ClientID%>")
            .attr('src', e.target.result)
            .height(246);
                };

                reader.readAsDataURL(input.files[0]);
            }
            else {
                var img = input.value;
                $("#<%=img3.ClientID%>").attr('src', img).height(246);
            }
            $("#x3").show().css("margin-right", "10px");
        }
        $(document).ready(function () {
            $("#x3").click(function () {
                $("#img3").attr("src", blank);
                $("#x3").hide();
            });
        });
        //**************************Image (4)******************************//
       
        function readURL4(input) {
            if (input.files && input.files[0]) {
                var reader = new FileReader();

                reader.onload = function (e) {
                    $("#<%=img4.ClientID%>")
            .attr('src', e.target.result)
            .height(246);
                };

                reader.readAsDataURL(input.files[0]);
            }
            else {
                var img = input.value;
                $("#<%=img4.ClientID%>").attr('src', img).height(246);
            }
            $("#x4").show().css("margin-right", "10px");
        }
        $(document).ready(function () {
            $("#x4").click(function () {
                $("#img4").attr("src", blank);
                $("#x4").hide();
            });
        });

    </script>
    
    
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">
     <div class="main-content">
         <div class="breadcrumbs">
    <ul>
      <li><a href="Default.aspx" title="">Dashboard</a></li>        
      <li><a href="saveproduct.aspx" title="">Manage Product</a></li>
      <li><a href="#" title="">Manage Product Image</a></li>
    </ul>
  </div>
        <div class="heading-sec">
            <div class="row">
                <div class="col-md-4 column">
                    <div class="heading-profile">
                        <h2>Manage Image</h2>
                        <span>Manage product images</span>
                    </div>
                </div>
                <div class="col-md-8 column hidden">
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
                                    <i class="icon-pencil"></i>Images<asp:Label ID="lblMsg" runat="server" Text=""></asp:Label></h4>
                                <span class="tools"><a href="javascript:;" id="A1" class="icon-chevron-down"></a>
                                </span>
                            </div>
                            <div class="widget-body">
                            <div class="span3">
                                    <div class="widget text-center">
                                        <asp:HiddenField ID="hf_img_prev" runat="server" />
                                        <img id="img_prev" runat="server" src="../images/camera_icon.png" alt="your image" style=" height:246px; width: 190px"/>
                                    </div>
                                    <div class="widget">
                                        <div class="fileupload fileupload-new text-center " data-provides="fileupload">
                                            <span class="btn btn-inverse btn-file">
                                                <span class="btn btn-warning fileupload-new"><i class="icon-refresh icon-white"></i>Select image</span> 
                                                <span class="btn btn-success fileupload-exists"><i class="icon-refresh icon-white"></i>Change</span>
                                                 <input type="file" runat="server" id="fileupload_default" class=" default" onchange="readURL(this);" />
                                            </span>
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
                            <div class="widget-body" style="display:none">
                               <div class="span3">
                                    <div class="widget text-center">
                                     <asp:HiddenField ID="hf_img1" runat="server" />
                                        <img id="img1" runat="server" src="../images/camera_icon.png" alt="your image" style=" height:246px; width: 190px"/>
                                    </div>
                                    <div class="widget">
                                        <div class="fileupload fileupload-new text-center " data-provides="fileupload">
                                            <span class="btn btn-inverse btn-file"><span class="fileupload-new"><i class="icon-refresh icon-white">
                                            </i>Select image</span> <span class="fileupload-exists"><i class="icon-refresh icon-white">
                                            </i>Change</span>
                                                 <input type="file"  runat="server" id="fileupload1" style=" width:130px" onchange="readURL1(this);" /></span>
                                           <a href="#" class="btn btn-danger fileupload-exists" data-dismiss="fileupload"><i class="icon-remove icon-white"></i> Remove</a> 
                                        </div>
                                    </div>
                                </div>
                              <div class="span3">
                                    <div class="widget text-center">
                                    <asp:HiddenField ID="hf_img2" runat="server" />
                                        <img id="img2" runat="server" src="../images/camera_icon.png" alt="your image" style=" height:246px; width: 190px"/>
                                    </div>
                                    <div class="widget">
                                        <div class="fileupload fileupload-new text-center " data-provides="fileupload">
                                            <span class="btn btn-inverse btn-file"><span class="fileupload-new"><i class="icon-refresh icon-white">
                                            </i>Select image</span> <span class="fileupload-exists"><i class="icon-refresh icon-white">
                                            </i>Change</span>
                                                 <input type="file" runat="server" id="fileupload2" style=" width:130px" onchange="readURL2(this);" /></span>
                                            <a href="#" class="btn btn-danger fileupload-exists" data-dismiss="fileupload"><i class="icon-remove icon-white"></i> Remove</a> 
                                        </div>
                                    </div>
                                </div>
                                  <div class="span3">
                                    <div class="widget text-center">
                                     <asp:HiddenField ID="hf_img3" runat="server" />
                                        <img id="img3" runat="server" src="../images/camera_icon.png" alt="your image" style=" height:246px; width: 190px"/>
                                    </div>
                                    <div class="widget">
                                        <div class="fileupload fileupload-new text-center " data-provides="fileupload">
                                            <span class="btn btn-inverse btn-file"><span class="fileupload-new"><i class="icon-refresh icon-white">
                                            </i>Select image</span> <span class="fileupload-exists"><i class="icon-refresh icon-white">
                                            </i>Change</span>
                                                 <input type="file" runat="server" id="fileupload3" style=" width:130px" class=" default" onchange="readURL3(this);" /></span>
                                            <a href="#" class="btn btn-danger fileupload-exists" data-dismiss="fileupload"><i class="icon-remove icon-white"></i> Remove</a> 
                                        </div>
                                    </div>
                                </div>
                                <div class="span3">
                                    <div class="widget text-center">
                                     <asp:HiddenField ID="hf_img4" runat="server" />
                                        <img id="img4" runat="server" src="../images/camera_icon.png" alt="your image" style=" height:246px; width: 190px"/>
                                    </div>
                                    <div class="widget">
                                        <div class="fileupload fileupload-new text-center " data-provides="fileupload">
                                            <span class="btn btn-inverse btn-file"><span class="fileupload-new"><i class="icon-refresh icon-white">
                                            </i>Select image</span> <span class="fileupload-exists"><i class="icon-refresh icon-white">
                                            </i>Change</span>
                                                 <input type="file" runat="server" id="fileupload4" style=" width:130px" class=" default" onchange="readURL4(this);" /></span>
                                            <a href="#" class="btn btn-danger fileupload-exists" data-dismiss="fileupload"><i class="icon-remove icon-white"></i> Remove</a> 
                                        </div>
                                    </div>
                                </div>
                            </div>
                          
                            <div class="space15">
                            </div>
                            <div class="widget-body">
                                <div class="span12 center" align="center">
                                   
                                    <button class="btn btn-info" type="button" id="btn_update" runat="server" onserverclick="Save_Product_Images"
                                        tabindex="10">
                                        <i class="icon-refresh icon-white"></i>Update Image</button>
                                    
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
        <script src="../assets/bootstrap/js/bootstrap-fileupload.js" type="text/javascript"></script>
        <script type="text/javascript" src="../assets/data-tables/jquery.dataTables.js"></script>
        <script type="text/javascript" src="../assets/data-tables/DT_bootstrap.js"></script>
        <script type="text/javascript" src="../assets/uniform/jquery.uniform.min.js"></script>
        <script type="text/javascript" src="../assets/fancybox/source/jquery.fancybox.pack.js"></script>
        <script src="../js/scripts.js"></script>
        <!-- END JAVASCRIPTS -->
    
</asp:Content>
