<%@ Page Title="" Language="C#" MasterPageFile="~/BOA/adminDynamic.master" AutoEventWireup="true"
    CodeFile="Company.aspx.cs" Inherits="BOA_Manageproduct" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server">
    <link href="../assets/fancybox/source/jquery.fancybox.css" rel="stylesheet" />
    <link rel="stylesheet" type="text/css" href="../assets/gritter/css/jquery.gritter.css" />
    <link rel="stylesheet" type="text/css" href="../assets/uniform/css/uniform.default.css" />
    <link rel="stylesheet" type="text/css" href="../assets/chosen-bootstrap/chosen/chosen.css" />
    <link rel="stylesheet" type="text/css" href="../assets/bootstrap-datepicker/css/datepicker.css" />
    <link rel="stylesheet" href="../assets/data-tables/DT_bootstrap.css" />
    <script type="text/javascript" src="../assets/bootstrap-datepicker/js/bootstrap-datepicker.js"></script>
    <script type="text/javascript" src="../assets/bootstrap-daterangepicker/date.js"></script>
    <script type="text/javascript" src="../assets/bootstrap-daterangepicker/daterangepicker.js"></script>
    <script type="text/javascript" src="../assets/bootstrap-timepicker/js/bootstrap-timepicker.js"></script>
      <script type="text/javascript" src="../js/uplodify/jquery.uploadify.js"></script>
    <style type="text/css">
        
        .DisplayNone
        {
            display: none;
        }
    </style>
    <script type="text/javascript">
        var newstype = '1';

        function ProductmangeBox() {
            uploadImages();
            $('#filename').removeAttr("disabled");
            $('#ManageProductBox').removeClass('DisplayNone');
            $("#btn_update").hide();
            $("#btn_add").show();
            return false;
        }

        //________________________ Document Ready
        $(document).ready(function () {
            $("#btn_update").hide();
            $("#btn_add").show();
            $('#ManageProductBox').addClass('DisplayNone');
            $('#fileuploadDiv').addClass('DisplayNone');
            GetProduct(0);
           
           

        });




        var CategoryCode = 0;
        var productCode = "indexr";
        function uploadImages() {

            if (CategoryCode != "" || CategoryCode == "0") {



                //                if ($('#FileUpload1').val() == '') {


                $('#uploadeimage').html(''); //.addClass('fileUploaderBtn');
                $('#uploadeimage').html('  <input type="file" id="FileUpload1" />');
                var QueryString = CategoryCode + '/' + productCode;
                $('#FileUpload1').fileUpload({
                    'uploader': '../js/uplodify/uploader.swf',
                    'cancelImg': '../images/cancel_round.png',
                    'buttonText': 'Browse Files',
                    'script': '../Handler/categoryinagehandler.ashx?CategoryID=' + QueryString,
                    'folder': 'ProductImages',
                    'fileDesc': 'Image Files',
                    'fileExt': '*.jpg;*.jpeg;*.gif;*.png',
                    'multi': true,
                    'auto': true
                });




              
            }
        }


        function uploadImagesUPDATE() {

            if (CategoryCode != "" || CategoryCode == "0") {



                //                if ($('#FileUpload1').val() == '') {


                $('#uploadeimage').html(''); //.addClass('fileUploaderBtn');
                $('#uploadeimage').html('  <input type="file" id="FileUpload2" />');
                var QueryString = CategoryCode + '/' + productCode;
                $('#FileUpload2').fileUpload({
                    'uploader': '../js/uplodify/uploader.swf',
                    'cancelImg': '../images/cancel_round.png',
                    'buttonText': 'Browse Files',
                    'script': '../Handler/categoryinagehandler.ashx?CategoryID=' + QueryString,
                    'folder': 'ProductImages',
                    'fileDesc': 'Image Files',
                    'fileExt': '*.jpg;*.jpeg;*.gif;*.png',
                    'multi': true,
                    'auto': true
                });




                //                }
            }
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
        //____________________________ Company Name Check ______________
        function productCode() {
            var catalog = {};
            catalog.catalogname = $("#<%=Ddl_Category.ClientID%>").val();

            $.ajax({
                type: "POST",
                url: "getData.asmx/Checkcatalogname",
                data: "{catalog:" + JSON.stringify(catalog) + " }",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: statusPcodeResult,
                error: function (xhr, status, error) {
                    $('html, body').animate({ scrollTop: 0 }, '0.2');
                    $('#errorDiv').show();
                    $('#errorDiv').removeClass().addClass('alert alert-error');
                    $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Error , </strong>There are some technical error. Please Try Again.");

                }

            });
        }

        function statusPcodeResult(result) {
            var jsonResult = result.d;
            if (jsonResult <= 0) {

                $('#div_border_bcode').removeClass().addClass("control-group success");
                $('#span_id_bcode').removeClass().addClass("input-success tooltips");
                $('#icon_id_bcode').removeClass().addClass("icon-ok");
                $("#<%= btn_add.ClientID%>").removeAttr("disabled", "disabled");
                return true;
            }
            else {
                $('#div_border_bcode').removeClass().addClass("control-group error");
                $('#span_id_bcode').removeClass().addClass("input-error tooltips");
                $('#icon_id_bcode').removeClass().addClass("icon-exclamation-sign");

                $("#<%= btn_add.ClientID%>").attr("disabled", "disabled");
                alert("Duplicate company name !!");
                return false;
            }

        }

        //____________________   Bind Product Details ____________________
        function GetProduct(productid) {
            var _ProductParam = 0;
            //      _ProductParam.Productid = '0';
            $.ajax({
                type: "POST",
                url: "getData.asmx/GetCatalogList",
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
            var table = '';
            var jsonData = result.d;
            for (var iCount = 0; iCount < jsonData.length; iCount++) {
                var row = '<tr>';
                row += '<td>' + (iCount + 1) + '</td>';
                row += '<td>' + jsonData[iCount].catalogname + ' </td>';
//                row += '<td>' + jsonData[iCount].vtype + ' </td>';
                row += '<td>  <img height="50px" width="50px" src="' + jsonData[iCount].catimage + '"/></td>';
                row += '<td> <span class="label label-' + jsonData[iCount].Activeclass + '">' + jsonData[iCount].catStatus + '</span> <a  href="#myModal2" data-toggle="modal" onclick="return ChangeStatus(' + jsonData[iCount].catalogid + ');" style="text-decoration:none;display:none"><i class="' + jsonData[iCount].Icon + '"></i><span class="hidden-phone"> ' + jsonData[iCount].changestatus + '</span> </a></td>';
                row += '<td><a type="buttom"  class="btn btn-success" href="#" onclick="return Edit(' + jsonData[iCount].catalogid + ');" >Edit</a>  </td>';
                row += '</tr>';
                table += row;
            }
            $('#RepMsg').html(table);
            $('#example').dataTable().val(table);
        }

        //______________________________ Edit  ____________________
        var productID = 0;
        function Edit(productid) {
            productCode = 'index';
            CategoryCode = productid;
            uploadImagesUPDATE();

            $('#ManageProductBox').removeClass('DisplayNone');
            $('html, body').animate({ scrollTop: 0 }, '0.2');
            $("#btn_update").removeAttr("disabled");

            //$('#div1 :input').attr('disabled', true);
            productID = productid;
            $.ajax({
                type: "POST",
                url: "getData.asmx/GetCatalogList",
                data: "{catalogid:'" + productid + "'}",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: BindProductTextBox,
                error: function (xhr, status, error) {
                    $('html, body').animate({ scrollTop: 0 }, '0.2');
                    $('#errorDiv').show();
                    $('#errorDiv').removeClass().addClass('alert alert-error');
                    $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Error , </strong>There are some technical error. Please Try Again.");
                }
            });
        }
        function BindProductTextBox(productResult) {

            $("#btn_update").show();

            $("#<%=btn_add.ClientID%>").hide();
            $('#errorDiv').hide();

            var jsonData = productResult.d;
            $("#<%=Ddl_Category.ClientID%>").val(jsonData[0].catalogname);



            if (jsonData[0].catStatus == "Active") {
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
            var query = "ChangeStatus";

            Product.QueryType = query;
            Product.cid = UpdateStatusproductid;

            $.ajax({
                type: "POST",
                url: "getData.asmx/ManageCatalog",
                data: "{proParam:" + JSON.stringify(Product) + " }",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: ChangeStatusSuccessMsg,
                error: function (xhr, status, error) {
                    $('html, body').animate({ scrollTop: 0 }, '0.2');
                    $('#errorDiv').show();
                    $('#errorDiv').removeClass().addClass('alert alert-error');
                    $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Error , </strong>There are some technical error. Please Try Again.");
                    $("#<%= btn_add.ClientID%>").attr("disabled", "disabled");
                }
            });
        }
        function ChangeStatusSuccessMsg(succRes) {
            var result = succRes.d;
            if (result > 0) {
                $('html, body').animate({ scrollTop: 0 }, '0.2');
                $('#errorDiv').show();
                $('#errorDiv').removeClass().addClass('alert alert-success');
                $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Success , </strong>Company status change successfully.");
                GetProduct(0);
            }
            else {
                $('html, body').animate({ scrollTop: 0 }, '0.2');
                $('#errorDiv').show();
                $('#errorDiv').removeClass().addClass('alert alert-error');
                $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Failed , </strong>Company status not changed.");
            }
        }
        //__________________________________AddProduct_________________________   

        function AddProduct() {

            debugger;

            if (ValidateForm() == true) {



                var Product = {};
                var query = "Insert";
                Product.Querytype = query;
                var catalogname = $("#<%=Ddl_Category.ClientID%>").val();
                Product.catalogname = catalogname;

//                var selctedval = $('input[name=rdbage]:checked').val();
//                if ($("#radio_1").is(":checked") == true) {
//                    Product.selctedval = 1;
//                }
//                else if ($("#radio_2").is(":checked") == true) {
//                    Product.selctedval = 2;
//                }
//                else if ($("#radio_3").is(":checked") == true) {
//                    Product.selctedval = 3;
//                }
//                else {
//                    alert("Please select voucher type !!");
//                }
                var status = $('#StatusCheckbox').attr('checked') ? true : false;
                Product.catStatus = status;


                //                var isChecked = $('#StatusCheckbox:checked').val() ? true : false;
                //                Product.catStatus = isChecked;



                $.ajax({
                    type: "POST",
                    url: "getData.asmx/ManageCatalog",
                    data: "{proParam:" + JSON.stringify(Product) + " }",
                    contentType: "application/json; charset=utf-8",
                    dataType: "json",
                    success: ProductAddSuccessMsg ,
                    error: function (xhr, status, error) {
                        $("#btn_add").removeAttr("disabled");
                        $('html, body').animate({ scrollTop: 0 }, '0.2');
                        $('#errorDiv').show();
                        $('#errorDiv').removeClass().addClass('alert alert-error');
                        $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Error , </strong>There are some technical error. Please Try Again.");
                    }

                });
            }
            else {

            }
        }

        function ProductAddSuccessMsg(successmsg) {

            debugger;

            $("#btn_add").attr("disabled", "disabled");
            var result = successmsg.d;
            if (result > 0) {

//                SubmitUncroppedImage();


                $('html, body').animate({ scrollTop: 0 }, '0.2');
                $('#errorDiv').show();
                $('#errorDiv').removeClass().addClass('alert alert-success');
                $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Success , </strong>Company Added Successfully.");
                $("#btn_add").attr("disabled", "disabled");
                GetProduct(0);

            }
            else {
                $('html, body').animate({ scrollTop: 0 }, '0.2');
                $('#errorDiv').show();
                $('#errorDiv').removeClass().addClass('alert alert-error');
                $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Failed , </strong>Company Not Added Successfully.");
            }
        }

        //________________Image Insert_____________________________________________

        function SubmitUncroppedImage() {
            var fileUpload = $("#filename").get(0);
            var files = fileUpload.files;
            var test = new FormData();
            for (var i = 0; i < files.length; i++) {
                test.append(files[i].name, files[i]);
            }
            $.ajax({
                url: "../Handler.ashx",
                type: "POST",
                contentType: false,
                processData: false,
                data: test,
                // dataType: "json",
                success: function (result) {
//                    alert(result);
                },
                error: function (err) {
//                    alert(err.statusText);
                }
            });
        }

        function updatecatalog(catalogid) {
            productID = catalogid;
            $("#btn_update").show();
            $("#ctl00_ContentPlaceHolder1_btn_add").hide();
            $('#ManageProductBox').removeClass('DisplayNone');
          

        
        }



        //_______________________________UpdateProduct ____________________________
        function updateProduct() {
            if (ValidateForm() == true) {
                var Product = {};
                Product.Querytype = "update";
                Product.catalogname = $("#<%=Ddl_Category.ClientID%>").val();
                Product.cid = productID;

                var selctedval = $('input[name=rdbage]:checked').val();
              
//                if (selctedval != '' && typeof selctedval != 'undefined') {
//                    Product.selctedval = selctedval;

//                }
//                else {
//                    alert('Please Select Voucher Type !!');
//                }


                var isChecked = $('#StatusCheckbox:checked').val() ? true : false;
                Product.catStatus = isChecked;

                $.ajax({
                    type: "POST",
                    url: "getData.asmx/ManageCatalog",
                    data: "{proParam:" + JSON.stringify(Product) + " }",
                    contentType: "application/json; charset=utf-8",
                    dataType: "json",
                    success: ProductUpdateSuccessMsg,
                    error: function (xhr, status, error) {
                        $("#btn_update").removeAttr("disabled");
                        $('html, body').animate({ scrollTop: 0 }, '0.2');
                        $('#errorDiv').show();
                        $('#errorDiv').removeClass().addClass('alert alert-error');
                        $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Error , </strong>There are some technical error. Please Try Again.");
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
                $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Success , </strong>Company Updated Successfully.");
                GetProduct(0);
            }
            else {
                $('html, body').animate({ scrollTop: 0 }, '0.2');
                $('#errorDiv').show();
                $('#errorDiv').removeClass().addClass('alert alert-error');
                $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Failed , </strong>Company Not Updated Successfully.");
            }
        }

        // _________________________ Validate Form _____________

        function ValidateForm() {
            var errorText = "";
            var catalogname = "";
            var productQuantity = 0;
            catalogname = $("#<%=Ddl_Category.ClientID%>").val();

            var isChecked = $('#StatusCheckbox:checked').val() ? true : false;


            if (catalogname == '') {
                errorText += '&nbsp;<strong>* </strong> Enter the Company Name </br>';
                $("#<%=Ddl_Category.ClientID%>").focus();
            }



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
            window.location = "Company.aspx";
        }
        //_______________________________________________ Print _________________________________________


        function callPrint() {
            w = window.open("printwelcome.htm?name=Product Category List", "", "location=0,status=1,scrollbars=1,width=1000,height=650");
            w.moveTo(0, 0);
        }



        function btn_add_onclick() {

        }

    </script>
    <script>
        function NewsTypFuncation(type) {
            newstype = type;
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
                        Create Company <small>Manage your Company</small>
                    </h3>
                    
                    <ul class="breadcrumb">
                        <li><a href="Default.aspx"><i class="icon-home"></i></a><span class="divider">&nbsp;</span>
                        </li>
                        <li><a href="#">Voucher Manager</a><span class="divider">&nbsp;</span></li>
                        <li><a href="CategoryManage.aspx">Create Company</a><span class="divider-last">&nbsp;</span></li>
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
                                <i class="icon-edit"></i>Manage Company</h4>
                            <span class="tools"><a href="javascript:;" id="A1" class="icon-chevron-down"></a>
                            </span>
                        </div>
                        <div class="widget-body" id="ManageProductBox">
                            <div class="widget-body  form-horizontal">
                                <div class="span6">
                                    <div id="div1" class="control-group">
                                        <label class="control-label">
                                            Company Name</label>
                                        <div class="controls input-icon">
                                            <input type="text" class="span8" runat="server" id="Ddl_Category" tabindex="1" onkeyup="productCode();" />
                                            <span id="span_id_bcode" data-original-title="Enter Valid Company Name" class="tooltips">
                                                <i id="icon_id_bcode"></i>
                                        </div>
                                    </div>
                                    <div id="div_border_add" class="control-group">
                                        <label class="control-label">
                                            Status</label>
                                        <div class="controls">
                                            <label class="checkbox">
                                                <input type="checkbox" id="StatusCheckbox" tabindex="1" value="1" />
                                            </label>
                                        </div>
                                    </div>
                                </div>
                                <div class="span6">
                                    <div id="div_border_bcode" class="control-group">
                                        <label class="control-label">
                                            Image</label>
                                        <div class="controls input-icon" style="text-align:left">
                                           
                                                <%--<asp:FileUpload ID="FileUpload3" runat="server" />--%>
                                                <%--<input type="file" name="Image" id="filename" />--%>
                                                <div style="margin:0px" id="uploadeimage" class="controls input-icon">

                                            
                                            
                                        </div>
                                        
                                    </div>
                                   
                                </div>
                             
                            </div>
                               <div class="span12" style="text-align:center" >
                                    <button class="btn btn-success" type="button" id="btn_add" runat="server" onclick="javascrip:AddProduct();"
                                        tabindex="10">
                                        <i class=" icon-plus icon-white"></i>Add Company</button>
                                    <button class="btn btn-info" type="button" id="btn_update" onclick="javascrip:updateProduct();"
                                        tabindex="10">
                                        <i class="icon-refresh icon-white"></i>Update</button>
                                    <button class="btn btn-inverse" runat="server" type="reset" id="btn_reset" onclick="Reset();">
                                        <i class="icon-remove icon-white"></i>Reset</button>
                                </div>
                                
                                <p align="center" id="progressbar">
                                </p>
                                <p align="center">
                                </p>
                        </div>
                         <br clear="all" />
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
                                    <i class="icon-list-ol"></i>Company List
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
                                                Company Name
                                            </th>
                                           
                                            <th>
                                                Image
                                            </th>
                                            <th>
                                                Status
                                            </th>
                                            <th>
                                            Options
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
                            Change Company Status</h3>
                    </div>
                    <div class="modal-body">
                        <p>
                            Are you sure you want to change the status.</p>
                    </div>
                    <div class="modal-footer">
                        <button data-dismiss="modal" class="btn btn-primary" onclick="UpdateConfirmation();">
                            OK</button>
                        <button data-dismiss="modal" class="btn btn-primary" style="background: black;">
                            No</button>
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
        <!-- END JAVASCRIPTS -->
    </div>
    </span>
    </div>
</asp:Content>
