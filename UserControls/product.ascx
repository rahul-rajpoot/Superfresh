<%@ Control Language="C#" AutoEventWireup="true" CodeFile="product.ascx.cs" Inherits="UserControls_product" %>
 <meta charset="UTF-8"/>
 <meta name="description" content=""/>
<meta name="keywords" content=""/>
<link href="images/favicon.ico" rel="icon"/>
 <link rel="stylesheet" type="text/css" href="cssfinal/stylesheet.css"/>
<link rel="stylesheet" type="text/css" href="cssfinal/slideshow.css" media="screen"/>
<script type="text/javascript" src="../jsfinal/jquery-1.7.1.min.js"></script>
<script type="text/javascript" src="jsfinal/jquery-ui-1.8.16.custom.min.js"></script>
<link rel="stylesheet" type="text/css" href="cssfinal/jquery-ui-1.8.16.custom.css"/>
<script type="text/javascript" src="jsfinal/common.js"></script>
<script type="text/javascript" src="jsfinal/jquery.nivo.slider.pack.js"></script>
 <div class="feat-bor">
            <div class="featured">
                <img align="absmiddle" alt="" title="" src="images/star.jpg">
                <h2>
                    Featured Products</h2>
            </div>
            <asp:DataList ID="DataList1" runat="server" RepeatColumns="6" RepeatDirection="Horizontal"
                OnItemCommand="DataList1_ItemCommand" 
                OnItemDataBound="DataList1_ItemDataBound1" 
                >
                <ItemTemplate>
                    <div class="box-content">
                        <div class="box-product">
                            <div class="products">
                                <div class="image">
                                    <a href='<%#Eval("pid","productdetail.aspx?id={0}") %>'>
                                        <asp:Image ID="Image1" Style="width: 54px; height: 78px;" runat="server" ImageUrl='<%#Eval("imgurl") %>' /></a></div>
                                <div class="name">
                                    <a href="#">
                                        <asp:Label ID="lblpname" runat="server"></asp:Label></a></div>
                                <div class="price">
                                   
                                    <%#Eval("dp","{0:f}") %>
                                    <asp:Label ID="lbcurrency1" runat="server"></asp:Label>
                                </div>
                                <asp:HiddenField ID="hfpid" runat="server" Value='<%#Eval("pid") %>' />
                                <div class="cart">
                                    <asp:Button ID="imgaddtocart" runat="server" class="button" Text="Add to Cart" OnClick='<%#Eval("pid","cart.aspx?id={0}") %>' />
                                </div>
                                <div class="clear">
                                </div>
                            </div>
                        </div>
                    </div>
                </ItemTemplate>
            </asp:DataList>
        </div>