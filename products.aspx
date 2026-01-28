<%@ Page Title="" Language="C#" MasterPageFile="~/visitor.master" AutoEventWireup="true" CodeFile="products.aspx.cs" Inherits="services" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
        <script src="//ajax.googleapis.com/ajax/libs/jquery/1.11.0/jquery.min.js"></script>
      <script src="ShopingCart/js/Plist.js" type="text/javascript"></script>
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
        var checkid = '<%= Session["checkid"] %>';
       

        //________________ Document Ready  ___________________
        var prodcatid = 0
        jQuery(document).ready(function() {
            Get_All_ProductBYIndex(1);
        });
        //_________________  All IndexWise Page Product [From Scrolling Funcation Call] __________

        function Get_All_ProductBYIndex(PageIndex) {
            //alert(PageIndex);
            var product = {};
            product.PageIndex = PageIndex;
            product.PageSize = PageSize;
            product.ProductID = '<%=GetQueryString()%>';
            product.CategoryName = 'None';
            product.SubCategoryName = '';
            jQuery.ajax({
                type: "POST",
                url: "ShopingCart/Cart.asmx/GETALLProductListingIndexWise",
                data: "{proparam:" + JSON.stringify(product) + " }",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: AppendProductTableBind,
                error: function(xhr, status, error) {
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
            // alert(table);
            jQuery('#ProductContainer').append(table);
            jQuery('body #Fade-box').remove();
            if (jsonData.length <= 0) {
                jQuery('#div_ProgressBarproductLoad').html('');
                jQuery('#div_ProgressBarproductLoad').html('<h4>No Products found for selected Category!</h4>');
                PagingStatus = 0;
            } else if (jsonData.length < 24) {
                jQuery('#div_ProgressBarproductLoad').hide();
            } else {
                jQuery('#div_ProgressBarproductLoad').html('<button id="btn_savedetail" class="btn-primary btn" type="button" onclick="return LoadMore()" style="background-color: #ed4b46;">  Load More Products  </button>');
            }
        }

    </script>

</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
     <!-- Start of Main -->
        <main class="main">
            <!-- Start of Page Header -->
            <div class="page-header">
                <div class="container">
                    <h1 class="page-title mb-0">Our Products</h1><br>
                    <p><a href="index.aspx">Home </a> / Our Products</p>
                </div>
            </div>
            <!-- End of Page Header -->

            <!-- Start of Breadcrumb -->
            <nav class="breadcrumb-nav mb-10 pb-1">
                <div class="container"></div>
            </nav>
            <!-- End of Breadcrumb -->

            <!-- Start of PageContent -->
            <section class="">
				<div class="container">
                    <h4 class="" style="color: red;">Category: <asp:Label ID="lblCatName" runat="server"></asp:Label></h4>
					<div class="row align-items-start">
						<div class="col-md-10">
							<div class="row" id="ProductContainer">
 
							</div>
						</div>
						<div class="col-md-2">
							<div class="sidebar-wrap mt-5 mt-lg-0">


								<div class="sidebar-widget category mb-4">
									<h5 class="mb-4 text-center bg-dark1">Category</h5>
                                    <asp:Repeater ID="repMenu" runat="server">
                                        <HeaderTemplate><ul class="list-group list-none"></HeaderTemplate>
                                        <ItemTemplate>
                                            <li class=""><a href='<%#Eval("Categoryid","products.aspx?id={0}") %>'><%#Eval("categoryname") %></a></li>
                                        </ItemTemplate>
                                        <FooterTemplate></ul></FooterTemplate>
                                    </asp:Repeater>										
								</div>
							</div>
						</div>
					</div>
				</div>
			</section>
            <!-- End of PageContent -->
        </main>
        <!-- End of Main -->
</asp:Content>

