<%@ Page Title="" Language="C#" MasterPageFile="~/Visitor.master" AutoEventWireup="true" CodeFile="ShoppingCart.aspx.cs" Inherits="ShoppingCart" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server">

    <script type="text/javascript" src="//ajax.googleapis.com/ajax/libs/jquery/1.11.0/jquery.min.js"></script>
    <script src="ShopingCart/js/Plist.js" type="text/javascript"></script>
    <script type="text/javascript">

        var maxreg = '<%=Session["MaxReg"]%>';
        $(document).ready(function () {
            var PID = '<%=GetProductID() %>';
            var checkid = '<%= Session["checkid"] %>';
            getcartproduct(PID);
        });

        function getcartproduct(PID) {
            debugger;
            var product = {};
            product.ProductID = 0;
            product.Qty = 0;
            product.subid = 1;
            product.checkmanid = PID;
            product.slid = 1;
            product.size = 0;
            product.querytype = 'CartProduct';

            $.ajax({
                type: "POST",
                url: "ShopingCart/Cart.asmx/Getcartlist",
                data: "{proparam:" + JSON.stringify(product) + " }",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: BindCartList,
                error: function (xhr, status, error) {
                    alert(error);
                }
            });
        }

        function BindCartList(result) {
            debugger;
            var data = result.d;
            var table = '';
            var totalamout = "";
            var totalBV = "";
            var GrandTotal = "";
            if (data.length > 0) {

                $('#RepMsg').html('');
                for (var icount = 0; icount < data.length; icount++) {
                    table += '<tr>';
                    table += '<td><img src="' + data[icount].imgurl + '" class="img-center" style="width:150px" alt=""></td>';
                    table += '<td><a href="">' + data[icount].pName + '</a></td>';

                    table += '<td >₹<span style="font-weight:400">' + data[icount].mrp + '/₹' + data[icount].dp + '</span></td>';
                    table += '<td ><span style="font-weight:400">' + data[icount].bv + '</span></td>';
                    table += '<td>';
                    table += '<input id="txtquantity" type="number"  name="cant" value=' + data[icount].quantityondemand + ' onkeyup="return changeQuantity(' + data[icount].checkmanid + ',' + data[icount].pid + ', this.value)" style="width:60px; text-align:center; margin-right:5px; height:34px;">';
                    table += '</td>';
                    totalBV = data[icount].totalbv == 0 ? 0 : data[icount].bv;
                    table += '<td>₹ <span style="font-weight:400"> ' + data[icount].totamt + '</span></td>';

                    table += '<td class="remove-cell"><a href="javascript:void(0);" onclick="return removecartitems(' + data[icount].checkmanid + ',' + data[icount].pid + ')" class="cart-remove" title="Remove item"><i class="fa fa-times-circle fa-2x"></i></a></td>';
                    table += '</tr>';
                    if (totalamout == "") {
                        totalamout = data[icount].totamt;
                    }
                    else {
                        totalamout = parseInt(totalamout) + parseInt(data[icount].totamt);
                    }
                    if (totalBV == "") {
                        totalBV = data[icount].totalbv;
                    }
                    else {
                        totalBV = parseInt(totalBV) + parseInt(data[icount].totalbv);
                    }
                    if (GrandTotal == "") {
                        GrandTotal = data[icount].GrandTotal;
                    }
                    else {
                        GrandTotal = parseInt(GrandTotal) + parseInt(data[icount].GrandTotal);
                    }
                }
                $('#productlist').show();
                $('#divnoproduct').hide();
                $('#RepMsg').html(table);
                $('#lblcartsubtotal').html(totalamout);
                $('#lbltotalbv').html(totalBV);
                $('#lblgrandtotal').html(totalamout);
                if (maxreg == "") {
                    $('#checkoutdiv').hide();
                }
            }
            else {
                $('#productlist').hide();

                $('#checkoutlink').hide();

                $('#divnoproduct').show();
                $('#RepMsg').html('');
                $('#lblcartsubtotal').html('0.00');
                $('#lbltotalbv').html('0.00');
                $('#lblgrandtotal').html('0.00');
            }
        }

        function removecartitems(checkid, pid) {
            $.ajax({
                type: "POST",
                url: "ShopingCart/Cart.asmx/removeproducts",
                data: "{checkid:'" + checkid + "',pid:'" + pid + "' }",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: ShowRemoveResult,
                error: function (xhr, status, error) {
                    alert(error);
                }
            });
        }
        function ShowRemoveResult(result) {
            debugger;
            var data = result.d;
            var checkid = '<%= GetProductID() %>';
            if (data.length > 0) {
                getcartproduct(checkid);
                alert("Product successfully removed.");
            }
            else {
                alert("You have not proper internet connection.");
            }
        }

        //_____________________/******************  changeQuantity of cart ***************************************

        function changeQuantity(checkid, pid, QTY) {
            var product = {};
            product.ProductID = pid;
            product.Qty = QTY;
            product.subid = 1;
            product.checkmanid = checkid;
            product.slid = 1;
            product.size = 0;
            product.querytype = 'UpdateCartProduct';
            $.ajax({
                type: "POST",
                url: "Rootdata.asmx/Getcartlist",
                data: "{proparam:" + JSON.stringify(product) + " }",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: ShowUpdatedProduct,
                error: function (xhr, status, error) {
                    alert(error);
                }
            });
        }
        function ShowUpdatedProduct(result) {
            var data = result.d;
            var checkid = '<%= GetProductID() %>';
            if (parseInt(data.length) > 0) {
                getcartproduct(checkid);
                alert("Product quantity successfully updated.");
            }
            else {
                alert("You have not proper internet connection.");
            }
        }

        function pageaction() {

            window.location.href = "ShoppingCheckout.aspx"

        }
        function continuetopage() {
            window.location.href = "product.aspx"
        }
    </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">
   <!-- Start of Main -->
        <main class="main">
            <!-- Start of Page Header -->
            <div class="page-header">
                <div class="container">
                    <h1 class="page-title mb-0">Shpping Cart</h1><br>
                    <p><a href="index.aspx">Home </a> / Shpping Cart</p>
                </div>
            </div>
            <!-- End of Page Header -->

            <!-- Start of Breadcrumb -->
            <nav class="breadcrumb-nav mb-10 pb-1">
                <div class="container"></div>
            </nav>
            <!-- End of Breadcrumb -->


            <section class="cart-details">
        <div class="container">
            <div class="row" id="productlist">
                <div class="col-md-12">
                    <div class="table-box table-responsive">
                        <table class="table table-striped" id="example">
                            <thead class="thead-dark">
                                <tr>
                                    <th scope="col">Product</th>
                                    <th scope="col">Name</th>
                                    <th scope="col">MRP/DP</th>
                                    <th scope="col">BV</th>
                                    <th scope="col">Qty.</th>
                                    <th scope="col">Amount</th>
                                    <th scope="col">Action</th>
                                </tr>
                            </thead>
                            <tbody id="RepMsg"></tbody>

                        </table>
                    </div>
                </div>
                <div class="col-md-12" style="margin-bottom:20px; margin-top:20px">
                    <div class="cart-buttons">
                        <a href="product.aspx" class="btn main-btn">Continue Shopping</a>
                        <input type="button" onclick="return pageaction();" value="Proceed To Checkout" class="btn  bg-primary" style="margin-left: 20px; background-color: green; color: white">
                    </div>
                </div>
            </div>
            <div class="row">
                <div id="divnoproduct" class="col-md-8">
                    <div class="well">
                        <h4>You have no product in your cart.</h4>
                        <p>To see product click <a href="Products.aspx">Here!</a></p>
                    </div>
                </div>
            </div>
        </div>
    </section>


        </main>
</asp:Content>

