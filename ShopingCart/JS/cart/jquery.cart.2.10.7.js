/*! jQuery cart v2.10.7  | (c) 20013, 2014 jQuery Foundation, Inc. | jquery.org/license
//@ sourceMappingURL=jquery.cart.2.10.7.js
Createed By :-BRIJESH KUMAR KRISHANWAL
Company :-  ALPS Softech PVT Ltd.
Founder :- Mr. Devendra Singh
*/

function Cart_anchortag_Clicklogin() {

    alert('ok');
}
function Cart_anchortag_Click() {    
    jQuery.ajax({
        type: "POST",
        url: "http://kjlife.biz/CartServices/GetUserControl",
        data: "{}",
        contentType: "application/json; charset=utf-8",
        dataType: "json",
        success: function (r) {
            jQuery('#myModalCartpopupDetails').html(r.d);
           // btn_Click_UserStatusGet();
            
        }
    });
}

//function Price_UserControlGet(cart_productId) {
//    var Productitem = {};
//    Productitem.ProductID = cart_productId;
//    jQuery.ajax({
//        type: "POST",
//        url: "http://www.tiajewellers.com/CartServices/GetPriceList",
//        data: "{pinfo:" + JSON.stringify(Productitem) + "}",
//        contentType: "application/json; charset=utf-8",
//        dataType: "json",
//        success: function (r1) {
//           // btn_Click_UserStatusGet();
//            jQuery('#UserControlDiv_PriceList').html(r1.d);
//        }
//    });
//}

//function ShortDescription_UserControlGet(cart_productId) {
//    var Productitem = {};
//    Productitem.ProductID = cart_productId;
//    jQuery.ajax({
//        type: "POST",
//        url: "http://20min4learning.com/CartServices/GetShortDescription",
//        data: "{pinfo:" + JSON.stringify(Productitem) + "}",
//        contentType: "application/json; charset=utf-8",
//        dataType: "json",
//        success: function (r2) {
//            jQuery('#UserControlDiv_ShortDescription').html(r2.d);
//        }
//    });
//}

//function FancyImages_UserControlGet(cart_productId) {
//   // jQuery('body').append("<div id='Fade-box' class='modal-backdrop fade in' style='text-align: center;'></div>");
//    var Productitem = {};
//    Productitem.ProductID = cart_productId;
//    jQuery.ajax({
//        type: "POST",
//        url: "http://20min4learning.com/CartServices/GetFancyImagesList",
//        data: "{pinfo:" + JSON.stringify(Productitem) + "}",
//        contentType: "application/json; charset=utf-8",
//        dataType: "json",
//        success: function (r3) {
//            jQuery('#UserControlDiv_FancyImages').html(r3.d);
//         //   jQuery('body #Fade-box').remove();
//        }
//    });
//}

//function CartButtonInvenToryStatusUpdate_UserControlGet(cart_productId) {
//    var Productitem = {};
//    Productitem.ProductID = cart_productId;
//    jQuery.ajax({
//        type: "POST",
//        url: "http://20min4learning.com/CartServices/CartButtonInvenToryStatusUpdate_UserControlGet",
//        data: "{pinfo:" + JSON.stringify(Productitem) + "}",
//        contentType: "application/json; charset=utf-8",
//        dataType: "json",
//        success: function (r5) {
//            jQuery('#UserControlDiv_CartbuttonStatus').html(r5.d);
           
//        }
//    });
//}

//function Cart_anchortag_Click_Addproduct2(cart_productId, cartQuantity) {
//    alert("Sorry, this product is currently out of stock")
//   /*
//    var cartitem = {};
//    cartitem.ProductID = cart_productId;
//    cartitem.Quantity = cartQuantity;
//    jQuery.ajax({
//        type: "POST",
//        url: "http://20min4learning.com/CartServices/GetUserControlWithAddcart",
//        data: "{items:" + JSON.stringify(cartitem) + "}",
//        contentType: "application/json; charset=utf-8",
//        dataType: "json",
//        success: function (r) {
//            jQuery('#myModalCartpopupDetails').html(r.d);
//            btn_Click_UserStatusGet();
           
//        }
//    });
//    */
//}

