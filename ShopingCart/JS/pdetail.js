
jQuery(document).ready(function () {
    getproductdetail(PID);
//    getIngredients(PID);
});

function addq() {
    if (parseInt($("#txtquantity").val()) < 20) {
        $("#txtquantity").val(parseInt($("#txtquantity").val()) + parseInt(1));
    }
}
function subq() {
    if (parseInt($("#txtquantity").val()) > 1) {
        $("#txtquantity").val(parseInt($("#txtquantity").val()) - parseInt(1));
    }

}

//*********************************________Start Bind Product Detail______________________________******************
function getproductdetail(PID) {
    $.ajax({
        type: "POST",
        url: "Rootdata.asmx/getproductdetail",
        data: "{pid:'" + PID + "'}",
        contentType: "application/json; charset=utf-8",
        dataType: "json",
        success: BindProductDetail,
        error: function (xhr, status, error) {
            alert(error);
        }
    });
}


function BindProductDetail(Result) {
   // debugger;
    var data = Result.d;
    var table = '';
   // alert(Result.d);
   
    if (data.length > 0) {
        for (var count = 0; count < data.length; count++) {



            table += '<div class="col-md-6">';
          
            table += '<div class="product-detail-box">';
          
            table += '<div class="img-box text-center">';
            
            table += '<div id="carousel-thumb" class="carousel slide carousel-fade carousel-thumbnails" data-ride="carousel">';
            table += '<div class="carousel-inner" role="listbox">';
            table += '<div class="carousel-item active">';
            table += '<img class="d-block" src=' + data[count].ImgPath +' alt="First slide">';
            table += '</div>';
           
            table += '</div>';
               
           
            table += '</div>';
            table += '</div>';
            table += '</div>';
            table += '</div>';
            table += '<div class="col-md-6">';
            table += '<div class="product-content-details">';
            table += '<h3>' + data[count].pName + '</h3>';
            table += '<p><span>Price : </span>  $' + data[count].dpstring + ' </p>';
            table += '<p><span>PPV : </span> ' + data[count].bv + ' </p>';
            table += '<label class="sr-only" for="">1</label>';
            table += '<div class="input-group mt-3 mb-2" style="width:25%;">';
            table += '<div class="input-group-prepend">';
            table += '<button type="button" id="sub" class="input-group-text" onclick="subq()">-</button>';
            table += '</div>';
            table += '<input type="text" class="form-control text-center" id="txtquantity" onkeyup="checkInOffered(this.value)" value="1" placeholder="1">';
            table += '<div class="input-group-prepend">';
            table += '<button type="button" id="add" class="input-group-text" onclick="addq()">+</button>';
            table += '</div>';
            table += '</div>';
            table += '<div class="cart-btn">';
            table += '<a href="javascript:;" class="btn  main-btn" onclick="Addtocart(' + data[count].max_qty + ');">';
            table += '<i class="fa fa-cart-plus"></i> Add To Cart</a>';
            table += '</div>';
            table += '</div>';
            table += '</div>';


        
            
            $('#lblLongDesc').html(data[count].pDesc);
        }
        $('#ProductContainor').html(table);
    }
}
//*********************************________End Bind Product Detail______________________________******************   
//*********************************________Start Bind Ingredients______________________________******************
//function getIngredients(pid) {
//    $.ajax({
//        type: "POST",
//        url: "Rootdata.asmx/getIngredients",
//        data: "{pid:'" + pid + "'}",
//        contentType: "application/json; charset=utf-8",
//        dataType: "json",
//        success: BindIngredients,
//        error: function (xhr, status, error) {
//            alert(error);
//        }
//    });
//}
//function BindIngredients(result) {
//    var data = result.d;
//    var row = '';
//    var inglist = '';
//    if (data.length > 0) {
//        for (var count = 0; count < data.length; count++) {
//            if (inglist == '') {
//                inglist = data[count].ingridientname;
//            }
//            else {
//                inglist = inglist + ', ' + data[count].ingridientname;
//            }
//            row += '<tr>';
//            row += '<td style="width:5%;">' + (count + 1) + '</td>';
//            row += '<td style="width:10%;">' + data[count].ingridientname + '</td>';
//            row += '<td style="width:85%;">';
//            row += '' + data[count].ingridientDesc + '';
//            row += '</td>';
//            row += '</tr>';
//        }
//        $('#RepMsg').html(row);
//        $('#lblingidient').html(inglist);
//    }
//}
//*********************************________End Bind Ingredients______________________________******************    
//*********************************________Add Product in cart_______________________________******************

function Addtocart(qtyavl) {
   
    var product = {};
    product.ProductID = PID;
    product.Qty = $("#txtquantity").val();
 
    if (product.Qty < 1) {
        alert("Quantity cannot be less than 1");
        return;
    }
    if (qtyavl < product.Qty) {

        alert("Only " + qtyavl + " Product Remaining. Cannot Order " + product.Qty);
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
            url: "Rootdata.asmx/Getcartlist",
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
//*********************************________End Product in cart_______________________________******************