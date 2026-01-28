<%@ Control Language="C#" AutoEventWireup="true" CodeFile="ProductListUserControl.ascx.cs" Inherits="ShopingCart_UserControl_Index_ProductListUserControl" %>
<script src="https://ajax.googleapis.com/ajax/libs/jquery/2.1.3/jquery.min.js"></script>
<script>
    //___________________ Global Vaiable _____________
    var MinimumPrice = 400;
    var MaximumPrice = 10000;
    var Showperpage_Default = 4;
    var Current_Showperpage_Default = 4;
    var PageIndex = 1; // View Default Page Index 1 And Page Size 9 Product per Page
    var PagingStatus = 1;
    var PageSize = 0;
    var attribute1 = 'N/A';
    /*
    Currency Session Get Values 
    */
    var CurrencyCode = '<%= Session["CurrencyCode"] %>';
    var CurrencySymbol = '<%= Session["CurrencySymbol"] %>';
    var CurrencyRate = '<%= Session["CurrencyRate"] %>';


    //________________ Document Ready  ___________________
    var prodcatid = 0
    jQuery(document).ready(function () {
        Get_All_ProductBYIndex(1, 2);
    });
    //_________________  All IndexWise Page Product [From Scrolling Funcation Call] __________

    function Get_All_ProductBYIndex(PageIndex, PageSize2) {

        var product = {};
        product.PageIndex = PageIndex;
        product.PageSize = PageSize;
        product.ProductID = '<%=GetQueryString() %>';
        jQuery.ajax({
            type: "POST",
            url: "http://tjewels.alpsoftech.com/Rootdata.asmx/GETALLProductListingIndexWise",
            data: "{proparam:" + JSON.stringify(product) + " }",
            contentType: "application/json; charset=utf-8",
            dataType: "json",
            success: AppendProductTableBind,
            error: function (xhr, status, error) {
                alert(error);
            }

        });
    }
    function AppendProductTableBind(IndeproductResult) {
        var htmltext = '';
        var table = '';
        var jsonData = IndeproductResult.d;
        for (var iCount = 0; iCount < jsonData.length; iCount++) {
            table += jsonData[iCount].data;
        }
        jQuery('#ProductContainer').append(table);
        jQuery('body #Fade-box').remove();
        if (jsonData.length <= 0) {
            jQuery('#div_ProgressBarproductLoad').html('');
            jQuery('#div_ProgressBarproductLoad').html('<h4><span class="selected">Hello</span> There are no more Products... <span class="selected">Please </span> Go back </h4>');
            PagingStatus = 0;
        }
        else {
            jQuery('#div_ProgressBarproductLoad').html('<button id="btn_savedetail" class="btn-primary btn" type="button" onclick="return LoadMore()"> <<<<<<<<<< Load More Products >>>>>>>>>> </button>');
        }
    }
