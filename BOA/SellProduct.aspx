<%@ Page Title="" Language="C#" MasterPageFile="~/BOA/adminDynamic.master" MaintainScrollPositionOnPostback="true" AutoEventWireup="true" CodeFile="SellProduct.aspx.cs" Inherits="BOASell_product" %>
<%@ Register Src="~/BOA/UserControl/DistributorDetails.ascx" TagPrefix="UserControl" TagName="Distributor" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server">
     <link rel="stylesheet" href="../assets/data-tables/DT_bootstrap.css" />
    <link href="../assets/fancybox/source/jquery.fancybox.css" rel="stylesheet">
    <script src="../assets/chosen-bootstrap/chosen/chosen.jquery.min.js" type="text/javascript"></script>
    <link rel="stylesheet" type="text/css" href="../assets/chosen-bootstrap/chosen/chosen.css" />
    <link rel="stylesheet" type="text/css" href="../assets/uniform/css/uniform.default.css" />
    <style>
        .DisplayNone
        {
            display: none;
        }
    </style>
    <script>
        var CurrencyCode = '<%= Session["A_CurrencyCode"] %>';   
        var CurrencyRate = '<%= Session["A_CurrencyRate"] %>';
        var CurrencySymbol = '<%= Session["A_CurrencySymbol"] %>';
        function printXml() {
            var xml = '<?xml version="1.0" encoding="UTF-8"?><Root><Classes>';
            var tritem = document.getElementById("example").getElementsByTagName("tr");
            for (i = 0; i < tritem.length; i++) {
                var celldata = tritem[i];
                if (celldata.cells.length > 0) {
                    xml += "<Class name='" + celldata.cells[0].textContent + "'>\n";
                    for (var m = 1; m < celldata.cells.length; ++m) {
                        xml += "\t<data>" + celldata.cells[m].textContent + "</data>\n";
                    }
                    xml += "</Class >\n";
                }
            }
            xml += '</Classes></Root>';

            //window.alert(xml);
            //here you can rewrite the xmlstring to a new document
            //or use the hide control to store the xml text, call the text in code behind.
            //also, you can call ajax to excuet codebehind and sava the xml file
            // window.open('data:text/xml,' + xml);
  
          
            window.location = "RepurchaseCheckout.aspx";
        }

        //________________________ Document Ready

        $(document).ready(function () { 
            GetCategoryList(0);
        });
        //______________   Bind Category List ________________

        function GetCategoryList(categoryid) {
      
            var _Category = {};
            _Category.categoryid = categoryid;
            $.ajax({
                type: "POST",
                url: "getData.asmx/GetCategory",
                data: "{category:" + JSON.stringify(_Category) + " }",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: BuildCategoryDropDownList,
                error: function (xhr, status, error) {
                    $('html, body').animate({ scrollTop: 0 }, '0.2');
                    $('#errorDiv').show();
                    $('#errorDiv').removeClass().addClass('alert alert-error');
                    $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Error , </strong>There are some technical error. Please Try Again2.");
                }

            });
        }
        function BuildCategoryDropDownList(result) {
            var JoinCtr = 0;
            var RechargeCtr = 0;
            var table = '<option  value="0" >  Select Category  </option>';
            var jsonData = result.d;
            for (var iCount = 0; iCount < jsonData.length; iCount++) {
                table += '<option value=' + jsonData[iCount].categoryid + '>' + jsonData[iCount].catname + '</option>';
            }
            $('#Ddl_Category').html(table);
        }
        //______________________ Category  Dropdownlist Selected Index Changed _____________________

        function Ddl_Category_SelectedIndexChanged(value) {
            $('#Ddl_Pcode').html('<option value=0>Loading...</option>');
                var _Category = {};
                _Category.categoryid = value;
                $.ajax({
                    type: "POST",
                    url: "getData.asmx/GetProductCode",
                    data: "{category:" + JSON.stringify(_Category) + " }",
                    contentType: "application/json; charset=utf-8",
                    dataType: "json",
                    success: BuildProductCodeDropDownList,
                    error: function (xhr, status, error) {
                        $('html, body').animate({ scrollTop: 0 }, '0.2');
                        $('#errorDiv').show();
                        $('#errorDiv').removeClass().addClass('alert alert-error');
                        $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Error , </strong>There are some technical error. Please Try Again2.");
                    }
                });
        }
        function BuildProductCodeDropDownList(PcodeResult) {
            $('#Ddl_Pcode').html('');
            var JoinCtr = 0;
            var RechargeCtr = 0;
            var table = '<option  value="0" >  Select Product Code  </option>';
            var jsonData = PcodeResult.d;
            if (jsonData.length > 0) {
                $('#Ddl_Pcode').removeAttr("disabled");
                for (var iCount = 0; iCount < jsonData.length; iCount++) {
                    table += '<option value=' + jsonData[iCount].pid + '>' + jsonData[iCount].pCode + '</option>';
                }
            }
            else {
                $('#Ddl_Pcode').html('');
                $('#Ddl_Pcode').attr("disabled","disabled");
                table = '<option  value="0" >  Not Found  </option>';
            }
            $('#Ddl_Pcode').html(table);
        }
        //______________________ ProductCode  Dropdownlist Selected Index Changed _____________________
        function Ddl_ProductCode_SelectedIndexChanged(procode_Value) {
            var Product = {};
            Product.pid = procode_Value;
            $.ajax({
                type: "POST",
                url: "getData.asmx/ProductList",
                data: "{proParam:" + JSON.stringify(Product) + " }",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: BindProductLabel,
                error: function (xhr, status, error) {
                    $('html, body').animate({ scrollTop: 0 }, '0.2');
                    $('#errorDiv').show();
                    $('#errorDiv').removeClass().addClass('alert alert-error');
                    $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Error , </strong>There are some technical error. Please Try Again2.");
                }

            });
        }

        function BindProductLabel(productResult) {
            $('#ManageProductBox').removeClass("hidden");
            var jsonData = productResult.d;
            for (var iCount = 0; iCount < jsonData.length; iCount++) {
                $('#lblProductName').html(jsonData[iCount].pName);
                $('#lblDistributorPrice').html(CurrencySymbol + " " + (parseFloat(jsonData[iCount].dp) * parseFloat(CurrencyRate)).toFixed(2) + " " + CurrencyCode);
                $('#lblPV').html(CurrencySymbol + " " + (parseFloat(jsonData[iCount].bv) * parseFloat(CurrencyRate)).toFixed(2) + " " + CurrencyCode);
                $('#lblmrp').html(CurrencySymbol+" " + (parseFloat(jsonData[iCount].mrp)* parseFloat(CurrencyRate)).toFixed(2) + " "+CurrencyCode);
                $('#lblretailprofit').html(CurrencySymbol + " " + (parseFloat(jsonData[iCount].netprofit) * parseFloat(CurrencyRate)).toFixed(2) + " " + CurrencyCode);
                small_productImg.src = '../' + jsonData[0].ImgPath;
                $("a#Large_productImg").attr('href', '../' + jsonData[0].ImgPath);
                $("#<%=txtdiscription.ClientID%>").val(jsonData[0].pDesc);
            }
        }

        //_________________________________   Product Add Into Cart
        var SelectedPcode = 0;
        function AddproductCart() {
            $('#CartDiv').removeClass('hidden');
              SelectedPcode = $('#Ddl_Pcode').val();
            var Product = {};
            Product.pid = SelectedPcode;
            Product.total_Quantity = $("#<%=txtproductQty.ClientID%>").val();
            $.ajax({
                type: "POST",
                url: "getData.asmx/BindAdminCart",
                data: "{proParam:" + JSON.stringify(Product) + " }",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: BindCart,
                error: function (xhr, status, error) {
                    $('html, body').animate({ scrollTop: 0 }, '0.2');
                    $('#errorDiv').show();
                    $('#errorDiv').removeClass().addClass('alert alert-error');
                    $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Error , </strong>There are some technical error. Please Try Again2.");
                }

            });
        }
        function ErrorShow(msg) {
            $("#Cart_error").removeClass().addClass(' alert alert-error');
            $("#Cart_error").html('<button class="close" data-dismiss="alert">×</button> <strong>Reqired !</strong>  '+msg);
        }
        function ErrorHide() {
            $("#Cart_error").removeClass();
            $("#Cart_error").html('');
        }
        //______________________________  Bind Product [Cart Table ] ___________________
        var totalMrpAllProduct = 0;
        var totaldpAllProduct = 0;
        var totaldpAllProduct = 0;
        var Grandtotal = 0;
        function BindCart(CartResult) {
            var table = '';
            var jsonData = CartResult.d;
                        if (jsonData.length <= 0)
                        { ErrorShow('Plese Enter Quantity'); }
                        else {ErrorHide();}
            for (var iCount = 0; iCount < jsonData.length; iCount++) {
                var row = '<tr id=' + jsonData[iCount].pCode + '>';
                row += '<td class="hidden-phone"><div class=""><div class="thumbnail"><div class="item"><a class="fancybox-button" data-rel="fancybox-button"   title="' + jsonData[iCount].pName + '"    href="../' + jsonData[iCount].ImgPath + '"><div class="zoom"><img  src="../' + jsonData[iCount].ImgPath + '" alt="Photo"><div class="zoom-icon"></div></div></a></div></div></div>       </td>';
                row += '<td>' + jsonData[iCount].pCode + ' <span class="hidden-desktop hidden-tablet"><strong> - </strong> ' + jsonData[iCount].pCode + '</td>';
                row += '<td class="hidden-phone">' + jsonData[iCount].pName + '</td>';
                row += '<td>' + (parseFloat(jsonData[iCount].mrp) * parseFloat(CurrencyRate)).toFixed(2) + '</td>';
                row += '<td>' + (parseFloat(jsonData[iCount].dp) * parseFloat(CurrencyRate)).toFixed(2) + '  <span class="hidden-desktop hidden-tablet">on ' + (parseFloat(jsonData[iCount].dp) * parseFloat(CurrencyRate)).toFixed(2) + '</span></td>';
                row += '<td class="hidden-phone hidden" >' + jsonData[iCount].pid + '</td>';
                row += '<td class="hidden-phone" >' + jsonData[iCount].total_Quantity + '</td>';
                row += '<td class="hidden-phone"> ' + (parseFloat(jsonData[iCount].totalAmount) * parseFloat(CurrencyRate)).toFixed(2) + '</span></td>';
                row += '<td> <a href="#" id="RemoveRowCart" Onclick="remvoeRow(' + jsonData[iCount].pid + ' , ' + jsonData[iCount].total_Quantity + ');" style="text-decoration:none;"><i class="icon-remove"></i><span class="hidden-phone"> Remove</span> </a></td>';
                row += '</tr>';
                table += row;
                totalMrpAllProduct = (parseFloat(totalMrpAllProduct) +( parseFloat(jsonData[iCount].totalAmount) * parseFloat(CurrencyRate) ) );
            }
           
            $(table).appendTo($("#RepMsg"));
            $("#sp_TotalAmount").html(parseFloat(totalMrpAllProduct).toFixed(2));
            $("#sp_discount").html("0.00");
            $("#sp_gt").html(parseFloat(totalMrpAllProduct).toFixed(2));
            $("#sp_vat").html("0.00");
            var rows = document.getElementById('example').getElementsByTagName('tbody')[0].getElementsByTagName('tr').length;
            if (rows <= 0) 
            {
                $("#CartDiv").removeClass().addClass("widget hidden");
                $("#Cart_error").removeClass().addClass(' alert alert-error') ;
                $("#Cart_error").html('<button class="close" data-dismiss="alert">×</button> <strong>Reqired !</strong>  Please Enetr Product Quantity.');
            }
            else {
                $("#Cart_error").removeClass();
                $("#Cart_error").html('');
                $("#CartDiv").removeClass().addClass("widget");
            }
                
        }

        //______________________________ Remove Product From [ Cart ] ____________

      var remove_Quantity = 0 ;
      function remvoeRow(rem_pid, Quantity) {

          remove_Quantity = Quantity;
            $('#RemoveRowCart').live('click', function () {
                $(this).parent().parent().remove();
            });
            GetDetailsRemove(rem_pid ,  Quantity);

            var rows = document.getElementById('example').getElementsByTagName('tbody')[0].getElementsByTagName('tr').length;
        
            if (rows <= 1) {
                $("#CartDiv").removeClass().addClass("widget hidden");
                $("#Cart_error").removeClass().addClass(' alert alert-info');
                $("#Cart_error").html('<button class="close" data-dismiss="alert">×</button> <strong>Warning !</strong>  Your Cart is Empaty.');
            }
            else {
                $("#Cart_error").removeClass();
                $("#Cart_error").html('');
                $("#CartDiv").removeClass().addClass("widget");
            }
                
        }

        //______________________________ Get Data for Remove product to Cart ____________

        function GetDetailsRemove(pid , Quantity) {
            var Product = {};
            Product.pid = pid;
            Product.total_Quantity = Quantity;
            $.ajax({
                type: "POST",
                url: "getData.asmx/BindAdminCart",
                data: "{proParam:" + JSON.stringify(Product) + " }",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: DetailsRes,
                error: function (xhr, status, error) {
                    $('html, body').animate({ scrollTop: 0 }, '0.2');
                    $('#errorDiv').show();
                    $('#errorDiv').removeClass().addClass('alert alert-error');
                    $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Error , </strong>There are some technical error. Please Try Again.");
                }

            });
        }
        function DetailsRes(dt_result) {
            var jsonData = dt_result.d;
            var mrp = jsonData[0].mrp;
            var dp = jsonData[0].dp;
            var DeductMrp = parseFloat(jsonData[0].totalAmount)
            totalMrpAllProduct = parseFloat(totalMrpAllProduct) - parseFloat(DeductMrp);
            $("#sp_TotalAmount").html((parseFloat(totalMrpAllProduct) * parseFloat(CurrencyRate)).toFixed(2));
            $("#sp_discount").html(0.00);
            $("#sp_gt").html((parseFloat(totalMrpAllProduct) * parseFloat(CurrencyRate)).toFixed(2));
            $("# sp_vat").html(0.00);
        }

    </script>
    <script>
        //____________________ Enter only Numeric_______________________

        var specialKeys = new Array();
        specialKeys.push(8); //Backspace
        function IsNumeric(e) {
            var keyCode = e.which ? e.which : e.keyCode
            var ret = ((keyCode >= 48 && keyCode <= 57) || specialKeys.indexOf(keyCode) != -1);
            document.getElementById("span_id_ifsccode").style.display = ret ? "none" : "inline";
            return ret;
        }
        function Reset() {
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
                            .attr("action", "Checkout.aspx")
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
                        Sell Product <small>Sell product</small>
                    </h3>
                    <ul class="breadcrumb">
                        <li><a href="Default.aspx"><i class="icon-home"></i></a><span class="divider">&nbsp;</span> </li>
                        <li><a href="#">Product Manager</a><span class="divider">&nbsp;</span></li>
                        <li><a href="SellProduct.aspx">Sell Product</a><span class="divider-last">&nbsp;</span></li>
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
             
             <UserControl:Distributor ID="DistributorDetails1" runat="server" />
          <div class="row-fluid">
                <div class="span12">
                    <div class="widget">
                        <div class="widget-title">
                            <h4>
                                <i class="icon-edit"></i>Product Category</h4>
                            <span class="tools"><a href="javascript:;" id="A2" class="icon-chevron-down"></a></span>
                        </div>
                        <div class="widget-body" id="Div4">
                            <div class="widget-body  form-horizontal">
                                <div class="span6">
                                    <div class="control-group">
                                        <label class="control-label">
                                            Category</label>
                                        <div class="controls">
                                            <select class="span8" id="Ddl_Category" onchange="Ddl_Category_SelectedIndexChanged(this.value);"  tabindex="1">
                                            </select>
                                        </div>
                                    </div>           
                                </div>
                                <div class="span6">
                                    <div id="div8" class="control-group">
                                          <label class="control-label">
                                            Product Code</label>
                                        <div class="controls">
                                            <select class="span8" id="Ddl_Pcode" onchange="Ddl_ProductCode_SelectedIndexChanged(this.value);" disabled="disabled" tabindex="1">
                                             <option  value="0" >  Select Category Code  </option>
                                            </select>
                                     
                                        </div>
                                    </div>
                                </div>
                                 
                                <br clear="all">
                                 
                            </div>
                        </div>
                    </div>
                </div>
                <!-- END Enter Evoucher -->
                <br clear="all">
                <div id="Div13" runat="server">
                </div>
                <div id="Div14">
                </div>
                <!-- Deposit In Account CONTENT -->
               
                 
                <!-- END Deposit In Account CONTENT -->
                <%--Success Div Begin--%>
                <%--  Success Div End--%>
            </div>
            <div class="row-fluid">
                <div class="span12">
                    <div class="widget">
                        <div class="widget-title">
                            <h4>
                                <i class="icon-edit"></i>Product Details</h4>
                            <span class="tools"><a href="javascript:;" id="A1" class="icon-chevron-down"></a></span>
                        </div>
                        <div class="widget-body hidden" id="ManageProductBox">
                            <div class="widget-body  form-horizontal">
                                <div class="span6">
                                 
                                  <div  class="control-group">
                                        <label class="control-label">
                                            Product Name</label>    
                                        <div class="controls input-icon">
                                         
                                            <p id="lblProductName">
                                              </p>
                                        </div>
                                    </div>
                                    <div id="div_border_accno" class="control-group">
                                        <label class="control-label">
                                            M.R.P.</label>
                                        <div class="controls">
                                     <p id="lblmrp">
                                              </p>
                                        </div>
                                    </div>
                                       <div id="div1" class="control-group hidden">
                                        <label class="control-label">
                                           Retail Profit</label>
                                        <div class="controls">
                                          <p id="lblretailprofit">
                                              </p>
                                        </div>
                                    </div>
                                      <div  class="control-group hidden">
                                        <label class="control-label">
                                        Billing Quantity</label>
                                        <div class="controls">
                                          <p id="lblbillquantity">
                                              </p>
                                        </div>
                                    </div>
                                     <div id="div5" class="control-group">
                                        <label class="control-label ">
                                            Product Quantity</label>
                                        <div class="controls input-icon">
                                            <input type="text" class="span8" value="0" runat="server" id="txtproductQty" onkeypress="return IsNumeric(event);" ondrop="return false;" onpaste="return false;" tabindex="3" />
                                            <span id="span_id_ifsccode" data-original-title="IFSC Code : - (XXXX#######) ||  ALPS1234567" class="tooltips"><i id="icon_id_ifsccode"></i></span>
                                        </div>
                                    </div>
                                    <div class="control-group">
                                        <label class="control-label">
                                            Product Image</label>
                                        <div class="controls">
                                            <div class="span3  hidden-phone">
                                                <div class="thumbnail">
                                                    <div class="item">
                                                        <a class="fancybox-button" data-rel="fancybox-button" title="Product Image" id="Large_productImg" href="../ProductImages/Default.jpg">
                                                            <div class="zoom">
                                                                <img id="small_productImg"   alt="Photo">
                                                                <div class="zoom-icon">
                                                                </div>
                                                            </div>
                                                        </a>
                                                    </div>
                                                </div>
                                            </div>
                                          
                                        </div>
                                    </div>
                                   
                                </div>
                                <div class="span6">
                                     
                                    
                                    <div  class="control-group">
                                        <label class="control-label">
                                             </label>
                                        <div class="controls">
                                          <p id="unknown">
                                            
                                            </p>
                                        </div>
                                    </div>
                                    <div id="div_border_ahn" class="control-group">
                                        <label class="control-label">
                                            Distributor Price</label>
                                        <div class="controls">
                                            <p id="lblDistributorPrice">
                                            
                                            </p>
                                        </div>
                                    </div>
                                       <div id="div2" class="control-group hidden">
                                        <label class="control-label">
                                            PV</label>
                                        <div class="controls">
                                           <span id="lblPV">
                                            </span>
                                        </div>
                                    </div>
                                      <div  class="control-group hidden">
                                        <label class="control-label">
                                            Reorder Level</label>
                                        <div class="controls">
                                        <p id="lblReorderLevel">
                                            
                                            </p>
                                        </div>
                                    </div>
                                     <div id="div3" class="control-group">
                                        <label class="control-label">
                                            Commision</label>
                                        <div class="controls ">
                                           £<p id="lblCommision">
                                            
                                            </p>
                                        </div>
                                    </div>
                                     
                                    <div id="div_border_add" class="control-group">
                                        <label class="control-label">
                                            Description</label>
                                        <div class="controls input-icon">
                                            <textarea class="span8 " rows="3" runat="server" id="txtdiscription" tabindex="8"></textarea>
                                        </div>
                                    </div>
                                </div>
                                <div class="span12 center" align="center">
                                           <button class="btn btn-inverse" runat="server" type="button" id="btn_add" onclick="AddproductCart();">
                                        <i class="icon-shopping-cart icon-white"></i>Add Product</button>
                                    <button class="btn btn-info hidden" type="button" id="btn_update"  onclick="send();" tabindex="10">
                                        <i class="icon-refresh icon-white" ></i>Checkout</button>
                                    <button class="btn btn-danger" runat="server" type="reset" id="btn_reset" onclick="Reset();">
                                        <i class="icon-remove icon-white"></i>Cancel</button>
                                </div>
                                <br clear="all">
                                <p align="center" id="progressbar">
                                </p>
                                <p align="center">
                                </p>
                            </div>
                        </div>
                    </div>
                </div>
                
                <!-- END Enter Evoucher -->
                <br clear="all">
                <div id="error_Div2" runat="server">
                </div>
                <div id="error_bal">
                </div>
                <!-- Deposit In Account CONTENT -->
               
                 
                <!-- END Deposit In Account CONTENT -->
                <%--Success Div Begin--%>
                <%--  Success Div End--%>
            </div>
            <%--Error Message Start--%>
            <div class="" id="Cart_error">
          
                                    </div>
            <%--Error Message End--%>
            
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
                                            <th><span class="hidden-phone "><i class="icon-user"></i></span> Code </th>
                                            <th><span class="hidden-phone "><i class="icon-box"> </i></span> Name </th>
                                            <th><span class="hidden-phone "><i class="icon-money"> </i></span> M.R.P ( <%= Session["A_CurrencySymbol"] %>)</th>
                                            <th><span class="hidden-phone "><i class="icon-cart"> </i></span> Distributor Price( <%= Session["A_CurrencySymbol"] %>) </th>
                                            <th class="hidden-phone "><span class="hidden-phone "><i class="icon-tags"> </i> </span>Quantity </th>
                                            <th><span class="hidden-phone "><i class="icon-money"> </i></span> Amount ( <%= Session["A_CurrencySymbol"] %>)</th>
                                            <th></th>
                                        </tr>
                                        </thead>
           
                                        <tbody  id="RepMsg" >
                                            
                                        </tbody>
                                    </table>
                                    <div class="space7"></div>
                                  
                                        <div class="row-fluid">
                                
                                <div class="span4 invoice-block pull-right">  
                                    <ul class="unstyled amounts">
                                        <li><strong>Sub - Total amount :</strong>  <%= Session["A_CurrencySymbol"] %> <span id="sp_TotalAmount" ></span> &nbsp; <%= Session["A_CurrencyCode"] %>  </li>
                                        <li><strong>Discount :</strong>  <%= Session["A_CurrencySymbol"] %> <span id="sp_discount" ></span>  &nbsp; <%= Session["A_CurrencyCode"] %> </li>
                                            <li><strong>VAT :</strong>  <%= Session["A_CurrencySymbol"] %> <span id="sp_vat" ></span> &nbsp; <%= Session["A_CurrencyCode"] %> </li>
                                        <li><strong>Grand Total :</strong>  <%= Session["A_CurrencySymbol"] %> <span id="sp_gt" ></span> &nbsp; <%= Session["A_CurrencyCode"] %> </li>
                                    </ul>
                                </div>
                                    <div class="space20"></div>
                                      <div class="clearfix text-right">
                                        <button class="btn btn-info" type="button" id="Button1" onclick="send();" tabindex="10">
                                        <i class="icon-refresh icon-white" ></i>Checkout</button>
       
                                 
                                    </div>
                            </div>
                                </div>
                            </div>
                            <!-- END RECENT ORDERS PORTLET-->
                        </div>

					</div>
           <%--Shoping Cart End--%>
            <div class="row-fluid hidden">
               <div class="span12">
                  <div class="widget">
                        <div class="widget-title">
                           <h4><i class="icon-edit"></i> Latest Blog</h4>
                           <span class="tools">
                           <a href="javascript:;" class="icon-chevron-up"></a>
                           <a href="javascript:;" class="icon-remove"></a>
                           </span>                    
                        </div>
                        <div class="widget-body" style="display: none;">
                            <!--begin blog post-->
                            <div class="row-fluid blog">
                                <div class="span2">
                                    <img src="../ProductImages/Default.jpg" alt="">
                                </div>
                                <div class="span8">
                                    <div class="date">
                                        <p class="day">02</p>
                                        <p class="month">Dec</p>
                                    </div>
                                    <h2>
                                        <a href="blog_details.html">Suspendisse et mauris nisi, in semper justo.</a>
                                    </h2>
                                    <p>
                                        By <a href="javascript:;">Vector Lab</a>
                                    </p>
                                    <p>
                                        Nam sed arcu non tellus fringilla fringilla ut vel ipsum. Aliquam ac magna metus. Nam
                                        sed arcu non tellus fringilla fringilla ut vel ipsum. Aliquam ac magna metus.
                                    </p>
                                    <ul>
                                        <li><a href="javascript:;"><i class="icon-comments-alt"></i> 55 Comments</a></li>
                                        <li><a href="javascript:;"><i class="icon-heart"></i> 342 Likes</a></li>
                                        <li><a href="javascript:;"><i class="icon-share"></i> 34 Shares</a></li>
                                    </ul>
                                   <a href="blog_details.html" class="btn btn-info">Continue Reading</a>
                                </div>
                            </div>
                            <hr>
                            <div class="row-fluid blog">
                                <div class="span2">
                                   <img src="../ProductImages/Default.jpg" alt="">
                                </div>
                                <div class="span8">
                                    <div class="date">
                                        <p class="day">02</p>
                                        <p class="month">Dec</p>
                                    </div>
                                    <h2>
                                        <a href="blog_details.html">Suspendisse et mauris nisi, in semper justo.</a>
                                    </h2>
                                    <p>
                                        By <a href="javascript:;">Vector Lab</a>
                                    </p>
                                    <p>
                                        Nam sed arcu non tellus fringilla fringilla ut vel ipsum. Aliquam ac magna metus. Nam
                                        sed arcu non tellus fringilla fringilla ut vel ipsum. Aliquam ac magna metus.
                                    </p>
                                    <ul>
                                        <li><a href="javascript:;"><i class="icon-comments-alt"></i> 55 Comments</a></li>
                                        <li><a href="javascript:;"><i class="icon-heart"></i> 342 Likes</a></li>
                                        <li><a href="javascript:;"><i class="icon-share"></i> 34 Shares</a></li>
                                    </ul>
                                    <a href="blog_details.html" class="btn btn-info">Continue Reading</a>
                                </div>
                            </div>
                            <hr>
                            <div class="row-fluid blog">
                                <div class="span2">
                                     <img src="../ProductImages/Default.jpg" alt="">
                                </div>
                                <div class="span8">
                                    <div class="date">
                                        <p class="day">02</p>
                                        <p class="month">Dec</p>
                                    </div>
                                    <h2>
                                        <a href="blog_details.html">Suspendisse et mauris nisi, in semper justo.</a>
                                    </h2>
                                    <p>
                                        By <a href="javascript:;">Vector Lab</a>
                                    </p>
                                    <p>
                                        Nam sed arcu non tellus fringilla fringilla ut vel ipsum. Aliquam ac magna metus. Nam
                                        sed arcu non tellus fringilla fringilla ut vel ipsum. Aliquam ac magna metus.
                                    </p>
                                    <ul>
                                        <li><a href="javascript:;"><i class="icon-comments-alt"></i> 55 Comments</a></li>
                                        <li><a href="javascript:;"><i class="icon-heart"></i> 342 Likes</a></li>
                                        <li><a href="javascript:;"><i class="icon-share"></i> 34 Shares</a></li>
                                    </ul>
                                    <a href="blog_details.html" class="btn btn-info">Continue Reading</a>
                                </div>
                            </div>
                            <hr>
                            <div class="row-fluid blog">
                                <div class="span2">
                                    <img src="../ProductImages/Default.jpg" alt="">
                                </div>
                                <div class="span8">
                                    <div class="date">
                                        <p class="day">02</p>
                                        <p class="month">Dec</p>
                                    </div>
                                    <h2>
                                        <a href="blog_details.html">Suspendisse et mauris nisi, in semper justo.</a>
                                    </h2>
                                    <p>
                                        By <a href="javascript:;">Vector Lab</a>
                                    </p>
                                    <p>
                                        Nam sed arcu non tellus fringilla fringilla ut vel ipsum. Aliquam ac magna metus. Nam
                                        sed arcu non tellus fringilla fringilla ut vel ipsum. Aliquam ac magna metus.
                                    </p>
                                    <ul>
                                        <li><a href="javascript:;"><i class="icon-comments-alt"></i> 55 Comments</a></li>
                                        <li><a href="javascript:;"><i class="icon-heart"></i> 342 Likes</a></li>
                                        <li><a href="javascript:;"><i class="icon-share"></i> 34 Shares</a></li>
                                    </ul>
                                    <a href="blog_details.html" class="btn btn-info">Continue Reading</a>
                                </div>
                            </div>
                            <hr>
                            <div class="row-fluid blog">
                                <div class="span2">
                                     <img src="../ProductImages/Default.jpg" alt="">
                                </div>
                                <div class="span8">
                                    <div class="date">
                                        <p class="day">02</p>
                                        <p class="month">Dec</p>
                                    </div>
                                    <h2>
                                        <a href="blog_details.html">Suspendisse et mauris nisi, in semper justo.</a>
                                    </h2>
                                    <p>
                                        By <a href="javascript:;">Vector Lab</a>
                                    </p>
                                    <p>
                                        Nam sed arcu non tellus fringilla fringilla ut vel ipsum. Aliquam ac magna metus. Nam
                                        sed arcu non tellus fringilla fringilla ut vel ipsum. Aliquam ac magna metus.
                                    </p>
                                    <ul>
                                        <li><a href="javascript:;"><i class="icon-comments-alt"></i> 55 Comments</a></li>
                                        <li><a href="javascript:;"><i class="icon-heart"></i> 342 Likes</a></li>
                                        <li><a href="javascript:;"><i class="icon-share"></i> 34 Shares</a></li>
                                    </ul>
                                    <a href="blog_details.html" class="btn btn-info">Continue Reading</a>
                                </div>
                            </div>
                            <div class="pagination pagination-centered">
                                <ul>
                                    <li><a href="javascript:;">«</a></li>
                                    <li><a href="javascript:;">1</a></li>
                                    <li><a href="javascript:;">2</a></li>
                                    <li><a href="javascript:;">3</a></li>
                                    <li><a href="javascript:;">4</a></li>
                                    <li><a href="javascript:;">»</a></li>
                                </ul>
                            </div>
                            <!--end blog post-->
                        </div>
                  </div>
               </div>
              
            </div>
            <!-- END PAGE CONTAINER-->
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
        <script src="../js/scripts.js"></script>
        <!-- END JAVASCRIPTS -->
    </div>
</asp:Content>
