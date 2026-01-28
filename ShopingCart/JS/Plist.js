
var Route_ProductCode = '0';
var prodcatid = 1;
jQuery(document).ready(function (){
});


function Addtocart(PID, F) {
    var q = "1";
    if (F == "1") {
        q = "1";
    }
    else {
        q = $('#qty').val();
    }
    debugger;
    var product = {};
    product.ProductID = PID;
    product.Qty = q;

    if (product.Qty < 1) {
        alert("Quantity cannot be less than 1");
        return;
    }

    else {
        product.subid = 1;
        product.checkmanid = checkid;
        product.slid = 1;
        product.size = 0;
        product.querytype = 'AddCart';
        $.ajax({
            type: "POST",
            url: "ShopingCart/Cart.asmx/Getcartlist",
            data: "{proparam:" + JSON.stringify(product) + " }",
            contentType: "application/json; charset=utf-8",
            dataType: "json",
            success: AddedProduct,
            error: function (xhr, status, error) {
                // alert("Only " + qtyavl + " Product Remaining .Cannot Order " + product.Qty);
                //return;
            }

        });
    }
}
function AddedProduct(result) {
    debugger;
    var data = result.d;
    //var Cartid = "";

    if (parseInt(data.length) > 0) {

        //for (var icount = 0; icount < data.length; icount++) {
        //    Cartid = data[icount].checkmanid;
        //}

        window.location = 'ShoppingCart.aspx?cartid=' + checkid + '';
    }

}