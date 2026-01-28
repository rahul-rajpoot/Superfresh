<%@ Page Title="" Language="C#" MasterPageFile="~/BOA/adminDynamic.master" AutoEventWireup="true"
    CodeFile="ManageProduct.aspx.cs" Inherits="BOA_Manageproduct" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server">
    <script src="../js/uplodify/jquery.uploadify.js" type="text/javascript"></script>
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
        /*
        Uploadify CSS
         */
        .fileUploadQueueItem
        {
            font: 11px Verdana, Geneva, sans-serif;
            background-color: #F5F5F5;
            border: 3px solid #E5E5E5;
            margin-top: 5px;
            padding: 10px;
            width: 300px;
        }
        .fileUploadQueueItem .cancel
        {
            float: right;
        }
        .fileUploadProgress
        {
            background-color: #FFFFFF;
            border-top: 1px solid #808080;
            border-left: 1px solid #808080;
            border-right: 1px solid #C5C5C5;
            border-bottom: 1px solid #C5C5C5;
            margin-top: 10px;
            width: 100%;
        }
        .fileUploadProgressBar
        {
            background-color: #0099FF;
        }
    </style>
    <script>
        var CurrencyCode = '<%= Session["A_CurrencyCode"] %>';
        var CurrencyRate = '<%= Session["A_CurrencyRate"] %>';
        var CurrencySymbol = '<%= Session["A_CurrencySymbol"] %>';

        var pcodebool = false;
        function uploadImage() {
            if (pcodebool == true) {
                $('#errorDiv').hide();
                $('#fileuploadDiv').removeClass('DisplayNone');
                var productCode = $("#<%=txtproductCode.ClientID%>").val();
                var CategoryCode = $('#Ddl_Category').val();
                var QueryString = CategoryCode + '/' + productCode;
                $("#<%=FileUpload1.ClientID %>").fileUpload({
                    'uploader': '../js/uplodify/uploader.swf',
                    'cancelImg': '../images/CancelImages.png',
                    'buttonText': 'Browse Files',
                    'script': '../Handler/Upload.ashx?CategoryID=' + QueryString,
                    'folder': 'ProductImages',
                    'fileDesc': 'Image Files',
                    'fileExt': '*.jpg;*.jpeg;*.gif;*.png',
                    'multi': true,
                    'auto': true
                });
            }
            else {
                $('html, body').animate({ scrollTop: 0 }, '0.2');
                $('#errorDiv').show();
                $('#errorDiv').removeClass().addClass('alert alert-error');
                $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Wrong , </strong> Plese Enter another Product Code.");
            }

        }



        function ProductmangeBox() {
            $("#<%=txtproductCode.ClientID%>").removeAttr("disabled");
            $('#ManageProductBox').removeClass('DisplayNone');
            $("#btn_update").hide();
            $("#btn_add").show();
            return false;
        }

        //________________________ Document Ready
        $(document).ready(function () {
            GetCategoryList(0);
            GetProduct(0);
            $("#btn_update").hide();
            $("#btn_add").show();
            $('#ManageProductBox').addClass('DisplayNone');
            $('#fileuploadDiv').addClass('DisplayNone');

        });


        //____________________________ Pcode Check ______________
        function productCode() {
            var pcode = $("#<%=txtproductCode.ClientID%>").val();
            var categoryCode = $('#Ddl_Category').val();
            $.ajax({
                type: "POST",
                url: "getData.asmx/CheckProductCode",
                data: "{pcat:'" + categoryCode + "' ,pcode:'" + pcode + "' }",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: statusPcodeResult,
                error: function (xhr, status, error) {
                    $('html, body').animate({ scrollTop: 0 }, '0.2');
                    $('#errorDiv').show();
                    $('#errorDiv').removeClass().addClass('alert alert-error');
                    $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Error , </strong>There are some technical error. Please Try Again1.");
                }

            });
        }

        function statusPcodeResult(result) {
            var jsonResult = result.d;
            if (jsonResult <= 0) {
                pcodebool = true;
                $('#div_border_bcode').removeClass().addClass("control-group success");
                $('#span_id_bcode').removeClass().addClass("input-success tooltips");
                $('#icon_id_bcode').removeClass().addClass("icon-ok");
                return true;
            }
            else {
                $('#div_border_bcode').removeClass().addClass("control-group error");
                $('#span_id_bcode').removeClass().addClass("input-error tooltips");
                $('#icon_id_bcode').removeClass().addClass("icon-exclamation-sign");
                return false;
            }

        }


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
        //____________________   Bind Product Details ____________________
        function GetProduct(productid) {
            var _ProductParam = 0;
            //      _ProductParam.Productid = '0';
            $.ajax({
                type: "POST",
                url: "getData.asmx/GetProductList",
                data: "{productParam:'" + _ProductParam + "'}",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: BindProductList,
                error: function (xhr, status, error) {
                    $('html, body').animate({ scrollTop: 0 }, '0.2');
                    $('#errorDiv').show();
                    $('#errorDiv').removeClass().addClass('alert alert-error');
                    $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Error , </strong>There are some technical error. Please Try Again3.");
                }

            });
        }
        function BindProductList(result) {
            var table = '';
            var jsonData = result.d;
            for (var iCount = 0; iCount < jsonData.length; iCount++) {
                var row = '<tr>';
                row += '<td>' + (iCount + 1) + '</td>';
                row += '<td>' + jsonData[iCount].CategoryName + ' <span class="hidden-desktop hidden-tablet"><strong> - </strong> ' + jsonData[iCount].pName + '</td>';
                row += '<td class="hidden-phone">' + jsonData[iCount].pName + '</td>';
                row += '<td>' + jsonData[iCount].total_Quantity + '</td>';
                row += '<td>' + (parseFloat(jsonData[iCount].mrp) * parseFloat(CurrencyRate)).toFixed(2) + '  <span class="hidden-desktop hidden-tablet"> D.P. ' + (parseFloat(jsonData[iCount].dp) * parseFloat(CurrencyRate)).toFixed(2) + '</span></td>';
                row += '<td class="hidden-phone" >' + (parseFloat(jsonData[iCount].dp) * parseFloat(CurrencyRate)).toFixed(2) + '</td>';
                row += '<td class="hidden-phone"> <span class="label label-' + jsonData[iCount].Activeclass + '">' + jsonData[iCount].pActive + '</span></td>';
                row += '<td class="hidden-phone"><div class=""><div class="thumbnail"><div class="item"><a class="fancybox-button" data-rel="fancybox-button"   title="' + jsonData[iCount].pName + '"    href="../' + jsonData[iCount].ImgPath + '"><div class="zoom"><img  src="../' + jsonData[iCount].ImgPath + '" alt="Photo"><div class="zoom-icon"></div></div></a></div></div></div>       </td>'; // row += '<td>' + jsonData[iCount].ImgPath + '</td>';
                // if  Image size large then use Class="Span2" in first Div
                row += '<td><a href="#!" onclick="return Edit(' + jsonData[iCount].pid + ');" style="text-decoration:none;"><i class="icon-pencil"></i><span class="hidden-phone"> Edit</span> </a> | <a href="#myModal2" data-toggle="modal" onclick="return ChangeStatus(' + jsonData[iCount].pid + ');" style="text-decoration:none;"><i class="' + jsonData[iCount].Icon + '"></i><span class="hidden-phone"> ' + jsonData[iCount].changestatus + '</span> </a></td>';
                row += '</tr>';
                table += row;
            }
            $('#RepMsg').html(table);
            $('#example').dataTable().val(table);
        }

        //______________________________ Edit  ____________________
        var productID = 0;
        function Edit(productid) {
            $('#ManageProductBox').removeClass('DisplayNone');
            $('html, body').animate({ scrollTop: 0 }, '0.2');
            $("#btn_update").removeAttr("disabled");
            productID = productid;
            $.ajax({
                type: "POST",
                url: "getData.asmx/GetProductList",
                data: "{productParam:'" + productid + "'}",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: BindProductTextBox,
                error: function (xhr, status, error) {
                    $('html, body').animate({ scrollTop: 0 }, '0.2');
                    $('#errorDiv').show();
                    $('#errorDiv').removeClass().addClass('alert alert-error');
                    $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Error , </strong>There are some technical error. Please Try Again4.");
                }

            });
        }

        function BindProductTextBox(productResult) {
            $("#<%=txtproductCode.ClientID%>").attr("disabled", "disabled");
            $("#btn_update").show();
            $("#btn_add").hide();
            $('#errorDiv').hide();
            var jsonData = productResult.d;
            $('#Ddl_Category').val(jsonData[0].PcatID);
            $("#<%=txtproductQty.ClientID%>").val(jsonData[0].total_Quantity);
            $("#<%=txtmrp.ClientID%>").val(jsonData[0].mrp);
            $("#<%=txtproductCode.ClientID%>").val(jsonData[0].pCode);
            $("#<%=txtproductname.ClientID%>").val(jsonData[0].pName);
            $("#<%=txtdistributorPrice.ClientID%>").val(jsonData[0].dp);
            $("#<%=txtdiscription.ClientID%>").val(jsonData[0].pDesc);
            $("a#Large_productImg").attr('href', '../' + jsonData[0].ImgPath);
            small_productImg.src = '../' + jsonData[0].ImgPath;
            if (jsonData[0].pActive == "Active") {
                $('#uniform-StatusCheckbox').addClass("focus");
                $("#StatusCheckbox").parent("span").removeClass().addClass("checked");
                $("#StatusCheckbox").attr('checked', 'checked');
            }
            else {
                $('#uniform-StatusCheckbox').removeClass("focus");
                $("#StatusCheckbox").parent("span").removeClass();
                $("#StatusCheckbox").removeAttr('checked')
            }

        }

        //____________________________ ChangeStatus ________________
        var UpdateStatusproductid = 0;
        function ChangeStatus(productid) {
            UpdateStatusproductid = productid;
        }
        function UpdateConfirmation() {
            var Product = {};
            Product.QueryType = "ChangeStatus";
            Product.Productid = UpdateStatusproductid;
            $.ajax({
                type: "POST",
                url: "getData.asmx/ProductMasterInsert",
                data: "{proParam:" + JSON.stringify(Product) + " }",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: ChangeStatusSuccessMsg,
                error: function (xhr, status, error) {
                    $('html, body').animate({ scrollTop: 0 }, '0.2');
                    $('#errorDiv').show();
                    $('#errorDiv').removeClass().addClass('alert alert-error');
                    $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Error , </strong>There are some technical error. Please Try Again5.");
                }

            });
        }
        function ChangeStatusSuccessMsg(succRes) {
            var result = succRes.d;
            if (result > 0) {
                $('html, body').animate({ scrollTop: 0 }, '0.2');
                $('#errorDiv').show();
                $('#errorDiv').removeClass().addClass('alert alert-success');
                $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Success , </strong>Product status change successfully.");
                GetProduct(0);
            }
            else {
                $('html, body').animate({ scrollTop: 0 }, '0.2');
                $('#errorDiv').show();
                $('#errorDiv').removeClass().addClass('alert alert-error');
                $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Failed , </strong>Product status not changed.");
            }
        }
        //__________________________________AddProduct_________________________   

        function AddProduct() {
            if (ValidateForm() == true) {
                var Product = {};
                Product.QueryType = "Insert";
                Product.pcat = $('#Ddl_Category').val();
                Product.pcode = $("#<%=txtproductCode.ClientID%>").val();
                Product.total_Quantity = $("#<%=txtproductQty.ClientID%>").val();
                Product.pName = $("#<%=txtproductname.ClientID%>").val();
                Product.mrp = $("#<%=txtmrp.ClientID%>").val();
                Product.dp = $("#<%=txtdistributorPrice.ClientID%>").val();
                Product.pdesc = $("#<%=txtdiscription.ClientID%>").val();
                Product.imgpath = "ProductImages/" + $('#Ddl_Category').val() + "/" + $("#<%=txtproductCode.ClientID%>").val() + ".jpg";
                var isChecked = $('#StatusCheckbox:checked').val() ? true : false;
                Product.pactive = isChecked;
                $.ajax({
                    type: "POST",
                    url: "getData.asmx/ProductMasterInsert",
                    data: "{proParam:" + JSON.stringify(Product) + " }",
                    contentType: "application/json; charset=utf-8",
                    dataType: "json",
                    success: ProductAddSuccessMsg,
                    error: function (xhr, status, error) {
                        $("#btn_add").removeAttr("disabled");
                        $('html, body').animate({ scrollTop: 0 }, '0.2');
                        $('#errorDiv').show();
                        $('#errorDiv').removeClass().addClass('alert alert-error');
                        $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Error , </strong>There are some technical error. Please Try Again6.");
                    }

                });
            }
            else {

            }
        }

        function ProductAddSuccessMsg(successmsg) {
            $("#btn_add").attr("disabled", "disabled");
            var result = successmsg.d;
            if (result > 0) {
                $('html, body').animate({ scrollTop: 0 }, '0.2');
                $('#errorDiv').show();
                $('#errorDiv').removeClass().addClass('alert alert-success');
                $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Success , </strong>Product Added Successfully.");
                GetProduct(0);
            }
            else {
                $('html, body').animate({ scrollTop: 0 }, '0.2');
                $('#errorDiv').show();
                $('#errorDiv').removeClass().addClass('alert alert-error');
                $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Failed , </strong>Product Not Added Successfully.");
            }
        }
        //_______________________________UpdateProduct ____________________________
        function updateProduct() {
            if (ValidateForm() == true) {
                var Product = {};
                Product.QueryType = "update";
                Product.pcat = $('#Ddl_Category').val();
                Product.pcode = $("#<%=txtproductCode.ClientID%>").val();
                Product.total_Quantity = $("#<%=txtproductQty.ClientID%>").val();
                Product.pName = $("#<%=txtproductname.ClientID%>").val();
                Product.mrp = $("#<%=txtmrp.ClientID%>").val();
                Product.dp = $("#<%=txtdistributorPrice.ClientID%>").val();
                Product.pdesc = $("#<%=txtdiscription.ClientID%>").val();
                Product.Productid = productID;
                Product.imgpath = "ProductImages/" + $('#Ddl_Category').val() + "/" + $("#<%=txtproductCode.ClientID%>").val() + ".jpg";
                var isChecked = $('#StatusCheckbox:checked').val() ? true : false;
                Product.pactive = isChecked;
                $.ajax({
                    type: "POST",
                    url: "getData.asmx/ProductMasterInsert",
                    data: "{proParam:" + JSON.stringify(Product) + " }",
                    contentType: "application/json; charset=utf-8",
                    dataType: "json",
                    success: ProductUpdateSuccessMsg,
                    error: function (xhr, status, error) {
                        $("#btn_update").removeAttr("disabled");
                        $('html, body').animate({ scrollTop: 0 }, '0.2');
                        $('#errorDiv').show();
                        $('#errorDiv').removeClass().addClass('alert alert-error');
                        $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Error , </strong>There are some technical error. Please Try Again.7");
                    }

                });
            }
            else {

            }
        }
        function ProductUpdateSuccessMsg(successmsg) {
            $("#btn_update").attr("disabled", "disabled");
            var result = successmsg.d;
            if (result > 0) {
                $('html, body').animate({ scrollTop: 0 }, '0.2');
                $('#errorDiv').show();
                $('#errorDiv').removeClass().addClass('alert alert-success');
                $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Success , </strong>Product Updated Successfully.");
                GetProduct(0);
            }
            else {
                $('html, body').animate({ scrollTop: 0 }, '0.2');
                $('#errorDiv').show();
                $('#errorDiv').removeClass().addClass('alert alert-error');
                $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Failed , </strong>Product Not Updated Successfully.");
            }
        }

        // _________________________ Validate Form _____________

        function ValidateForm() {
            var errorText = "";
            var category = 0;
            var productQuantity = 0;
            category = $('#Ddl_Category').val();
            var productCode = $("#<%=txtproductCode.ClientID%>").val();
            productQuantity = $("#<%=txtproductQty.ClientID%>").val();
            var productName = $("#<%=txtproductname.ClientID%>").val();
            var mrp = $("#<%=txtmrp.ClientID%>").val();
            var dp = $("#<%=txtdistributorPrice.ClientID%>").val();
            var isChecked = $('#StatusCheckbox:checked').val() ? true : false;


            if ($('#Ddl_Category').val() <= 0) {
                errorText += '&nbsp;<strong>* </strong> Select the Product Category </br>';
                $('#Ddl_Category').focus();
            }
            if (productCode == '') {
                errorText += '&nbsp;<strong>* </strong> Enter the Product Code</br>';
                $("#<%=txtproductCode.ClientID%>").focus();
            }
            if (productQuantity == '') {
                errorText += '&nbsp;<strong>* </strong> Enter the Product Quantity</br>';
                $("#<%=txtproductQty.ClientID%>").focus();
            }
            if (productName == '') {
                errorText += '&nbsp;<strong>* </strong> Enter the Product Name</br>';
                $("#<%=txtproductname.ClientID%>").focus();
            }
            if (mrp == '') {
                errorText += '&nbsp;<strong>* </strong> Enter the Product MRP</br>';
                $("#<%=txtmrp.ClientID%>").focus();
            }
            if (dp == '') {
                errorText += '&nbsp;<strong>* </strong> Enter the Product Distributor Price</br>';
                $("#<%=txtdistributorPrice.ClientID%>").focus();
            }
            //            if(isChecked ==  false)
            //            {
            //                errorText += 'Please Check Status </br>';
            //                $('#StatusCheckbox').focus();
            //            }
            if (errorText != '') {
                $('html, body').animate({ scrollTop: 0 }, '0.2');
                $('#errorDiv').show();
                $('#errorDiv').removeClass().addClass('alert alert-error');
                $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Required ,</strong> Some field empty...<br/>" + errorText);
                return false;
            }
            else {
                $('#errorDiv').removeClass();
                $('#errorDiv').html('');
                $('#errorDiv').hide();
                return true;
            }
        }

        //____________________ Enter only Numeric_______________________

        var specialKeys = new Array();
        specialKeys.push(8); //Backspace
        function IsNumeric(e) {
            var keyCode = e.which ? e.which : e.keyCode
            var ret = ((keyCode >= 48 && keyCode <= 57) || specialKeys.indexOf(keyCode) != -1);
            document.getElementById("span_id_ifsccode").style.display = ret ? "none" : "inline";
            return ret;
        }
        //_____________________ Reset Button _______

        function Reset() {
            window.location = "ManageProduct.aspx";
        }
        function callPrint() {
            w = window.open("printwelcome.htm?name=Product List", "", "location=0,status=1,scrollbars=1,width=500,height=650");
            w.moveTo(0, 0);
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
                        Manage Product <small>Manage your product</small>
                    </h3>
                    <ul class="breadcrumb">
                        <li><a href="Default.aspx"><i class="icon-home"></i></a><span class="divider">&nbsp;</span>
                        </li>
                        <li><a href="#">Product Manager</a><span class="divider">&nbsp;</span></li>
                        <li><a href="ManageProduct.aspx">Manage Product</a><span class="divider-last">&nbsp;</span></li>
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
            <div class="row-fluid">
                <div class="span12">
                    <div class="widget">
                        <div class="widget-title">
                            <h4>
                                <i class="icon-edit"></i>Manage Product</h4>
                            <span class="tools"><a href="javascript:;" id="A1" class="icon-chevron-down"></a>
                            </span>
                        </div>
                        <div class="widget-body" id="ManageProductBox">
                            <div class="widget-body  form-horizontal">
                                <div class="span6">
                                    <div class="control-group">
                                        <label class="control-label">
                                            Product Category</label>
                                        <div class="controls">
                                            <select class="span8" id="Ddl_Category" tabindex="1">
                                            </select>
                                        </div>
                                    </div>
                                    <div id="div_border_ifsccode" class="control-group">
                                        <label class="control-label ">
                                            Product Quantity</label>
                                        <div class="controls input-icon">
                                            <input type="text" class="span8" runat="server" id="txtproductQty" onkeypress="return IsNumeric(event);"
                                                ondrop="return false;" onpaste="return false;" tabindex="3" />
                                            <span id="span_id_ifsccode" data-original-title="IFSC Code : - (XXXX#######) ||  ALPS1234567"
                                                class="tooltips"><i id="icon_id_ifsccode"></i></span>
                                        </div>
                                    </div>
                                    <div id="div_border_accno" class="control-group">
                                        <label class="control-label">
                                            M.R.P.</label>
                                        <div class="controls input-icon">
                                            <div class="input-prepend input-append ">
                                                <span class="add-on">
                                                    <%= Session["A_CurrencySymbol"]%></span>
                                                <input type="text" class="span11" runat="server" id="txtmrp" onkeypress="return IsNumeric(event);"
                                                    ondrop="return false;" onpaste="return false;" tabindex="5" />
                                                <span id="span_id_accno" data-original-title=" Accept only Digit" class="tooltips"><i
                                                    id="icon_id_accno"></i>
                                            </div>
                                        </div>
                                    </div>
                                    <div class="control-group">
                                        <label class="control-label">
                                            Product Image</label>
                                        <div class="controls">
                                            <div class="span2 hidden-phone">
                                                <div class="thumbnail">
                                                    <div class="item">
                                                        <a class="fancybox-button" data-rel="fancybox-button" title="Product Image" id="Large_productImg"
                                                            href="../ProductImages/Default.jpg">
                                                            <div class="zoom">
                                                                <img id="small_productImg" src="../ProductImages/Default.jpg" alt="Photo">
                                                                <div class="zoom-icon">
                                                                </div>
                                                            </div>
                                                        </a>
                                                    </div>
                                                </div>
                                            </div>
                                            <div class="span6">
                                                <a href="#!" onclick="uploadImage();" style="text-decoration: none;" tabindex="7"><i
                                                    class=" icon-camera-retro"></i><span>Change Product Image </span></a>
                                                <div id="fileuploadDiv">
                                                    <asp:FileUpload ID="FileUpload1" runat="server" />
                                                </div>
                                            </div>
                                        </div>
                                    </div>
                                    <div class="control-group">
                                        <label class="control-label">
                                            Activate</label>
                                        <div class="controls">
                                            <label class="checkbox">
                                                <input type="checkbox" id="StatusCheckbox" tabindex="9" />
                                            </label>
                                        </div>
                                    </div>
                                </div>
                                <div class="span6">
                                    <div id="div_border_bcode" class="control-group">
                                        <label class="control-label">
                                            Product Code</label>
                                        <div class="controls input-icon">
                                            <input type="text" class="span8" runat="server" id="txtproductCode" onkeyup="productCode();"
                                                tabindex="2" />
                                            <span id="span_id_bcode" data-original-title="Enter Valid Product Code" class="tooltips">
                                                <i id="icon_id_bcode"></i>
                                        </div>
                                    </div>
                                    <div id="div_border_bname" class="control-group">
                                        <label class="control-label">
                                            Product Name</label>
                                        <div class="controls input-icon">
                                            <input type="text" class="span8" runat="server" onkeyup="BranchName();" id="txtproductname"
                                                tabindex="4" />
                                            <span id="span_id_bname" data-original-title="Enter Valid Branch Name" class="tooltips">
                                                <i id="icon_id_bname"></i>
                                        </div>
                                    </div>
                                    <div id="div_border_ahn" class="control-group">
                                        <label class="control-label">
                                            Distributor Price</label>
                                        <div class="controls input-icon ">
                                            <div class="input-prepend input-append ">
                                                <span class="add-on">
                                                    <%= Session["A_CurrencySymbol"]%></span>
                                                <input type="text" class="span11" runat="server" id="txtdistributorPrice" onkeypress="return IsNumeric(event);"
                                                    ondrop="return false;" onpaste="return false;" tabindex="6" />
                                            </div>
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
                                    <button class="btn btn-success" type="button" id="btn_add" onclick="javascrip:AddProduct();"
                                        tabindex="10">
                                        <i class=" icon-plus icon-white"></i>Add Product</button>
                                    <button class="btn btn-info" type="button" id="btn_update" onclick="javascrip:updateProduct();"
                                        tabindex="10">
                                        <i class="icon-refresh icon-white"></i>Update</button>
                                    <button class="btn btn-inverse" runat="server" type="reset" id="btn_reset" onclick="Reset();">
                                        <i class="icon-remove icon-white"></i>Reset</button>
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
                <div class="row-fluid">
                    <div class="span12">
                        <div class="widget">
                            <div class="widget-title">
                                <h4>
                                    <i class="icon-list-ol"></i>Product List
                                </h4>
                                <span class="tools"><a href="javascript:;" class="icon-download-alt element" data-original-title="Download"
                                    data-toggle="tooltip" data-placement="top"></a><a href="javascript:;" class="icon-print element"
                                        data-original-title="Print" onclick="callPrint();" data-toggle="tooltip" data-placement="top">
                                    </a><a href="javascript:;" class="icon-chevron-down"></a>
                                    <!--<a href="javascript:;" class="icon-remove"></a>-->
                                </span>
                            </div>
                            <div class="widget-body" id="printT">
                                <div class="clearfix">
                                    <div class="btn-group">
                                        <button id="Button3" onclick="return ProductmangeBox();" class="btn green">
                                            Add New <i class="icon-plus"></i>
                                        </button>
                                    </div>
                                </div>
                                <div class="space15">
                                </div>
                                <table class="table table-striped table-hover table-bordered" id="example">
                                    <thead>
                                        <tr style="background-color: #F0F0F0">
                                            <th>
                                                #
                                            </th>
                                            <th>
                                                <span class="hidden-desktop hidden-tablet">Category/Product</span> <span class="hidden-phone">
                                                    Category</span>
                                            </th>
                                            <th class="hidden-phone">
                                                Product Name
                                            </th>
                                            <th>
                                                Quantity
                                            </th>
                                            <th>
                                                <span class="hidden-desktop hidden-tablet">M.R.P./DP(<%= Session["A_CurrencySymbol"]%>)</span>
                                                <span class="hidden-phone">M.R.P (<%= Session["A_CurrencySymbol"]%>)</span>
                                            </th>
                                            <th class="hidden-phone">
                                                Distributor Price (<%= Session["A_CurrencySymbol"]%>)
                                            </th>
                                            <th class="hidden-phone">
                                                Status
                                            </th>
                                            <th class="hidden-phone" style="width: 3%">
                                                Image
                                            </th>
                                            <th style="width: 15%">
                                            </th>
                                        </tr>
                                    </thead>
                                    <tbody id="RepMsg">
                                    </tbody>
                                </table>
                            </div>
                        </div>
                    </div>
                </div>
                <div id="myModal2" class="modal hide fade" tabindex="-1" role="dialog" aria-labelledby="myModalLabel2"
                    aria-hidden="true">
                    <div class="modal-header">
                        <button type="button" class="close" data-dismiss="modal" aria-hidden="true">
                            ×</button>
                        <h3 id="myModalLabel2">
                            Change Product Status</h3>
                    </div>
                    <div class="modal-body">
                        <p>
                            Are you sure you want to change the status.</p>
                    </div>
                    <div class="modal-footer">
                        <button data-dismiss="modal" class="btn btn-primary" onclick="UpdateConfirmation();">
                            OK</button>
                    </div>
                </div>
                <!-- END Deposit In Account CONTENT -->
                <%--Success Div Begin--%>
                <%--  Success Div End--%>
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
    </span></span></span>
</asp:Content>
