<%@ Page Title="" Language="C#" MasterPageFile="~/BOA/AdminMaster.master" AutoEventWireup="true" CodeFile="Sell2.aspx.cs" Inherits="BOM_newSell2" %>

<%@ Register Src="~/BOM/UserControl/combokit.ascx" TagName="combokit" TagPrefix="CB" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server">
      <link rel="stylesheet" href="//code.jquery.com/ui/1.12.1/themes/base/jquery-ui.css"/>
<link href="https://fonts.googleapis.com/css?family=Open+Sans:300,300i,400,400i,600,600i,700,700i%7CQuicksand:300,400,500,700" rel="stylesheet" />
    <!-- BEGIN VENDOR CSS-->
    <link rel="stylesheet" type="text/css" href="../BOM/d_newcss/css/vendors.css" />
    <link rel="stylesheet" type="text/css" href="../BOM/d_newcss/vendors/css/weather-icons/climacons.min.css" />
    <link rel="stylesheet" type="text/css" href="../BOM/d_newcss/fonts/meteocons/style.css" />
    <link rel="stylesheet" type="text/css" href="../BOM/d_newcss/fonts/font/css/all.css" />
    <link rel="stylesheet" type="text/css" href="../BOM/d_newcss/vendors/css/charts/morris.css" />
    <link rel="stylesheet" type="text/css" href="../BOM/d_newcss/vendors/css/charts/chartist.css" />
    <link rel="stylesheet" type="text/css" href="../BOM/d_newcss/vendors/css/charts/chartist-plugin-tooltip.css" />
    <!-- END VENDOR CSS-->
    <!-- BEGIN MODERN CSS-->
    <link rel="stylesheet" type="text/css" href="../BOM/d_newcss/css/app.css" />
    <!-- END MODERN CSS-->
    <!-- BEGIN Page Level CSS-->
    <link rel="stylesheet" type="text/css" href="../BOM/d_newcss/css/core/menu/menu-types/vertical-menu-modern.css" />
    <link rel="stylesheet" type="text/css" href="../BOM/d_newcss/css/core/colors/palette-gradient.css" />
    <link rel="stylesheet" type="text/css" href="../BOM/d_newcss/fonts/simple-line-icons/style.css" />
    <link rel="stylesheet" type="text/css" href="../BOM/d_newcss/fonts/line-awesome/css/line-awesome.css" />
    <link rel="stylesheet" type="text/css" href="../BOM/d_newcss/css/core/colors/palette-gradient.css" />
    <link rel="stylesheet" type="text/css" href="../BOM/d_newcss/css/pages/timeline.css" />
    <link rel="stylesheet" type="text/css" href="../BOM/d_newcss/css/pages/dashboard-ecommerce.css" />
    <!-- END Page Level CSS-->
    <!-- BEGIN Custom CSS-->
    <link rel="stylesheet" type="text/css" href="../BOM/d_newcss/css/style.css" />

    <script>

        //_________________________ Document Ready_____________
        var CurrencyCode = '<%= Session["CurrencyCode"] %>';
        var CurrencySymbol = '<%= Session["CurrencySymbol"] %>';
        var CurrencyRate = '<%= Session["CurrencyRate"] %>';
        jQuery(document).ready(function () {
            GetCatalog('0');
            $('#show').show();
        });
        //___________________________ Product Bind _____________________
        function GetCatalog(productid) {
            var _ProductParam = 0;
            $.ajax({
                type: "POST",
                url: "../BOA/getData.asmx/GetCatalogList23",
                data: "{catalogid:'" + _ProductParam + "'}",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: BindProductList,
                error: function (xhr, status, error) {
                    $('html, body').animate({ scrollTop: 0 }, '0.2');
                    $('#errorDiv').show();
                    $('#errorDiv').removeClass().addClass('alert alert-error');
                    $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Error , </strong>There are some technical error. Please Try Again.");
                }
            });
        }
        function BindProductList(result) {
            var table = '<div class="row product-list">';
            var jsonData = result.d;
            if (jsonData.length > 1) {
                for (var iCount = 0; iCount < jsonData.length; iCount++) {
                    var tableRow = '';
                    if (iCount % 3 == 0) {
                        tableRow += '</div>';
                        tableRow += '<div class="row product-list">';
                    }
                    else { }

                    tableRow += '<div class="col-xl-4 col-lg-6 col-md-6 col-sm-6"><div class="card pull-up"><div class="card-contenta"><div class="card-body"><a href="#" onclick = "return editrow(' + jsonData[iCount].catalogid + ');" ><div class="product-img d-flex align-items-center"><img src="' + jsonData[iCount].catimage + '" alt=""></div><h4  class="product-title">' + jsonData[iCount].catalogname + '</h4></a></div></div></div></div> ';
                    table += tableRow;
                }
                $('#ProductList').html(table);
            }
            else {
                GetProduct(jsonData[0].catalogid)
            }
        }

        function editrow(id) {

            GetProduct(id);
        }
        function GetProduct(productid) {
            var _ProductParam = productid;

            $.ajax({
                type: "POST",
                url: "../BOA/getData.asmx/GetProduct23",
                data: "{catalogid:'" + _ProductParam + "'}",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: BindProductList1,
                error: function (xhr, status, error) {
                    $('html, body').animate({ scrollTop: 0 }, '0.2');
                    $('#errorDiv').show();
                    $('#errorDiv').removeClass().addClass('alert alert-error');
                    $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Error , </strong>There are some technical error. Please Try Again.");
                }
            });
        }
        function BindProductList1(result) {
            var table = '<div class="row product-list">';
            var jsonData = result.d;
            for (var iCount = 0; iCount < jsonData.length; iCount++) {
                var tableRow = '';
                if (iCount % 4 == 0) {
                    tableRow += '</div>';
                    tableRow += '<div class="row product-list">';
                }
                else { }

                tableRow += '<div class="col-xl-3 col-lg-6 col-md-6 col-sm-6"><div class="card pull-up"><div class="card-contenta"><div class="card-body"><a href="ProductSell.aspx?cid=' + jsonData[iCount].catStatus + '&id=' + jsonData[iCount].catalogid + '" class="adtocart"><div class="product-img d-flex align-items-center"><img src="' + jsonData[iCount].catimage + '"  alt=""></div><h4 class="product-title"> ' + jsonData[iCount].catalogname + ' </h4><div class="product-action d-flex justify-content-around"><i class="ft-shopping-cart"></i></div></a></div></div></div></div> ';
                table += tableRow;
            }
            $('#show').show();
            $('#ProductList').html(table);
            if (jsonData.length > 0) {

            }
            else {
                $('html, body').animate({ scrollTop: 0 }, '0.2');
                $('#errorDiv').show();
                $('#errorDiv').removeClass().addClass('alert alert-error');
                $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Sorry, </strong>No product found in this Category.");
            }
        }

    </script>
    <script>
        //_________________________________   Product Add Into Cart  _______________

        function AddproductCart(productid) {
            $('#CartDiv').removeClass('hidden');
            SelectedPcode = productid;
            var _ProductParam = SelectedPcode;
            alert(_ProductParam);
            $.ajax({
                type: "POST",
                url: "../BOA/getData.asmx/GetCatalogList",
                data: "{catalogid:" + _ProductParam + " }",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: BindCart,
                error: function (xhr, status, error) {
                    $('html, body').animate({ scrollTop: 0 }, '0.2');
                    $('#errorDiv').show();
                    $('#errorDiv').removeClass().addClass('alert alert-error');
                    $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Error , </strong>There are some technical error. Please Try Again.");
                }

            });
        }
        //______________________________  Bind Product [Cart Table ] ___________________
        function BindCart(CartResult) {
            var table = '';
            var jsonData = CartResult.d;
            alert(jsonData);
            for (var iCount = 0; iCount < jsonData.length; iCount++) {
                var row = '<tr id=' + jsonData[iCount].catalogid + '>';
                row += '<td><div class=""><div class="thumbnail"><div class="item"><a class="fancybox-button" data-rel="fancybox-button" title="' + jsonData[iCount].catalogname + '" href="../' + jsonData[iCount].catimage + '"><div class="zoom"><img  src="../' + jsonData[iCount].catimage + '" alt="Photo"><div class="zoom-icon"></div></div></a></div></div></div></td>';
                row += '<td><a class="hidden" href="" style="text-decoration:none;"><i class="icon-ok"></i><span class="hidden-phone "> Save</span> </a> <a class="hidden" href="" style="text-decoration:none;  "><i class="icon-pencil"></i><span class="hidden-phone"> Edit</span> </a>  <a href="#" id="RemoveRowCart"  style="text-decoration:none;"><i class="icon-remove"></i><span class="hidden-phone"> Remove</span> </a></td>';
                row += '</tr>';
                table += row;
            }
            $(table).appendTo($("#RepMsg"));
        }
        //______________________________ Remove Product From [ Cart ] ____________
        $('#RemoveRowCart').live('click', function () {
            $(this).parent().parent().remove();
        });
        //__________________   Popup __________________
        function printXml() {
            window.location("sell2.aspx");
        }
    </script>
    <script type="text/javascript">
        var cellVal = '';
        function send() {
            //gets table
            var oTable = document.getElementById('example');
            //gets rows of table
            var rowLength = oTable.rows.length;
            //loops through rows    
            for (i = 1; i < rowLength; i++) {
                //gets cells of current row  
                var oCells = oTable.rows.item(i).cells;
                //gets amount of cells of current row
                var cellLength = oCells.length;
                //loops through each cell in current row
                cellVal += " : Product";
                for (var j = 5; j < cellLength - 2; j++) {
                    // get your cell info here
                    cellVal += "," + oCells.item(j).innerHTML;
                }
            }

            //Create a Form
            var $form = $("<form/>").attr("id", "data_form")
                .attr("action", "AutoShipCheckout.aspx")
                .attr("method", "post");
            $("body").append($form);
            //Append the values to be send
            AddParameter($form, "name", "Fida");
            AddParameter($form, "technology", cellVal);
            //Send the Form
            $form[0].submit();
        }
        function AddParameter(form, name, value) {
            var $input = $("<input />").attr("type", "hidden")
                .attr("name", name)
                .attr("value", value);
            form.append($input);
        }
    </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">
     <div class="main-content">
         <div class="breadcrumbs">
            <ul>
              <li><a href="Default.aspx" title="">Dashboard</a></li>
                <li><a href="#" title="">E-Pin Manager</a></li>
              <li><a href="#" title="">Generate E-Pin</a></li>
            </ul>
        </div>
    <!-- ////////////////////////////////////////////////////////////////////////////-->
    <div class="">
        <div class="content-wrapper">
            <div class="content-header">

                <div class="content-header-left col-md-6 col-12 mb-2 breadcrumb-new">
                    <h3 class="content-header-title mb-0 d-inline-block">Shopping</h3>
                    <div class="row breadcrumbs-top d-inline-block">
                        <div class="breadcrumb-wrapper col-12">
                            <ol class="breadcrumb">
                                <li class="breadcrumb-item"><a href="Sell2.aspx">Category</a> </li>
                                <li class="breadcrumb-item active">Choose your category  </li>
                            </ol>
                        </div>
                    </div>
                </div>

                <div class="row-fluid">
                    <div class="span6 " style="text-align: left">
                        <span style="font-weight: bold; font-size: 15px;"></span>
                    </div>
                    <div class="span6 " style="text-align: right"></div>
                </div>

                <div class="content-header-right col-md-6 col-12 hidden">
                    <div class="btn-group float-md-right" id="show">
                        <a href="Sell5th.aspx" class="btn btn-outline-success btn-min-width box-shadow-2 mr-1 mb-1">5th Pair Products</a>
                        <a href="Sellreward.aspx" class="btn btn-outline-success btn-min-width box-shadow-2 mr-1 mb-1">Lifestyle Products</a>
                    </div>
                </div>
            </div>


            <div class="content-detached content-right">
                <div class="">
                    <div class="product-shop">

                        <div class="match-height">


                            <div id="ProductList" class="w-100">
                            </div>

                        </div>
                    </div>
                </div>
            </div>

        </div>
    </div>
    <!-- ////////////////////////////////////////////////////////////////////////////-->
</div>

<style>
.card {
    margin: 0px;
}
.card-contenta a h4.product-title {
    padding: 20px 0 0px 0 !important;
}
</style>
    
</asp:Content>


