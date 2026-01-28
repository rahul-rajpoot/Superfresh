<%@ Control Language="C#" AutoEventWireup="true" CodeFile="Productsection.ascx.cs"
    Inherits="UserControl_Productsection2" %>
<!--[if ie]><meta content='IE=8' http-equiv='X-UA-Compatible'/><![endif]-->
<!-- bootstrap -->
<%--<link href="bootstrap/css/bootstrap.min.css" rel="stylesheet" />--%>
<link href="kavirrretailcssandjs/css/bootstrap-responsive.min.css" rel="stylesheet" />
<link href="kavirrretailcssandjs/themes/css/bootstrappage.css" rel="stylesheet" />
<!-- global styles -->
<link href="kavirrretailcssandjs/themes/css/flexslider.css" rel="stylesheet" />
<link href="kavirrretailcssandjs/themes/css/main.css" rel="stylesheet" />
<!-- scripts -->
<script src="kavirrretailcssandjs/js/bootstrap.min.js" type="text/javascript"></script>
<script src="kavirrretailcssandjs/themes/js/superfish.js" type="text/javascript"></script>
<script src="kavirrretailcssandjs/themes/js/jquery.scrolltotop.js" type="text/javascript"></script>
<!--[if lt IE 9]>			
			<script src="http://html5shim.googlecode.com/svn/trunk/html5.js"></script>
			<script src="js/respond.min.js"></script>
		<![endif]-->
