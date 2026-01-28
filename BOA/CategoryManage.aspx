<%@ Page Title="" Language="C#" MasterPageFile="~/BOA/adminDynamic.master" AutoEventWireup="true"
    CodeFile="CategoryManage.aspx.cs" Inherits="BOA_Manageproduct" %>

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
    </style>
    <script>
        var CBRP = '';
        var lrp = '';
        var cm = '';
        var mb = '';
        var type_value = 'PerTransaction';
        function ProductmangeBox() {
            $("#<%=txtproductCode.ClientID%>").removeAttr("disabled");
            $('#ManageProductBox').removeClass('DisplayNone');
            $("#btn_update").hide();
            $("#btn_add").show();
            return false;
        }

        //________________________ Document Ready
        $(document).ready(function () {
            GetCatalog('0');
            GetProduct(0);
            getMasterSettings();
            $("#btn_update").hide();
            $("#btn_add").show();
            $('#ManageProductBox').addClass('DisplayNone');
            $('#fileuploadDiv').addClass('DisplayNone');

        });


        //____________________________ Pcode Check ______________
        function productCode() {
            var category = {};
            category.cid = $("#<%=txtproductCode.ClientID%>").val();

            $.ajax({
                type: "POST",
                url: "getData.asmx/CheckCategoryCode",
                data: "{category:" + JSON.stringify(category) + " }",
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

        function GetCatalog(catalogid) {
            var _Catelog = {};
            _Catelog.catalogid = catalogid;
            $.ajax({
                type: "POST",
                url: "getData.asmx/GetCatalog",
                data: "{catalogid:" + catalogid + " }",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: BuildCategoryDropDownList,
                error: function (xhr, status, error) {
                    $('html, body').animate({ scrollTop: 0 }, '0.2');
                    $('#errorDiv').show();
                    $('#errorDiv').removeClass().addClass('alert alert-error');
                    $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Error , </strong>There are some technical error. Please Try Again.");
                }

            });
        }
        function BuildCategoryDropDownList(result) {
            var JoinCtr = 0;
            var RechargeCtr = 0;
            var table = '<option value="0">-- Select Company ---</option>';
            var jsonData = result.d;
            for (var iCount = 0; iCount < jsonData.length; iCount++) {
                table += '<option value=' + jsonData[iCount].catalogid + '>' + jsonData[iCount].catalogname + '</option>';
            }
            $("#<%=ddlcatalog.ClientID%>").html(table);
        }
        //____________________   Bind Product Details ____________________
        function GetProduct(productid) {

            var intPID = 0;
            $.ajax({
                type: "POST",
                url: "getData.asmx/GetCategoryList",
                data: "{categoryId:'" + intPID + "'}",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: BindProductList,
                error: function (xhr, status, error) {
                    alert(xhr.responseText);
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
                row += '<td>' + jsonData[iCount].ComName + '</td>';

                row += '<td class="hidden-phone">' + jsonData[iCount].catname + '</td>';
                if (jsonData[iCount].catVT == 'PhysicalVoucher') {
                    row += '<td class="hidden-phone">Paper Voucher</td>';
                }
                else if (jsonData[iCount].catVT == 'CardBased') {
                    row += '<td class="hidden-phone">Gift Card</td>';
                }
                else {
                    row += '<td class="hidden-phone">' + jsonData[iCount].catVT + '</td>';
                }

                row += '<td class="hidden-phone"><label title="' + jsonData[iCount].fulldescription + '">' + jsonData[iCount].catdesc + '</label></td>';
                //row += '<td>' + jsonData[iCount].catcomdiscount + '</td>';
                // row += '<td>' + jsonData[iCount].catdiscount + '</td>';
                row += '<td>' + jsonData[iCount].catme + '</td>';
                row += '<td class="hidden-phone"> <span class="label label-' + jsonData[iCount].Activeclass + '">' + jsonData[iCount].catStatus + '</span></td>';
                row += '<td><a href="#!" onclick="return Edit(' + jsonData[iCount].categoryid + ');" style="text-decoration:none;"><i class="icon-pencil"></i><span class="hidden-phone"> Edit</span> </a> </td>';
                row += '</tr>';
                table += row;
            }
            $('#RepMsg').html(table);
            $('#example').dataTable().val(table);
        }
        function Free() {
            var free_v = $("#<%= Radio_free.ClientID%>").val();
            type_value = free_v;


        }

        function Sold() {
            var sold_v = $("#<%= Radio_sold.ClientID%>").val();
            type_value = sold_v;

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
                url: "getData.asmx/GetCategoryList",
                data: "{categoryId:'" + productid + "'}",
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
        // ,shippchargtype

        function BindProductTextBox(productResult) {
            // $("#<%=txtproductCode.ClientID%>").attr("disabled", "disabled");
            //$("#<%=ddlcatalog.ClientID%>").attr("disabled", "disabled");
            // $("#<%=Ddl_Category.ClientID%>").attr("disabled", "disabled");
            $("#btn_update").show();
            $("#btn_add").hide();
            $('#errorDiv').hide();
            var jsonData = productResult.d;
            // GetCatalog('0');
            $("#<%=ddlcatalog.ClientID%>").val(jsonData[0].catalogid);
            $("#<%=Ddl_Category.ClientID%>").val(jsonData[0].catname);
            $("#<%=txtdiscription.ClientID%>").val(jsonData[0].catdesc);
            $("#<%=txtdiscount.ClientID%>").val(jsonData[0].catdiscount);
            $("#<%=txtproductCode.ClientID%>").val(jsonData[0].catcode);
            $("#<%=ddlvouchertype.ClientID%>").val(jsonData[0].catVT);
            $("#<%=ddlshippingchargetype.ClientID%>").val(jsonData[0].shippchargtype);
            $("#<%=txtshipping.ClientID%>").val(jsonData[0].shippingamt);
            $("#<%=textcomdis.ClientID%>").val(jsonData[0].catcomdiscount);
            $("#<%=txtme.ClientID%>").val(jsonData[0].catme);
            $("#<%=txtcbrp.ClientID%>").val(jsonData[0].catcbrp);
            $("#<%=txtlrp.ClientID%>").val(jsonData[0].catlrp);
            $("#<%=txtmb.ClientID%>").val(jsonData[0].catMB);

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
            if (jsonData[0].catVA == "1") {
                $("#<%=Checkbox1.ClientID %>").parent("span").removeClass().addClass("checked");
                $("#<%=Checkbox1.ClientID %>").parent("span").addClass("checked");
                $("#<%=Checkbox1.ClientID %>").attr('checked', 'checked');
            }
            else {
                $("#Checkbox1").removeAttr('checked')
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
            Product.cid = UpdateStatusproductid;
            $.ajax({
                type: "POST",
                url: "getData.asmx/ManageCatgory",
                data: "{proParam:" + JSON.stringify(Product) + " }",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: ChangeStatusSuccessMsg,
                error: function (xhr, status, error) {
                    $('html, body').animate({ scrollTop: 0 }, '0.2');
                    $('#errorDiv').show();
                    $('#errorDiv').removeClass().addClass('alert alert-error');
                    $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Error , </strong>There are some technical error. Please Try Again.");
                }

            });
        }
        function ChangeStatusSuccessMsg(succRes) {
            var result = succRes.d;
            if (result > 0) {
                $('html, body').animate({ scrollTop: 0 }, '0.2');
                $('#errorDiv').show();
                $('#errorDiv').removeClass().addClass('alert alert-success');
                $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Success , </strong>Category status change successfully.");
                GetProduct(0);
            }
            else {
                $('html, body').animate({ scrollTop: 0 }, '0.2');
                $('#errorDiv').show();
                $('#errorDiv').removeClass().addClass('alert alert-error');
                $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Failed , </strong>Category status not changed.");
            }
        }
        //__________________________________AddProduct_________________________   

        function AddProduct() {
            if (ValidateForm() == true) {
                var Product = {};
                Product.Querytype = "Insert";
                Product.catalogid = $("#<%=ddlcatalog.ClientID%>").val();
                Product.vouchertype = $("#<%=ddlvouchertype.ClientID%>").val();
                Product.catname = $("#<%=Ddl_Category.ClientID%>").val();
                Product.catcode = $("#<%=txtproductCode.ClientID%>").val();
                Product.me = $("#<%=txtme.ClientID%>").val();
                Product.CBRP = $("#<%=txtcbrp.ClientID%>").val();
                Product.LRP = $("#<%=txtlrp.ClientID%>").val();
                Product.comdiscount = $("#<%=textcomdis.ClientID%>").val();
                Product.mb = $("#<%=txtmb.ClientID%>").val();
                Product.shippchargtype = $("#<%=ddlshippingchargetype.ClientID%>").val();
                Product.shippingamt = $("#<%=txtshipping.ClientID%>").val();
                Product.shippingApply = type_value;

                if ($('#<%=Checkbox1.ClientID %>').attr('checked')) {
                    Product.VatApplicable = "1";
                }
                else {

                    Product.VatApplicable = "0";
                }
                Product.catdesc = $("#<%=txtdiscription.ClientID%>").val();
                var isChecked = $('#StatusCheckbox:checked').val() ? true : false;
                Product.Active = isChecked;
                Product.discount = '0';
                $.ajax({
                    type: "POST",
                    url: "getData.asmx/ManageCatgory",
                    data: "{proParam:" + JSON.stringify(Product) + " }",
                    contentType: "application/json; charset=utf-8",
                    dataType: "json",
                    success: ProductAddSuccessMsg,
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
            $("#btn_add").attr("disabled", "disabled");
            var result = successmsg.d;
            if (result > 0) {
                $('html, body').animate({ scrollTop: 0 }, '0.2');
                $('#errorDiv').show();
                $('#errorDiv').removeClass().addClass('alert alert-success');
                $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Success , </strong>Category Added Successfully.");
                GetProduct(0);
            }
            else {
                $('html, body').animate({ scrollTop: 0 }, '0.2');
                $('#errorDiv').show();
                $('#errorDiv').removeClass().addClass('alert alert-error');
                $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Failed , </strong>Category Not Added Successfully.");
            }
        }

        //_______________________________UpdateProduct ____________________________
        function updateProduct() {
            if (ValidateForm() == true) {
                var Product = {};
                Product.Querytype = "update";
                Product.catalogid = $("#<%=ddlcatalog.ClientID%>").val();
                Product.vouchertype = $("#<%=ddlvouchertype.ClientID%>").val();
                Product.catname = $("#<%=Ddl_Category.ClientID%>").val();
                Product.catcode = $("#<%=txtproductCode.ClientID%>").val();
                Product.me = $("#<%=txtme.ClientID%>").val();
                Product.CBRP = $("#<%=txtcbrp.ClientID%>").val();
                Product.LRP = $("#<%=txtlrp.ClientID%>").val();
                Product.comdiscount = $("#<%=textcomdis.ClientID%>").val();
                Product.mb = $("#<%=txtmb.ClientID%>").val();
                Product.shippchargtype = $("#<%=ddlshippingchargetype.ClientID%>").val();
                Product.shippingamt = $("#<%=txtshipping.ClientID%>").val();
                Product.shippingApply = type_value;
                if ($('#<%=Checkbox1.ClientID %>').attr('checked')) {
                    Product.VatApplicable = "1";
                }
                else {

                    Product.VatApplicable = "0";
                }
                Product.catdesc = $("#<%=txtdiscription.ClientID%>").val();
                var isChecked = $('#StatusCheckbox:checked').val() ? true : false;
                Product.Active = isChecked;
                Product.discount = '0';
                Product.cid = productID;
                $.ajax({
                    type: "POST",
                    url: "getData.asmx/ManageCatgory",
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
                $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Success , </strong>Categrory Updated Successfully.");
                GetProduct(0);
            }
            else {
                $('html, body').animate({ scrollTop: 0 }, '0.2');
                $('#errorDiv').show();
                $('#errorDiv').removeClass().addClass('alert alert-error');
                $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Failed , </strong>Categrory Not Updated Successfully.");
            }
        }

        // _________________________ Validate Form _____________

        function ValidateForm() {
            var errorText = "";
            var Comid = 0;
            var category = 0;
            var productQuantity = 0;
            var shippchargtype = 0;
            var vouchertype = 0;
            var shippingamt = "";
            var msp = $("#<%=txtme.ClientID%>").val();
            Comid = $("#<%=ddlcatalog.ClientID%>").val();
            vouchertype = $("#<%=ddlvouchertype.ClientID%>").val();
            shippchargtype = $("#<%=ddlshippingchargetype.ClientID%>").val();
            shippingamt = $("#<%=txtshipping.ClientID%>").val();
            category = $("#<%=Ddl_Category.ClientID%>").val();
            var productCode = $("#<%=txtproductCode.ClientID%>").val();
            var isChecked = $('#StatusCheckbox:checked').val() ? true : false;

            if (Comid == "0") {
                errorText += '&nbsp;<strong>* </strong> Select Company </br>';
                $("#<%=txtproductCode.ClientID%>").focus();
            }
            if (vouchertype == "0") {
                errorText += '&nbsp;<strong>* </strong> Select Voucher Type </br>';
                $("#<%=ddlvouchertype.ClientID%>").focus();
            }
            if (category == "") {
                errorText += '&nbsp;<strong>* </strong> Enter the Category Name </br>';
                $("#<%=Ddl_Category.ClientID%>").focus();
            }
            if (msp == "") {
                errorText += '&nbsp;<strong>* </strong> Enter MSP </br>';
                $("#<%=txtme.ClientID%>").focus();
            }
            if (shippchargtype == "0") {
                errorText += '&nbsp;<strong>* </strong> Select Shipping  Charge Type </br>';
                $("#<%=ddlvouchertype.ClientID%>").focus();
            }

            if (shippingamt == "") {
                errorText += '&nbsp;<strong>* </strong> Enter Shipping Amount </br>';
                $("#<%=txtshipping.ClientID%>").focus();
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

        //----------------------Check Epin Avalailability--------------------------
        function Categorytypevalid() {

            var catalogid = document.getElementById('<%= ddlcatalog.ClientID%>').value

            $.ajax({
                type: "POST",
                url: "getdata.asmx/Categorytypevalid",
                data: "{ catalogid:'" + catalogid + "' }",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: EpinnumberSuccess2,
                error: function (xhr, status, error) {
                    alert(error);
                }

            });
        }
        function EpinnumberSuccess2(Result) {

            var jsonData = Result.d;

            switch (Result.d) {

                case "true":

                    $("#btn_add").removeAttr("disabled");
                    return false;
                    break;

                case "false":

                    $("#btn_add").attr("disabled", "disabled");
                    return false;
                    break;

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
            window.location = "CategoryManage.aspx";
        }
        //_______________________________________________ Print _________________________________________

        //____________________ Enter only Numeric_______________________

        var specialKeys = new Array();
        specialKeys.push(8); //Backspace
        function IsNumeric(e) {
            var keyCode = e.which ? e.which : e.keyCode
            var ret = ((keyCode >= 48 && keyCode <= 57) || specialKeys.indexOf(keyCode) != -1);
            document.getElementById("span_id_ifsccode").style.display = ret ? "none" : "inline";
            return ret;
        }
        function callPrint() {
            w = window.open("printwelcome.htm?name=Product Category List", "", "location=0,status=1,scrollbars=1,width=1000,height=650");
            w.moveTo(0, 0);
        }
        function getMasterSettings() {
            $.ajax({
                type: "POST",
                url: 'getdata.asmx/getMastersettings',
                data: '{}',
                contentType: "application/json; charset=utf-8",
                datatype: 'json',
                success: bindtable,
                error: function (xhr, status, error) {
                    alert(xhr.statusText);
                    alert(xhr.responseText);
                }
            });
        }
        function bindtable(msg) {
            var jsondata = msg.d;
            if (jsondata.length > 0) {
                for (var icount = 0; icount < jsondata.length; icount++) {
                    if (jsondata[icount].Caption == "CompanyMargin") {
                        cm = jsondata[icount].Limits;
                    }
                    if (jsondata[icount].Caption == "DirectMargin") {
                        CBRP = jsondata[icount].Limits;
                    }
                    if (jsondata[icount].Caption == "GenerationLevel") {
                        lrp = jsondata[icount].Limits;
                    }
                    if (jsondata[icount].Caption == "MonthlyBonus") {
                        mb = jsondata[icount].Limits;
                    }
                }
            }
            else {
            }
        }
        function CalcuateMSP() {
            if (document.getElementById("<%=txtme.ClientID %>").value > 0) {
                $('#<%=txtcbrp.ClientID%>').val((parseFloat(CBRP) * parseFloat(document.getElementById("<%=txtme.ClientID %>").value)) / parseFloat(100));
                $('#<%=txtlrp.ClientID%>').val((parseFloat(lrp) * parseFloat(document.getElementById("<%=txtme.ClientID %>").value)) / parseFloat(100));
                $('#<%=textcomdis.ClientID%>').val((parseFloat(cm) * parseFloat(document.getElementById("<%=txtme.ClientID %>").value)) / parseFloat(100));
                $('#<%=txtmb.ClientID%>').val((parseFloat(mb) * parseFloat(document.getElementById("<%=txtme.ClientID %>").value)) / parseFloat(100));
                return false;
            }
            else {
                $("#btSubmit").attr("disabled", "disabled");
                $('html, body').animate({ scrollTop: 0 }, '0.2');
                $("#btSubmit").removeAttr("disabled");
                $('#errorDiv').hide();
            }

        }
        function CalcuateMSP1() {
            $('#<%=txtme.ClientID%>').val(parseFloat(document.getElementById("<%=txtlrp.ClientID %>").value) + parseFloat(document.getElementById("<%=txtcbrp.ClientID %>").value) + parseFloat(document.getElementById("<%=textcomdis.ClientID %>").value) + parseFloat(document.getElementById("<%=txtmb.ClientID %>").value));
            return false;
        }
        function btn_update_onclick() {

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
                        Manage Category <small>Manage Category</small>
                    </h3>
                    <ul class="breadcrumb">
                        <li><a href="Default.aspx"><i class="icon-home"></i></a><span class="divider">&nbsp;</span>
                        </li>
                        <li><a href="#">Voucher Manager</a><span class="divider">&nbsp;</span></li>
                        <li><a href="CategoryManage.aspx">Manage Category</a><span class="divider-last">&nbsp;</span></li>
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
                                <i class="icon-edit"></i>Manage Category</h4>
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
                                            <i id="i6">
                                                <select data-placeholder="-- Select Company --" class="span8" runat="server" id="ddlcatalog"
                                                    tabindex="1" onchange="return Categorytypevalid();">
                                                </select></i>
                                        </div>
                                    </div>
                                    <div id="div2" class="control-group">
                                        <label class="control-label">
                                            Category Name</label>
                                        <div class="controls input-icon">
                                            <input type="text" class="span8" runat="server" id="Ddl_Category" tabindex="1" />
                                            <span id="span1" data-original-title="Enter Valid Product Code" class="tooltips"><i
                                                id="i1"></i></span>
                                        </div>
                                    </div>
                                    <div id="div_border_bcode" class="control-group" style="display: none;">
                                        <label class="control-label">
                                            Category Code</label>
                                        <div class="controls input-icon">
                                            <input type="text" class="span8" runat="server" id="txtproductCode" value="" onkeyup="productCode();"
                                                tabindex="2" />
                                            <span id="span_id_bcode" data-original-title="Enter Valid Category Code" class="tooltips">
                                                <i id="icon_id_bcode"></i>
                                        </div>
                                    </div>
                                    <div id="div7" class="control-group">
                                        <label class="control-label">
                                            Shipping Charge</label>
                                        <div class="controls input-icon">
                                            <i id="i5">
                                                <input type="text" class="span3" onkeypress="if (event.keyCode &lt; 44 || event.keyCode &gt; 57 || event.keyCode==45 || event.keyCode==47) event.returnValue = false;"
                                                    runat="server" id="txtshipping" onkeyup="productCode();" tabindex="3" />
                                                <select data-placeholder="-- Select Company --" class="span5" runat="server" id="ddlshippingchargetype"
                                                    tabindex="-1" onchange="return Categorytypevalid();">
                                                    <option value="0">- Select -</option>
                                                    <option value="InPercent">In Percent</option>
                                                    <option value="InGBP">In GBP </option>
                                                </select>
                                            </i>
                                        </div>
                                    </div>
                                    <div class="control-group">
                                        <label class="control-label">
                                            Shipping Apply</label>
                                        <div class="controls">
                                            <label class="radio">
                                                <div class="radio" id="Div11">
                                                    <span class="checked">
                                                        <input onclick="Free();" runat="server" id="Radio_free" type="radio" name="optionsRadios1"
                                                            value="PerTransaction" checked="" style="opacity: 0;" /></span></div>
                                                Per Transaction
                                            </label>
                                            <label class="radio">
                                                <div class="radio" id="Div12">
                                                    <span class="checked">
                                                        <input onclick="Sold();" runat="server" id="Radio_sold" type="radio" name="optionsRadios1"
                                                            value="MultipleOfQuantity" style="opacity: 0;" /></span></div>
                                                Multiple Of Quantity
                                            </label>
                                        </div>
                                    </div>
                                    <div class="control-group">
                                        <label class="control-label">
                                            VAT Applicable</label>
                                        <div class="controls">
                                            <label class="checkbox">
                                                <input type="checkbox" id="Checkbox1" runat="server" tabindex="8" />
                                            </label>
                                        </div>
                                    </div>
                                    <div id="div_border_add" class="control-group">
                                        <label class="control-label">
                                            Description</label>
                                        <div class="controls input-icon">
                                            <textarea class="span8 " rows="3" runat="server" id="txtdiscription" tabindex="4"></textarea>
                                        </div>
                                    </div>
                                </div>
                                <div class="span6">
                                    <div id="div6" class="control-group">
                                        <label class="control-label">
                                            Voucher Type</label>
                                        <div class="controls input-icon">
                                            <i id="i4">
                                                <select data-placeholder="-- Select Company --" class="span8" runat="server" id="ddlvouchertype"
                                                    tabindex="5" onchange="return Categorytypevalid();">
                                                    <option value="0">- Select Voucher -</option>
                                                    <option value="PhysicalVoucher">Paper Voucher</option>
                                                    <option value="CardBased">Gift Card </option>
                                                    <option value="E-Voucher">E-Voucher</option>
                                                    <option value="Reloadable">Reloadable Card</option>
                                                </select></i>
                                        </div>
                                    </div>
                                    <div id="div5" class="control-group">
                                        <label class="control-label">
                                            MSP (%)</label>
                                        <div class="controls input-icon">
                                            <input type="text" data-mask="100" class="span8" runat="server" id="txtme" tabindex="6"
                                                onkeyup="CalcuateMSP();" maxlength="5" onkeypress="if (event.keyCode &lt; 44 || event.keyCode &gt; 57 || event.keyCode==45 || event.keyCode==47) event.returnValue = false;" />
                                            <span id="span2" data-original-title="Enter MSP" class="tooltips"><i id="i2"></i>
                                            </span>
                                        </div>
                                    </div>
                                    <div id="div8" class="control-group">
                                        <label class="control-label">
                                            CBRP (%)</label>
                                        <div class="controls input-icon">
                                            <input type="text" data-mask="100" class="span8" runat="server" id="txtcbrp" tabindex="7"
                                                onkeyup="CalcuateMSP1();" maxlength="5" onkeypress="if (event.keyCode &lt; 44 || event.keyCode &gt; 57 || event.keyCode==45 || event.keyCode==47) event.returnValue = false;" />
                                            <span id="span4" data-original-title="Enter CBRP" class="tooltips"><i id="i7"></i>
                                            </span>
                                        </div>
                                    </div>
                                    <div id="div10" class="control-group">
                                        <label class="control-label">
                                            LRP (%)</label>
                                        <div class="controls input-icon">
                                            <input type="text" data-mask="100" class="span8" runat="server" id="txtlrp" tabindex="8"
                                                onkeyup="CalcuateMSP1();" maxlength="5" onkeypress="if (event.keyCode &lt; 44 || event.keyCode &gt; 57 || event.keyCode==45 || event.keyCode==47) event.returnValue = false;" />
                                            <span id="span6" data-original-title="Enter LRP" class="tooltips"><i id="i9"></i>
                                            </span>
                                        </div>
                                    </div>
                                    <div id="div4" class="control-group">
                                        <label class="control-label">
                                            Company Margin (%)</label>
                                        <div class="controls input-icon">
                                            <input type="text" class="span8" runat="server" id="textcomdis" tabindex="11" maxlength="5"
                                                onkeyup="CalcuateMSP1();" onkeypress="if (event.keyCode &lt; 44 || event.keyCode &gt; 57 || event.keyCode==45 || event.keyCode==47) event.returnValue = false;" />
                                            <span id="span3" data-original-title="Enter Company Profit" class="tooltips"><i id="i3">
                                            </i></span>
                                        </div>
                                    </div>
                                    <div id="div9" class="control-group">
                                        <label class="control-label">
                                            Monthly Bonus (%)</label>
                                        <div class="controls input-icon">
                                            <input type="text" class="span8" runat="server" id="txtmb" tabindex="9" maxlength="5"
                                                onkeyup="CalcuateMSP1();" onkeypress="if (event.keyCode &lt; 44 || event.keyCode &gt; 57 || event.keyCode==45 || event.keyCode==47) event.returnValue = false;" />
                                            <span id="span5" data-original-title="Enter Monthly Bonus" class="tooltips"><i id="i8">
                                            </i></span>
                                        </div>
                                    </div>
                                    <div id="div3" class="control-group" style="display: none;">
                                        <label class="control-label">
                                            Discount (%)</label>
                                        <div class="controls input-icon">
                                            <input type="text" class="span8" runat="server" id="txtdiscount" tabindex="10" maxlength="5"
                                                onkeypress="if (event.keyCode &lt; 44 || event.keyCode &gt; 57 || event.keyCode==45 || event.keyCode==47) event.returnValue = false;" />
                                            <span id="span_id_ifsccode" data-original-title="IFSC Code : - (XXXX#######) ||  ALPS1234567"
                                                class="tooltips"><i id="icon_id_ifsccode"></i></span>
                                        </div>
                                    </div>
                                    <div class="control-group">
                                        <label class="control-label">
                                            Status</label>
                                        <div class="controls">
                                            <label class="checkbox">
                                                <input type="checkbox" id="StatusCheckbox" tabindex="12" />
                                            </label>
                                        </div>
                                    </div>
                                </div>
                                <div class="span12 center" align="center">
                                    <button class="btn btn-success" type="button" id="btn_add" onclick="javascrip:AddProduct();"
                                        tabindex="13">
                                        <i class=" icon-plus icon-white"></i>Add Category</button>
                                    <button class="btn btn-info" type="button" id="btn_update" onclick="javascrip:updateProduct();"
                                        tabindex="13" onclick="return btn_update_onclick()">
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
                                    <i class="icon-list-ol"></i>Category List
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
                                            <th class="hidden-phone">
                                                Category Name
                                            </th>
                                            <th class="hidden-phone">
                                                Voucher Type
                                            </th>
                                            <th class="hidden-phone">
                                                Description
                                            </th>
                                            <th>
                                                MSP (%)
                                            </th>
                                            <th class="hidden-phone">
                                                Status
                                            </th>
                                            <th>
                                                Option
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
                            Change Category Status</h3>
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
        <script type="text/javascript" src="../assets/data-tables/jquery.dataTables.js"></script>
        <script type="text/javascript" src="../assets/data-tables/DT_bootstrap.js"></script>
        <script type="text/javascript" src="../assets/uniform/jquery.uniform.min.js"></script>
        <script type="text/javascript" src="../assets/fancybox/source/jquery.fancybox.pack.js"></script>
        <script src="../js/scripts.js"></script>
        <!-- END JAVASCRIPTS -->
    </div>
    </span>
</asp:Content>
