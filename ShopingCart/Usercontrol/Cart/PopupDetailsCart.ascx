<%@ Control Language="C#" AutoEventWireup="true" CodeFile="PopupDetailsCart.ascx.cs" Inherits="ShopingCart_UserControl_Cart_PopupDetailsCart" %>

<div class="modal-dialog">
    <div class="modal-content"  style="    width: 900px;    margin-left: -150px;">
        <script src="../ShopingCart/JS/cart/jquery.cart.2.10.7.js"></script>
        <link href="https://stackpath.bootstrapcdn.com/font-awesome/4.7.0/css/font-awesome.min.css" rel="stylesheet" integrity="sha384-wvfXpqpZZVQGK6TAh5PVlGOfQNHSoD2xbE+QkPxCAFlNEevoEH3Sl0sibVcOQVnN" crossorigin="anonymous">

            <style>

                .badge1{
                        display: inline-block;
    min-width: 10px;
    padding: 3px 7px;
    font-size: 12px;
    font-weight: 700;
    line-height: 1;
    color: #fff;
    text-align: center;
    white-space: nowrap;
    vertical-align: middle;
    background-color: #777;
    border-radius: 10px;
                }
                .amount{
                    color:black;
                }

                .modal-header1{
                        padding: 15px;
    border-bottom: 1px solid #e5e5e5;
                }
                .modal-footer1{
                        padding: 15px;
    text-align: right;
    border-top: 1px solid #e5e5e5;
                }
                .removetocart
                {
                    background: #fff;
                    width: 25px;
                    height: 25px;
                    border-radius: 50%;
                    -webkit-border-radius: 50%;
                    color: #000;
                    display: inline-block;
                    text-align: center;
                    border: 1px solid #ccc;
                    left: 45%;
                    bottom: -30px;
                }
				 .removetocart i.fa
                {
                   line-height:24px
                }
            </style>
       
            <script>
                var item = '<%= Session["item"] %>';

                function fun1() {
                    ttt2();
                    setTimeout(function fun1() { ttt() }, 500);

                }

                function ttt() {
                 //   jQuery('#msgDivpopup').removeClass().addClass("alert alert-block alert-success popup-fade");

                }

                function ttt2() {
                    //jQuery('#msgDivpopup').html(' <i class="fa fa-check"></i> <strong><small>Quantity change successfully in your cart.</small></strong> <small></small>');
                    //jQuery('#msgDivpopup').removeClass().addClass("alert alert-block alert-success");

                }

                function CartItemDDLChange(SelectedProductID) {
                   // alert(SelectedProductID);
                    Cart_anchortag_Click_Addproduct(SelectedProductID, jQuery("#cartQuantityBox" + SelectedProductID + "").val());
                    setTimeout("location.reload(true);", timeout);
                    fun1();

                }
                function Cart_anchortag_Click_Redirectcheckout() {

                    if (item == 1) {

                        window.location = "cartsummary.aspx";
                    }
                    else {

                        jQuery('#msgDivpopup').removeClass().addClass("alert alert-block alert-success");
                        jQuery('#msgDivpopup').html(' <i class="fa fa-ucheck"></i> <strong><small>Your cart is empty.</small></strong> ');
                        jQuery('#msgDivpopup').removeClass().addClass("alert alert-block alert-success popup-fade");
                        fun1();

                    }
                }
                function Cart_anchortag_Click_RedirectContinue() {


                    window.location = "http://shopppers.com";
                }


                $("#cartQuantityBox").change(function () {
                    alert('ddlvalue');
                            Cart_anchortag_Click_Addproduct(SelectedProductID, $("#cartQuantityBox").v);
                        
                        });

                function RemoveProductfromCart(productID) {
                    Cart_anchortag_Click_Removeproduct(productID);
                   
                    Removefun1();
                }
                function Removefun1() {
                    Removettt2();
                    setTimeout(function fun1() { ttt() }, 500);
                }
                function Removettt2() {
                   // jQuery('#msgDivpopup').html(' <i class="fa fa-check"></i> <strong><small>Product Remove successfully from your cart.</small></strong> <small></small>');
                   // jQuery('#msgDivpopup').removeClass().addClass("alert alert-block alert-success");

                }



                $(document.body).on('hide.bs.modal,hidden.bs.modal', function () {
                    $('body').css('padding-right', '0');
                });
        


            </script>
            <div class="modal-header1" style="background-color: cadetblue;">
                <button type="button" class="close" data-dismiss="modal" aria-label="Close">
            <span aria-hidden="true">&times;</span></button>
                <div style="display: block; float: left;">
                    <h3 id="myModalLabel2" style="margin: 10px;">
                        <i class="icon-pencil"></i><a class="dropdown-toggle" onclick="" href="#"><i class="fa fa-shopping-cart"
                            style="color: #fff"></i><span class="badge1 bg-important" style="position: relative;
                                right: 16px; top: -16px; z-index: 100;">
                                <asp:Label ID="UserControlCartBadge" runat="server" Text="0"></asp:Label></span>
                        </a>
                        <asp:Literal ID="Literal_headerTextCart" runat="server"></asp:Literal></h3>
                        
                </div>
                <div id="progressdiv_cart" style=" float: right; margin-top: 15px; margin-right: 400px;"></div>
                <div class="" style="width: 100%; margin-top: 0px; position: relative; right: 16px;
                    top: -16px; z-index: 100;">
                    <div style="width: 100%; height: 40px;" id="add-regular">
                        <div id="msgDivpopup" style="text-align: center">
                        </div>
                    </div>
                </div>
            </div>
            <div class="alert alert-danger" id="errorpinmessage" runat="server" visible="false" style="padding:7px">There are items in your cart that cannot be shipped to your location.</div>
            <asp:Literal ID="Literal_CartTableFixesHeader" runat="server"></asp:Literal>
            <div class="modal-body" style="padding: 0px; max-height: 300px; overflow-y: auto;">
                     <%--    <input type="button" id="btn1" onclick="fun1();"    value="Show"/>--%>
                <asp:Repeater ID="Repeater1" runat="server" OnItemDataBound="CartItems_DataBound">
                    <HeaderTemplate>
                        <table class="shop_table cart table-hover table " cellspacing="0" style="width: 100%;">
                            <tbody>
                    </HeaderTemplate>
                    <ItemTemplate>
                        <tr class="cart_item">
                           <td class="product-thumbnail" style="width:15%">
                                <a>
                                    <asp:Literal ID="Literal_imagebadge" runat="server"></asp:Literal>
                                    <img src='<%# Eval("ImgUrl") %>' style="height:50px" alt="Wait.." class="attachment-shop_thumbnail wp-post-image">
                                </a>
                            </td>

                            <td class="product-name" style="width:20%">
                                <asp:Literal ID="Literal_productName" runat="server"></asp:Literal>
                             <span style='color: #207288;font-size: 12px; display:none'><%# Eval("ComboName")%></span></br>
                             <asp:Literal ID="Literal_sku" runat="server" Visible="false"></asp:Literal></br>
                             <asp:Literal ID="cart_attribute" runat="server" Visible="false"></asp:Literal>
                            </td>

                            <td class="product-price" style="width: 10%;">
                                <span class="amount1">
                                   <%# Eval("mrp", "{0:f}")%>
                                </span>
                                
                                <asp:Literal ID="Literal1" runat="server"></asp:Literal>
                                <div><span class='amount' style=' color: #580000; font-size: small; display: none'>Points : <%# Eval("Bv","{0:f}")%> </span> </div> 
                            </td>
                            <td class="product-price" style="width: 10%;">
                                <span class="amount1">
                                   <%# Eval("dp", "{0:f}")%>
                                </span>
                                
                            </td>
                             <td class="product-price" style="display:none"> 
                                <asp:Literal ID="Literal_SavedAmount"  runat="server"></asp:Literal>
                            </td>
                            <td class="product-subtotal" style="width: 10%; display:none">
                                <span class="amount1">
                                  <%# Eval("totalAmt","{0:f}")%>
                                </span>
                               
                            </td>
                            <td class="product-price" style="width:10%; display:none;"> 
                                <asp:Literal ID="Literal2" runat="server"></asp:Literal>
                                <div><span class='amount' style=' color: #580000; font-size: small; '>  <%# Eval("Bv","{0:f}")%> </span> </div> 
                            </td>
                           <td class="product-quantity" style="width:5%">
                                <%--   <img src="http://localhost:49502/CurrentCode/ShopingCart/img/input-spinner.gif" />--%>
                              <asp:Literal ID="Literal_CartQuantity" runat="server"></asp:Literal>
                                <asp:HiddenField ID="cartHiddenField_ProductID" runat="server" Value='<%# Eval("pid")%>' />
                                <asp:HiddenField ID="cartHiddenField_Quantity" runat="server" Value='<%# Eval("Qty")%>' />
                                <asp:HiddenField ID="cartHiddenField_InStock" runat="server" Value='<%# Eval("InStock")%>' />
                                <asp:HiddenField ID="cartHiddenField_SavedAmt" runat="server" Value='<%# Eval("OfferPrice")%>' />
                              <%--  <asp:HiddenField ID="cartHiddenField_usedascombo" runat="server" Value='<%# Eval("usedascombo")%>' />--%>
                                <asp:HiddenField ID="cartHiddenField_bv" runat="server" Value='<%# Eval("bv","{0:f}")%>' /> 
                                <asp:HiddenField ID="HiddenField_URl" runat="server" Value='<%# Eval("URl")%>' /> 
                                <asp:HiddenField ID="HiddenField_productName" runat="server" Value='<%# Eval("pName")%>' />
                                <asp:HiddenField ID="HiddenField_skuno" runat="server" Value='<%# Eval("sku")%>' />
                             <%--   <asp:HiddenField ID="HiddenField_IsDeliveredLocation" runat="server" Value='<%# Eval("IsDeliveredLocation")%>' /> --%>
                                
                                
                                <%--  <div class="quantity">
                                                <input type="number" step="1" min="1" name="quantity" value="1" title="Qty" class="input-text qty text"
                                                    size="4" /></div>--%>
                          </td>
                         <%--   <td class="product-price" style="width: 8%;"> 
                                <div><span class='amount' style=' color: #580000; font-size: small; '><%# Eval("ComboVat") %></span> </div> 
                            </td>--%>

                          <%--  <td class="product-name" style="width:13%; display:none">
                            
                                <asp:Label ID="Label_shipDetails" style="color: #207288;font-size: 12px;" runat="server" Text='<%# Eval("ShipCharge", "{0:f}") %>'></asp:Label>
                              
                                <asp:Label ID="lbl_deliveredlocation" Visible="false" style="color: #D83E3E;font-size: 12px;" runat="server" Text="The seller doesn't ship this item to your location."></asp:Label>
                             
                               
                            </td>--%>

                            <%--  <td class="product-name" style="width:10%;">
                               <span class="amount1">
                                  <%# Eval("totalAmtQty","{0:f}")%>
                                </span>                         
                            </td>--%>

                            <td class="product-remove" style="width: 10%;">
                                <asp:Literal ID="remove_button" runat="server"></asp:Literal>

                            </td>                           
                        </tr>
                    </ItemTemplate>
                    <FooterTemplate>
                        </tbody> </table>
                    </FooterTemplate>
                </asp:Repeater>
            </div>
            <asp:Literal ID="Literal_CartCategoryList" runat="server"></asp:Literal>
            <div class="modal-footer1" runat="server" id="NonEmptyFooter" style="background-color: whitesmoke;"
                visible="false">
                <div class="text-left" style=" float: left;">
                    <asp:Label ID="lbluserControlCart_items" runat="server" Text="0"></asp:Label>
                    product(s) in your cart<br />
                    <span style=" line-height: 40px; display:none">DP</span><br />
                     <span><asp:Label style=" line-height: 40px;" ID="lbl_bv" runat="server" Text="0"></asp:Label>  <asp:Label ID="lbl_caption" runat="server" Text="0"></asp:Label></span>
                    </div>
                <div style="float: right; vertical-align: middle; width: 30%;">
                <strong>