function Cart_anchortag_Click_Addproduct(cart_productId, cartQuantity) {
    
   // alert(cart_productId);
    jQuery('#progressdiv_cart').html('<img src="http://shopppers.com/image/progress_loadingText.GIF" />');
     var cartitem = {};
     cartitem.ProductID = cart_productId;
     cartitem.Quantity = cartQuantity;
     jQuery.ajax({
         type: "POST",
         url: "../ShopingCart/Cart.asmx/GetUserControlWithAddcart",
         data: "{items:" + JSON.stringify(cartitem) + "}",
         contentType: "application/json; charset=utf-8",
         dataType: "json",
         success: function (r) {
             jQuery('#cartdetailspopup').html(r.d);
             // btn_Click_UserStatusGet(); 
             $('#progressdiv_cart').html('');
         }
     }); 
}


function Cart_anchortag_Click_Removeproduct(cart_productId) {
    jQuery('#progressdiv_cart').html('<img src="http://shopppers.com/image/progress_loadingText.GIF" />');
    var cartitem = {};
    cartitem.ProductID = cart_productId;
    cartitem.type = "Remove";
    jQuery.ajax({
        type: "POST",
        url: "../ShopingCart/Cart.asmx/GetUserControlWithAddcart",
        data: "{items:" + JSON.stringify(cartitem) + "}",
        contentType: "application/json; charset=utf-8",
        dataType: "json",
        success: function (r) {
           // btn_Click_UserStatusGet();
            jQuery('#cartdetailspopup').html(r.d);
            $('#progressdiv_cart').html('');
          
        }
    });
} 
//function Set_ColorSizeValue(Sizeid, colorid) {
//    var cartitem = {};
//    cartitem.ColorId = colorid;
//    cartitem.SizeID = Sizeid;
//    jQuery.ajax({
//        type: "POST",
//        url: "http://20min4learning.com/CartServices/Add_cartcolorsize",
//        data: "{items:" + JSON.stringify(cartitem) + "}",
//        contentType: "application/json; charset=utf-8",
//        dataType: "json",
//        success: function (r) {
//            // jQuery('#myModalCartpopupDetails').html(r.d);
//            // btn_Click_UserStatusGet(); 
//        }
//    });
//}

//function getcoloronSize(productid, size) {

//    var productinfo = {};
//    productinfo.ProductID = productid;
//    productinfo.SizeID = size;
//    jQuery.ajax({
//        type: "POST",
//        url: "http://20min4learning.com/CartServices/GetProductcolrOnSize",
//        data: "{pinfo:" + JSON.stringify(productinfo) + "}",
//        contentType: "application/json; charset=utf-8",
//        dataType: "json",
//        success: function (resultColorText) {
//            jQuery('#Literal_ColorText_Div').html('');
//            jQuery('#Literal_ColorText_Div').html(resultColorText.d);
//            jQuery('#PrgoreggBar').hide();

//        }
//    });
//}


//function UpdateAllDetailsByPid(productid) {
   
//    Price_UserControlGet(productid);
//    ShortDescription_UserControlGet(productid);
//    CartButtonInvenToryStatusUpdate_UserControlGet(productid);
//    FancyImages_UserControlGet(productid);
  
   
//}

////This Script use on When product reach out of Stock the  take use Details
//function validateemailidoutoutofStock() {
//    var emailidtellme = jQuery('#tellmetxt').val();
//    if (emailidtellme.length <= 0) {
//        jQuery('#tellmetxt').css("border-color", "#D84C47");
//        jQuery('#errorDivTellme').show();
//    }
//    else {
//        jQuery('#tellmetxt').css("border-color", "");
//        jQuery('#errorDivTellme').hide();
//        jQuery('#successDictellme').show();
//        jQuery('#infolabletellme').hide();
//        jQuery('#tellmetxt').hide();
//        jQuery('#errorDivTellme').hide();
//        jQuery('#tellmetbtn').hide();

//    }
//}

//function Get_ComboProductListbyParentCombo(comboid) {
//    var Combolist = {};
//    Combolist.ComboMasterID = comboid;
//    jQuery.ajax({
//        type: "POST",
//        url: "http://20min4learning.com/CartServices/GetComboProductListUserControl",
//        data: "{combolist:" + JSON.stringify(Combolist) + "}",
//        contentType: "application/json; charset=utf-8",
//        dataType: "json",
//        success: function (resultcombopl) {
//            jQuery('#DivComboProductListBox').html(resultcombopl.d);
//        }
//    });
//}




