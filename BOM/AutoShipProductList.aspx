<%@ Page Title="" Language="C#" MasterPageFile="~/BOM/DynamicMember.master" MaintainScrollPositionOnPostback="true" AutoEventWireup="true" CodeFile="AutoShipProductList.aspx.cs" Inherits="BOA_AutoShipProductList" %>
<%@ Register Src="~/BOA/UserControl/DistributorDetails.ascx" TagPrefix="UserControl" TagName="Distributor" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server">
     <link rel="stylesheet" href="../assets/data-tables/DT_bootstrap.css" />
    <link href="../assets/fancybox/source/jquery.fancybox.css" rel="stylesheet">
    <script src="../assets/chosen-bootstrap/chosen/chosen.jquery.min.js" type="text/javascript"></script>
    <link rel="stylesheet" type="text/css" href="../assets/chosen-bootstrap/chosen/chosen.css" />
    <link rel="stylesheet" type="text/css" href="../assets/uniform/css/uniform.default.css" />
       <link rel="stylesheet" type="text/css" href="../assets/gritter/css/jquery.gritter.css" />
    <style>
        .DisplayNone
        {
            display: none;
        }
    </style>
     

     <script>
         //_________________________ Document Ready_____________
         var CurrencyCode = '<%= Session["CurrencyCode"] %>';
         var CurrencySymbol = '<%= Session["CurrencySymbol"] %>';
         var CurrencyRate = '<%= Session["CurrencyRate"] %>';

         $(document).ready(function () {
             ViewAutoShipAllProduct('Multiple', '', '', '', '', '', '', '', '', '', '', '');
         });
         //___________________________ Product Bind _____________________

         function ViewAutoShipAllProduct(type, pdesc, pcode, cid, pid, pname, total_Quantity, mrp, dp, imgpath, Catname, totalCost) {

             var AutoShipProduct = {}
             AutoShipProduct.type = type;
             AutoShipProduct.pdesc = pdesc;
             AutoShipProduct.pcode = pcode;
             AutoShipProduct.cid = cid;
             AutoShipProduct.pid = pid;
             AutoShipProduct.pname = pname;
             AutoShipProduct.total_Quantity = total_Quantity;
             AutoShipProduct.mrp = mrp;
             AutoShipProduct.dp = dp;
             AutoShipProduct.imgpath = imgpath;
             AutoShipProduct.Catname = Catname;
             AutoShipProduct.totalCost = totalCost;
             $.ajax({
                 type: "POST",
                 url: "../BOA/getData.asmx/GetAutoProductList",
                 data: "{autoparam:" + JSON.stringify(AutoShipProduct) + " }",
                 contentType: "application/json; charset=utf-8",
                 dataType: "json",
                 success: BindAutoShipProductAll,
                 error: function (xhr, status, error) {
                     $('html, body').animate({ scrollTop: 0 }, '0.2');
                     $('#errorDiv').show();
                     $('#errorDiv').removeClass().addClass('alert alert-error');
                     $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Error , </strong>There are some technical error. Please Try Again.");
                 }
             });
         }

        function BindAutoShipProductAll(AutoshilpAllRes) {
             var table = '<div class="row product-list">';
             var jsonData = AutoshilpAllRes.d;
             for (var iCount = 0; iCount < jsonData.length; iCount++) {
                 var tableRow  = '' ;
                 if (iCount % 3 == 0) {
                     tableRow += '</div>';
                     tableRow += '<div class="row product-list">';
                 }
                 else { }
                 tableRow += '<div class="span4"><section class="panel"><div class="pro-img-box"><img src="../' + jsonData[iCount].ImgPath + '" alt=""><a href="javascript:;"     onclick="AddproductCart(' + jsonData[iCount].pid + ')" class="adtocart"><i class=" icon-shopping-cart" ></i></a></div><div class="panel-body text-center"><h4><a href="./ASProductViewList_files/ASProductViewList.html" class="pro-title">' + jsonData[iCount].pName + '</a></h4><p class="price"> M.R.P. ' + CurrencySymbol + ' ' + (jsonData[iCount].mrp * CurrencyRate).toFixed(2) + ' ' + CurrencyCode + '   </p></div></section></div> ';
                 table += tableRow;
                 
             }
           
             $('#ProductList').html(table);
         }

     </script>

     <script>
         //_________________________________   Product Add Into Cart  _______________

         function AddproductCart(productid) {
             $('#CartDiv').removeClass('hidden');
             SelectedPcode = productid;
             var Product = {};
             Product.pid = SelectedPcode;
             Product.total_Quantity = 1;
             $.ajax({
                 type: "POST",
                 url: "../BOA/getData.asmx/BindAdminCart",
                 data: "{proParam:" + JSON.stringify(Product) + " }",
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
             for (var iCount = 0; iCount < jsonData.length; iCount++) {
                 var row = '<tr id=' + jsonData[iCount].pCode + '>';
                 row += '<td><div class=""><div class="thumbnail"><div class="item"><a class="fancybox-button" data-rel="fancybox-button"   title="' + jsonData[iCount].pName + '"    href="../' + jsonData[iCount].ImgPath + '"><div class="zoom"><img  src="../' + jsonData[iCount].ImgPath + '" alt="Photo"><div class="zoom-icon"></div></div></a></div></div></div>       </td>';
                 row += '<td class="hidden-phone">' + jsonData[iCount].pCode + ' <span class="hidden-desktop hidden-tablet"><strong> - </strong> ' + jsonData[iCount].pCode + '</td>';
                 row += '<td>' + jsonData[iCount].pName + '</td>';
                 row += '<td>' + (jsonData[iCount].mrp * CurrencyRate).toFixed(2) + '</td>';
                 row += '<td>' + (jsonData[iCount].dp * CurrencyRate).toFixed(2) + '  <span class="hidden-desktop hidden-tablet">on ' + jsonData[iCount].dp + '</span></td>';
                 row += '<td class="hidden-phone hidden" >' + jsonData[iCount].pid + '</td>';
                 row += '<td class="hidden-phone">' + jsonData[iCount].total_Quantity + '</td>';

                 row += '<td > ' + (jsonData[iCount].totalAmount * CurrencyRate).toFixed(2) + '</span></td>';
                 row += '<td><a class="hidden" href="" style="text-decoration:none;"><i class="icon-ok"></i><span class="hidden-phone hidden"> Save</span> </a> <a class="hidden" href="" style="text-decoration:none;  "><i class="icon-pencil"></i><span class="hidden-phone" hidden> Edit</span> </a> <span class="hidden"> | </span><a href="#" id="RemoveRowCart"  style="text-decoration:none;"><i class="icon-remove"></i><span class="hidden-phone"> Remove</span> </a></td>';
                 row += '</tr>';
                 table += row;
                 GenPopUp(jsonData[0].ImgPath, jsonData[0].pDesc, jsonData[0].pName, 'Category', jsonData[0].mrp, jsonData[0].dp);
             }
             $(table).appendTo($("#RepMsg"));
         }

         //______________________________ Remove Product From [ Cart ] ____________

         $('#RemoveRowCart').live('click', function () {
             $(this).parent().parent().remove();
         });

         //__________________   Popup __________________
         function GenPopUp(productPic , discription , Name , category , mrp , dp )
         {
         $.gritter.add({
             // (string | mandatory) the heading of the notification
             title: Name,
             // (string | mandatory) the text inside the notification
              text: 'this product  successfully added in your cart . <br/><strong><u>M.R.P.</u> :  ' + CurrencySymbol + ' ' + (mrp * CurrencyRate).toFixed(2) + ' ' + CurrencyCode + '  </strong></br/><strong><u>Distributor Price.</u> :  ' + CurrencySymbol + ' ' + (dp * CurrencyRate).toFixed(2) + ' ' + CurrencyCode + ' </strong></br/> <a href="#" onclick="send()" >Checkout</a>',

             // (string | optional) the image to display on the left

             image: '../'+productPic,
             // (bool | optional) if you want it to fade out on its own or just sit there
             sticky: false,
             // (int | optional) the time you want it to be alive for before fading out
             time: ''
         });
         }


         //_________________________

         function printXml() {
           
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
                 for (var j = 5; j < cellLength - 2 ; j++) {
                     // get your cell info here
                     cellVal +=  ","+oCells.item(j).innerHTML;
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

    <!-- BEGIN PAGE -->
    <div id="main-content">
        <!-- BEGIN PAGE CONTAINER-->
        <div class="container-fluid">
            <!-- BEGIN PAGE HEADER-->
            <div class="row-fluid">
                <div class="span12">
                    <h3 class="page-title">
                       Autoship Product <small>Autoship product details</small>
                    </h3>
                    <ul class="breadcrumb">
                        <li><a href="Default.aspx"><i class="icon-home"></i></a><span class="divider">&nbsp;</span> </li>
                        <li><a href="#">Repurchase</a><span class="divider">&nbsp;</span></li>
                        <li><a href="AutoShipProductList.aspx">Autoship</a><span class="divider-last">&nbsp;</span></li>
                        <li class="pull-right search-wrap">
                            <form class="hidden-phone" action="MemberSearch.aspx" method="get">
                            <div class="search-input-area">
                                <input id="Quick_member_Serch" class="search-query" type="text" placeholder="Quick Member Search">
                                <i class="icon-search" id="btn_QuickMemberSearch"></i>
                            </div>
                            </form>
                        </li>
                    </ul>
                    <!-- END PAGE TITLE & BREADCRUMB-->
                </div>
            </div>
            <!-- END PAGE HEADER-->
            <!--Enter Evoucher -->
            <div id="errorDiv">
            </div>
            <div id="errorT" runat="server">
            </div>

     
                    <%--Shoping Cart Start--%>
           <div class="row-fluid">
                        <div class="span12">
                            <!-- BEGIN RECENT ORDERS PORTLET-->
                            <div class="widget hidden" id="CartDiv">
                                <div class="widget-title">
                                    <h4><i class="icon-shopping-cart"></i> Product List</h4>
                                        <span class="tools">
                                        <a href="javascript:;" class="icon-chevron-up"></a>
                                        <a href="javascript:;" class="icon-remove"></a>
                                        </span>
                                </div>
                                <div class="widget-body"  >
                             
                                    <table  class="table table-striped table-bordered table-advance table-hover"  id="example" >
                                          <thead>
                                        <tr>
                                            <th style="width:5%;"> </th>
                                           <th><span class="hidden-phone"><i class="icon-user"></i></span>Name</th>
                                            <th class="hidden-phone"><span class="hidden-phone"><i class="icon-key"></i></span> Code </th>
                                           <th><span class="hidden-phone"><i class="icon-money"></i></span>M.R.P (<%= Session["CurrencySymbol"]%>)</th>
                                          <th><span class="hidden-phone"><i class="icon-money"></i></span><span class="hidden-desktop hidden-tablet">D.P</span> <span class="hidden-phone">Distributor Price (<%= Session["CurrencySymbol"]%>)</span></th>
                                           <th class="hidden-phone" ><span class="hidden-phone"><i class="icon-list-ol"></i></span>Quantity</th>
                                            <th><span class="hidden-phone"><i class="icon-money"></i></span>Amount (<%= Session["CurrencySymbol"]%>)</th>
                                            <th></th>
                                        </tr>
                                        </thead>
           
                                        <tbody  id="RepMsg" >
                                            
                                        </tbody>
                                    </table>
                                    <div class="space7"></div>
                                    <div class="clearfix">
                               <a href="#" class="btn btn-mini pull-right" type="button" id="btnPost" value="Checkout" onclick="send()"  >Checkout</a>
                                 
                                    </div>
                                </div>
                            </div>
                            <!-- END RECENT ORDERS PORTLET-->
                        </div>

					</div>
           <%--Shoping Cart End--%>
           <!-- Product CONTENT -->
          <div class="row-fluid"> 
               <div class="span12">
                  <div class="widget">
                               
                    <div class="body">
                              <%--  <div class="row">--%>
                  
                  <div class="span12">
                      <!--<section class="panel">
                          <div class="panel-body">
                              <div class="pro-sort">
                                  <label class="pro-lab">Sort By</label>
                                  <select class="styled hasCustomSelect" style="-webkit-appearance: menulist-button; width: 133px; position: absolute; opacity: 0; height: 39px; font-size: 12px;">
                                      <option>Default Sorting</option>
                                      <option>Popularity</option>
                                      <option>Average Rating</option>
                                      <option>Newness</option>
                                      <option>Price Low to High</option>
                                      <option>Price High to Low</option>
                                  </select><span class="customSelect styled" style="display: inline-block;"><span class="customSelectInner" style="width: 111px; display: inline-block;">Default Sorting</span></span>
                              </div>
                              <div class="pro-sort">
                                  <label class="pro-lab">Show</label>
                                  <select class="styled hasCustomSelect" style="-webkit-appearance: menulist-button; width: 122px; position: absolute; opacity: 0; height: 39px; font-size: 12px;">
                                      <option>Result Per Page</option>
                                      <option>2 Per Page</option>
                                      <option>4 Per Page</option>
                                      <option>6 Per Page</option>
                                      <option>8 Per Page</option>
                                      <option>10 Per Page</option>
                                  </select><span class="customSelect styled" style="display: inline-block;"><span class="customSelectInner" style="width: 100px; display: inline-block;">Result Per Page</span></span>
                              </div>

                              <div class="pull-right">
                                  <ul class="pagination pagination-sm pro-page-list">

                                      <li><a href="./ASProductViewList_files/ASProductViewList.html">1</a></li>
                                      <li><a href="./ASProductViewList_files/ASProductViewList.html">2</a></li>
                                      <li><a href="./ASProductViewList_files/ASProductViewList.html">3</a></li>
                                      <li><a href="./ASProductViewList_files/ASProductViewList.html">»</a></li>
                                  </ul>
                              </div>
                          </div>
                      </section>-->

                      <div id="ProductList">
               <%--      <div class="row product-list">
                 <div class="span3"><section class="panel"><div class="pro-img-box"><img src="../ProductImages/2/AGRICULTURE-003.jpg" alt=""><a href="./ASProductViewList_files/ASProductViewList.html" class="adtocart"><i class=" icon-shopping-cart"></i></a></div><div class="panel-body text-center"><h4><a href="./ASProductViewList_files/ASProductViewList.html" class="pro-title">Leopard Shirt Dress</a></h4><p class="price">$300.00</p></div></section></div> 
                 <div class="span3"><section class="panel"><div class="pro-img-box"><img src="../ProductImages/2/AGRICULTURE-003.jpg" alt=""><a href="./ASProductViewList_files/ASProductViewList.html" class="adtocart"><i class=" icon-shopping-cart"></i></a></div><div class="panel-body text-center"><h4><a href="./ASProductViewList_files/ASProductViewList.html" class="pro-title">Leopard Shirt Dress</a></h4><p class="price">$300.00</p></div></section></div> 
                 <div class="span3"><section class="panel"><div class="pro-img-box"><img src="../ProductImages/2/AGRICULTURE-003.jpg" alt=""><a href="./ASProductViewList_files/ASProductViewList.html" class="adtocart"><i class=" icon-shopping-cart"></i></a></div><div class="panel-body text-center"><h4><a href="./ASProductViewList_files/ASProductViewList.html" class="pro-title">Leopard Shirt Dress</a></h4><p class="price">$300.00</p></div></section></div> 
                 <div class="span3"><section class="panel"><div class="pro-img-box"><img src="../ProductImages/2/AGRICULTURE-003.jpg" alt=""><a href="./ASProductViewList_files/ASProductViewList.html" class="adtocart"><i class=" icon-shopping-cart"></i></a></div><div class="panel-body text-center"><h4><a href="./ASProductViewList_files/ASProductViewList.html" class="pro-title">Leopard Shirt Dress</a></h4><p class="price">$300.00</p></div></section></div> 
               </div>
                 <div class="row product-list">
                 <div class="span3"><section class="panel"><div class="pro-img-box"><img src="../ProductImages/2/AGRICULTURE-003.jpg" alt=""><a href="./ASProductViewList_files/ASProductViewList.html" class="adtocart"><i class=" icon-shopping-cart"></i></a></div><div class="panel-body text-center"><h4><a href="./ASProductViewList_files/ASProductViewList.html" class="pro-title">Leopard Shirt Dress</a></h4><p class="price">$300.00</p></div></section></div> 
                 <div class="span3"><section class="panel"><div class="pro-img-box"><img src="../ProductImages/2/AGRICULTURE-003.jpg" alt=""><a href="./ASProductViewList_files/ASProductViewList.html" class="adtocart"><i class=" icon-shopping-cart"></i></a></div><div class="panel-body text-center"><h4><a href="./ASProductViewList_files/ASProductViewList.html" class="pro-title">Leopard Shirt Dress</a></h4><p class="price">$300.00</p></div></section></div> 
                 <div class="span3"><section class="panel"><div class="pro-img-box"><img src="../ProductImages/2/AGRICULTURE-003.jpg" alt=""><a href="./ASProductViewList_files/ASProductViewList.html" class="adtocart"><i class=" icon-shopping-cart"></i></a></div><div class="panel-body text-center"><h4><a href="./ASProductViewList_files/ASProductViewList.html" class="pro-title">Leopard Shirt Dress</a></h4><p class="price">$300.00</p></div></section></div> 
                 <div class="span3"><section class="panel"><div class="pro-img-box"><img src="../ProductImages/2/AGRICULTURE-003.jpg" alt=""><a href="./ASProductViewList_files/ASProductViewList.html" class="adtocart"><i class=" icon-shopping-cart"></i></a></div><div class="panel-body text-center"><h4><a href="./ASProductViewList_files/ASProductViewList.html" class="pro-title">Leopard Shirt Dress</a></h4><p class="price">$300.00</p></div></section></div> 
               </div>--%>
                      </div>
                  </div>

           <%--   </div>--%>
                            </div>
                 </div>
               </div>
           </div> 
            <!-- END Product CONTENT --> 
        </div>
        <!-- END PAGE -->
        <!-- END FOOTER -->
        <!-- BEGIN JAVASCRIPTS -->
        <!-- Load javascripts at bottom, this will reduce page load time -->
        <!-- PAGE SPECIFIC JS ENDS -->
     
             <script type="text/javascript" src="../assets/data-tables/jquery.dataTables.js"></script>
    <script type="text/javascript" src="../assets/data-tables/DT_bootstrap.js"></script>
        <script type="text/javascript" src="../assets/uniform/jquery.uniform.min.js"></script>
        <script type="text/javascript" src="../assets/fancybox/source/jquery.fancybox.pack.js"></script>
          <script type="text/javascript" src="../assets/gritter/js/jquery.gritter.js"></script>
        <script src="../js/scripts.js"></script>
        <!-- END JAVASCRIPTS -->
    </div>
</asp:Content>