<%--                    Tax Incl. DP ($) : 
                    <asp:Label ID="lbl_tax_mrp" runat="server" ForeColor="Black" Text="Free"></asp:Label><br/>
                     
                     Tax Incl. Subtotal ($) : 
                      <asp:Label ID="lbl_tax_subtotal" runat="server" ForeColor="Black" Text="Free"></asp:Label><br/>--%>

                   <span style="display:none;">Total BV: <asp:Label ID="lbl_Bv1" Visible="false" runat="server" ForeColor="Black" Text="Free"></asp:Label>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</span>
                    <asp:Label ID="lbl_point" runat="server" ForeColor="Black" Text="Free" Visible="false"></asp:Label>
                   <%-- <span style="font-size:12px;">
                    <asp:Label ID="lblUserControlstatnderedShipCharge" Visible="false" runat="server" ForeColor="Black" Text="Free"></asp:Label></span><br/>
                   
                    <asp:Label ID="lblUserControlShipCharge" Visible="false" runat="server" ForeColor="Black" Text="Free"></asp:Label><br/>--%>
                 </strong>

                    <h5>
                        <strong>Payable Amount (₱) :
                            <asp:Label ID="lblUserControlPayableAmt" runat="server" Text="00000" ForeColor="Black"></asp:Label>
                        </strong>
                    </h5>
                     </div>
                <div id="paymnt_btn" style="float: right; vertical-align: middle">
                    <a type="button" data-dismiss="modal" aria-hidden="true" class="btn btn-shadow btn-primary"
                        href='<%= Application["Webroot"]  %>'><i class="fa fa-chevron-left"></i>CONTINUE
                        SHOPPING</button> <a type="button" class="btn btn-shadow btn-success" href=checkout.aspx>
                            PROCEED TO PAYMENT <i class="fa fa-chevron-right"></i></a><br /><br />
                        <div style="text-align:center">
                                           
                        </div>
                </div>
            </div>
            <div class="modal-footer1" runat="server" id="EmptyFooter" visible="false">
                <asp:Literal ID="Literal_tto" runat="server"></asp:Literal>
            </div>
      
    </div>
</div>