//function btn_Click_UserStatusGet() {
//    jQuery.ajax({
//        type: "POST",
//        url: "http://20min4learning.com/CartServices/GetUserCurrentStatus",
//        data: "{}",
//        contentType: "application/json; charset=utf-8",
//        dataType: "json",
//        success: function (r) {
//            jQuery('#DivUserStatus').html(r.d);
//        }
//    });
//}

function btn_Click_ComboAddInCart(cart_productId, cartQuantity) {
    jQuery('#progressdiv_cart').html('<img src="http://shopppers.com/image/progress_loadingText.GIF" />');
    var cartitem = {};
    cartitem.ProductID = cart_productId;
    cartitem.Quantity = cartQuantity;
    jQuery.ajax({
        type: "POST",
        url: "../ShopingCart/Cart.asmx/GetUserControlWithAddcartCombo",
        data: "{items:" + JSON.stringify(cartitem) + "}",
        contentType: "application/json; charset=utf-8",
        dataType: "json",
        success: function (r5) {
            jQuery('#cartdetailspopup').html(r5.d);
           // btn_Click_UserStatusGet();
            $('#progressdiv_cart').html('');
        }
    });
}

//function btn_Click_addproduct_wishlist(Product_id) {
   
//    var cartitem = {};
//    cartitem.ProductID = Product_id;
//    jQuery.ajax({
//        type: "POST",
//        url: "http://20min4learning.com/CartServices/GetUserControlWithAddtowishlist_product",
//        data: "{items:" + JSON.stringify(cartitem) + "}",
//        contentType: "application/json; charset=utf-8",
//        dataType: "json",
//        success: function (r5) {
//           window.location="http://20min4learning.com/Wishlist"
//        }
//    });

//}
//function sendmessage() {
//    var Mailmessage = {};
//    Mailmessage.Name = jQuery('#txt_email_yourname').val();
//    Mailmessage.Mobile = jQuery('#txt_phone_yourphone').val();
//    Mailmessage.mailid = jQuery('#txt_yourmail').val();
//    Mailmessage.Message = jQuery('#txt_messagecontent').val();
//    if (Mailmessage.mailid == "") {
//        alert("Please Enter Your EmailId");
//        return false;
//    }
//    if (Mailmessage.Message == "") {
//        alert("Please Enter Message Content");
//        return false;
//    }
   
//    jQuery.ajax({
//        type: "POST",
//        url: "http://20min4learning.com/CartServices//sendcontactmessage",
//        data: "{Mail:" + JSON.stringify(Mailmessage) + "}",
//        contentType: "application/json; charset=utf-8",
//        dataType: "json",
//        success: function (r6) {
//            alert("Your Message send successfully");
//        }
//    });
//}
  

//function GetSubscriptionLoginControl(Subscriptionid) {
//    var Customer = {};
//    Customer.subid = Subscriptionid;
//    jQuery.ajax({
//        type: "POST",
//        url: "http://20min4learning.com/CartServices/GetSubscriptionLoginUserControl",
//        data: "{_customer:" + JSON.stringify(Customer) + "}",
//        contentType: "application/json; charset=utf-8",
//        dataType: "json",
//        success: function (subscriptionloginusercontrolResult) {
//            jQuery('#divsubscriptionusercontrolcontainer').html(subscriptionloginusercontrolResult.d);
//        }
//    });
//}


//function GetSubscriptionLoginControl2(Subscriptionid) {
//    var Customer = {};
//    Customer.subid = Subscriptionid;
//    jQuery.ajax({
//        type: "POST",
//        url: "http://20min4learning.com/CartServices/GetSubscriptionLoginUserControl",
//        data: "{_customer:" + JSON.stringify(Customer) + "}",
//        contentType: "application/json; charset=utf-8",
//        dataType: "json",
//        success: function (subscriptionloginusercontrolResult) {
//            jQuery('#divsubscriptionusercontrolcontainer2').html(subscriptionloginusercontrolResult.d);
//        }
//    });
//}