</script>
<div class="products-container" id="ProductContainer">
   <%-- <div class="col-md-4">
        <div class="item  centerBoxContentsNew centeredContent back wow fadeInUp animated" data-wow-duration="2s">
            <div class="product">
                <span class="new-box"><i class="fa fa-bolt"></i>New</span> <a href="#">
                    <img src="files/images/13812eff680a5d7e37f5ec9e31a1ba33.image.300x300.jpg" alt="" title=" " height="300" width="300"></a>
                <div class="product_cart"><a class="add-to-cart product_cart_image" data-original-title="Add to Cart" href="#"></a><a data-original-title="Add to Wishlist" data-toggle="tooltip" class="wishlink" href="#"></a><a data-original-title="View Detail" data-toggle="tooltip" class="addtocompare" href="#"></a></div>
            </div>
            <div class="product-name-desc">
                <div class="product_name"><a href="#">Product Name </a></div>
                <div class="product_price">
                    <div class="single_price">रु 150.00</div>
                </div>
            </div>
        </div>
    </div>
    <div class="col-md-4">
        <div class="item centerBoxContentsNew centeredContent back wow fadeInUp animated" data-wow-duration="2s">
            <div class="product">
                <span class="new-box"><i class="fa fa-bolt"></i>New</span> <a href="#">
                    <img src="files/images/f78a8aa6b48559febcffc1464216c06d.image.300x300.jpg" alt="" title=" " height="300" width="300"></a>
                <div class="product_cart"><a class="add-to-cart product_cart_image" data-original-title="Add to Cart" href="#"></a><a data-original-title="Add to Wishlist" data-toggle="tooltip" class="wishlink" href="#"></a><a data-original-title="View Detail" data-toggle="tooltip" class="addtocompare" href="#"></a></div>
            </div>
            <div class="product-name-desc">
                <div class="product_name"><a href="#">Product Name </a></div>
                <div class="product_price"><span class="normalprice">रु 180.00 </span><span class="productSpecialPrice">रु 90.00</span><span class="productPriceDiscount">-50%</span></div>
            </div>
        </div>
    </div>
    <div class="col-md-4">
        <div class="item centerBoxContentsNew centeredContent back wow fadeInUp animated" data-wow-duration="2s">
            <div class="product">
                <span class="sale-box"><i class="fa fa-star"></i>Sale!</span> <a href="#">
                    <img src="files/images/684e4bc072c06b350cfda6b4b1f42dba.image.300x300.jpg" alt="" title="  " height="300" width="300"></a>
                <div class="product_cart"><a class="add-to-cart product_cart_image" data-original-title="Add to Cart" href="#"></a><a data-original-title="Add to Wishlist" data-toggle="tooltip" class="wishlink" href="#"></a><a data-original-title="View Detail" data-toggle="tooltip" class="addtocompare" href="javascript:%20compareNew(294,%20'add')"></a></div>
            </div>
            <div class="product-name-desc">
                <div class="product_name"><a href="#">Product Name </a></div>
                <div class="product_price"><span class="normalprice">रु 150.00 </span><span class="productSpecialPrice">रु 49.99</span><span class="productPriceDiscount">-67%</span></div>
            </div>
        </div>
    </div>
    <div class="col-md-4">
        <div class="item centerBoxContentsNew centeredContent back wow fadeInUp animated" data-wow-duration="2s">
            <div class="product">
                <span class="new-box"><i class="fa fa-bolt"></i>New</span> <a href="#">
                    <img src="files/images/cb975448f372aab7bdc92a146bcea5db.image.300x300.jpg" alt="" title="" height="300" width="300"></a>
                <div class="product_cart"><a class="add-to-cart product_cart_image" data-original-title="Add to Cart" href="#"></a><a data-original-title="Add to Wishlist" data-toggle="tooltip" class="wishlink" href="#"></a><a data-original-title="View Detail" data-toggle="tooltip" class="addtocompare" href="#"></a></div>
            </div>
            <div class="product-name-desc">
                <div class="product_name"><a href="#">Product Name </a></div>
                <div class="product_price"><span class="normalprice">रु 234.00 </span><span class="productSpecialPrice">रु 159.12</span><span class="productPriceDiscount">-32%</span></div>
            </div>
        </div>
    </div>
    <div class="col-md-4">
        <div class="item centerBoxContentsNew centeredContent back wow fadeInUp animated" data-wow-duration="2s">
            <div class="product">
                <span class="new-box"><i class="fa fa-bolt"></i>New</span> <a href="#">
                    <img src="files/images/6e5aab7d8fef178985c0d0c9edfe6e72.image.300x300.jpg" alt="" title=" " height="300" width="300"></a>
                <div class="product_cart"><a class="add-to-cart product_cart_image" data-original-title="Add to Cart" href="#"></a><a data-original-title="Add to Wishlist" data-toggle="tooltip" class="wishlink" href="#"></a><a data-original-title="View Detail" data-toggle="tooltip" class="addtocompare" href="javascript:%20compareNew(292,%20'add')"></a></div>
            </div>
            <div class="product-name-desc">
                <div class="product_name"><a href="#">Product Name </a></div>
                <div class="product_price"><span class="normalprice">रु 200.00 </span><span class="productSpecialPrice">रु 170.00</span><span class="productPriceDiscount">-15%</span></div>
            </div>
        </div>
    </div>
    <div class="col-md-4">
        <div class="item centerBoxContentsNew centeredContent back wow fadeInUp animated" data-wow-duration="2s">
            <div class="product">
                <span class="new-box"><i class="fa fa-bolt"></i>New</span> <a href="#">
                    <img src="files/images/25675b39c1d154ad11348a781f1622bd.image.300x300.jpg" alt="Class aptent taciti" title=" Class aptent taciti " height="300" width="300"></a>
                <div class="product_cart"><a class="add-to-cart product_cart_image" data-original-title="Add to Cart" href="#"></a><a data-original-title="Add to Wishlist" data-toggle="tooltip" class="wishlink" href="#"></a><a data-original-title="View Detail" data-toggle="tooltip" class="addtocompare" href="#"></a></div>
            </div>
            <div class="product-name-desc">
                <div class="product_name"><a href="#">Product Name </a></div>
                <div class="product_price">
                    <div class="single_price">रु 200.00</div>
                </div>
            </div>
        </div>
    </div>
    <div class="col-md-4">
        <div class="item centerBoxContentsNew centeredContent back wow fadeInUp animated" data-wow-duration="2s">
            <div class="product">
                <span class="new-box"><i class="fa fa-bolt"></i>New</span> <a href="#">
                    <img src="files/images/2a1596d4a49f347f7fc95276e28307d8.image.300x300.jpg" alt="" title="  " height="300" width="300"></a>
                <div class="product_cart"><a class="add-to-cart product_cart_image" data-original-title="Add to Cart" href="#"></a><a data-original-title="Add to Wishlist" data-toggle="tooltip" class="wishlink" href="#"></a><a data-original-title="View Detail" data-toggle="tooltip" class="addtocompare" href="#"></a></div>
            </div>
            <div class="product-name-desc">
                <div class="product_name"><a href="#">Product Name</a></div>
                <div class="product_price">
                    <div class="single_price">रु 180.00</div>
                </div>
            </div>
        </div>
    </div>
    <div class="col-md-4">
        <div class="item centerBoxContentsNew centeredContent back wow fadeInUp animated" data-wow-duration="2s">
            <div class="product">
                <span class="new-box"><i class="fa fa-bolt"></i>New</span> <a href="#">
                    <img src="files/images/8504924a85ca07c64cf3148e3f986848.image.300x300.jpg" alt="" title="  " height="300" width="300"></a>
                <div class="product_cart"><a class="add-to-cart product_cart_image" data-original-title="Add to Cart" href="#"></a><a data-original-title="Add to Wishlist" data-toggle="tooltip" class="wishlink" href="#"></a><a data-original-title="View Detail" data-toggle="tooltip" class="addtocompare" href="#"></a></div>

            </div>
            <div class="product-name-desc">
                <div class="product_name"><a href="#">Product Name</a></div>
                <div class="product_price"><span class="normalprice">रु 250.00 </span><span class="productSpecialPrice">रु 125.00</span><span class="productPriceDiscount">-50%</span></div>
            </div>
        </div>
    </div>--%>
</div>
