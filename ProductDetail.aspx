<%@ Page Language="C#" AutoEventWireup="true" CodeFile="productdetail.aspx.cs" MasterPageFile="~/Visitor.master"  Inherits="productdetail" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
    <script src="//ajax.googleapis.com/ajax/libs/jquery/1.11.0/jquery.min.js"></script>
     <script src="ShopingCart/js/Plist.js" type="text/javascript"></script>
    <script type="text/javascript">
     var pid = 0, Qty = 0, urlpid = 0;
     var checkid = '<%= Session["checkid"] %>';

 </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
		
     <!-- Start of Main -->
        <main class="main">
            <!-- Start of Page Header -->
            <div class="page-header">
                <div class="container">
                    <h1 class="page-title mb-0">Products Details</h1><br>
                    <p><a href="index.aspx">Home </a> / Products Details</p>
                </div>
            </div>
            <!-- End of Page Header -->

            <!-- Start of Breadcrumb -->
            <nav class="breadcrumb-nav mb-10 pb-1">
                <div class="container"></div>
            </nav>
            <!-- End of Breadcrumb -->


            <div class="centre-section ptb25 pd" style="background-color:#fff;">
        <div class="main_shop_all" style="padding-bottom:0;"> 
                    <div class="row">
                        <div class="col-md-12 col-sm-12 col-xs-12">
                            <div class="row">
                                <div class="col-md-12 col-sm-12 col-xs-12">
                                    <div class="container">
                                        <div class="row">
                                            <div class="col-md-4 col-sm-4">
                                                <div class="s_big">
                                                   <%-- <div>
                                                      <!-- Tab panes -->
                                                        <div class="tab-content">
                                                            <div id="image1" class="tab-pane fade in active">
                                                                <div class="simpleLens-big-image-container">
                                                                    <a class="simpleLens-lens-image" data-lens-image="img/product/4.jpg">
                                                                        <img alt="" src="img/product/4.jpg" class="simpleLens-big-image">
                                                                    </a>
                                                                </div>
                                                            </div>
                                                            <div id="image2" class="tab-pane fade">
                                                                <div class="simpleLens-big-image-container">
                                                                    <a class="simpleLens-lens-image" data-lens-image="img/product/2.png">
                                                                        <img alt="" src="img/product/2.png" class="simpleLens-big-image">
                                                                    </a>
                                                                </div>
                                                            </div>
                                                            <div id="image3" class="tab-pane fade">
                                                                <div class="simpleLens-big-image-container">
                                                                    <a class="simpleLens-lens-image" data-lens-image="img/product/3.png">
                                                                        <img alt="" src="img/product/3.png" class="simpleLens-big-image">
                                                                    </a>
                                                                </div>
                                                            </div>
                                                            <div id="image4" class="tab-pane fade">
                                                                <div class="simpleLens-big-image-container">
                                                                    <a class="simpleLens-lens-image" data-lens-image="img/product/4.png" >
                                                                        <img alt="" src="img/product/4.png" class="simpleLens-big-image">
                                                                    </a>
                                                                </div>
                                                            </div>
                                                        </div>
                                                        <div class="thumnail-image fix">
                                                            <ul class="tab-menu">
                                                                <li class="active"><a data-toggle="tab" href="#image1"><img alt="" src="img/product/4.jpg"></a></li>
                                                                <li><a data-toggle="tab" href="#image2"><img alt="" src="img/product/2.png" ></a></li>
                                                                <li><a data-toggle="tab" href="#image3"><img alt="" src="img/product/3.png"></a></li>
                                                                <li><a data-toggle="tab" href="#image4"><img alt="" src="img/product/4.png"></a></li>
                                                            </ul>
                                                        </div>
                                                    </div>--%>
                                                    <asp:Literal ID="proimgshow" runat="server"></asp:Literal>
                                                </div>
                                            </div>
                                            <div class="col-md-8 col-sm-8 col-xs-12">                                                
                                                    <asp:Literal ID="compdetail" runat="server"></asp:Literal>
                                            </div>
                                        </div>
                                        <div class="row">
                                            <div class="col-md-12 col-sm-12 col-xs-12">
                                                &nbsp;
                                            </div>
                                        </div>
                                        <div class="row">
                                            <div class="col-md-12 col-sm-12 col-xs-12">
                                                    <asp:Literal ID="prodescrip" runat="server"></asp:Literal>
                                             </div>
                                        </div>
                                    </div>            
                                </div>
                            </div>
                       
                    </div>
                </div>
            </div>
       <div class="container" style="margin-top: 50px;">
                <div class="row">
                    <div class="col-md-12 col-xs-12">                       
                    <iframe width="100%" height="400" id="vdUrl" runat="server" frameborder="0" allow="accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture" allowfullscreen></iframe>
                    </div>
                </div>
            </div>
       
   </div>
    
             </main>
        <!-- End of Main -->
</asp:Content>