<section class="main-content">
    <div class="row boxshadow">
        <div class="span12 ">
            <asp:Repeater runat="server" ID="productsectionrepeater">
                <ItemTemplate>
                    <div class="row">
                        <div class="span12">
                            <h4 class="title">
                                <%--<span class="pull-left"><span class="text"><span class="line">Feature <strong>Products</strong></span></span></span>--%>
                                <span class="pull-left"><span class="text"><span class="line">
                                    <%#Container.DataItem%></span></span></span><span class="pull-right"><a class="left button"
                                        href="#<%#Container.ItemIndex+1%>" data-slide="prev"></a><a class="right button" href="#<%#Container.ItemIndex+1%>"
                                            data-slide="next"></a></span>
                            </h4>
                            <div id="<%#Container.ItemIndex+1%>" class="myCarousel carousel slide">
                                <div class="carousel-inner">
                                    <div class="active item">
                                        <ul class="thumbnails">
                                            <asp:Repeater runat="server" ID="productsectionimagerepeater">
                                                <ItemTemplate>
                                                    <li class="span3">
                                                        <div class="product-box">
                                                            <span class="sale_tag"></span>
                                                            <p>
                                                                <a href="product_detail.html">
                                                                    <asp:Image runat="server" ID="sliderimage" AlternateText="" ImageUrl='<%#Container.DataItem%>' /></a></p>
                                                            <a href="product_detail.html" class="title">Ut wisi enim ad</a><br />
                                                            <a href="products.html" class="category">Commodo consequat</a>
                                                            <p class="price">
                                                                $17.25</p>
                                                        </div>
                                                    </li>
                                                </ItemTemplate>
                                            </asp:Repeater>
                                        </ul>
                                    </div>
                                    <asp:Repeater runat="server" ID="productsectionitemrepeater">
                                        <ItemTemplate>
                                            <div class="item">
                                                <ul class="thumbnails">
                                                    <asp:Repeater runat="server" ID="productsectionitemimagerepeater">
                                                        <ItemTemplate>
                                                            <li class="span3">
                                                                <div class="product-box">
                                                                    <p>
                                                                        <a href="product_detail.html">
                                                                          <asp:Image runat="server" ID="Image1" AlternateText="" ImageUrl='<%#Container.DataItem%>' /></a></p>
                                                                    <a href="product_detail.html" class="title">Know exactly</a><br />
                                                                    <a href="products.html" class="category">Quis nostrud</a>
                                                                    <p class="price">
                                                                        $22.30</p>
                                                                </div>
                                                            </li>
                                                        </ItemTemplate>
                                                    </asp:Repeater>
                                                </ul>
                                            </div>
                                        </ItemTemplate>
                                    </asp:Repeater>
                                </div>
                            </div>
                        </div>
                    </div>
                </ItemTemplate>
            </asp:Repeater>
            <br />
            <%--<div class="row">
                <div class="span12">
                    <h4 class="title">
                        <span class="pull-left"><span class="text"><span class="line">Latest <strong>Products</strong></span></span></span>
                        <span class="pull-right"><a class="left button" href="#myCarousel-2" data-slide="prev">
                        </a><a class="right button" href="#myCarousel-2" data-slide="next"></a></span>
                    </h4>
                    <div id="myCarousel-2" class="myCarousel carousel slide">
                        <div class="carousel-inner">
                            <div class="active item">
                                <ul class="thumbnails">
                                    <li class="span3">
                                        <div class="product-box">
                                            <span class="sale_tag"></span>
                                            <p>
                                                <a href="product_detail.html">
                                                    <img src="themes/images/cloth/bootstrap-women-ware2.jpg" alt="" /></a></p>
                                            <a href="product_detail.html" class="title">Ut wisi enim ad</a><br />
                                            <a href="products.html" class="category">Commodo consequat</a>
                                            <p class="price">
                                                $25.50</p>
                                        </div>
                                    </li>
                                    <li class="span3">
                                        <div class="product-box">
                                            <p>
                                                <a href="product_detail.html">
                                                    <img src="themes/images/cloth/bootstrap-women-ware1.jpg" alt="" /></a></p>
                                            <a href="product_detail.html" class="title">Quis nostrud exerci tation</a><br />
                                            <a href="products.html" class="category">Quis nostrud</a>
                                            <p class="price">
                                                $17.55</p>
                                        </div>
                                    </li>
                                    <li class="span3">
                                        <div class="product-box">
                                            <p>
                                                <a href="product_detail.html">
                                                    <img src="themes/images/cloth/bootstrap-women-ware6.jpg" alt="" /></a></p>
                                            <a href="product_detail.html" class="title">Know exactly turned</a><br />
                                            <a href="products.html" class="category">Quis nostrud</a>
                                            <p class="price">
                                                $25.30</p>
                                        </div>
                                    </li>
                                    <li class="span3">
                                        <div class="product-box">
                                            <p>
                                                <a href="product_detail.html">
                                                    <img src="themes/images/cloth/bootstrap-women-ware5.jpg" alt="" /></a></p>
                                            <a href="product_detail.html" class="title">You think fast</a><br />
                                            <a href="products.html" class="category">World once</a>
                                            <p class="price">
                                                $25.60</p>
                                        </div>
                                    </li>
                                </ul>
                            </div>
                            <div class="item">
                                <ul class="thumbnails">
                                    <li class="span3">
                                        <div class="product-box">
                                            <p>
                                                <a href="product_detail.html">
                                                    <img src="themes/images/cloth/bootstrap-women-ware4.jpg" alt="" /></a></p>
                                            <a href="product_detail.html" class="title">Know exactly</a><br />
                                            <a href="products.html" class="category">Quis nostrud</a>
                                            <p class="price">
                                                $45.50</p>
                                        </div>
                                    </li>
                                    <li class="span3">
                                        <div class="product-box">
                                            <p>
                                                <a href="product_detail.html">
                                                    <img src="themes/images/cloth/bootstrap-women-ware3.jpg" alt="" /></a></p>
                                            <a href="product_detail.html" class="title">Ut wisi enim ad</a><br />
                                            <a href="products.html" class="category">Commodo consequat</a>
                                            <p class="price">
                                                $33.50</p>
                                        </div>
                                    </li>
                                    <li class="span3">
                                        <div class="product-box">
                                            <p>
                                                <a href="product_detail.html">
                                                    <img src="themes/images/cloth/bootstrap-women-ware2.jpg" alt="" /></a></p>
                                            <a href="product_detail.html" class="title">You think water</a><br />
                                            <a href="products.html" class="category">World once</a>
                                            <p class="price">
                                                $45.30</p>
                                        </div>
                                    </li>
                                    <li class="span3">
                                        <div class="product-box">
                                            <p>
                                                <a href="product_detail.html">
                                                    <img src="themes/images/cloth/bootstrap-women-ware1.jpg" alt="" /></a></p>
                                            <a href="product_detail.html" class="title">Quis nostrud exerci</a><br />
                                            <a href="products.html" class="category">Quis nostrud</a>
                                            <p class="price">
                                                $25.20</p>
                                        </div>
                                    </li>
                                </ul>
                            </div>
                        </div>
                    </div>
                </div>
            </div>--%>

            <div class="row feature_box">
                <div class="span4">
                    <div class="service">
                        <div class="responsive">
                            <img src="kavirrretailcssandjs/themes/images/feature_img_2.png" alt="" />
                            <h4>
                                MODERN <strong>DESIGN</strong></h4>
                            <p>
                                Lorem Ipsum is simply dummy text of the printing and printing industry unknown printer.</p>
                        </div>
                    </div>
                </div>
                <div class="span4">
                    <div class="service">
                        <div class="customize">
                            <img src="kavirrretailcssandjs/themes/images/feature_img_1.png" alt="" />
                            <h4>
                                FREE <strong>SHIPPING</strong></h4>
                            <p>
                                Lorem Ipsum is simply dummy text of the printing and printing industry unknown printer.</p>
                        </div>
                    </div>
                </div>
                <div class="span4">
                    <div class="service">
                        <div class="support">
                            <img src="kavirrretailcssandjs/themes/images/feature_img_3.png" alt="" />
                            <h4>
                                24/7 LIVE <strong>SUPPORT</strong></h4>
                            <p>
                                Lorem Ipsum is simply dummy text of the printing and printing industry unknown printer.</p>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
</section>