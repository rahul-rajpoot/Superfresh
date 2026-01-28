<%@ Page Title="" Language="C#" MasterPageFile="~/BOA/AdminMaster.master" AutoEventWireup="true" CodeFile="SaveProduct.aspx.cs" Inherits="BOA_SaveProduct" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server">
    <script src="d_newdhr/js/jquery-2.1.3.js"></script>
     <link href="https://ajax.googleapis.com/ajax/libs/jqueryui/1.8.1/themes/base/jquery-ui.css" rel="stylesheet" type="text/css"/>
    <script type="text/javascript" src="https://ajax.googleapis.com/ajax/libs/jqueryui/1.8.1/jquery-ui.min.js"></script>  
    <script>
        $(document).ready(function () {
            SearchText();
            SearchTextupdate();
            $("#UpdateProfile").hide();

        });
        function SearchText() {
            $(".autosuggest").autocomplete({
                source: function (request, response) {
                    $.ajax({
                        type: "POST",
                        contentType: "application/json; charset=utf-8",
                        url: "getSellerData.asmx/GetAutoCommodityData",
                        data: "{username:'" + document.getElementById('ddltaxhead').value + "'}",
                        dataType: "json",
                        success: function (data) {
                            response(data.d);
                        },
                        error: function (result) {
                        }
                    });
                }
            });
        }
        function SearchTextupdate() {
            $(".autosuggest1").autocomplete({
                source: function (request, response) {
                    $.ajax({
                        type: "POST",
                        contentType: "application/json; charset=utf-8",
                        url: "getSellerData.asmx/GetAutoCommodityData",
                        data: "{username:'" + document.getElementById('ddltaxheadedit').value + "'}",
                        dataType: "json",
                        success: function (data) {
                            response(data.d);
                        },
                        error: function (result) {

                        }
                    });
                }
            });
        }
    </script>
    <script>

        function NewCheckusernameaAvailbilty() {

            var loginid = $("#<%=txtproductCode.ClientID %>").val();

            $.ajax({
                type: "POST",
                url: "getSellerData.asmx/CheckSKUNO",
                data: "{ SKUNO:'" + loginid + "' }",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: NewSuccessfun,
                error: function (xhr, status, error) {

                }

            });
        }
        function NewSuccessfun(Result) {
            var jsonData = Result.d;
            switch (Result.d) {
                case "true":
                    $('#div29').removeClass().addClass("col-sm-12 error");
                    $('#span22').removeClass("input-warning tooltips input-success tooltips").addClass("input-danger tooltips");
                    $('#i28').removeClass("icon-warning-sign icon-ok").addClass("icon-exclamation-sign");
                    return false;
                    break;
                case "false":
                    $('#div29').removeClass().addClass("col-sm-12 success");
                    $('#span22').removeClass("input-danger tooltips input-warning tooltips").addClass("input-success tooltips");
                    $('#i28').removeClass("icon-warning-sign icon-exclamation-sign").addClass("icon-ok");

                    return false;
                    break;
            }

        }

        var slid = 0;
        var id = '<%= Session["ADID"] %>';
        if (id != undefined && id != '') {

        }
        else {
            window.location = "login.aspx";
        }
        function Showalert() {
            alert('Call JavaScript function from codebehind');
        }
        function AddProductCategory() {

            $.ajax({
                type: "POST",
                url: "saveproduct.aspx/displayvalue",
                data: "{pids:0}",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: SuccessRelateCategory,
                error: function (xhr, status, error) {

                    $('html, body').animate({ scrollTop: 0 }, '0.2');
                    $('#errorDiv').show();
                    $('#errorDiv').removeClass().addClass('alert alert-danger');
                    $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Error , </strong>There are some technical error. Please Try Again.");
                }

            });

            //            $('#tView input[type=checkbox]:checked').each(function () {
            //                alert($(this).val());
            //            });

        }
        function SuccessRelateCategory(successmsg) {

            var result = successmsg.d;
            if (result == 1) {
                $('html, body').animate({ scrollTop: 0 }, '0.2');
                $('#errorDiv').show();
                $('#errorDiv').removeClass().addClass('alert alert-success');
                $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Success, </strong>Record Added successfully.");

            }
            else if (result == 2) {
                $('html, body').animate({ scrollTop: 0 }, '0.2');
                $('#errorDiv').show();
                $('#errorDiv').removeClass().addClass('alert alert-danger');
                $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Failed, </strong>Record Already Exist!");
            }
            else {
                $('html, body').animate({ scrollTop: 0 }, '0.2');
                $('#errorDiv').show();
                $('#errorDiv').removeClass().addClass('alert alert-danger');
                $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Failed, </strong>Record Not Added");
            }
        }

        function changecategory() {
            if ($("#selCategory").val() == 'GARMENTS') {

            }
            else { }

        }

        function ValidateDate(testdate) {
            var Status
            var reg = /^(0[1-9]|1[0-2])\/(0[1-9]|1\d|2\d|3[01])\/(19|20)\d{2}$/;
            if (!reg.test(testdate)) {

                errorText = "Input valid date time";
                return false;
            }
            if (errorText != '') {
                $('html, body').animate({ scrollTop: 0 }, '0.2');
                $('#errorDiv').show();
                $('#errorDiv').removeClass().addClass('alert alert-danger');
                $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Required ,</strong> Some field empty...<br />" + errorText);
                return false;
            }
            else {
                $('#errorDiv').removeClass();
                $('#errorDiv').html('');
                $('#errorDiv').hide();
                return true;
            }
        }

        function checkInpdis(num) {
            var errorText = "";
            var x = num;
            var regex = /^[0-9.]+$/;
            if (x.match(regex)) {

                return true;
            }

        }
        function checkInpgenrel(num) {
            var errorText = "";
            var x = num;
            var regex = /^[0-9.]+$/;
            if (!x.match(regex)) {
                errorText = "Value Should Be Numeric";
            }

            if (errorText != '') {
                $('html, body').animate({ scrollTop: 0 }, '0.2');
                $('#errordiv1').show();
                $('#errordiv1').removeClass().addClass('alert alert-danger');
                $('#errordiv1').html("<button data-dismiss='alert' class='close'>×</button> <strong>Required ,</strong> Some field empty...<br />" + errorText);
                return false;
            }
            else {
                $('#errordiv1').removeClass();
                $('#errordiv1').html('');
                $('#errordiv1').hide();
                return true;
            }

        }

        function AddProductimage() {

            if ($("#<%=hdfproductimgpid.ClientID%>").val() == '') {
                $('html, body').animate({ scrollTop: 0 }, '0.2');
                $('#errorDiv').show();
                $('#errorDiv').removeClass().addClass('alert alert-warning');
                $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Warning, </strong> Please First Add Product!");
                return false;
            }
            else {
                $('#errorDiv').removeClass();
                $('#errorDiv').html('');
                $('#errorDiv').hide();

                var Product = {};
                Product.Querytype = "Insert";

                Product.imgidsA = imgidsA;
                Product.imgidsB = imgidsB;
                Product.imgidsC = imgidsC;
                Product.imgidsD = imgidsD;
                Product.imgidsE = imgidsE;
                //Product.pid = Productidforimage;
                Product.pid = $("#<%=hdfproductimgpid.ClientID%>").val();

                $.ajax({
                    type: "POST",
                    url: "getSellerData.asmx/uploadimage",
                    data: "{proParam:" + JSON.stringify(Product) + " }",
                    contentType: "application/json; charset=utf-8",
                    dataType: "json",
                    success: insertimagesuccess,
                    error: function (xhr, status, error) {
                        $("#btn_update").removeAttr("disabled");
                        $('html, body').animate({ scrollTop: 0 }, '0.2');
                        $('#errorDiv').show();
                        $('#errorDiv').removeClass().addClass('alert alert-danger');
                        $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Error , </strong>There are some technical error. Please Try Again.");
                    }

                });
            }

        }
        function insertimagesuccess(successmsg) {
            debugger;
            $("#btn_update").attr("disabled", "disabled");
            var result = successmsg.d;
            if (result == 1) {
                $('html, body').animate({ scrollTop: 0 }, '0.2');
                $('#errorDiv').show();
                $('#errorDiv').removeClass().addClass('alert alert-success');
                $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Success , </strong>Product Image Added successfully.");
                $('#progressdiv').html('<img src="../img/progress_loading.GIF" />');

                setTimeout(function () {
                    GetProduct(0);
                }, 200);

            }
            else if (result == 2) {
                $('html, body').animate({ scrollTop: 0 }, '0.2');
                $('#errorDiv').show();
                $('#errorDiv').removeClass().addClass('alert alert-danger');
                $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Failed , </strong>Product Image Already Exist!");
            }
            else {
                $('html, body').animate({ scrollTop: 0 }, '0.2');
                $('#errorDiv').show();
                $('#errorDiv').removeClass().addClass('alert alert-danger');
                $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Failed , </strong>Product Image Not Added");
            }
        }

        function Updateimage() {

            var Product = {};
            Product.Querytype = "update";

            Product.imgidsA = imgidsA;
            Product.imgidsB = imgidsB;
            Product.imgidsC = imgidsC;
            Product.imgidsD = imgidsD;
            Product.imgidsE = imgidsE;
            Product.pid = Productidforimage;

            $.ajax({
                type: "POST",
                url: "getSellerData.asmx/uploadimage",
                data: "{proParam:" + JSON.stringify(Product) + " }",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: ProductimageSuccessMsg,
                error: function (xhr, status, error) {
                    $("#btn_update").removeAttr("disabled");
                    $('html, body').animate({ scrollTop: 0 }, '0.2');
                    $('#errordiv1').show();
                    $('#errordiv1').removeClass().addClass('alert alert-danger');
                    $('#errordiv1').html("<button data-dismiss='alert' class='close'>×</button> <strong>Error , </strong>There are some technical error. Please Try Again.");
                }

            });

        }
        function ProductimageSuccessMsg(successmsg) {
            $("#btn_update").attr("disabled", "disabled");
            var result = successmsg.d;

            if (result == "1") {

                $('html, body').animate({ scrollTop: 0 }, '0.2');
                $('#errordiv1').show();
                $('#errordiv1').removeClass().addClass('alert alert-success');
                $('#errordiv1').html("<button data-dismiss='alert' class='close'>×</button> <strong>Success , </strong>Product Image Added successfully.");
                $('#progressdiv').html('<img src="../img/progress_loading.GIF" />');

                setTimeout(function () {
                    GetProduct(0);
                }, 200);

            }
            else if (result == "2") {
                $('html, body').animate({ scrollTop: 0 }, '0.2');
                $('#errordiv1').show();
                $('#errordiv1').removeClass().addClass('alert alert-danger');
                $('#errordiv1').html("<button data-dismiss='alert' class='close'>×</button> <strong>Failed , </strong>Product Image Already Exist!");
            }
            else {
                $('html, body').animate({ scrollTop: 0 }, '0.2');
                $('#errordiv1').show();
                $('#errordiv1').removeClass().addClass('alert alert-danger');
                $('#errordiv1').html("<button data-dismiss='alert' class='close'>×</button> <strong>Failed , </strong>Product Image Not Added");
            }
        }

        function checkAlphaNUmeric(num) {

            var errorText = "";
            var x = num;
            var regex = /^[a-zA-Z0-9]+$/;
            if (!x.match(regex)) {
                $("#<%=txtproductCode.ClientID%>").val("");
                errorText = "Value Should Alpha Numeric";
            }

            if (errorText != '') {
                $('html, body').animate({ scrollTop: 0 }, '0.2');
                $('#errorDiv').show();
                $('#errorDiv').removeClass().addClass('alert alert-danger');
                $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Required ,</strong> Some field empty...<br />" + errorText);
                return false;
            }
            else {
                $('#errorDiv').removeClass();
                $('#errorDiv').html('');
                $('#errorDiv').hide();
                return true;
            }

        }
        function checkIncompaney(num) {
            var errorText = "";
            var x = num;
            var regex = /^[0-9.]+$/;
            if (!x.match(regex)) {
                $("#<%=txtcompanyDiscount.ClientID%>").val("");
                errorText = "Value Should Be Numeric";
            }

            if (errorText != '') {
                $('html, body').animate({ scrollTop: 0 }, '0.2');
                $('#errorDiv').show();
                $('#errorDiv').removeClass().addClass('alert alert-danger');
                $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Required ,</strong> Some field empty...<br />" + errorText);
                return false;
            }
            else {
                $('#errorDiv').removeClass();
                $('#errorDiv').html('');
                $('#errorDiv').hide();
                return true;
            }

        }
        function checkInOffered(num) {
            var errorText = "";
            var x = num;
            var regex = /^[0-9.]+$/;
            if (!x.match(regex)) {
                $("#<%=txtofferedDiscount.ClientID%>").val("");
                errorText = "Value Should Be Numeric";
            }

            if (errorText != '') {
                $('html, body').animate({ scrollTop: 0 }, '0.2');
                $('#errorDiv').show();
                $('#errorDiv').removeClass().addClass('alert alert-danger');
                $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Required ,</strong> Some field empty...<br />" + errorText);
                return false;
            }
            else {
                $('#errorDiv').removeClass();
                $('#errorDiv').html('');
                $('#errorDiv').hide();
                return true;
            }

        }
        function checkInpCompPrice(num) {
            var errorText = "";
            var x = num;
            var regex = /^[0-9.]+$/;
            if (!x.match(regex)) {
                $("#<%=txtCompanyPrice.ClientID%>").val("");
                errorText = "Value Should Be Numeric";
            }

            if (errorText != '') {
                $('html, body').animate({ scrollTop: 0 }, '0.2');
                $('#errorDiv').show();
                $('#errorDiv').removeClass().addClass('alert alert-danger');
                $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Required,</strong> ...<br />" + errorText);
                return false;
            }
            else {
                $('#errorDiv').removeClass();
                $('#errorDiv').html('');
                $('#errorDiv').hide();
                if ($("#ctl00_ContentPlaceHolder1_txtmrp").val() == "") {
                    $("#ctl00_ContentPlaceHolder1_txtCompanyPrice").val("");
                    $('html, body').animate({ scrollTop: 0 }, '0.2');
                    $('#errorDiv').show();
                    $('#errorDiv').removeClass().addClass('alert alert-danger');
                    $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Required ,</strong> ...<br /> Please Enter Price First!");
                    return false;
                }
                else {

                    var discountprice;
                    var disrate;
                    var mrp = $("#ctl00_ContentPlaceHolder1_txtmrp").val()
                    var comprice = $("#ctl00_ContentPlaceHolder1_txtCompanyPrice").val();
                    if (parseFloat(mrp) >= parseFloat(comprice)) {
                        discountprice = parseFloat(mrp) - parseFloat(comprice)
                        disrate = (parseFloat(discountprice) * 100) / parseFloat(mrp)
                        $("#ctl00_ContentPlaceHolder1_txtcompanyDiscount").val(disrate);
                        return true;
                    }
                    else {
                        $("#ctl00_ContentPlaceHolder1_txtCompanyPrice").val("");
                        $("#ctl00_ContentPlaceHolder1_txtcompanyDiscount").val("");
                        $('html, body').animate({ scrollTop: 0 }, '0.2');
                        $('#errorDiv').show();
                        $('#errorDiv').removeClass().addClass('alert alert-danger');
                        $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Required ,</strong> ...<br /> Company Price Should Not Be Greater Than Price!");
                        return false;

                    }
                }
            }

        }
        function checkInpOFerDerprice(num) {
            var errorText = "";
            var x = num;
            var regex = /^[0-9.]+$/;
            if (!x.match(regex)) {
                $("#<%=txtOffredprice.ClientID%>").val("");
                errorText = "Value Should Be Numeric";
            }

            if (errorText != '') {
                $('html, body').animate({ scrollTop: 0 }, '0.2');
                $('#errorDiv').show();
                $('#errorDiv').removeClass().addClass('alert alert-danger');
                $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Required ,</strong> Some field empty...<br />" + errorText);
                return false;
            }
            else {
                $('#errorDiv').removeClass();
                $('#errorDiv').html('');
                $('#errorDiv').hide();
                if ($("#ctl00_ContentPlaceHolder1_txtmrp").val() == "") {
                    $("#ctl00_ContentPlaceHolder1_txtOffredprice").val("");
                    $('html, body').animate({ scrollTop: 0 }, '0.2');
                    $('#errorDiv').show();
                    $('#errorDiv').removeClass().addClass('alert alert-danger');
                    $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Required ,</strong> ...<br /> Please Enter Price First!");
                    return false;
                }
                else {

                    var discountprice;
                    var disrate;
                    var mrp = $("#ctl00_ContentPlaceHolder1_txtmrp").val()
                    var comprice = $("#ctl00_ContentPlaceHolder1_txtOffredprice").val();
                    if (parseFloat(mrp) >= parseFloat(comprice)) {
                        discountprice = parseFloat(comprice)
                        disrate = (parseFloat(discountprice) * 100) / parseFloat(mrp)
                        $("#ctl00_ContentPlaceHolder1_txtofferedDiscount").val(disrate);
                        return true;
                    }
                    else {
                        $("#ctl00_ContentPlaceHolder1_txtOffredprice").val("");
                        $("#ctl00_ContentPlaceHolder1_txtofferedDiscount").val("");
                        $('html, body').animate({ scrollTop: 0 }, '0.2');
                        $('#errorDiv').show();
                        $('#errorDiv').removeClass().addClass('alert alert-danger');
                        $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Required ,</strong> ...<br /> Offer Price Should Not Be Greater Than Price!");
                        return false;

                    }
                }
            }

        }

        function checkInpSellerprice(num) {
            bibdofferprice();
            var errorText = "";
            var x = num;
            var regex = /^[0-9.]+$/;
            var selprice = $("#<%=txtSellerPrice.ClientID%>").val()
            var mrp = $("#<%=txtmrp.ClientID%>").val()
            if (!x.match(regex)) {
                $("#<%=txtSellerPrice.ClientID%>").val("");
                errorText = "Value Should Be Numeric";
            }
            if (mrp == "") {

                errorText = "Enter MRP First!";
            }

            if (parseFloat(mrp) < parseFloat(selprice)) {
                $("#<%=txtSellerPrice.ClientID%>").val("");
                errorText = "Seller price should be less than MRP!";
            }

            if (errorText != '') {
                $('html, body').animate({ scrollTop: 0 }, '0.2');
                $('#errorDiv').show();
                $('#errorDiv').removeClass().addClass('alert alert-danger');
                $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Required ,</strong> Some field empty...<br />" + errorText);
                return false;
            }
            else {
                $("#<%=txtCompanyPrice.ClientID%>").val($("#<%=txtSellerPrice.ClientID%>").val());
                checkInpCompPrice($("#<%=txtSellerPrice.ClientID%>").val());
                $('#errorDiv').removeClass();
                $('#errorDiv').html('');
                $('#errorDiv').hide();
                return true;
            }

        }
        function checkInpprice(num) {
            var errorText = "";
            var x = num;
            var regex = /^[0-9.]+$/;
            var mrp = $("#<%=txtmrp.ClientID%>").val();
            var selprice = $("#<%=txtSellerPrice.ClientID%>").val();

            if (!x.match(regex)) {
                $("#<%=txtmrp.ClientID%>").val("");
                errorText = "Value Should Be Numeric";
            }

            if (errorText != '') {
                $('html, body').animate({ scrollTop: 0 }, '0.2');
                $('#errorDiv').show();
                $('#errorDiv').removeClass().addClass('alert alert-danger');
                $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Required ,</strong> Some field empty...<br />" + errorText);
                return false;
            }
            else {
                $('#errorDiv').removeClass();
                $('#errorDiv').html('');
                $('#errorDiv').hide();
                if ($("#ctl00_ContentPlaceHolder1_txtCompanyPrice").val() != "" && $("#ctl00_ContentPlaceHolder1_txtOffredprice").val() != "") {

                    if ($("#ctl00_ContentPlaceHolder1_txtmrp").val() == "") {
                        $("#ctl00_ContentPlaceHolder1_txtCompanyPrice").val("");
                        $("#ctl00_ContentPlaceHolder1_txtOffredprice").val("");
                        $('html, body').animate({ scrollTop: 0 }, '0.2');
                        $('#errorDiv').show();
                        $('#errorDiv').removeClass().addClass('alert alert-danger');
                        $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Required ,</strong> ...<br /> Please Enter Price First!");
                        return false;
                    }
                    else {

                        var discountprice;
                        var disrate;
                        var discountprices;
                        var oDiscountRate

                        var mrp = $("#ctl00_ContentPlaceHolder1_txtmrp").val()
                        var ofprice = $("#ctl00_ContentPlaceHolder1_txtOffredprice").val();

                        var comprice = $("#ctl00_ContentPlaceHolder1_txtCompanyPrice").val();
                        if ((parseFloat(mrp) >= parseFloat(comprice)) && parseFloat(mrp) >= parseFloat(ofprice)) {
                            discountprice = parseFloat(mrp) - parseFloat(comprice)
                            disrate = (parseFloat(discountprice) * 100) / parseFloat(mrp)
                            $("#ctl00_ContentPlaceHolder1_txtcompanyDiscount").val(disrate);
                            oDiscountRate = parseFloat(ofprice) * 100 / parseFloat(mrp);
                            $("#ctl00_ContentPlaceHolder1_txtofferedDiscount").val(oDiscountRate);
                            return true;
                        }
                        else {
                            var comprice = $("#ctl00_ContentPlaceHolder1_txtCompanyPrice").val();
                            var mrp = $("#ctl00_ContentPlaceHolder1_txtmrp").val()
                            var ofprice = $("#ctl00_ContentPlaceHolder1_txtOffredprice").val();

                            if ((parseFloat(mrp) < parseFloat(comprice))) {
                                $("#ctl00_ContentPlaceHolder1_txtCompanyPrice").val("");
                                $("#ctl00_ContentPlaceHolder1_txtcompanyDiscount").val("");

                                $('html, body').animate({ scrollTop: 0 }, '0.2');
                                $('#errorDiv').show();
                                $('#errorDiv').removeClass().addClass('alert alert-danger');
                                $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Required ,</strong> ...<br /> Company Price Should Not Be Greater Than Price!");

                            }
                            if (parseFloat(mrp) < parseFloat(ofprice)) {
                                $("#ctl00_ContentPlaceHolder1_txtOffredprice").val("");
                                $("#ctl00_ContentPlaceHolder1_txtofferedDiscount").val("");
                                $('html, body').animate({ scrollTop: 0 }, '0.2');
                                $('#errorDiv').show();
                                $('#errorDiv').removeClass().addClass('alert alert-danger');
                                $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Required ,</strong> ...<br /> Offere Price Should Not Be Greater Than Price!");

                            }

                        }
                    }
                }
            }

        }
        function checkInpreorderQty(num) {
            var errorText = "";
            var x = num;
            var regex = /^[0-9]+$/;
            if (!x.match(regex)) {
                $("#<%=txt_seller_discount.ClientID%>").val("");
                errorText = "Value Should Be Numeric";
            }

            if (errorText != '') {
                $('html, body').animate({ scrollTop: 0 }, '0.2');
                $('#errorDiv').show();
                $('#errorDiv').removeClass().addClass('alert alert-danger');
                $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Required ,</strong> Some field empty...<br />" + errorText);
                return false;
            }
            else {
                $('#errorDiv').removeClass();
                $('#errorDiv').html('');
                $('#errorDiv').hide();
                return true;
            }

        }

        function checkInpMaxqty(num) {
            var errorText = "";
            var x = num;
            var regex = /^[0-9]+$/;
            if (!x.match(regex)) {

                errorText = "Value Should Be Numeric";
            }

            if (errorText != '') {
                $('html, body').animate({ scrollTop: 0 }, '0.2');
                $('#errorDiv').show();
                $('#errorDiv').removeClass().addClass('alert alert-danger');
                $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Required ,</strong> Some field empty...<br />" + errorText);
                return false;
            }
            else {
                $('#errorDiv').removeClass();
                $('#errorDiv').html('');
                $('#errorDiv').hide();
                return true;
            }

        }
        function checkInpminqty(num) {
            var errorText = "";
            var x = num;
            var regex = /^[0-9]+$/;
            if (!x.match(regex)) {
                $("#<%=txtfreight.ClientID%>").val("");
                errorText = "Value Should Be Numeric";
            }

            if (errorText != '') {
                $('html, body').animate({ scrollTop: 0 }, '0.2');
                $('#errorDiv').show();
                $('#errorDiv').removeClass().addClass('alert alert-danger');
                $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Required ,</strong> Some field empty...<br />" + errorText);
                return false;
            }
            else {
                $('#errorDiv').removeClass();
                $('#errorDiv').html('');
                $('#errorDiv').hide();
                return true;
            }

        }
        function checkInAvgqty(num) {
            var errorText = "";
            var x = num;
            var regex = /^[0-9]+$/;
            if (!x.match(regex)) {
                $("#<%=txtpurPrice.ClientID%>").val("");
                errorText = "Value Should Be Numeric";
            }

            if (errorText != '') {
                $('html, body').animate({ scrollTop: 0 }, '0.2');
                $('#errorDiv').show();
                $('#errorDiv').removeClass().addClass('alert alert-danger');
                $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Required ,</strong> Some field empty...<br />" + errorText);
                return false;
            }
            else {
                $('#errorDiv').removeClass();
                $('#errorDiv').html('');
                $('#errorDiv').hide();
                return true;
            }

        }
        //validation For Genrel Pricing  *****************************************8

        function checkAlphaNUmericG(num) {
            var errorText = "";
            var x = num;
            var regex = /^[a-zA-Z0-9-_]+$/;
            if (!x.match(regex)) {
                $("#<%=txtpriprodcode.ClientID%>").val("");
                errorText = "Value Should Alpha Numeric";
            }

            if (errorText != '') {
                $('html, body').animate({ scrollTop: 0 }, '0.2');
                $('#errordiv1').show();
                $('#errordiv1').removeClass().addClass('alert alert-danger');
                $('#errordiv1').html("<button data-dismiss='alert' class='close'>×</button> <strong>Required ,</strong> Some field empty...<br />" + errorText);
                return false;
            }
            else {
                $('#errordiv1').removeClass();
                $('#errordiv1').html('');
                $('#errordiv1').hide();
                return true;
            }

        }

        function checkInpCompanypriceG(num) {
            var errorText = "";
            var x = num;
            var regex = /^[0-9.]+$/;
            if (!x.match(regex)) {
                $("#<%=txtpriCompanyPrice.ClientID%>").val("");
                errorText = "Value Should Be Numeric";
            }

            if (errorText != '') {
                $('html, body').animate({ scrollTop: 0 }, '0.2');
                $('#errordiv1').show();
                $('#errordiv1').removeClass().addClass('alert alert-danger');
                $('#errordiv1').html("<button data-dismiss='alert' class='close'>×</button> <strong>Required ,</strong> Some field empty...<br />" + errorText);
                return false;
            }
            else {
                $('#errordiv1').removeClass();
                $('#errordiv1').html('');
                $('#errordiv1').hide();
                if ($("#ctl00_ContentPlaceHolder1_txtprice").val() == "") {
                    $("#ctl00_ContentPlaceHolder1_txtpriCompanyPrice").val("");
                    $('html, body').animate({ scrollTop: 0 }, '0.2');
                    $('#errordiv1').show();
                    $('#errordiv1').removeClass().addClass('alert alert-danger');
                    $('#errordiv1').html("<button data-dismiss='alert' class='close'>×</button> <strong>Required ,</strong> ...<br /> Please Enter Price First!");
                    return false;
                }
                else {

                    var discountprice;
                    var disrate;
                    var mrp = $("#ctl00_ContentPlaceHolder1_txtprice").val()
                    var comprice = $("#ctl00_ContentPlaceHolder1_txtpriCompanyPrice").val();
                    if (parseFloat(mrp) >= parseFloat(comprice)) {
                        discountprice = parseFloat(mrp) - parseFloat(comprice)
                        disrate = (parseFloat(discountprice) * 100) / parseFloat(mrp)
                        $("#ctl00_ContentPlaceHolder1_txtpri_som_discount").val(disrate);
                        return true;
                    }
                    else {
                        $("#ctl00_ContentPlaceHolder1_txtpriCompanyPrice").val("");
                        $("#ctl00_ContentPlaceHolder1_txtpri_som_discount").val("");
                        $('html, body').animate({ scrollTop: 0 }, '0.2');
                        $('#errordiv1').show();
                        $('#errordiv1').removeClass().addClass('alert alert-danger');
                        $('#errordiv1').html("<button data-dismiss='alert' class='close'>×</button> <strong>Required ,</strong> ...<br /> Company Price Should Not Be Greater Than Price!");
                        return false;

                    }
                }
            }

        }
        function checkInSellerpriceG(num) {
            updatebibdofferprice();
            var errorText = "";
            var x = num;
            var regex = /^[0-9.]+$/;
            if (!x.match(regex)) {
                $("#<%=txtprisellerPrice.ClientID%>").val("");
                errorText = "Value Should Be Numeric";
            }

            if (errorText != '') {
                $('html, body').animate({ scrollTop: 0 }, '0.2');
                $('#errordiv1').show();
                $('#errordiv1').removeClass().addClass('alert alert-danger');
                $('#errordiv1').html("<button data-dismiss='alert' class='close'>×</button> <strong>Required ,</strong> Some field empty...<br />" + errorText);
                return false;
            }
            else {
                $('#errordiv1').removeClass();
                $('#errordiv1').html('');
                $('#errordiv1').hide();
                return true;
            }

        }
        function checkInofferedpriceG(num) {
            var errorText = "";
            var x = num;
            var regex = /^[0-9.]+$/;
            if (!x.match(regex)) {
                $("#<%=txtpriOfferedPrice.ClientID%>").val("");
                errorText = "Value Should Be Numeric";
            }

            if (errorText != '') {
                $('html, body').animate({ scrollTop: 0 }, '0.2');
                $('#errordiv1').show();
                $('#errordiv1').removeClass().addClass('alert alert-danger');
                $('#errordiv1').html("<button data-dismiss='alert' class='close'>×</button> <strong>Required ,</strong> Some field empty...<br />" + errorText);
                return false;
            }
            else {
                $('#errordiv1').removeClass();
                $('#errordiv1').html('');
                $('#errordiv1').hide();
                if ($("#ctl00_ContentPlaceHolder1_txtprice").val() == "") {
                    $("#ctl00_ContentPlaceHolder1_txtpriOfferedPrice").val("");
                    $('html, body').animate({ scrollTop: 0 }, '0.2');
                    $('#errordiv1').show();
                    $('#errordiv1').removeClass().addClass('alert alert-danger');
                    $('#errordiv1').html("<button data-dismiss='alert' class='close'>×</button> <strong>Required ,</strong> ...<br /> Please Enter Price First!");
                    return false;
                }
                else {

                    var discountprice;
                    var disrate;
                    var mrp = $("#ctl00_ContentPlaceHolder1_txtprice").val()
                    var comprice = $("#ctl00_ContentPlaceHolder1_txtpriOfferedPrice").val();
                    if (parseFloat(mrp) >= parseFloat(comprice)) {
                        discountprice = parseFloat(comprice)
                        disrate = (parseFloat(discountprice) * 100) / parseFloat(mrp)
                        $("#ctl00_ContentPlaceHolder1_txtpri_discount").val(disrate);
                        return true;
                    }
                    else {
                        $("#ctl00_ContentPlaceHolder1_txtpriOfferedPrice").val("");
                        $("#ctl00_ContentPlaceHolder1_txtpri_discount").val("");
                        $('html, body').animate({ scrollTop: 0 }, '0.2');
                        $('#errordiv1').show();
                        $('#errordiv1').removeClass().addClass('alert alert-danger');
                        $('#errordiv1').html("<button data-dismiss='alert' class='close'>×</button> <strong>Required ,</strong> ...<br /> Offer Price Should Not Be Greater Than Price!");
                        return false;

                    }
                }
            }

        }
        function checkIncompaneyG(num) {
            var errorText = "";
            var x = num;
            var regex = /^[0-9.]+$/;
            if (!x.match(regex)) {
                $("#<%=txtpri_discount.ClientID%>").val("");
                errorText = "Value Should Be Numeric";
            }

            if (errorText != '') {
                $('html, body').animate({ scrollTop: 0 }, '0.2');
                $('#errordiv1').show();
                $('#errordiv1').removeClass().addClass('alert alert-danger');
                $('#errordiv1').html("<button data-dismiss='alert' class='close'>×</button> <strong>Required ,</strong> Some field empty...<br />" + errorText);
                return false;
            }
            else {
                $('#errordiv1').removeClass();
                $('#errordiv1').html('');
                $('#errordiv1').hide();
                return true;
            }

        }
        function checkInOfferedG(num) {
            var errorText = "";
            var x = num;
            var regex = /^[0-9.]+$/;
            if (!x.match(regex)) {
                $("#<%=txtpri_som_discount.ClientID%>").val("");
                errorText = "Value Should Be Numeric";
            }

            if (errorText != '') {
                $('html, body').animate({ scrollTop: 0 }, '0.2');
                $('#errordiv1').show();
                $('#errordiv1').removeClass().addClass('alert alert-danger');
                $('#errordiv1').html("<button data-dismiss='alert' class='close'>×</button> <strong>Required ,</strong> Some field empty...<br />" + errorText);
                return false;
            }
            else {
                $('#errordiv1').removeClass();
                $('#errordiv1').html('');
                $('#errordiv1').hide();
                return true;
            }
            //
        }
        function checkInppriceG(num) {
            var errorText = "";
            var x = num;
            var regex = /^[0-9.]+$/;
            if (!x.match(regex)) {
                $("#<%=txtprice.ClientID%>").val("");
                errorText = "Value Should Be Numeric";
            }

            if (errorText != '') {
                $('html, body').animate({ scrollTop: 0 }, '0.2');
                $('#errordiv1').show();
                $('#errordiv1').removeClass().addClass('alert alert-danger');
                $('#errordiv1').html("<button data-dismiss='alert' class='close'>×</button> <strong>Required ,</strong> Some field empty...<br />" + errorText);
                return false;
            }
            else {
                $('#errordiv1').removeClass();
                $('#errordiv1').html('');
                $('#errordiv1').hide();
                if ($("#ctl00_ContentPlaceHolder1_txtpriCompanyPrice").val() != "" && $("#ctl00_ContentPlaceHolder1_txtpriOfferedPrice").val() != "") {

                    if ($("#ctl00_ContentPlaceHolder1_txtprice").val() == "") {
                        $("#ctl00_ContentPlaceHolder1_txtpriCompanyPrice").val("");
                        $("#ctl00_ContentPlaceHolder1_txtpriOfferedPrice").val("");
                        $('html, body').animate({ scrollTop: 0 }, '0.2');
                        $('#errordiv1').show();
                        $('#errordiv1').removeClass().addClass('alert alert-danger');
                        $('#errordiv1').html("<button data-dismiss='alert' class='close'>×</button> <strong>Required ,</strong> ...<br /> Please Enter Price First!");
                        return false;
                    }
                    else {

                        var discountprice;
                        var disrate;
                        var discountprices;
                        var oDiscountRate

                        var mrp = $("#ctl00_ContentPlaceHolder1_txtprice").val()
                        var ofprice = $("#ctl00_ContentPlaceHolder1_txtpriOfferedPrice").val();

                        var comprice = $("#ctl00_ContentPlaceHolder1_txtpriCompanyPrice").val();
                        if ((parseFloat(mrp) >= parseFloat(comprice)) && parseFloat(mrp) >= parseFloat(ofprice)) {
                            discountprice = parseFloat(mrp) - parseFloat(comprice)
                            disrate = (parseFloat(discountprice) * 100) / parseFloat(mrp)
                            $("#ctl00_ContentPlaceHolder1_txtpri_som_discount").val(disrate);
                            oDiscountRate = parseFloat(ofprice) * 100 / parseFloat(mrp);
                            $("#ctl00_ContentPlaceHolder1_txtpri_discount").val(oDiscountRate);
                            return true;
                        }
                        else {
                            var comprice = $("#ctl00_ContentPlaceHolder1_txtpriCompanyPrice").val();
                            var mrp = $("#ctl00_ContentPlaceHolder1_txtprice").val()
                            var ofprice = $("#ctl00_ContentPlaceHolder1_txtpriOfferedPrice").val();

                            if ((parseFloat(mrp) < parseFloat(comprice))) {
                                $("#ctl00_ContentPlaceHolder1_txtpriCompanyPrice").val("");
                                $("#ctl00_ContentPlaceHolder1_txtpri_som_discount").val("");

                                $('html, body').animate({ scrollTop: 0 }, '0.2');
                                $('#errordiv1').show();
                                $('#errordiv1').removeClass().addClass('alert alert-danger');
                                $('#errordiv1').html("<button data-dismiss='alert' class='close'>×</button> <strong>Required ,</strong> ...<br /> Company Price Should Not Be Greater Than Price!");

                            }
                            if (parseFloat(mrp) < parseFloat(ofprice)) {
                                $("#ctl00_ContentPlaceHolder1_txtpriOfferedPrice").val("");
                                $("#ctl00_ContentPlaceHolder1_txtpri_discount").val("");
                                $('html, body').animate({ scrollTop: 0 }, '0.2');
                                $('#errordiv1').show();
                                $('#errordiv1').removeClass().addClass('alert alert-danger');
                                $('#errordiv1').html("<button data-dismiss='alert' class='close'>×</button> <strong>Required ,</strong> ...<br /> Offere Price Should Not Be Greater Than Price!");

                            }

                        }
                    }
                }
            }

        }
        function checkInpreorderQtyG(num) {
            var errorText = "";
            var x = num;
            var regex = /^[0-9]+$/;
            if (!x.match(regex)) {
                $("#<%=txtreotderQty.ClientID%>").val("");
                errorText = "Value Should Be Numeric";
            }

            if (errorText != '') {
                $('html, body').animate({ scrollTop: 0 }, '0.2');
                $('#errordiv1').show();
                $('#errordiv1').removeClass().addClass('alert alert-danger');
                $('#errordiv1').html("<button data-dismiss='alert' class='close'>×</button> <strong>Required ,</strong> Some field empty...<br />" + errorText);
                return false;
            }
            else {
                $('#errordiv1').removeClass();
                $('#errordiv1').html('');
                $('#errordiv1').hide();
                return true;
            }

        }
        function checkAlphaNUmericurls(num) {
            var errorText = "";
            if (num == "") {

                $('html, body').animate({ scrollTop: 0 }, '0.2');
                $('#errorDiv').show();
                $('#errorDiv').removeClass().addClass('alert alert-danger');
                $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Empty, </strong> Enter Url");
                return false;
            }
            <%--var x = num;
            var regex = "^((http|https)://)?([\w-]+\.)+[\w]+(/[\w- ./?]*)?$";
            if (!x.match(regex)) {

                $("#<%=txturl.ClientID%>").val("");
                errorText = "Enter Valid URL";
            }--%>

            if (errorText != '') {
                $('html, body').animate({ scrollTop: 0 }, '0.2');
                $('#errorDiv').show();
                $('#errorDiv').removeClass().addClass('alert alert-Warning');
                $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Warning, </strong>" + errorText);
                return false;
            }
            else {
                $('#errorDiv').removeClass();
                $('#errorDiv').html('');
                $('#errorDiv').hide();
                return true;
            }

        }

        function checkAlphaNUmericurl(num) {
            var errorText = "";
            if (num == "") {

                $('html, body').animate({ scrollTop: 0 }, '0.2');
                $('#errordiv1').show();
                $('#errordiv1').removeClass().addClass('alert alert-danger');
                $('#errordiv1').html("<button data-dismiss='alert' class='close'>×</button> <strong>Empty, </strong> Enter Url");
                return false;
            }
            var x = num;
            var regex = /^[a-zA-Z0-9_-]+$/;
            if (!x.match(regex)) {

                errorText = "Enter Valid URL";
            }

            if (errorText != '') {
                $('html, body').animate({ scrollTop: 0 }, '0.2');
                $('#errordiv1').show();
                $('#errordiv1').removeClass().addClass('alert alert-Warning');
                $('#errordiv1').html("<button data-dismiss='alert' class='close'>×</button> <strong>Warning, </strong>" + errorText);
                return false;
            }
            else {
                $('#errordiv1').removeClass();
                $('#errordiv1').html('');
                $('#errordiv1').hide();
                return true;
            }

        }

        function checkInpMaxqtyG(num) {
            var errorText = "";
            var x = num;
            var regex = /^[0-9]+$/;
            if (!x.match(regex)) {

                errorText = "Value Should Be Numeric";
            }

            if (errorText != '') {
                $('html, body').animate({ scrollTop: 0 }, '0.2');
                $('#errordiv1').show();
                $('#errordiv1').removeClass().addClass('alert alert-danger');
                $('#errordiv1').html("<button data-dismiss='alert' class='close'>×</button> <strong>Required ,</strong> Some field empty...<br />" + errorText);
                return false;
            }
            else {
                $('#errordiv1').removeClass();
                $('#errordiv1').html('');
                $('#errordiv1').hide();
                return true;
            }

        }
        function checkInpminqtyG(num) {
            var errorText = "";
            var x = num;
            var regex = /^[0-9]+$/;
            if (!x.match(regex)) {
                $("#<%=txtpriMINQuantity.ClientID%>").val("");
                errorText = "Value Should Be Numeric";
            }

            if (errorText != '') {
                $('html, body').animate({ scrollTop: 0 }, '0.2');
                $('#errordiv1').show();
                $('#errordiv1').removeClass().addClass('alert alert-danger');
                $('#errordiv1').html("<button data-dismiss='alert' class='close'>×</button> <strong>Required ,</strong> Some field empty...<br />" + errorText);
                return false;
            }
            else {
                $('#errordiv1').removeClass();
                $('#errordiv1').html('');
                $('#errordiv1').hide();
                return true;
            }

        }
        function checkInAvgqtyG(num) {
            var errorText = "";
            var x = num;
            var regex = /^[0-9]+$/;
            if (!x.match(regex)) {
                $("#<%=txtavgQty.ClientID%>").val("");
                errorText = "Value Should Be Numeric";
            }

            if (errorText != '') {
                $('html, body').animate({ scrollTop: 0 }, '0.2');
                $('#errordiv1').show();
                $('#errordiv1').removeClass().addClass('alert alert-danger');
                $('#errordiv1').html("<button data-dismiss='alert' class='close'>×</button> <strong>Required ,</strong> Some field empty...<br />" + errorText);
                return false;
            }
            else {
                $('#errordiv1').removeClass();
                $('#errordiv1').html('');
                $('#errordiv1').hide();
                return true;
            }

        }
        //end

        function checkInp(num) {
            var errorText = "";
            var x = num;
            var regex = /^[0-9]+$/;
            if (!x.match(regex)) {
                errorText = "Value Should Be Numeric";
            }

            if (errorText != '') {
                $('html, body').animate({ scrollTop: 0 }, '0.2');
                $('#errorDiv').show();
                $('#errorDiv').removeClass().addClass('alert alert-danger');
                $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Required ,</strong> Some field empty...<br />" + errorText);
                return false;
            }
            else {
                $('#errorDiv').removeClass();
                $('#errorDiv').html('');
                $('#errorDiv').hide();
                return true;
            }

        }
        function ProductmangeBox() {
            $("#<%=txtproductCode.ClientID%>").removeAttr("disabled");
            $("#btn_update").hide();
            $("#btn_add").show();
            $('#UpdateProfile').hide();
            $('#ManageProductBox').show();
            return false;
        }
        var Productidforimage;
        function Getpid(pid) {

            $("#<%=hdfpids.ClientID%>").val(pid);

            productID = pid;
            Productidforimage = pid;
            $.ajax({
                type: "POST",
                url: "getSellerData.asmx/GetProductimageList",
                data: "{categoryId:'" + productID + "'}",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: BindProductImage,
                error: function (xhr, status, error) {
                    $('html, body').animate({ scrollTop: 0 }, '0.2');
                    $('#errorDiv').show();
                    $('#errorDiv').removeClass().addClass('alert alert-danger');
                    $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Error , </strong>There are some technical error. Please Try Again.");
                }

            });

            // uploadImages();

        }
        var imgidsA, imgidsB, imgidsC, imgidsD, imgidsE;
        function BindProductImage(productResult) {

            $('#errorDiv').hide();
            var jsonData = productResult.d;
            for (var iCount = 0; iCount < jsonData.length; iCount++) {
                if (jsonData[iCount].PSName == 'A') {
                    small_productImg.src = jsonData[iCount].pName;
                    Large_productImg.href = jsonData[iCount].pName;
                    imgidsA = jsonData[iCount].categoryid
                    //  $("a#Large_productImg").attr('href',
                }
                if (jsonData[iCount].PSName == 'B') {
                    Img1.src = jsonData[iCount].pName;
                    A2.href = jsonData[iCount].pName;
                    imgidsB = jsonData[iCount].categoryid
                }
                if (jsonData[iCount].PSName == 'C') {
                    Img2.src = jsonData[iCount].pName;
                    A3.href = jsonData[iCount].pName;
                    imgidsC = jsonData[iCount].categoryid

                }
                if (jsonData[iCount].PSName == 'D') {
                    Img3.src = jsonData[iCount].pName;
                    A4.href = jsonData[iCount].pName;
                    imgidsD = jsonData[iCount].categoryid

                }

                if (jsonData[iCount].PSName == 'E') {
                    Img4.src = jsonData[iCount].pName;
                    A5.href = jsonData[iCount].pName;
                    imgidsE = jsonData[iCount].categoryid
                }

                if (jsonData[iCount].PSName == 'Default1') {
                    imgidsA = jsonData[iCount].categoryid

                }
                if (jsonData[iCount].PSName == 'Default2') {
                    imgidsB = jsonData[iCount].categoryid

                }
                if (jsonData[iCount].PSName == 'Default3') {
                    imgidsC = jsonData[iCount].categoryid

                }
                if (jsonData[iCount].PSName == 'Default4') {
                    imgidsD = jsonData[iCount].categoryid

                }
                if (jsonData[iCount].PSName == 'Default5') {
                    imgidsE = jsonData[iCount].categoryid

                }
            }

        }
        function ShowprodFeatureDetail(result) {

            $("#exampladdfeture").hide();
            $("#editable-sample_wrapper").show();

        }

        function SetinventoryPolicy(vals) {
            var ismenu = $('#chkInventory:checked').val() ? true : false;
            if ($('#ddltrackinventory').val() == 0) {
                $("#<%=txtpurPrice.ClientID%>").val(0);

                $("#<%=txt_seller_discount.ClientID%>").val(0);
                $("#<%=txtfreight.ClientID%>").val(0);
                $('#uniform-chkInventory').addClass("focus");
                $("#chkInventory").parent("span").removeClass();
                $("#chkInventory").removeAttr('checked')

                $("#chkInventoryDiv").hide();
                $('html, body').animate({ scrollTop: 0 }, '0.2');
                $('#errorDiv').hide();
                $('#errorDiv').removeClass()

            }
            else {

                $("#chkInventoryDiv").show();

                $("#<%=txtpurPrice.ClientID%>").val('');

                $("#<%=txt_seller_discount.ClientID%>").val('');
                $("#<%=txtfreight.ClientID%>").val('');

            }

        }

        function chkValadition() {
            var ismenu = $('#chkInventory:checked').val() ? true : false;
            if ($('#ddltrackinventory').val() == 1 && ismenu == true) {
                $('html, body').animate({ scrollTop: 0 }, '0.2');
                $('#errorDiv').hide();
                $('#errorDiv').removeClass()

            } if ($('#ddltrackinventory').val() == 1 && ismenu == false) {

                $('#uniform-chkInventory').addClass("focus");
                $("#chkInventory").parent("span").removeClass().addClass("checked");
                $("#chkInventory").attr('checked', 'checked');

                $('html, body').animate({ scrollTop: 0 }, '0.2');
                $('#errorDiv').show();

                $('#errorDiv').removeClass().addClass('alert alert-warning');
                $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Warning, </strong> Not Allowed, Change  Inventory Policy.");

            }
            if ($('#ddltrackinventory').val() == 0 && ismenu == false) {
                $('#chkInventoryDiv').hide();
                $('html, body').animate({ scrollTop: 0 }, '0.2');
                $('#errorDiv').hide();
                $('#errorDiv').removeClass()
            }

        }
        // for update
        function SetinventoryPolicyG(vals) {
            var ismenu = $('#chkInventoryG:checked').val() ? true : false;
            if ($('#ddltrackinventoryG').val() == 0) {

                $("#chkInventoryDivG").hide();
                $('html, body').animate({ scrollTop: 0 }, '0.2');
                $('#errordiv1').hide();
                $('#errordiv1').removeClass()
                $('#uniform-chkInventoryG').removeClass("focus");
                $("#chkInventoryG").parent("span").removeClass();
                $("#chkInventoryG").removeAttr('checked')

            }
            else {

                $("#chkInventoryDivG").show();
                $('html, body').animate({ scrollTop: 0 }, '0.2');
                $('#errordiv1').hide();

            }

        }

        function chkValaditionG() {
            var ismenu = $('#chkInventoryG:checked').val() ? true : false;
            if ($('#ddltrackinventoryG').val() == 1 && ismenu == true) {
                $('html, body').animate({ scrollTop: 0 }, '0.2');
                $('#errordiv1').hide();
                $('#errordiv1').removeClass()

            } if ($('#ddltrackinventoryG').val() == 1 && ismenu == false) {

                $('#uniform-chkInventoryG').addClass("focus");
                $("#chkInventoryG").parent("span").removeClass().addClass("checked");
                $("#chkInventoryG").attr('checked', 'checked');

                $('html, body').animate({ scrollTop: 0 }, '0.2');
                $('#errordiv1').show();

                $('#errordiv1').removeClass().addClass('alert alert-warning');
                $('#errordiv1').html("<button data-dismiss='alert' class='close'>×</button> <strong>Warning, </strong> Not Allowed, Change  Inventory Policy.");

            }
            if ($('#ddltrackinventoryG').val() == 0 && ismenu == false) {
                $('#chkInventoryDivG').hide();
                $('html, body').animate({ scrollTop: 0 }, '0.2');
                $('#errordiv1').hide();
                $('#errordiv1').removeClass()
            }

        }
        //------------------------------------------------------------------------------------------------------------------------------------------------------------

        //________________________ Document Ready
        $(document).ready(function () {
            $("#<%=txtpurPrice.ClientID%>").val(0);

            $("#<%=txt_seller_discount.ClientID%>").val(0);
            $("#<%=txtfreight.ClientID%>").val(0);

            $('#UpdateProfile').addClass('DisplayNone');
            $("#chkInventoryDiv").hide();
            $("#btn_update").hide();
            $("#btn_add").show();

            $('#fileuploadDiv').addClass('DisplayNone');
            $('#ManageProductBox').addClass('DisplayNone');
            $("#Button7").hide();

            // $("#divProductList").hide();
            //  UIJQueryUI.init();
            //   alert('hh');
            getCommodity();
            getCategory();
            brandGetCategoryLists(0);
            $('#progressdiv').html('<img src="../img/progress_loading.GIF" />');
            setTimeout(function () {
                GetProduct(0);
            }, 200);
            $('#progressdiv').html('');
            //             $('#prog').addClass('DisplayNone');

        });

        // Bind Commodity
        function getCommodity() {

            $.ajax({
                type: "POST",
                url: "getSellerData.asmx/GetcommodityList",
                //Pass the "Count" parameter, via JSON object.
                data: "{CID:'" + slid + "'}",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: BuildCommodityDropDownList,
                error: function (xhr, status, error) {

                }

            });
        }
        function BuildCommodityDropDownList(result) {
            var JoinCtr = 0;
            var RechargeCtr = 0;
            var table = '<option  value="0" >  Select Commodity  </option>';
            var jsonData = result.d;
            for (var iCount = 0; iCount < jsonData.length; iCount++) {
                table += '<option value=' + jsonData[iCount].comid + '>' + jsonData[iCount].comname + '</option>';
            }
            $('#dlcommodity').html(table);
            $('#dlcommodityEdit').html(table);

        }
        // bind Category in drop downlist

        function getCategory() {

            $.ajax({
                type: "POST",
                url: "getSellerData.asmx/getCategory",
                //Pass the "Count" parameter, via JSON object.
                data: "{slid:'" + slid + "'}",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: BuildCategoryDropDownList,
                error: function (xhr, status, error) {

                }

            });
        }
        function BuildCategoryDropDownList(result) {
            var JoinCtr = 0;
            var RechargeCtr = 0;
            var table = '<option  value="0" >  Select Category  </option>';
            var jsonData = result.d;
            for (var iCount = 0; iCount < jsonData.length; iCount++) {
                table += '<option value=' + jsonData[iCount].categoryid + '>' + jsonData[iCount].CategoryName + '</option>';
            }
            $('#selCategory').html(table);

            $('#ddtxtcatid').html(table);

            var table1 = '<option  value="0" >  Select Tax Head  </option>';

            $('#ddltaxhead').html(table1);

        }

        //// Commodity--Tax

        function changecommodity() {
            if ($("#dlcommodity").val() == '0') {
                // alert('Select Commodity');
            }
            else {
                getTaxHead($("#dlcommodity").val());
            }

        }
        function changecommodityEdit() {
            if ($("#dlcommodityEdit").val() == '0') {
                //alert('Select Commodity');
            }
            else {
                getTaxHeadedit($("#dlcommodityEdit").val());

            }

        }

        function getTaxHead(ComoID) {

            $.ajax({
                type: "POST",
                url: "getSellerData.asmx/getTaxHead",
                //Pass the "Count" parameter, via JSON object.
                data: "{ComoID:'" + ComoID + "'}",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: BuildTaxHeadDropDownList,
                error: function (xhr, status, error) {

                }

            });
        }
        function BuildTaxHeadDropDownList(result) {
            var JoinCtr = 0;
            var RechargeCtr = 0;
            var table = '<option  value="0" >  Select Tax Head  </option>';
            var jsonData = result.d;
            for (var iCount = 0; iCount < jsonData.length; iCount++) {
                table += '<option value=' + jsonData[iCount].categoryid + '>' + jsonData[iCount].CategoryName + '</option>';
            }
            $('#ddltaxhead').html(table);

        }
        function getTaxHeadedit(ComoID) {

            $.ajax({
                type: "POST",
                url: "getSellerData.asmx/getTaxHead",
                //Pass the "Count" parameter, via JSON object.
                data: "{ComoID:'" + ComoID + "'}",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: BuildTaxHeadeditDropDownList,
                error: function (xhr, status, error) {

                }

            });
        }
        function BuildTaxHeadeditDropDownList(result) {
            var JoinCtr = 0;
            var RechargeCtr = 0;
            var table = '<option  value="0" >  Select Tax Head  </option>';
            var jsonData = result.d;
            for (var iCount = 0; iCount < jsonData.length; iCount++) {
                table += '<option value=' + jsonData[iCount].categoryid + '>' + jsonData[iCount].CategoryName + '</option>';
            }

            $('#ddltaxheadedit').html(table);
            $('#ddltaxheadedit').val(Taxheadid);

        }

        // get Max pid for upload image
        function GetproductimageMaxpid(pid) {

            var _Category = {};
            _Category.pid = pid;
            $.ajax({
                type: "POST",
                url: "getSellerData.asmx/getmaxpidforUpload",
                data: "{category:" + JSON.stringify(_Category) + " }",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: Getimageproductpid,
                error: function (xhr, status, error) {
                    $('html, body').animate({ scrollTop: 0 }, '0.2');
                    $('#errorDiv').show();
                    $('#errorDiv').removeClass().addClass('alert alert-danger');
                    $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Error , </strong>There are some technical error. Please Try Again.");
                }

            });
        }

        function Getimageproductpid(result) {
            var JoinCtr = 0;
            var RechargeCtr = 0;

            var jsonData = result.d;

            $("#<%=hdfproductimgpid.ClientID%>").val(jsonData[0].pid);
            uploadImagesFirst();

        }
        //____________________________ Pcode Check ______________
        function showimagepreview(input) {
            if (input.files && input.files[0]) {
                var filerdr = new FileReader();
                filerdr.onload = function (e) {
                    $('#Img5').attr('src', e.target.result);
                }
                filerdr.readAsDataURL(input.files[0]);
                alert("ok");
            }
        }
        var pcodebool = false;
        var imageurl1 = '../ProductImages/Default.jpg';
        var imageurl2 = '../ProductImages/Default.jpg';
        var imageurl3 = '../ProductImages/Default.jpg';
        var imageurl4 = '../ProductImages/Default.jpg';
        var imageurl5 = '../ProductImages/Default.jpg';
        function uploadImagesFirst() {
            var CategoryCode = $("#<%=hdfproductimgpid.ClientID%>").val();
            if (CategoryCode != "") {

                if ($("#<%=FileUpload1.ClientID %>").val() == '') {

                    var productCode = "A";

                    var QueryString = CategoryCode + '/' + productCode;
                    $("#<%=FileUpload1.ClientID %>").fileUpload({
                        'uploader': '../js/uplodify/uploader.swf',
                        'cancelImg': '../images/CancelImages.png',
                        'buttonText': 'Browse Files',
                        'script': '../Handler/Productupload.ashx?CategoryID=' + QueryString,
                        'folder': 'ProductImages',
                        'fileDesc': 'Image Files',
                        'fileExt': '*.jpg;*.jpeg;*.gif;*.png',

                        'multi': true,
                        'auto': true

                    });

                }
                if ($("#<%=FileUpload7.ClientID %>").val() == '') {
                    var productCode = "B";

                    var QueryString = CategoryCode + '/' + productCode;

                    $("#<%=FileUpload7.ClientID %>").fileUpload({
                        'uploader': '../js/uplodify/uploader.swf',
                        'cancelImg': '../images/CancelImages.png',
                        'buttonText': 'Browse Files',
                        'script': '../Handler/Productupload.ashx?CategoryID=' + QueryString,
                        'folder': 'ProductImages',
                        'fileDesc': 'Image Files',
                        'fileExt': '*.jpg;*.jpeg;*.gif;*.png',
                        'multi': true,
                        'auto': true
                    });
                }
                if ($("#<%=FileUpload8.ClientID %>").val() == '') {
                    var productCode = "C";

                    var QueryString = CategoryCode + '/' + productCode;

                    $("#<%=FileUpload8.ClientID %>").fileUpload({
                        'uploader': '../js/uplodify/uploader.swf',
                        'cancelImg': '../images/CancelImages.png',
                        'buttonText': 'Browse Files',
                        'script': '../Handler/Productupload.ashx?CategoryID=' + QueryString,
                        'folder': 'ProductImages',
                        'fileDesc': 'Image Files',
                        'fileExt': '*.jpg;*.jpeg;*.gif;*.png',
                        'multi': true,
                        'auto': true
                    });
                }
                if ($("#<%=FileUpload9.ClientID %>").val() == '') {
                    var productCode = "D";

                    var QueryString = CategoryCode + '/' + productCode;

                    $("#<%=FileUpload9.ClientID %>").fileUpload({
                        'uploader': '../js/uplodify/uploader.swf',
                        'cancelImg': '../images/CancelImages.png',
                        'buttonText': 'Browse Files',
                        'script': '../Handler/Productupload.ashx?CategoryID=' + QueryString,
                        'folder': 'ProductImages',
                        'fileDesc': 'Image Files',
                        'fileExt': '*.jpg;*.jpeg;*.gif;*.png',
                        'multi': true,
                        'auto': true
                    });
                }
                if ($("#<%=FileUpload10.ClientID %>").val() == '') {
                    var productCode = "E";

                    var QueryString = CategoryCode + '/' + productCode;

                    $("#<%=FileUpload10.ClientID %>").fileUpload({
                        'uploader': '../js/uplodify/uploader.swf',
                        'cancelImg': '../images/CancelImages.png',
                        'buttonText': 'Browse Files',
                        'script': '../Handler/Productupload.ashx?CategoryID=' + QueryString,
                        'folder': 'ProductImages',
                        'fileDesc': 'Image Files',
                        'fileExt': '*.jpg;*.jpeg;*.gif;*.png',
                        'multi': true,
                        'auto': true
                    });
                }

            }

        }
        function uploadImages() {
            var CategoryCode = $("#<%=hdfpids.ClientID%>").val();
            if (CategoryCode != "") {
                //                $('#errorDiv').hide();
                //                $('#fileuploadDiv').removeClass('DisplayNone');

                if ($("#<%=FileUpload2.ClientID %>").val() == '') {

                    var productCode = "A";

                    var QueryString = CategoryCode + '/' + productCode;
                    $("#<%=FileUpload2.ClientID %>").fileUpload({
                        'uploader': '../js/uplodify/uploader.swf',
                        'cancelImg': '../images/CancelImages.png',
                        'buttonText': 'Browse Files',
                        'script': '../Handler/Productupload.ashx?CategoryID=' + QueryString,
                        'folder': 'ProductImages',
                        'fileDesc': 'Image Files',
                        'fileExt': '*.jpg;*.jpeg;*.gif;*.png',
                        'multi': true,
                        'auto': true
                    });
                }
                if ($("#<%=FileUpload3.ClientID %>").val() == '') {
                    var productCode = "B";

                    var QueryString = CategoryCode + '/' + productCode;

                    $("#<%=FileUpload3.ClientID %>").fileUpload({
                        'uploader': '../js/uplodify/uploader.swf',
                        'cancelImg': '../images/CancelImages.png',
                        'buttonText': 'Browse Files',
                        'script': '../Handler/Productupload.ashx?CategoryID=' + QueryString,
                        'folder': 'ProductImages',
                        'fileDesc': 'Image Files',
                        'fileExt': '*.jpg;*.jpeg;*.gif;*.png',
                        'multi': true,
                        'auto': true
                    });
                }
                if ($("#<%=FileUpload4.ClientID %>").val() == '') {
                    var productCode = "C";

                    var QueryString = CategoryCode + '/' + productCode;

                    $("#<%=FileUpload4.ClientID %>").fileUpload({
                        'uploader': '../js/uplodify/uploader.swf',
                        'cancelImg': '../images/CancelImages.png',
                        'buttonText': 'Browse Files',
                        'script': '../Handler/Productupload.ashx?CategoryID=' + QueryString,
                        'folder': 'ProductImages',
                        'fileDesc': 'Image Files',
                        'fileExt': '*.jpg;*.jpeg;*.gif;*.png',
                        'multi': true,
                        'auto': true
                    });
                }
                if ($("#<%=FileUpload5.ClientID %>").val() == '') {
                    var productCode = "D";

                    var QueryString = CategoryCode + '/' + productCode;

                    $("#<%=FileUpload5.ClientID %>").fileUpload({
                        'uploader': '../js/uplodify/uploader.swf',
                        'cancelImg': '../images/CancelImages.png',
                        'buttonText': 'Browse Files',
                        'script': '../Handler/Productupload.ashx?CategoryID=' + QueryString,
                        'folder': 'ProductImages',
                        'fileDesc': 'Image Files',
                        'fileExt': '*.jpg;*.jpeg;*.gif;*.png',
                        'multi': true,
                        'auto': true
                    });
                }
                if ($("#<%=FileUpload6.ClientID %>").val() == '') {
                    var productCode = "E";

                    var QueryString = CategoryCode + '/' + productCode;

                    $("#<%=FileUpload6.ClientID %>").fileUpload({
                        'uploader': '../js/uplodify/uploader.swf',
                        'cancelImg': '../images/CancelImages.png',
                        'buttonText': 'Browse Files',
                        'script': '../Handler/Productupload.ashx?CategoryID=' + QueryString,
                        'folder': 'ProductImages',
                        'fileDesc': 'Image Files',
                        'fileExt': '*.jpg;*.jpeg;*.gif;*.png',
                        'multi': true,
                        'auto': true
                    });
                }

            }

        }

        function calculatesellingprice() {
            var totalmrp;
            var mrp = $("#<%=txtmrp.ClientID%>").val();
            var disc = $("#<%=txt_seller_discount.ClientID%>").val();
            var purchaseprice = $("#<%=txtpurPrice.ClientID%>").val();
            checkInpdis(disc);
            if (mrp == "") {
                $('html, body').animate({ scrollTop: 0 }, '0.2');
                $('#errorDiv').show();
                $('#errorDiv').removeClass().addClass('alert alert-danger');
                $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Wrong , </strong> Please Enter M.R.P.");

            }
            if (disc == "") {

                $('html, body').animate({ scrollTop: 0 }, '0.2');
                $('#errorDiv').show();
                $('#errorDiv').removeClass().addClass('alert alert-danger');
                $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Wrong , </strong> Please Enter Seller Discount");

            }
            else {
                $('html, body').animate({ scrollTop: 0 }, '0.2');
                $('#errorDiv').hide();
                $('#errorDiv').removeClass()
            }

            totalmrp = (parseFloat(mrp) * parseFloat(disc)) / 100;
            var totalsellingprice = parseFloat(mrp) - parseFloat(totalmrp);

            if (purchaseprice == "") {
                $('html, body').animate({ scrollTop: 0 }, '0.2');
                $('#errorDiv').show();
                $('#errorDiv').removeClass().addClass('alert alert-danger');
                $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Wrong , </strong> Please Enter Purchase Price");

            }

        }
        //txtpri_discount txtpri_profit txtpri_selling_price txtpri_purchase_price txtpri_mrp
        function calculatesellingpricegf() {
            var totalmrp;
            var mrp = $("#<%=txtavgQty.ClientID%>").val();
            var disc = $("#<%=txtpri_discount.ClientID%>").val();

            if (!checkInpdis(disc)) {

                $('html, body').animate({ scrollTop: 0 }, '0.2');
                $('#errordiv1').show();
                $('#errordiv1').removeClass().addClass('alert alert-danger');
                $('#errordiv1').html("<button data-dismiss='alert' class='close'>×</button> <strong>Wrong , </strong> Discount Should Be Numeric");
                return false;
            }
            if (!checkInpdis(mrp)) {

                $('html, body').animate({ scrollTop: 0 }, '0.2');
                $('#errordiv1').show();
                $('#errordiv1').removeClass().addClass('alert alert-danger');
                $('#errordiv1').html("<button data-dismiss='alert' class='close'>×</button> <strong>Wrong , </strong> M.R.P Should Be Numeric");
                return false;
            }
            if (!checkInpdis(purchaseprice)) {

                $('html, body').animate({ scrollTop: 0 }, '0.2');
                $('#errordiv1').show();
                $('#errordiv1').removeClass().addClass('alert alert-danger');
                $('#errordiv1').html("<button data-dismiss='alert' class='close'>×</button> <strong>Wrong , </strong> Purchase Price Should Be Numeric");
                return false;
            }
            if (mrp == "") {
                $('html, body').animate({ scrollTop: 0 }, '0.2');
                $('#errordiv1').show();
                $('#errordiv1').removeClass().addClass('alert alert-danger');
                $('#errordiv1').html("<button data-dismiss='alert' class='close'>×</button> <strong>Wrong , </strong> Please Enter M.R.P.");

            }
            if (disc == "") {

                $('html, body').animate({ scrollTop: 0 }, '0.2');
                $('#errordiv1').show();
                $('#errordiv1').removeClass().addClass('alert alert-danger');
                $('#errordiv1').html("<button data-dismiss='alert' class='close'>×</button> <strong>Wrong , </strong> Please Enter Seller Discount");

            }
            else {
                $('html, body').animate({ scrollTop: 0 }, '0.2');
                $('#errordiv1').hide();
                $('#errordiv1').removeClass()
            }

            totalmrp = (parseFloat(mrp) * parseFloat(disc)) / 100;
            var totalsellingprice = parseFloat(mrp) - parseFloat(totalmrp);

            if (purchaseprice == "") {
                $('html, body').animate({ scrollTop: 0 }, '0.2');
                $('#errordiv1').show();
                $('#errordiv1').removeClass().addClass('alert alert-danger');
                $('#errordiv1').html("<button data-dismiss='alert' class='close'>×</button> <strong>Wrong , </strong> Please Enter Purchase Price");

            }
            $("#<%=txtreotderQty.ClientID%>").val(totalsellingprice.toFixed(2));
            var profit = parseFloat(totalsellingprice) - parseFloat(purchaseprice);

        }

        function productCode() {

            var category = {};
            category.cid = $("#<%=txtproductCode.ClientID%>").val();

            $.ajax({
                type: "POST",
                url: "getSellerData.asmx/CheckCategoryCode",
                data: "{category:" + JSON.stringify(category) + " }",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: statusPcodeResult,
                error: function (xhr, status, error) {
                    $('html, body').animate({ scrollTop: 0 }, '0.2');
                    $('#errorDiv').show();
                    $('#errorDiv').removeClass().addClass('alert alert-danger');
                    $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Error , </strong>There are some technical error. Please Try Again.");
                }

            });
        }

        function statusPcodeResult(result) {
            var jsonResult = result.d;
            if (jsonResult <= 0) {
                pcodebool = true;
                $('#div_border_bcode').removeClass().addClass("col-sm-6 success");
                $('#span_id_bcode').removeClass().addClass("input-success tooltips");
                $('#icon_id_bcode').removeClass().addClass("icon-ok");
                return true;
            }
            else {
                $('#div_border_bcode').removeClass().addClass("col-sm-6 error");
                $('#span_id_bcode').removeClass().addClass("input-danger tooltips");
                $('#icon_id_bcode').removeClass().addClass("icon-exclamation-sign");
                return false;
            }

        }

        //______________   Bind Category List ________________

        // bind Category in drop downlist

        //______________   Bind SubCategory List ________________

        // bind SubCategory in drop downlist
        function getProductList(categoryid) {

            var _Category = {};
            var table = '<option  value="0" >  Loading....  </option>';
            $('#ddlproduct').html(table);
            $('#ddlproduct').html(table);
            _Category.categoryid = categoryid;
            $.ajax({
                type: "POST",
                url: "getSellerData.asmx/productlists",
                data: "{category:" + JSON.stringify(_Category) + " }",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: BuildProductDropDownList,
                error: function (xhr, status, error) {
                    $('html, body').animate({ scrollTop: 0 }, '0.2');
                    $('#errorDiv').show();
                    $('#errorDiv').removeClass().addClass('alert alert-danger');
                    $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Error , </strong>There are some technical error. Please Try Again.");
                }

            });
        }

        function BuildProductDropDownList(result) {
            var JoinCtr = 0;
            var RechargeCtr = 0;
            var table = '<option  value="0" >  Select Product Name  </option>';
            var jsonData = result.d;
            for (var iCount = 0; iCount < jsonData.length; iCount++) {
                table += '<option value=' + jsonData[iCount].pid + '>' + jsonData[iCount].pName + '</option>';
            }
            $('#ddlproduct').html(table);
            $('#ddlproduct').html(table);

        }

        //______________   Bind Brand List ________________

        // bind Brand in drop downlist
        function brandGetCategoryLists(categoryid) {
            var _Category = {};
            _Category.categoryid = categoryid;
            $.ajax({
                type: "POST",
                url: "getSellerData.asmx/BrandGetCategory",
                data: "{category:" + JSON.stringify(_Category) + " }",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: BuildBrandDropDownList,
                error: function (xhr, status, error) {
                    $('html, body').animate({ scrollTop: 0 }, '0.2');
                    $('#errorDiv').show();
                    $('#errorDiv').removeClass().addClass('alert alert-danger');
                    $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Error , </strong>There are some technical error. Please Try Again.");
                }

            });
        }

        function BuildBrandDropDownList(result) {
            var JoinCtr = 0;
            var RechargeCtr = 0;
            var table = '<option  value="0" >  Select Brand Name  </option>';
            var jsonData = result.d;
            for (var iCount = 0; iCount < jsonData.length; iCount++) {
                table += '<option value=' + jsonData[iCount].brandid + '>' + jsonData[iCount].brandname + '</option>';
            }
            $('#ddlBrandname').html(table);
            $('#ddlpribrand').html(table);

        }

        //end brand Binding
        //____________________   Bind Product Details ____________________
        function GetProduct(productid) {
            var _ProductParam = 0;
            //      _ProductParam.Productid = '0';
            $.ajax({
                type: "POST",
                url: "getSellerData.asmx/GetSaveProdCategoryList",
                data: "{categoryId:'" + _ProductParam + "',SLID:'" + slid + "'}",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: BindProductList,
                error: function (xhr, status, error) {
                    $('html, body').animate({ scrollTop: 0 }, '0.2');
                    $('#errorDiv').show();
                    $('#errorDiv').removeClass().addClass('alert alert-danger');
                    $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Error , </strong>There are some technical error. Please Try Again.");
                    alert("There are some technical error. Please Try Again.");
                }

            });
        }
        function BindProductList(result) {

            var table = '';
            var jsonData = result.d;

            for (var iCount = 0; iCount < jsonData.length; iCount++) {
                //      categoryid pid  pCode Pcat PSName pName actualcost expenseRate mrp directdiscount dp netprofit
                var row = '<tr>';
                row += '<td>' + (iCount + 1) + '</td>';
                row += '<td >' + jsonData[iCount].pCode + '</td>';
                row += '<td >' + jsonData[iCount].pName + '</td>';
                row += '<td style="text-align:right; padding-right:35px;">' + parseFloat(jsonData[iCount].mrp).toFixed(2) + '/' + parseFloat(jsonData[iCount].dp).toFixed(2) + '</td>';
                row += '<td style="text-align:right; padding-right:35px;display:none">' + parseFloat(jsonData[iCount].dp).toFixed(2) + '</td>';
                row += '<td style="text-align:right; padding-right:35px;">' + parseFloat(jsonData[iCount].bv).toFixed(2) + '<span class="hidden-desktop hidden-tablet"><strong> </strong></span></td>';

    //            row += '<td style="text-align:right; padding-right:35px;">' + parseFloat(jsonData[iCount].CourierCharge).toFixed(2) + '</td>';
                //row += '<td style="text-align:right; padding-right:35px;">' + parseFloat(jsonData[iCount].cart_margin).toFixed(2) + '</td>';
                if (jsonData[iCount].productType == "1") {
                    row += '<td style="text-align:center; padding-right:35px;"><span class="label label-success">Yes</span></td>';
                }
                else {
                    row += '<td style="text-align:center; padding-right:35px;">No</td>';
                }
                row += '<td class="hidden-phone"> <span class="label label-' + jsonData[iCount].activeclass + '">' + jsonData[iCount].pActive + '</span></td><strong>/</strong>';
                if (jsonData[iCount].min_qty == "1") {
                    row += '<td> <span class="label label-success">Yes</span></td>';
                }
                else {
                    row += '<td> <span class="label label-warning">No</span></td>';
                }

                row += '<td class="hidden-phone"> <a href="#myModal3" data-toggle="modal" onclick="return Edit(' + jsonData[iCount].pid + ');" style="text-decoration:none;"><i class="icon-pencil"></i><span class="hidden-phone">  Edit </span> </a> | <a href="ProductAdd_iamges.aspx?data=' + jsonData[iCount].pid + '"> Manage Image</a></td>';
  //              row += '<td class="hidden-phone">  </td>';

                row += '</tr>';
                table += row;
            }

            $('#RepMsg').html(table);
            $('#example').dataTable().val(table);
            $('#progressdiv').html('');

        }

        //____________________   Bind Product Feature Details ____________________

        function GetProductFeature(fcatid) {
            var _Category = {};
            _Category.fcatid = fcatid;
            _Category.pid = $("#<%=hdfpid.ClientID%>").val();
            $("#<%=fcatids.ClientID%>").val(fcatid);

            $.ajax({
                type: "POST",
                url: "getSellerData.asmx/subGetfeatureCategorylista",
                data: "{category:" + JSON.stringify(_Category) + " }",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: BindAddProductFeatureList,

                error: function (xhr, status, error) {
                    $('html, body').animate({ scrollTop: 0 }, '0.2');
                    $('#errorDiv').show();
                    $('#errorDiv').removeClass().addClass('alert alert-danger');
                    $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Error , </strong>There are some technical error. Please Try Again.");
                }

            });
        }
        function BindAddProductFeatureList(result) {
            var table = '';
            var jsonData = result.d;
            var counts = 0;
            $("#editable-sample_wrapper").hide();

            if (jsonData.length > 0) {
                $("#exampladdfeture").show();
                var rows = '<tr style="background-color: #F0F0F0"><th> # </th> <th>Properties</th><th>Details</th></tr>';
                for (var iCount = 0; iCount < jsonData.length; iCount++) {

                    var row = '<tr>';
                    row += '<td>' + (iCount + 1) + '</td>';
                    row += '<td style="width:20%">' + jsonData[iCount].fcatname + '</td>';
                    row += '<td><input type="text" class="span8" runat="server"  tabindex="1" />  </td>';
                    row += '<td style="display:none">' + jsonData[iCount].fid + '  </td>';
                    row += '</tr>';
                    row += '</tr>';
                    table += row;

                }

                table = rows + table + '<tr  ><td  colspan=3 style="Text-align:right"> <button data-dismiss="modal" class="btn btn-primary" onclick="AddFeatureProduct(this.value);"> Add Features</button><button type="button"  class="btn btn-danger" data-dismiss="modal" aria-hidden="true">Cancel</button> </td></tr>';
                $('#RepAddMsg').html(table);
                $('#exampladdfeture').dataTable().val(table);

            }
            else {

                alert("Features Already Fill");
                $("#exampladdfeture").hide();
                $("#editable-sample_wrapper").show();

            }

        }

        //______________  end Bind product Add feature list List ________________

        // bind Brand in drop downlist
        // bind SubCategory in drop downlist
        function GetSubCategoryListss(pid, categoryid) {
            var _Category = {};

            _Category.categoryid = categoryid;
            _Category.pid = pid;
            $("#<%=hdfpid.ClientID%>").val(pid);
            var table = '<option  value="0" >  Loading....  </option>';
            $('#ddlfeaturecat').html(table);
            $.ajax({
                type: "POST",
                url: "getSellerData.asmx/subGetfeatureCategory",
                data: "{category:" + JSON.stringify(_Category) + " }",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: BuildFeatureCategoryDropDownList,

                error: function (xhr, status, error) {
                    $('html, body').animate({ scrollTop: 0 }, '0.2');
                    $('#errorDiv').show();
                    $('#errorDiv').removeClass().addClass('alert alert-danger');
                    $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Error , </strong>There are some technical error. Please Try Again.");
                }

            });
            $.ajax({
                type: "POST",
                url: "getSellerData.asmx/subGetfeatureCategorylist",
                data: "{category:" + JSON.stringify(_Category) + " }",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: BindProductFeatureList,

                error: function (xhr, status, error) {
                    $('html, body').animate({ scrollTop: 0 }, '0.2');
                    $('#errorDiv').show();
                    $('#errorDiv').removeClass().addClass('alert alert-danger');
                    $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Error , </strong>There are some technical error. Please Try Again.");
                }

            });

        }

        function BuildFeatureCategoryDropDownList(result) {
            var JoinCtr = 0;
            var RechargeCtr = 0;

            var table = '<option  value="0" >  Select Feature  </option>';
            var jsonData = result.d;
            for (var iCount = 0; iCount < jsonData.length; iCount++) {
                table += '<option value=' + jsonData[iCount].fcatid + '>' + jsonData[iCount].fcatname + '</option>';

            }
            $('#ddlfeaturecat').html(table);

        }

        function BindProductFeatureList(result) {
            var table = '';
            var jsonData = result.d;
            $("#editable-sample_wrapper").show();
            $("#exampladdfeture").hide();
            for (var iCount = 0; iCount < jsonData.length; iCount++) {
                // categoryid pid  pCode Pcat PSName pName actualcost expenseRate mrp directdiscount dp netprofit
                var row = '<tr>';
                row += '<td class=" ">' + (iCount + 1) + '</td>';
                row += '<td class=" ">' + jsonData[iCount].fcatname + '</td>';
                row += '<td class=" ">' + jsonData[iCount].featuredvalue + '  </td>';

                row += '<td  class=" " id="editable-sample"><a class="edit" href="javascript:;">Edit</a></td><td class=" "><a class="delete" href="javascript:;">Delete</a></td>';
                row += '</tr>';
                table += row;
            }

            $('#RepFetMsg').html(table);
            $('#editable-sample').dataTable().val(table);

        }
        //end brand Binding
        //______________________________ Edit  ____________________
        var Taxheadid = 0;
        var productID = 0;
        function Edit(productid) {

            Getpid(productid);
            $('#UpdateProfile').show();
            $('#ManageProductBox').hide();
            $('html, body').animate({ scrollTop: 0 }, '0.2');
            // $("#btn_update").removeAttr("disabled");
            // productID = productid;
            $('#progress1').html('<img src="../img/progress_loading.GIF" />');
            setTimeout(function () {
                var _ProductParam = 0;
                $.ajax({
                    type: "POST",
                    url: "getSellerData.asmx/GetSaveProdCategoryList",
                    data: "{categoryId:'" + productid + "',SLID:'" + slid + "'}",
                    contentType: "application/json; charset=utf-8",
                    dataType: "json",
                    success: BindProductTextBox,
                    error: function (xhr, status, error) {
                        $('html, body').animate({ scrollTop: 0 }, '0.2');
                        $('#errorDiv').show();
                        $('#errorDiv').removeClass().addClass('alert alert-danger');
                        $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Error , </strong>There are some technical error. Please Try Again.");
                    }

                });
            }, 200);
        }
        //ddlprcategory txtpriQuantity txtpri_purchase_price txtpri_selling_price txtpri_som_discount txtpricategory_name ddlprisubCategory txtpri_prod_name txtpri_freight

        function BindProductTextBox(productResult) {

          //  $("#<%=txtpriprodcode.ClientID%>").attr("disabled", "disabled");
            $("#btn_update").show();
            $("#btn_add").hide();
            $('#errorDiv').hide();
            var jsonData = productResult.d;
            //  categoryid scid pCode pName totalquantity Querytype actualcost expenseRate mrp dp netprofit pShoDesc pDesc newproduct featured brandid slid companydiscount

            $('#ddlpribrand').val(jsonData[0].brandid);
            if (jsonData[0].Trackinventory == "True") {
                $('#ddltrackinventoryG').val(1);
                $('#chkInventoryDivG').show();
            }
            else {
                $('#ddltrackinventoryG').val(0);
                $('#chkInventoryDivG').hide();
            }
            if (jsonData[0].PprodOutofstock == "True") {
                $('#uniform-chkInventoryG').addClass("focus");
                $("#chkInventoryG").parent("span").removeClass().addClass("checked");
                $("#chkInventoryG").attr('checked', 'checked');
            }
            else {
                $('#uniform-chkInventoryG').removeClass("focus");
                $("#chkInventoryG").parent("span").removeClass();
                $("#chkInventoryG").removeAttr('checked')
            }
            if (jsonData[0].productType == "1") {
                $("#asComboE").attr('checked', 'checked');
            }
            else {
                $("#asComboE").removeAttr('checked');
            }

            if (jsonData[0].min_qty == "1") {
                $("#asOnHomeE").attr('checked', 'checked');
            }
            else {
                $("#asOnHomeE").removeAttr('checked');
            }
            

            
            if (jsonData[0].pActive == "Deactive") {
                $('#uniform-StatusCheckbox1').addClass("focus");
                $("#Radio_female").parent("span").removeClass().addClass("checked");
                $("#Radio_female").attr('checked', 'checked');
                $('#uniform-StatusCheckbox').removeClass("focus");
                $("#Radio_male").parent("span").removeClass();
                $("#Radio_male").removeAttr('checked')
            }
            else {
                $('#uniform-StatusCheckbox').addClass("focus");
                $("#Radio_male").parent("span").removeClass().addClass("checked");
                $("#Radio_male").attr('checked', 'checked');
                $('#uniform-StatusCheckbox1').removeClass("focus");
                $("#Radio_female").parent("span").removeClass();
                $("#Radio_female").removeAttr('checked')

            }
            //alert(jsonData[0].productType);
            if (jsonData[0].productType == "1") {
                $("#chHomeE").removeClass().addClass("chHomeE");
                $("#chHomeE").attr('checked', 'checked');                
            }
            else {
                $("#chHomeE").removeClass().addClass("chHomeE");
                $("#chHomeE").removeAttr('checked')

            }



            $('#dlcommodityEdit').val(jsonData[0].Comodity_ID);

            getTaxHeadedit(jsonData[0].Comodity_ID);

            Taxheadid = jsonData[0].HSnNo;

            // $('#ddltaxheadedit').val(jsonData[0].PTCID);

            $('#ddtxtcatid').val(jsonData[0].categoryid);

            $("#<%=txtbarcode.ClientID%>").val(jsonData[0].Bar_code);
            $("#<%=txtpriprodcode.ClientID%>").val(jsonData[0].pCode);
            $("#<%=txtpriMINQuantity.ClientID%>").val(jsonData[0].min_qty);

            $("#<%=txtreotderQty.ClientID%>").val(jsonData[0].reorder_qty);
            $("#<%=txtpri_som_discount.ClientID%>").val(jsonData[0].companydiscount);
            $("#<%=txtavgQty.ClientID%>").val(jsonData[0].avg_quantity);
            $("#<%=txtpri_prod_name.ClientID%>").val(jsonData[0].pName);
            $("#<%=txtpriMINQuantity.ClientID%>").val(jsonData[0].min_qty);
            $("#<%=txtprice.ClientID%>").val(jsonData[0].mrp);
            $("#<%=txtpri_discount.ClientID%>").val(jsonData[0].directdiscount);

            $("#<%=uptxtsubscriptionprice.ClientID%>").val(jsonData[0].bv);
            $("#<%=txtprisellerPrice.ClientID%>").val(jsonData[0].dp);

            $("#<%=txtprisort_des.ClientID%>").val(jsonData[0].pShoDesc);
            $("#<%=txturll.ClientID%>").val(jsonData[0].productURL);
            $("#ddltaxheadedit").val(jsonData[0].HSnNo);
            SearchTextupdate();
            $("#<%=txtpriOfferedPrice.ClientID%>").val(jsonData[0].offered_price);

            $("#<%=txtpriCompanyPrice.ClientID%>").val(jsonData[0].company_price);

            $("#<%=uplbl_cartmargin.ClientID%>").val(jsonData[0].cart_margin);
            $("#<%=txtdeliverycommissionEdit.ClientID%>").val(jsonData[0].DCommission);

            $("#<%=uplbl_courier.ClientID%>").val(jsonData[0].CourierCharge);

            $("#ui_date_picker_range_from").val(jsonData[0].Offeredstat_date);
            $("#ui_date_picker_range_to").val(jsonData[0].offeredend_date);
            $('#progress1').html('');

            //updatebibdofferprice();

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
                url: "getSellerData.asmx/ManageCatgory",
                data: "{proParam:" + JSON.stringify(Product) + " }",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: ChangeStatusSuccessMsg,
                error: function (xhr, status, error) {
                    $('html, body').animate({ scrollTop: 0 }, '0.2');
                    $('#errorDiv').show();
                    $('#errorDiv').removeClass().addClass('alert alert-danger');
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
                $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Success , </strong>Product status change successfully.");
                $('#progressdiv').html('<img src="../img/progress_loading.GIF" />');
                setTimeout(function () {
                    GetProduct(0);
                }, 200);
            }
            else {
                $('html, body').animate({ scrollTop: 0 }, '0.2');
                $('#errorDiv').show();
                $('#errorDiv').removeClass().addClass('alert alert-danger');
                $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Failed , </strong>Product status not changed.");
            }
        }

        //add Genrelpricing------------------------------------------------
        function AddfeatureCategory() {
            if (ValidategenrelForm() == true) {
                //
                var Product = {};
                Product.Querytype = "update";

                Product.pCode = $("#<%=txtpriprodcode.ClientID%>").val();
                var ischecke = $('#chkInventoryG:checked').val() ? true : false;
                if (ischecke == true) {
                    Product.PprodOutofstock = 1;
                }
                else {
                    Product.PprodOutofstock = 0;

                }
                Product.categoryid = $('#ddtxtcatid').val();
                Product.Trackinventory = 0; //  $('#ddltrackinventoryG').val()
                Product.brandid = $('#ddlpribrand').val();
                Product.pName = $("#<%=txtpri_prod_name.ClientID%>").val();
                Product.pShoDesc = $("#<%=txtprisort_des.ClientID%>").val();
                Product.avg_quantity = $("#<%=txtavgQty.ClientID%>").val();
                Product.max_qty = 0;
                Product.reorder_qty = $("#<%=txtreotderQty.ClientID%>").val();
                Product.min_qty = $("#<%=txtpriMINQuantity.ClientID%>").val();
                Product.productURL = $("#<%=txturll.ClientID%>").val();
                Product.Bar_code = $("#<%=txtbarcode.ClientID%>").val();
                Product.slid = 1;
                Product.PTCID = 1;// $('#ddltaxheadedit').val();
                Product.Comodity_ID = $('#dlcommodityEdit').val();
                Product.HSnNo = $("#ddltaxheadedit").val();
                
                Product.pid = productID;

                
                //Product.seller_price = $("#<%=txtprisellerPrice.ClientID%>").val();
                //Product.offered_price = $("#<%=txtpriOfferedPrice.ClientID%>").val();
               // Product.company_price = $("#<%=txtpriCompanyPrice.ClientID%>").val();
               // Product.Offeredstat_date = $("#ui_date_picker_range_from").val();
               // Product.offeredend_date = $("#ui_date_picker_range_to").val();
                
                Product.changestatus = $("input[type='radio'].GenderRadioClass:checked").val();
                if ($('#chHomeE').is(':checked'))
                    Product.productType = "1";
                else
                    Product.productType = "0";

                if ($('#asComboE').is(':checked'))
                    Product.asCombo = "1";
                else
                    Product.asCombo = "0";

                if ($('#asOnHomeE').is(':checked'))
                    Product.min_qty = "1";
                else
                    Product.min_qty = "0";

                $.ajax({
                    type: "POST",
                    url: "getSellerData.asmx/SaveManageCatgory",
                    data: "{proParam:" + JSON.stringify(Product) + " }",
                    contentType: "application/json; charset=utf-8",
                    dataType: "json",
                    success: GeneralpricingProductAddSuccessMsg,
                    error: function (xhr, status, error) {
                        $("#btn_add").removeAttr("disabled");
                        $('html, body').animate({ scrollTop: 0 }, '0.2');
                        $('#errorDiv').show();
                        $('#errorDiv').removeClass().addClass('alert alert-danger');
                        $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Error , </strong>There are some technical error. Please Try Again.");
                    }

                });
            }
            else {

            }
        }
        function GeneralpricingProductAddSuccessMsg(successmsg) {
            $("#btn_add").attr("disabled", "disabled");
            var result = successmsg.d;
            //alert(result);
                if (result == 2) {
                    $('html, body').animate({ scrollTop: 0 }, '0.2');
                    $('#errordiv1').show();
                    $('#errordiv1').removeClass().addClass('alert alert-warning');
                    $('#errordiv1').html("<button data-dismiss='alert' class='close'>×</button> <strong>warning, </strong>Product Not Updated Due To Duplicate Product SKU /Name.");

                }
                else if (result == 1) {
                    $('html, body').animate({ scrollTop: 0 }, '0.2');
                    $('#errordiv1').show();
                    $('#errordiv1').removeClass().addClass('alert alert-danger');
                    $('#errordiv1').removeClass();
                    $('#errordiv1').removeClass().addClass('alert alert-success');
                    $('#errordiv1').html("<button data-dismiss='alert' class='close'>×</button> <strong>Success, </strong>Product Updated Successfully.");

                    $('#progressdiv').html('<img src="../img/progress_loading.GIF" />');
                    setTimeout(function () {
                        GetProduct(0);
                    }, 200);
                }
            else {
                $('html, body').animate({ scrollTop: 0 }, '0.2');
                $('#errordiv1').show();
                $('#errordiv1').removeClass().addClass('alert alert-danger');
                $('#errordiv1').html("<button data-dismiss='alert' class='close'>×</button> <strong>Failed , </strong>Product Not Updated.");
            }
        }

        function AddProductPricing() {
            
            if (ValidatePrePricingForm() == true) {

                var Product = {};
                Product.Querytype = "updatePrice";

                Product.slid = '0'; // '<%= Session["slid"] %>';

                Product.pCode = $("#<%=txtpriprodcode.ClientID%>").val();

                Product.categoryid = $('#ddtxtcatid').val();

                Product.brandid = $('#ddlpribrand').val();
                Product.pName = $("#<%=txtpri_prod_name.ClientID%>").val();
                Product.pShoDesc = $("#<%=txtprisort_des.ClientID%>").val();
                Product.reorder_qty = 0; // $("#<%=txtreotderQty.ClientID%>").val();
                Product.directdiscount = 0; //  $("#<%=txtpri_discount.ClientID%>").val();
                Product.min_qty = 0; // $("#<%=txtpriMINQuantity.ClientID%>").val();
                Product.companydiscount = 0; // $("#<%=txtpri_som_discount.ClientID%>").val();
                Product.mrp = $("#<%=txtprice.ClientID%>").val();
                Product.pid = productID;
                Product.avg_quantity = 0; // $("#<%=txtavgQty.ClientID%>").val();

                Product.productURL = $("#<%=txturll.ClientID%>").val();
                //alert('nganba'); alert('nganba');
                Product.cart_margin = $("#<%=uplbl_cartmargin.ClientID%>").val();
                Product.DCommission = $("#<%=txtdeliverycommissionEdit.ClientID%>").val();

                Product.seller_price = 0;
                Product.offered_price = 0;
                Product.dp = $("#<%=txtprisellerPrice.ClientID%>").val();
                Product.bv = $("#<%=uptxtsubscriptionprice.ClientID%>").val();

                Product.CourierCharge = $("#<%=uplbl_courier.ClientID%>").val();
                Product.company_price = 0; // $("#<%=txtpriCompanyPrice.ClientID%>").val();
                Product.Offeredstat_date = $("#ui_date_picker_range_from").val();
                Product.offeredend_date = $("#ui_date_picker_range_to").val();
                Product.HSnNo ='';
                Product.asCombo = '';

                //alert(Product);

                $.ajax({
                    type: "POST",
                    url: "getSellerData.asmx/SaveManageCatgory",
                    data: "{proParam:" + JSON.stringify(Product) + " }",
                    contentType: "application/json; charset=utf-8",
                    dataType: "json",
                    success: GeneralpricingSuccessMsg,
                    error: function (xhr, status, error) {
                        $("#btn_add").removeAttr("disabled");
                        $('html, body').animate({ scrollTop: 0 }, '0.2');
                        $('#errorDiv').show();
                        $('#errorDiv').removeClass().addClass('alert alert-danger');
                        $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Error , </strong>There are some technical error. Please Try Again.");
                    }

                });
            }
            else {

            }
        }
        function GeneralpricingSuccessMsg(successmsg) {
            $("#btn_add").attr("disabled", "disabled");
            //alert(result);
            var result = successmsg.d;
            if (result > 0) {
                if (result == 2) {
                    $('html, body').animate({ scrollTop: 0 }, '0.2');
                    $('#errordiv1').show();
                    $('#errordiv1').removeClass().addClass('alert alert-warning');
                    $('#errordiv1').html("<button data-dismiss='alert' class='close'>×</button> <strong>warning, </strong>Product Not Updated Due To Duplicate Product Code/Name.");

                }
                else {
                    $('html, body').animate({ scrollTop: 0 }, '0.2');
                    $('#errordiv1').show();
                    $('#errordiv1').removeClass().addClass('alert alert-success');
                    $('#errordiv1').html("<button data-dismiss='alert' class='close'>×</button> <strong>Success , </strong>Product Price Updated Successfully.");

                    $('#progressdiv').html('<img src="../img/progress_loading.GIF" />');
                    setTimeout(function () {
                        GetProduct(0);
                    }, 200);
                }
            }
            else {
                $('html, body').animate({ scrollTop: 0 }, '0.2');
                $('#errordiv1').show();
                $('#errordiv1').removeClass().addClass('alert alert-danger');
                $('#errordiv1').html("<button data-dismiss='alert' class='close'>×</button> <strong>Failed , </strong>Product Price Not Updated Successfully.");
            }
        }

        //__________________________________AddProduct_________________________
        // Property name :       // categoryid scid pCode pName totalquantity Querytype actualcost expenseRate mrp dp netprofit pShoDesc pDesc newproduct featured brandid slid companydiscount
        // //txtproductCode txtProductname ddlBrandname txtmrp txtofferedDiscount txtcompanyDiscount txtquantity txtfreight txtpurPrice txt_seller_discount
        // max_qty  min_qty
        //
        function AddProduct() {

            if (ValidateForm() == true) {
                var id = '<%= Session["ADID"] %>';
                if (id != undefined && id != '') {
                    var slid = id;
                }
                else {
                    window.location = "Login.aspx";
                }
                var Product = {};
                Product.Querytype = "Insert";

                Product.pCode = $("#<%=txtproductCode.ClientID%>").val();

                var ischecke = $('#chkInventory:checked').val() ? true : false;
                if (ischecke == true) {
                    Product.PprodOutofstock = 1;
                }
                else {
                    Product.PprodOutofstock = 0;

                }

                Product.categoryid = $('#selCategory').val();
                Product.Trackinventory = $('#ddltrackinventory').val();
                Product.brandid = $('#ddlBrandname').val();
                Product.pName = $("#<%=txtProductname.ClientID%>").val();
                Product.pShoDesc = $("#<%=txt_shoDescription.ClientID%>").val();

                Product.avg_quantity = $("#<%=txtpurPrice.ClientID%>").val();
                Product.max_qty = 0;

                Product.reorder_qty = $("#<%=txt_seller_discount.ClientID%>").val();
                Product.min_qty = $("#<%=txtfreight.ClientID%>").val();
                Product.productURL = $("#<%=txturl.ClientID%>").val();
                Product.Bar_code = $("#<%=txtbarcodename.ClientID%>").val();
                Product.slid = slid;
                Product.PTCID = 1;//$('#dlcommodity').val();
                Product.Comodity_ID = $('#dlcommodity').val();
                Product.HSnNo = $("#ddltaxhead").val();
                if ($('#chHome').is(':checked'))
                    Product.productType = "1";
                else
                    Product.productType = "0";
                if ($('#asCombo').is(':checked'))
                    Product.asCombo = "1";
                else
                    Product.asCombo = "0";

                $.ajax({
                    type: "POST",
                    url: "getSellerData.asmx/SaveManageCatgory",
                    data: "{proParam:" + JSON.stringify(Product) + " }",
                    contentType: "application/json; charset=utf-8",
                    dataType: "json",
                    success: ProductAddSuccessMsg,
                    error: function (xhr, status, error) {

                        $("#btn_add").removeAttr("disabled");
                        $('html, body').animate({ scrollTop: 0 }, '0.2');
                        $('#errorDiv').show();
                        $('#errorDiv').removeClass().addClass('alert alert-danger');
                        $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Error , </strong>There are some technical error. Please Try Again.");
                    }

                });
            }
            else {

            }
        }

        function uploadimage() {

            if ($("#<%=hdfproductimgpid.ClientID%>").val() == '') {
                $('html, body').animate({ scrollTop: 0 }, '0.2');
                $('#errorDiv').show();
                $('#errorDiv').removeClass().addClass('alert alert-success');
                $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Success , </strong> Please First Add Product!");
                return false;
            }
            else {
                $('#errorDiv').removeClass();
                $('#errorDiv').html('');
                $('#errorDiv').hide();

                var brand = {};
                brand.QueryType = "Insert";
                brand.brandid = 0;
                $.ajax({
                    type: "POST",
                    url: "getSellerData.asmx/uploadimage",
                    data: "{proParam:" + JSON.stringify(brand) + " }",
                    contentType: "application/json; charset=utf-8",
                    dataType: "json",
                    success: ChangeimageSuccessMsg,
                    error: function (xhr, status, error) {
                        $('html, body').animate({ scrollTop: 0 }, '0.2');
                        $('#errorDiv').show();
                        $('#errorDiv').removeClass().addClass('alert alert-danger');
                        $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Error, </strong>There are some technical error. Please Try Again.");
                    }

                });

            }

        }

        function ChangeimageSuccessMsg(successmsg) {
            $("#btn_add").attr("disabled", "disabled");
            var result = successmsg.d;
            if (result > 0) {
                $('html, body').animate({ scrollTop: 0 }, '0.2');
                $('#errorDiv').show();
                $('#errorDiv').removeClass().addClass('alert alert-success');
                $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Success , </strong>Product Added Successfully.");

                $('#progressdiv').html('<img src="../img/progress_loading.GIF" />');
                setTimeout(function () {
                    GetProduct(0);
                }, 200);
            }

        }

        function ProductAddSuccessMsg(successmsg) {

            var result = successmsg.d;
            if (result != "2" && result != "0" && result != "3") {
                $('html, body').animate({ scrollTop: 0 }, '0.2');
                $('#errorDiv').show();
                $('#errorDiv').removeClass().addClass('alert alert-success');
                $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Success , </strong>Product Added Successfully.");
                //                uploadimage();
                $("#btn_add").attr("disabled", "disabled");
                GetproductimageMaxpid(0);
                $('#progressdiv').html('<img src="../img/progress_loading.GIF" />');
                setTimeout(function () {
                    GetProduct(0);
                }, 200);
            }
            else if (result == "2") {
                $('html, body').animate({ scrollTop: 0 }, '0.2');
                $('#errorDiv').show();
                $('#errorDiv').removeClass().addClass('alert alert-warning');
                $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Warning , </strong>Product Code Already Exist.");

            }
            else if (result == "3") {
                $('html, body').animate({ scrollTop: 0 }, '0.2');
                $('#errorDiv').show();
                $('#errorDiv').removeClass().addClass('alert alert-warning');
                $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Warning , </strong>Product Name Already Exist.");

            }
            else {
                $('html, body').animate({ scrollTop: 0 }, '0.2');
                $('#errorDiv').show();
                $('#errorDiv').removeClass().addClass('alert alert-danger');
                $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Failed , </strong>Product Not Added Successfully.");
            }
        }

        function AddFeatureProduct() {
            var cellVal = '';
            var values = '';
            var Product = {};
            //gets table
            var oTable = document.getElementById('exampladdfeture').tBodies[0];;
            // first loop for each row
            for (var r = 1, n = oTable.rows.length; r < n; r++) {
                // this loop is getting each colomn/cells
                for (var c = 2, m = oTable.rows[r].cells.length; c < m; c++) {

                    if (oTable.rows[r].cells[c].childNodes[0].value) {

                        var fids = oTable.rows[r].cells[3].innerHTML;
                        var index = r - 1;

                        values += "" + oTable.rows[r].cells[c].childNodes[0].value + ",";
                        cellVal += "" + fids + ",";

                    }
                }
            }

            Product.fcatid = $("#<%=fcatids.ClientID%>").val();
            Product.stringfid = cellVal;
            Product.pid = $("#<%=hdfpid.ClientID%>").val();
            Product.featuredvalue = values;

            //             aletr(product.stringfid);
            //             aletr(product.pid);
            //             aletr(product.featuredvalue);

            $.ajax({
                type: "POST",
                url: "getSellerData.asmx/SaveManageFeatureCatgory",
                data: "{proParam:" + JSON.stringify(Product) + " }",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: ProductAddfeatureSuccessMsg,
                error: function (xhr, status, error) {
                    $("#btn_add").removeAttr("disabled");
                    $('html, body').animate({ scrollTop: 0 }, '0.2');
                    $('#errorDiv').show();
                    $('#errorDiv').removeClass().addClass('alert alert-danger');
                    $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Error , </strong>There are some technical error. Please Try Again.");
                    alert("There are some technical error. Please Try Again.");
                }

            });
        }

        function ProductAddfeatureSuccessMsg(successmsg) {
            $("#btn_add").attr("disabled", "disabled");
            var result = successmsg.d;
            if (result > 0) {
                $('html, body').animate({ scrollTop: 0 }, '0.2');
                $('#errorDiv').show();
                $('#errorDiv').removeClass().addClass('alert alert-success');
                $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Success , </strong>Product Added Successfully.");
                alert("Product Added Successfully.");
                GetProduct(0);
            }
            else {
                $('html, body').animate({ scrollTop: 0 }, '0.2');
                $('#errorDiv').show();
                $('#errorDiv').removeClass().addClass('alert alert-danger');
                $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Failed , </strong>Product Not Added Successfully.");
                alert("Product Not Added Successfully.");
            }
        }
        //_______________________________UpdateProduct ____________________________
        function updateProduct() {
            
            if ($("#<%=hdfproductimgpid.ClientID%>").val() == '') {
                $('html, body').animate({ scrollTop: 0 }, '0.2');
                $('#errorDiv').show();
                $('#errorDiv').removeClass().addClass('alert alert-warning');
                $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Warning , </strong> Please First Add Product!");
                return false;
            }
            else {
                $('#errorDiv').removeClass();
                $('#errorDiv').html('');
                $('#errorDiv').hide();
                
                if (ValidatePricingForm() == true) {
            
                    var Product = {};
                    Product.Querytype = "updatePrice";

                    Product.directdiscount = 0;//$("#<%=txtofferedDiscount.ClientID%>").val();

                    Product.companydiscount = 0; // $("#<%=txtcompanyDiscount.ClientID%>").val();

                    Product.mrp = $("#<%=txtmrp.ClientID%>").val();
                    Product.categoryid = $('#selCategory').val();

                    Product.dp = $("#<%=txtSellerPrice.ClientID%>").val();

                    Product.bv = $("#<%=lbl_subscription.ClientID%>").val();

                    Product.cart_margin = 0;// $("#<%=lbl_cartmargin.ClientID%>").val();
                    Product.DCommission = 0;// $("#<%=txtdeliverycommission.ClientID%>").val();
                    Product.company_price = $("#<%=txtSellerPrice.ClientID%>").val();//$("#<%=txtCompanyPrice.ClientID%>").val();
                    Product.CourierCharge = $("#<%=lbl_courier.ClientID%>").val();
                    Product.Offeredstat_date = "01-01-1900";// $("#ui_date_picker_range_fromPRo").val();
                    Product.offeredend_date = "01-01-1900";//$("#ui_date_picker_range_toPRo").val();
                    Product.pid = $("#<%=hdfproductimgpid.ClientID%>").val();
                    Product.slid = slid;
                    Product.HSnNo = '0-0';
                    Product.asCombo = '';

                    $.ajax({
                        type: "POST",
                        url: "getSellerData.asmx/SaveManageCatgory",
                        data: "{proParam:" + JSON.stringify(Product) + " }",
                        contentType: "application/json; charset=utf-8",
                        dataType: "json",
                        success: ProductUpdateSuccessMsg,
                        error: function (xhr, status, error) {

                            $("#btn_add").removeAttr("disabled");
                            $('html, body').animate({ scrollTop: 0 }, '0.2');
                            $('#errorDiv').show();
                            $('#errorDiv').removeClass().addClass('alert alert-danger');
                            $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Error , </strong>There are some technical error. Please Try Again.");
                        }

                    });
                }
                else {

                }
            }
        }
        function ProductUpdateSuccessMsg(successmsg) {
            $("#btn_update").attr("disabled", "disabled");
            var result = successmsg.d;
            if (result > 0) {
                $('html, body').animate({ scrollTop: 0 }, '0.2');
                $('#errorDiv').show();
                $('#errorDiv').removeClass().addClass('alert alert-success');
                $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Success , </strong>Price Added Successfully.");
                GetProduct(0);
            }
            else {
                $('html, body').animate({ scrollTop: 0 }, '0.2');
                $('#errorDiv').show();
                $('#errorDiv').removeClass().addClass('alert alert-danger');
                $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Failed , </strong>Price Not Added Successfully.");
            }
        }

        function ValidatePricingForm() {

            var errorText = '';

            var mrppr = $("#<%=txtmrp.ClientID%>").val();
            var comprice = $("#<%=txtCompanyPrice.ClientID%>").val();
            var offprice = $("#<%=txtOffredprice.ClientID%>").val();
            var datefrompr = $("#ui_date_picker_range_fromPRo").val();
            var datetopr = $("#ui_date_picker_range_toPRo").val();
            var reg = /^(0[1-9]|1[0-2])\/(0[1-9]|1\d|2\d|3[01])\/(19|20)\d{2}$/;

            if (parseFloat(mrppr) < parseFloat(comprice)) {
                errorText += '&nbsp;<strong>* </strong> Company Price Should Be Greater Than Price(MRP)</br>';
                $("#txtCompanyPrice").focus();
                $('html, body').animate({ scrollTop: 0 }, '0.2');
                $('#errorDiv').show();
                $('#errorDiv').removeClass().addClass('alert alert-danger');
                $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Required ,</strong> Some field empty...<br />" + errorText);
                return false;
            }
            if (parseFloat(mrppr) < parseFloat(offprice)) {
                errorText += '&nbsp;<strong>* </strong> Offer Price Should Be Greater Than Price(MRP)</br>';
                $("#txtOffredprice").focus();
                $('html, body').animate({ scrollTop: 0 }, '0.2');
                $('#errorDiv').show();
                $('#errorDiv').removeClass().addClass('alert alert-danger');
                $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Required ,</strong> Some field empty...<br />" + errorText);
                return false;
            }
            //            if (parseFloat(offprice) > 0) {
            //                if (!reg.test(datetopr)) {

            //                    errorText = " Ending Date Should Be 'MM/DD/YYYY' Formate</br>";
            //                    $('html, body').animate({ scrollTop: 0 }, '0.2');
            //                    $('#errorDiv').show();
            //                    $('#errorDiv').removeClass().addClass('alert alert-danger');
            //                    $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Required ,</strong> Some field empty...<br />" + errorText);
            //                    return false;

            //                }
            //                if (!reg.test(datefrompr)) {

            //                    errorText += "Starting Date Should Be 'MM/DD/YYYY' Formate</br>";
            //                    $('html, body').animate({ scrollTop: 0 }, '0.2');
            //                    $('#errorDiv').show();
            //                    $('#errorDiv').removeClass().addClass('alert alert-danger');
            //                    $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Required ,</strong> Some field empty...<br />" + errorText);
            //                    return false;

            //                }
            //            }
            if (mrppr == '') {
                errorText += '&nbsp;<strong>*</strong> Enter Product Price</br>';
                $("#<%=txtmrp.ClientID%>").focus();
                $('html, body').animate({ scrollTop: 0 }, '0.2');
                $('#errorDiv').show();
                $('#errorDiv').removeClass().addClass('alert alert-danger');
                $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Required ,</strong> Some field empty...<br />" + errorText);
                return false;
            }

            else {
                $('#errorDiv').removeClass();
                $('#errorDiv').html('');
                $('#errorDiv').hide();
                return true;
            }
        }

        function ValidateForm() {
            var errorText = "";
            var category = 0;
            var productQuantity = 0;
            var price = 0;
            var mrp = 0;
            var sellingprice = 0;
            var compdiscount = 0;
            var LonDescription = 0
            var shoDescription = 0;
            var subcategory = 0;
            var productname = 0;
            var brandid = 0;
            var freight = 0;
            var seller_dis = 0;
            var profit = 0;
            brandid = $('#ddlBrandname').val();
            category = $('#selCategory').val();
            var averageqty = 0;
            var reorderqty = 0;
            var Minqty = 0;
            var ischecke = $('#chkInventory:checked').val() ? true : false;

            var productCode = $("#<%=txtproductCode.ClientID%>").val();
            var proQty = 0
            proQty = 0;
            averageqty = $("#<%=txtpurPrice.ClientID%>").val();
            reorderqty = $("#<%=txt_seller_discount.ClientID%>").val();
            Minqty = $("#<%=txtfreight.ClientID%>").val();

            var prodname = $("#<%=txtProductname.ClientID%>").val();
            var isChecked = $('#StatusCheckbox:checked').val() ? true : false;
            var url = $("#<%=txturl.ClientID%>").val();
            var Comodity_ID = $('#ddltaxhead').val();
            var HSnNo = 1;//$("#ddltaxhead").val();
            if (HSnNo == '') {
                errorText += '&nbsp;<strong>* </strong> Please select GST Commodity.!!</br>';
                $("#ddltaxhead").focus();
                $('html, body').animate({ scrollTop: 0 }, '0.2');
                $('#errorDiv').show();
                $('#errorDiv').removeClass().addClass('alert alert-danger');
                $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Required ,</strong> Some field empty...<br />" + errorText);
                return false;
            }
            if (category <= 0) {

                errorText += '&nbsp;<strong>*</strong>Select Category</br>';
                $('#selCategory').focus();
                $('html, body').animate({ scrollTop: 0 }, '0.2');
                $('#errorDiv').show();
                $('#errorDiv').removeClass().addClass('alert alert-danger');
                $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Required ,</strong> Some field empty...<br />" + errorText);
                return false;
            }
            if (brandid <= 0) {

                errorText += '&nbsp;<strong>*</strong>Select The Brand Name</br>';
                $('#ddlBrandname').focus();
                $('html, body').animate({ scrollTop: 0 }, '0.2');
                $('#errorDiv').show();
                $('#errorDiv').removeClass().addClass('alert alert-danger');
                $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Required ,</strong> Some field empty...<br />" + errorText);
                return false;
            }
            if (prodname == '') {
                errorText += '&nbsp;<strong>* </strong> Enter the Product Name</br>';
                $("#<%=txtProductname.ClientID%>").focus();
                $('html, body').animate({ scrollTop: 0 }, '0.2');
                $('#errorDiv').show();
                $('#errorDiv').removeClass().addClass('alert alert-danger');
                $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Required ,</strong> Some field empty...<br />" + errorText);
                return false;
            }

            if (productCode == '') {
                errorText += '&nbsp;<strong>* </strong> Enter the Product Code</br>';
                $("#<%=txtproductCode.ClientID%>").focus();
                $('html, body').animate({ scrollTop: 0 }, '0.2');
                $('#errorDiv').show();
                $('#errorDiv').removeClass().addClass('alert alert-danger');
                $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Required ,</strong> Some field empty...<br />" + errorText);
                return false;
            }
            
            if (url == '') {
                errorText += '&nbsp;<strong>* </strong> Enter Product url</br>';
                $("#<%=txturl.ClientID%>").focus();
                $('html, body').animate({ scrollTop: 0 }, '0.2');
                $('#errorDiv').show();
                $('#errorDiv').removeClass().addClass('alert alert-danger');
                $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Required ,</strong> Some field empty...<br />" + errorText);
                return false;
            }

            else {
                $('#errorDiv').removeClass();
                $('#errorDiv').html('');
                $('#errorDiv').hide();
                return true;
            }
        }
        //--------------------validation of genrel pricing--------------------
        //ddlprcategory txtpriQuantity txtpri_purchase_price txtpri_selling_price txtpri_som_discount txtpricategory_name ddlprisubCategory txtpri_prod_name txtpri_freight

        function ValidatePrePricingForm() {
            var errorText = "";
            var category = 0;
            var productQuantity = 0;
            var price = 0;
            var mrp = 0;
            var sellingprice = 0;
            var compdiscount = 0;
            var LonDescription = 0
            var shoDescription = 0;
            var subcategory = 0;
            var productname = 0;
            var brandid = 0;
            var freight = 0;
            var seller_dis = 0;
            var profit = 0;

            var brandid = 0;

            brandid = $('#ddlpribrand').val();

            var averageqty = 0;
            var reorderqty = 0;
            var Minqty = 0;
            var productCode = $("#<%=txtpriprodcode.ClientID%>").val();
            var proQty = 0

            averageqty = $("#<%=txtavgQty.ClientID%>").val();
            reorderqty = $("#<%=txtreotderQty.ClientID%>").val();
            Minqty = $("#<%=txtpriMINQuantity.ClientID%>").val();
            var mrppr = $("#<%=txtprice.ClientID%>").val();
            var CompanyPrice = $("#<%=txtprisellerPrice.ClientID%>").val();
            var OfferedPrice = $("#<%=txtpriOfferedPrice.ClientID%>").val();
            var prodname = $("#<%=txtpri_prod_name.ClientID%>").val();
            var urll = $("#<%=txturll.ClientID%>").val();

            var datefrompr = $("#ui_date_picker_range_from").val();
            var datetopr = $("#ui_date_picker_range_to").val();
            var reg = /^(0[1-9]|1[0-2])\/(0[1-9]|1\d|2\d|3[01])\/(19|20)\d{2}$/;

            //alert(parseFloat(mrppr).toFixed(2));
            //alert(parseFloat(CompanyPrice).toFixed(2));
            /*
            if (parseFloat(CompanyPrice).toFixed(2)>parseFloat(mrppr).toFixed(2)) {
                errorText += '&nbsp;<strong>* </strong> Distributor Price Will Not Be Greater Than Price (SRP)</br>';
                $("#txtCompanyPrice").focus();
                $('html, body').animate({ scrollTop: 0 }, '0.2');
                $('#errordiv1').show();
                $('#errordiv1').removeClass().addClass('alert alert-danger');
                $('#errordiv1').html("<button data-dismiss='alert' class='close'>×</button> <strong>" + errorText);
                return false;
            }
            else*/ if (mrppr == '') {
                errorText += '&nbsp;<strong>* </strong> Enter Product Price</br>';
                $("#<%=txtprice.ClientID%>").focus();
                $('html, body').animate({ scrollTop: 0 }, '0.2');
                $('#errordiv1').show();
                $('#errordiv1').removeClass().addClass('alert alert-danger');
                $('#errordiv1').html("<button data-dismiss='alert' class='close'>×</button> <strong>Required ,</strong> Some field empty...<br />" + errorText);
                return false;
            }
            else {
                $('#errordiv1').removeClass();
                $('#errordiv1').html('');
                $('#errordiv1').hide();
                return true;
            }
}

function ValidategenrelForm() {
    var errorText = "";
    var category = 0;
    var productQuantity = 0;
    var price = 0;
    var mrp = 0;
    var sellingprice = 0;
    var compdiscount = 0;
    var LonDescription = 0
    var shoDescription = 0;
    var subcategory = 0;
    var productname = 0;
    var brandid = 0;
    var freight = 0;
    var seller_dis = 0;
    var profit = 0;

    var brandid = 0;

    brandid = $('#ddlpribrand').val();

    var averageqty = 0;
    var reorderqty = 0;
    var Minqty = 0;
    var productCode = $("#<%=txtpriprodcode.ClientID%>").val();
    var proQty = 0

    if ($("#dlcommodityEdit").val() == '0') {
        //alert('Select Commodity');
    }
    if ($("#ddltaxheadedit").val() == '0') {
        alert('Select Tax Head');
    }

    averageqty = $("#<%=txtavgQty.ClientID%>").val();
    reorderqty = $("#<%=txtreotderQty.ClientID%>").val();
    Minqty = $("#<%=txtpriMINQuantity.ClientID%>").val();
    var mrppr = $("#<%=txtprice.ClientID%>").val();
    var prodname = $("#<%=txtpri_prod_name.ClientID%>").val();
    var urll = $("#<%=txturll.ClientID%>").val();
    var ischecke = $('#chkInventoryG:checked').val() ? true : false;

    var datefrompr = $("#ui_date_picker_range_from").val();
    var datetopr = $("#ui_date_picker_range_to").val();
    var reg = /^(0[1-9]|1[0-2])\/(0[1-9]|1\d|2\d|3[01])\/(19|20)\d{2}$/;

    //               if ($('#ddltrackinventoryG').val() == 1 && ischecke == false) {
    //                   errorText += '&nbsp;<strong>* </strong> Please Select The Allow Customer To Purchase This .</br>';
    //                   $('#chkInventory').focus();
    //                   $('html, body').animate({ scrollTop: 0 }, '0.2');
    //                   $('#errordiv1').show();
    //                   $('#errordiv1').removeClass().addClass('alert alert-danger');
    //                   $('#errordiv1').html("<button data-dismiss='alert' class='close'>×</button> <strong>Required ,</strong> Some field empty...<br />" + errorText);
    //                   return false;
    //               }
    //               else if ($('#ddltrackinventoryG').val() == 0 && ischecke == true) {
    //                   errorText += '&nbsp;<strong>* </strong> Please Un-Check The Allow Customer To Purchase This. </br>';
    //                   $('#chkInventoryG').focus();
    //                   $('html, body').animate({ scrollTop: 0 }, '0.2');
    //                   $('#errordiv1').show();
    //                   $('#errordiv1').removeClass().addClass('alert alert-danger');
    //                   $('#errordiv1').html("<button data-dismiss='alert' class='close'>×</button> <strong>Required ,</strong> Some field empty...<br />" + errorText);
    //                   return false;
    //               }

    if (prodname == '') {
        errorText += '&nbsp;<strong>* </strong> Enter the Product Name</br>';
        $("#<%=txtProductname.ClientID%>").focus();
        $('html, body').animate({ scrollTop: 0 }, '0.2');
        $('#errordiv1').show();
        $('#errordiv1').removeClass().addClass('alert alert-danger');
        $('#errordiv1').html("<button data-dismiss='alert' class='close'>×</button> <strong>Required ,</strong> Some field empty...<br />" + errorText);
        return false;
    }

    if (brandid <= 0) {

        errorText += '&nbsp;<strong>*</strong>Select The Brand Name</br>';
        $('#ddlBrandname').focus();
        $('html, body').animate({ scrollTop: 0 }, '0.2');
        $('#errordiv1').show();
        $('#errordiv1').removeClass().addClass('alert alert-danger');
        $('#errordiv1').html("<button data-dismiss='alert' class='close'>×</button> <strong>Required ,</strong> Some field empty...<br />" + errorText);
        return false;
    }
    if (productCode == '') {
        errorText += '&nbsp;<strong>* </strong> Enter the SKU No.</br>';
        $("#<%=txtpriprodcode.ClientID%>").focus();
        $('html, body').animate({ scrollTop: 0 }, '0.2');
        $('#errordiv1').show();
        $('#errordiv1').removeClass().addClass('alert alert-danger');
        $('#errordiv1').html("<button data-dismiss='alert' class='close'>×</button> <strong>Required ,</strong> Some field empty...<br />" + errorText);
        return false;
    }

        //            if (Minqty == '') {
        //                errorText += '&nbsp;<strong>* </strong> Enter Product Min Quantity</br>';
        //                $("#<%=txtpriMINQuantity.ClientID%>").focus();
        //                $('html, body').animate({ scrollTop: 0 }, '0.2');
        //                $('#errordiv1').show();
        //                $('#errordiv1').removeClass().addClass('alert alert-danger');
        //                $('#errordiv1').html("<button data-dismiss='alert' class='close'>×</button> <strong>Required ,</strong> Some field empty...<br />" + errorText);
        //                return false;
        //            }
        //            if (averageqty == '') {
        //                errorText += '&nbsp;<strong>* </strong> Enter Product Average Quantity</br>';
        //                $("#<%=txtavgQty.ClientID%>").focus();
        //                $('html, body').animate({ scrollTop: 0 }, '0.2');
        //                $('#errordiv1').show();
        //                $('#errordiv1').removeClass().addClass('alert alert-danger');
        //                $('#errordiv1').html("<button data-dismiss='alert' class='close'>×</button> <strong>Required ,</strong> Some field empty...<br />" + errorText);
        //                return false;
        //            }
        //            if (reorderqty == '') {
        //                errorText += '&nbsp;<strong>* </strong> Enter Product Re Order Quantity</br>';
        //                $("#<%=txtreotderQty.ClientID%>").focus();
        //                $('html, body').animate({ scrollTop: 0 }, '0.2');
        //                $('#errordiv1').show();
        //                $('#errordiv1').removeClass().addClass('alert alert-danger');
        //                $('#errordiv1').html("<button data-dismiss='alert' class='close'>×</button> <strong>Required ,</strong> Some field empty...<br />" + errorText);
        //                return false;
        //            }

        //            if (urll == '') {
        //                errorText += '&nbsp;<strong>* </strong> Enter Product Url</br>';
        //                $("#<%=txturll.ClientID%>").focus();
        //                $('html, body').animate({ scrollTop: 0 }, '0.2');
        //                $('#errordiv1').show();
        //                $('#errordiv1').removeClass().addClass('alert alert-danger');
        //                $('#errordiv1').html("<button data-dismiss='alert' class='close'>×</button> <strong>Required ,</strong> Some field empty...<br />" + errorText);
        //                return false;
        //            }

        //            if (parseInt(proQty) <= parseInt(averageqty)) {

        //                errorText += '&nbsp;<strong>*</strong>Max Quantity Should Be Greater Then Average Quantity </br>';
        //                $('html, body').animate({ scrollTop: 0 }, '0.2');
        //                $('#errordiv1').show();
        //                $('#errordiv1').removeClass().addClass('alert alert-danger');
        //                $('#errordiv1').html("<button data-dismiss='alert' class='close'>×</button> <strong>Required ,</strong> Some field empty...<br />" + errorText);
        //                return false;

        //            }

        //            if (parseInt(proQty) <= parseInt(Minqty)) {

        //                errorText += '&nbsp;<strong>*</strong>Max Quantity Should Be Greater Then Min Quantity </br>';
        //                $('html, body').animate({ scrollTop: 0 }, '0.2');
        //                $('#errordiv1').show();
        //                $('#errordiv1').removeClass().addClass('alert alert-danger');
        //                $('#errordiv1').html("<button data-dismiss='alert' class='close'>×</button> <strong>Required ,</strong> Some field empty...<br />" + errorText);
        //                return false;

        //            }
        //            if (parseInt(proQty) <= parseInt(reorderqty)) {

        //                errorText += '&nbsp;<strong>*</strong>Max Quantity Should Be Greater Then Re Order Quantity </br>';
        //                $('html, body').animate({ scrollTop: 0 }, '0.2');
        //                $('#errordiv1').show();
        //                $('#errordiv1').removeClass().addClass('alert alert-danger');
        //                $('#errordiv1').html("<button data-dismiss='alert' class='close'>×</button> <strong>Required ,</strong> Some field empty...<br />" + errorText);
        //                return false;

        //            }

    else {
        $('#errordiv1').removeClass();
        $('#errordiv1').html('');
        $('#errordiv1').hide();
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
    window.location = "saveproduct.aspx";
}
//_______________________________________________ Print _________________________________________

function callPrint() {
    w = window.open("printwelcome.htm?name=Product List", "", "location=0,status=1,scrollbars=1,width=1000,height=650");
    w.moveTo(0, 0);
}

function msgclear() {
    $('#errorDiv').hide();
    $('#errorDiv').removeClass();
    $('#errorDiv').html("");

}
//**************calculation at product inser time**************************//
function bibdofferprice() {

    var id = $('#selCategory').val();
    var mrp = $("#<%=txtSellerPrice.ClientID%>").val();

            $.ajax({
                type: "POST",
                url: "getSellerData.asmx/Get_offer_price",
                data: "{catid:'" + id + "',mrp:'" + mrp + "'}",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: BindListVoucherx2,
                error: function (xhr, status, error) {
                    alert(error);
                }

            });
        }
        function BindListVoucherx2(msg) {

            var table = '';
            var jsonData = msg.d;

            for (var iCount = 0; iCount < jsonData.length; iCount++) {

                // var total = jsonData[0].totalAmount;

                var sellerprice = $("#<%=txtSellerPrice.ClientID%>").val();

                var mrp = $("#<%=txtmrp.ClientID%>").val();

                $("#<%=txt_cartmargin.ClientID%>").val(parseFloat(jsonData[0].cart_margin).toFixed(2));
                $("#<%=txt_handling.ClientID%>").val(parseFloat(jsonData[0].handling).toFixed(2));
                $("#<%=txt_courier.ClientID%>").val(parseFloat(jsonData[0].shipping).toFixed(2));
                $("#<%=txt_me.ClientID%>").val(parseFloat(jsonData[0].me).toFixed(2));
                $("#<%=txt_discount.ClientID%>").val(parseFloat(jsonData[0].Discount).toFixed(2));
                $("#<%=txt_subscription.ClientID%>").val(parseFloat(jsonData[0].subscription).toFixed(2));

                //*********************************************************************//
                var cartmargin = (sellerprice * $("#<%=txt_cartmargin.ClientID%>").val()) / 100;
                $("#<%=lbl_cartmargin.ClientID%>").val(parseFloat(cartmargin).toFixed(2));
                //*********************************************************************//
                var handling = (sellerprice * $("#<%=txt_handling.ClientID%>").val()) / 100;
                $("#<%=lbl_handling.ClientID%>").val(parseFloat(handling).toFixed(2));

                //*********************************************************************//
                var courier = $("#<%=txt_courier.ClientID%>").val();
                $("#<%=lbl_courier.ClientID%>").val(parseFloat(courier).toFixed(2));

                //*********************************************************************//
                var me = (sellerprice * $("#<%=txt_me.ClientID%>").val()) / 100;
                $("#<%=lbl_me.ClientID%>").val(parseFloat(me).toFixed(2));

                //*********************************************************************//
                var discount = (mrp * $("#<%=txt_discount.ClientID%>").val()) / 100;
                $("#<%=lbl_discount.ClientID%>").val(parseFloat(discount).toFixed(2));

                //*********************************************************************//
                var subdiscount = (mrp * $("#<%=txt_subscription.ClientID%>").val()) / 100;
                $("#<%=lbl_subscription.ClientID%>").val(parseFloat(subdiscount).toFixed(2));

                var total = mrp - discount;

                $("#<%=txtOffredprice.ClientID%>").val(parseFloat(total).toFixed(2));

                var totalsub = mrp - subdiscount;

                $("#<%=txtsubscriptionprice.ClientID%>").val(parseFloat(totalsub).toFixed(2));

            }
        }
        //***********************calculation at product update time******************************
        function updatebibdofferprice() {

            var id = $('#ddtxtcatid').val();
            var mrp = $("#<%=txtprisellerPrice.ClientID%>").val();

            $.ajax({
                type: "POST",
                url: "getSellerData.asmx/Get_offer_price",
                data: "{catid:'" + id + "',mrp:'" + mrp + "'}",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: BindListVoucherx3,
                error: function (xhr, status, error) {
                    alert(error);
                }

            });
        }
        function BindListVoucherx3(msg) {

            var table = '';
            var jsonData = msg.d;

            for (var iCount = 0; iCount < jsonData.length; iCount++) {

                // var total = jsonData[0].totalAmount;

                var sellerprice = $("#<%=txtprisellerPrice.ClientID%>").val();

                var mrp = $("#<%=txtprice.ClientID%>").val();

                $("#<%=uptxt_cartmargin.ClientID%>").val(parseFloat(jsonData[0].cart_margin).toFixed(2));
                $("#<%=uptxt_handling.ClientID%>").val(parseFloat(jsonData[0].handling).toFixed(2));
                $("#<%=uptxt_courier.ClientID%>").val(parseFloat(jsonData[0].shipping).toFixed(2));
                $("#<%=uptxt_me.ClientID%>").val(parseFloat(jsonData[0].me).toFixed(2));
                $("#<%=uptxt_discount.ClientID%>").val(parseFloat(jsonData[0].Discount).toFixed(2));
                $("#<%=uptxt_subscription.ClientID%>").val(parseFloat(jsonData[0].subscription).toFixed(2));

                //*********************************************************************//
                var cartmargin = (sellerprice * $("#<%=uptxt_cartmargin.ClientID%>").val()) / 100;
                $("#<%=uplbl_cartmargin.ClientID%>").val(parseFloat(cartmargin).toFixed(2));
                //*********************************************************************//
                var handling = (sellerprice * $("#<%=uptxt_handling.ClientID%>").val()) / 100;
                $("#<%=uplbl_handling.ClientID%>").val(parseFloat(handling).toFixed(2));

                //*********************************************************************//
                var courier = $("#<%=uptxt_courier.ClientID%>").val();
                $("#<%=uplbl_courier.ClientID%>").val(parseFloat(courier).toFixed(2));

                //*********************************************************************//
                var me = (sellerprice * $("#<%=uptxt_me.ClientID%>").val()) / 100;
                $("#<%=uplbl_me.ClientID%>").val(parseFloat(me).toFixed(2));

                //*********************************************************************//
                var discount = (mrp * $("#<%=uptxt_discount.ClientID%>").val()) / 100;
                $("#<%=uplbl_discount.ClientID%>").val(parseFloat(discount).toFixed(2));

                //*********************************************************************//
                var subdiscount = (mrp * $("#<%=uptxt_subscription.ClientID%>").val()) / 100;
                $("#<%=uplbl_subscription.ClientID%>").val(parseFloat(subdiscount).toFixed(2));

                var total = mrp - discount;

                $("#<%=uptxtOffredprice.ClientID%>").val(parseFloat(total).toFixed(2));

                var totalsub = mrp - subdiscount;

                $("#<%=uptxtsubscriptionprice.ClientID%>").val(parseFloat(totalsub).toFixed(2));

            }
        }
    </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">

    <div class="main-content">
        <div class="breadcrumbs">
            <ul>
                <li><a href="Default.aspx" title="">Home</a></li>
                <li><a href="#/" title="">Product Manager</a></li>
                <li><a href="#/" title="">Manage Products</a></li>
            </ul>
        </div>
        <div class="heading-sec">
            <div class="row">
                <div class="col-md-4 column">
                    <div class="heading-profile">
                        <h2>Manage Product</h2>
                        <span>Manage Your Products</span>
                    </div>
                </div>
                <div class="col-md-8 column hidden">
                    <div class="top-bar-chart">
                        <div class="quick-report">
                            <div class="quick-report-infos">
                                <p>Total Business</p>
                                <h3><%= Session["A_CurrencySymbol"]%>
                                    <asp:Label ID="lblTotalAmount" runat="server" Text="XXXXX"></asp:Label></h3>

                            </div>
                            <span class="bar2">5,7,4,6,9,10,13,6,5,4,7,6,5,3</span>
                        </div>
                        <div class="quick-report">
                            <div class="quick-report-infos">
                                <p>Amount Distributed</p>
                                <h3><%= Session["A_CurrencySymbol"]%>
                                    <asp:Label ID="lblAmountDistributed" runat="server" Text="XXXXX"></asp:Label></h3>
                            </div>
                            <span class="bar">2,3,7,4,6,9,5,4,3,4,6,4,2</span>
                        </div>
                    </div>
                    <!-- Top Bar Chart -->
                </div>
            </div>
        </div>
        <!-- Top Bar Chart -->

        <!-- Panel Content -->

        <div class="panel-content ng-scope">
            <asp:ScriptManager ID="ScriptManager1" runat="server"></asp:ScriptManager>
            <asp:UpdatePanel ID="UpdatePanel1" runat="server">
                <ContentTemplate>
                    <div id="main-content">                         
                       	<div class="row">
		                    <div class="col-md-12" >
			                    <div class="inbox-sec">
				                    <div class="row">
										<div class="col-sm-12">
					                    	<div class="inbox-lists">
                                                <div class="mesages-lists">
								                    <div id="searchDir" class="stepsForm sf-theme-red tb-class-d">
                                                        <div id="ManageProductBox">
                                                            <div class="tabbable tabbable-custom">
                                                                <ul class="nav nav-tabs" style="margin-bottom: 0px;">
                                                                    <li class="active"><a href="#tab_1_1" data-toggle="tab" onclick=" msgclear();">
                                                                        <h5 id="H3">Manage Product</h5>
                                                                    </a></li>
                                                                    <li class="deactive"><a href="#pricing" data-toggle="tab" onclick=" msgclear();">
                                                                        <h5 id="H6">Pricing</h5>
                                                                    </a></li>
                                                                    <li class="deactive" style="display: none"><a href="#tab_1_2" data-toggle="tab" onclick=" msgclear();">
                                                                        <h5 id="H4">Manage Image</h5>
                                                                    </a></li>
                                                                    <li class="deactive" style="display: none"><a href="#ProductCategory" data-toggle="tab"
                                                                        onclick=" msgclear();">
                                                                        <h5 id="H5">Set Product Category</h5>
                                                                    </a></li>
                                                                </ul>

                                                                <%----------------ADD NEW FORM------------------%>
                                                                <div class="tab-content" style="overflow-y: scroll;">
                                                                  <div id="errorDiv"></div>
                                                                    <div class="tab-pane active" id="tab_1_1">
                                                                        <div class="modal-body">
                                                                            <div class="widget-body  form-horizontal" style="height: 30%; width: 100%; padding: 0px 0px 0px 0px;">                                                                
                                                                                <div class="col-sm-12" style="padding-top:35px">
                                                                                    <div id="div35" class="col-sm-6">
                                                                                        <label class=" ">
                                                                                            GST Commodity</label>
                                                                                            <div class="span9 sf_columns input-icon">
                                                                                                <input type="text" aria-sf_columns="example" id="ddltaxhead" name="ddltaxhead" class="autosuggest span11  classic-search ui-autocomplete-input" autofocus="true" tabindex="1" aria-autocomplete="list" />
                                                                                            </div>
                                                                                    </div>
                                                                                     <div id="div30" class="col-sm-6" style="display: none;">
                                                                                <label class=" ">
                                                                                    Commodity</label>
                                                                                <div class="span7 sf_columns input-icon">
                                                                                    <select class="span8" id="dlcommodity" tabindex="1" onchange="changecommodity()">
                                                                                    </select>
                                                                                    <span id="span23" data-original-title="Enter Valid Product Code" class="tooltips"><i
                                                                                        id="i29"></i></span>
                                                                                </div>
                                                                            </div>
                                                                                     <div id="div65" class="col-sm-6" style="display: none;">
                                                                                <label class=" ">
                                                                                    Tax Head
                                                                                </label>
                                                                                <div class="sf_columns input-icon">
                                                                                    <select class="span8" id="ddltaxhead1" tabindex="1">
                                                                                    </select>
                                                                                    <span id="span38" data-original-title="Enter Valid Product Code" class="tooltips"><i
                                                                                        id="i31"></i></span>
                                                                                </div>
                                                                            </div>
                                                                                </div>
                                                                
                                                                                <div class="col-sm-12" >
                                                                       
                                                                                    <div id="div37" class="col-sm-6">
                                                                                        <label class=" ">
                                                                                            Brand
                                                                                        </label>
                                                                                        <div class="sf_columns input-icon">
                                                                                            <select class="span8" id="ddlBrandname" tabindex="2">
                                                                                            </select>
                                                                                            <span id="span30" data-original-title="Enter Valid Product Code" class="tooltips"><i
                                                                                                id="i36"></i></span>
                                                                                        </div>
                                                                                    </div>
                                                                                    <asp:HiddenField ID="hdfproductimgpid" runat="server" />
                                                                                    <div id="div46" class="col-sm-6">
                                                                                        <label class=" ">
                                                                                            Category
                                                                                        </label>
                                                                                        <div class="span7 sf_columns input-icon">
                                                                                            <select class="span8" id="selCategory" tabindex="1" onchange="changecategory()">
                                                                                            </select>
                                                                                            <span id="span36" data-original-title="Select Category" class="tooltips"><i id="i24"></i></span>
                                                                                        </div>
                                                                                    </div>

                                                                                </div>       
                                                                
                                                                                
                                                                        <div class="col-sm-6">
                                                                            <!-- Product Name-->
                                                                            <div id="div36" class="col-sm-12">
                                                                                <label class=" ">
                                                                                    Product Name
                                                                                </label>
                                                                                <div class="span7 sf_columns input-icon">
                                                                                    <input type="text" class="span8" runat="server" maxlength="40" id="txtProductname" onkeyup="productCode();"
                                                                                        tabindex="3" />
                                                                                    <span id="span29" data-original-title="Enter Valid Product Code" class="tooltips"><i
                                                                                        id="i35"></i></span>
                                                                                </div>
                                                                            </div>

                                                                            <!-- SKU-->
                                                                            <div id="div29" class="col-sm-12">
                                                                                <label class=" ">
                                                                                    Code</label>
                                                                                <div class="span7 sf_columns input-icon">
                                                                                    <input type="text" class="span8" runat="server" id="txtproductCode" onkeyup="NewCheckusernameaAvailbilty();"
                                                                                        tabindex="5" />
                                                                                    <span id="span22" data-original-title="Enter Valid Product Code" class="tooltips"><i
                                                                                        id="i28"></i></span>
                                                                                </div>
                                                                            </div>
                                                                        
                                                                            <!-- URL-->
                                                                            <div id="div22" class="col-sm-12">
                                                                                <label class=" ">
                                                                                    URL
                                                                                </label>
                                                                                <div class="sf_columns input-icon">
                                                                                    <input type="text" class="span8" runat="server" id="txturl" onkeyup="checkAlphaNUmericurls(this.value)"
                                                                                        tabindex="6" />
                                                                                    <span id="span15" data-original-title="Enter Valid Product Code" class="tooltips"><i
                                                                                        id="i17"></i></span>
                                                                                </div>
                                                                            </div>

                                                                            <!-- Hidden-->
                                                                            <div id="div44" class="col-sm-6">

                                                                                <label class=" ">
                                                                                On Home
                                                                                </label>
                                                                                <div class="span7 sf_columns input-icon">
                                                                                    <input type="checkbox" id="chHome" />
                                                                                </div>

                                                                            </div>
                                                                            <div id="div441" class="col-sm-6">
                                                                                <label class=" ">
                                                                                Combo
                                                                                </label>
                                                                                <div class="span7 sf_columns input-icon">
                                                                                    <input type="checkbox" id="asCombo" />
                                                                                </div>
                                                                            </div>
                                                                            <!-- Hidden-->
                                                                            <div style="display: none" id="div31" class="col-sm-6">
                                                                                <label class=" ">
                                                                                    Avg Quantity
                                                                                </label>
                                                                                <div class="span7 sf_columns input-icon">
                                                                                    <input type="text" class="span8" runat="server" onkeyup="checkInAvgqty(this.value)"
                                                                                        id="txtpurPrice" tabindex="1" value="0" />
                                                                                    <span id="span24" data-original-title="Enter Valid Product Code" class="tooltips"><i
                                                                                        id="i30"></i></span>
                                                                                </div>
                                                                            </div>
                                                                          </div>
                                                                                

                                                                                <div class="col-sm-6">
                                                                            
                                                                                <label class=" ">
                                                                                    Description</label>
                                                                                <div class="span9 sf_columns input-icon">
                                                                                    <textarea class="span12" rows="7" style="height:188px" runat="server" id="txt_shoDescription"
                                                                                        tabindex="8"></textarea>
                                                                                </div>
                                                                            
                                                                        </div>
                                                                
                                                                                <div class="col-sm-12">
                                                                        
                                                                        
                                                                            <div id="div20" class="col-sm-6 hidden">
                                                                                <label class=" ">
                                                                                    Bar Code</label>
                                                                                <div class="sf_columns input-icon">
                                                                                    <input type="text" class="span8" runat="server" onkeyup=" checkInpMaxqty( this.value)"
                                                                                        id="txtbarcodename" tabindex="4" />
                                                                                    <span id="span1" data-original-title="Enter Valid Product Code" class="tooltips"><i
                                                                                        id="i1"></i></span>
                                                                                </div>
                                                                            </div>
                                                                     
                                                                            <div id="cxd" class="span12 col-sm-6" style="margin-left: 0px; display: none">
                                                                                <div id="chkInventoryDiv" class="span12 sf_columns">
                                                                                    <label class="checkbox" id="lblShowinhide" runat="server" style="display: inline; float: left">
                                                                                        <input type="checkbox" id="chkInventory" tabindex="10" />
                                                                                    </label>
                                                                                    <label class="span9  " style="display: inline; float: left">
                                                                                        Allow Customer To Purchase This Product When It's out of Stock</label>
                                                                                </div>
                                                                            </div>
                                                                            <div style="display: none" id="div38" class="col-sm-6">
                                                                                <label class=" ">
                                                                                    Min Quantity
                                                                                </label>
                                                                                <div class="sf_columns input-icon">
                                                                                    <input type="text" class="span8" value="0" runat="server" id="txtfreight" onkeyup="checkInpminqty(this.value);"
                                                                                        tabindex="2" />
                                                                                    <span id="span31" data-original-title="Enter Valid Product Code" class="tooltips"><i
                                                                                        id="i37"></i></span>
                                                                                </div>
                                                                            </div>
                                                                            <div style="display: none" id="div39" class="col-sm-6">
                                                                                <label class=" ">
                                                                                    Re Order Quantity
                                                                                </label>
                                                                                <div class="sf_columns input-icon">
                                                                                    <input type="text" class="span8" runat="server" value="0" id="txt_seller_discount"
                                                                                        onkeyup="checkInpreorderQty( this.value);" tabindex="2" />
                                                                                    <span id="span32" data-original-title="Enter Valid Product Code" class="tooltips"><i
                                                                                        id="i38"></i></span>
                                                                                </div>
                                                                            </div>
                                                                        </div>
                                                                
                                                                            </div>
                                                                        </div>
                                                                         <p align="center" id="progressbar"></p>
                                                                        <div class="modal-footer">
                                                                <div class="span12 center" align="right">
                                                                    <button class="btn btn-success" type="button" id="btn_add" onclick="javascrip:AddProduct();"
                                                                        tabindex="10">
                                                                        Add Product</button>
                                                                    <button class="btn btn-info" type="button" id="btn_update" onclick="javascrip:updateProduct();"
                                                                        tabindex="10">
                                                                         Update</button>
                                                                    <button class="btn btn-danger" runat="server" type="reset" id="btn_reset" onclick="Reset();">
                                                                         Reset</button>
                                                                </div>
                                                            </div>
                                                        
                                                                    </div>
                                                                    <div class="tab-pane" id="tab_1_2">
                                                            <div class="modal-body">
                                                                <div class="span10" style="padding-left: 20px">
                                                                    <p style="color: Red">
                                                                        ( * ) Maximum size limit is 4MB(750 px * 750 px)
                                                                    </p>
                                                                </div>
                                                                <div id="upload1" class="span10">
                                                                    <div id="div4" class="col-sm-6">
                                                                        <div class="sf_columns input-icon" style="vertical-align: middle; text-align: right">
                                                                            <span id="span2" class="tooltips"><i id="i2">
                                                                                <asp:FileUpload ID="FileUpload1" runat="server" />
                                                                            </i></span>
                                                                            <label class="span3">
                                                                                Image 1 (Default)
                                                                            </label>
                                                                        </div>
                                                                    </div>
                                                                </div>
                                                                <div id="upload2" class="span10">
                                                                    <div id="div5" class="col-sm-6">
                                                                        <div class="sf_columns input-icon" style="vertical-align: middle; text-align: right">
                                                                            <span id="span10" class="tooltips"><i id="i6">
                                                                                <asp:FileUpload ID="FileUpload7" runat="server" />
                                                                            </i></span>
                                                                            <label class="span3">
                                                                                Image 2</label>
                                                                        </div>
                                                                    </div>
                                                                </div>
                                                                <div id="upload3" class="span10">
                                                                    <div id="div7" class="col-sm-6">
                                                                        <div class="sf_columns input-icon" style="vertical-align: middle; text-align: right">
                                                                            <span id="span11" class="tooltips"><i id="i7">
                                                                                <asp:FileUpload ID="FileUpload8" runat="server" />
                                                                            </i></span>
                                                                            <label class="span3">
                                                                                Image 3</label>
                                                                        </div>
                                                                    </div>
                                                                </div>
                                                                <div id="upload4" class="span10">
                                                                    <div id="div11" class="col-sm-6">
                                                                        <div class="sf_columns input-icon" style="vertical-align: middle; text-align: right">
                                                                            <span id="span12" class="tooltips"><i id="i8">
                                                                                <asp:FileUpload ID="FileUpload9" runat="server" />
                                                                            </i></span>
                                                                            <label class="span3">
                                                                                Image 4</label>
                                                                        </div>
                                                                    </div>
                                                                </div>
                                                                <div id="upload5" class="span10">
                                                                    <div id="div16" class="col-sm-6">
                                                                        <div class="sf_columns input-icon" style="vertical-align: middle; text-align: right">
                                                                            <span id="span14" class="tooltips"><i id="i10">
                                                                                <asp:FileUpload ID="FileUpload10" runat="server" />
                                                                            </i></span>
                                                                            <label class="span3">
                                                                                Image 5
                                                                            </label>
                                                                        </div>
                                                                    </div>
                                                                </div>
                                                            </div>
                                                            <br clear="all" />
                                                            <div class="modal-footer">
                                                                <asp:HiddenField ID="HiddenField1" runat="server" />
                                                                <button class="btn btn-success" type="button" id="Button1" onclick="javascrip:AddProductimage();"
                                                                    tabindex="10">
                                                                    <i class=" icon-plus icon-white"></i>Add Image</button>
                                                                <button type="button" class="btn btn-danger" data-dismiss="modal" aria-hidden="true">
                                                                    Cancel</button>
                                                            </div>
                                                        </div>
                                                                    <div class="tab-pane" id="ProductCategory">
                                                            <div class="modal-body">
                                                                <div class="span10" style="padding-left: 20px">
                                                                </div>
                                                                <div id="Div3" class="span10">
                                                                    <div id="div24" class="col-sm-6">
                                                                        <div class="sf_columns input-icon" style="vertical-align: middle; text-align: right">
                                                                            <asp:TreeView ID="tView" runat="server" BorderColor="DarkGray" BorderStyle="None"
                                                                                CollapseImageUrl="~/image/minus.png" ExpandDepth="0" ExpandImageUrl="~/image/plus.png"
                                                                                Height="100%" ShowLines="True" Width="562px">
                                                                                <ParentNodeStyle Font-Bold="False" />
                                                                                <LeafNodeStyle Font-Bold="False" />
                                                                                <RootNodeStyle Font-Bold="false" />
                                                                                <NodeStyle Font-Names="Verdana" Font-Size="8pt" ForeColor="Black" />
                                                                                <HoverNodeStyle ForeColor="Blue" Font-Bold="true" BorderStyle="None" Font-Underline="True" />
                                                                                <SelectedNodeStyle ForeColor="Blue" BorderStyle="None" Font-Underline="False" />
                                                                            </asp:TreeView>
                                                                            <br />
                                                                        </div>
                                                                    </div>
                                                                </div>
                                                            </div>
                                                            <br clear="all" />
                                                            <div class="modal-footer">
                                                                <asp:HiddenField ID="HiddenField2" runat="server" />
                                                                <asp:Button class="btn btn-success" ID="Button5" runat="server" Text="Submit" OnClick="Button1_Click" />
                                                                <button type="button" style="display: inline" class="btn btn-danger" data-dismiss="modal"
                                                                    aria-hidden="true">
                                                                    Cancel</button>
                                                                <%--</ContentTemplate>
                                                </asp:UpdatePanel>--%>
                                                            </div>
                                                        </div>
                                                                    <div class="tab-pane" id="pricing">
                                                                         <div class="modal-body" id="Div50">
                                                                <div class="widget-body  form-horizontal" style="height: 30%; width: 100%; padding: 0px;">
                                                                    <div class="span12">
                                                                    </div>
                                                                    <div class="span12">
                                                                        <div class="span6">
                                                                            <div id="div60" class="col-sm-4">
                                                                                <label class=" ">
                                                                                    Price(MRP)</label>
                                                                                <div class="sf_columns input-icon">
                                                                                    <asp:TextBox ID="TextBox4" CssClass="mobile-phone91" runat="server" data-placement="center"
                                                                                        Enabled="false" Text=""></asp:TextBox>
                                                                                    <input type="text" class="mobile-phone10" runat="server"
                                                                                            onkeyup="checkAlphaNUmeric(this.value)" id="txtmrp" tabindex="1" />
                                                                                    <span id="span51" data-original-title="Enter Valid Product Code" class="tooltips"><i
                                                                                        id="i47"></i></span>
                                                                                </div>
                                                                            </div>
                                                                            <div id="div62" class="col-sm-6" style="display: none">
                                                                                <label class=" ">
                                                                                    Company Price
                                                                                </label>
                                                                                <div class="sf_columns input-icon">
                                                                                    <input type="text" class="span5" runat="server" value="0" onkeyup="checkInpCompPrice(this.value)"
                                                                                        id="txtCompanyPrice" tabindex="1" />
                                                                                    <span id="span53">
                                                                                        <input type="text" readonly="readonly" class="span3" runat="server" onkeyup="checkAlphaNUmeric(this.value)"
                                                                                            id="txtcompanyDiscount" tabindex="1" />% </span>
                                                                                </div>
                                                                            </div>
                                                                            <div id="div55" class="col-sm-6" style="display: none">
                                                                                <label class=" ">
                                                                                    Offered Starting Date</label>
                                                                                <div class="sf_columns input-icon">
                                                                                    <input type="text" class="span8" id="ui_date_picker_range_fromPRo" tabindex="1"><span
                                                                                        id="span46" class="input-warning"><i class="icon-calendar"></i></span>
                                                                                </div>
                                                                            </div>
                                                                            <div id="div47" class="col-sm-6 hidden">
                                                                                <label class=" ">
                                                                                    Franchisee Margin</label>
                                                                                <div class=" sf_columns input-icon">
                                                                                    <input type="text" class="mobile-phone10" runat="server" disabled="disabled" visible="false"
                                                                                        onkeyup=" checkAlphaNUmeric( this.value)" id="txt_cartmargin" tabindex="1" value="0" />
                                                                                    <asp:TextBox
                                                                                            ID="TextBox2" CssClass="mobile-phone91" runat="server" data-placement="center" Enabled="false"
                                                                                            Text="Rs"></asp:TextBox>
                                                                                    <input type="text" class="mobile-phone10" runat="server" onkeyup=" checkAlphaNUmeric( this.value)"
                                                                                                id="lbl_cartmargin" tabindex="1" style="text-align: left" />
                                                                                </div>
                                                                            </div>
                                                                            <div id="div48" class="col-sm-6" style="display: none;">
                                                                                <label class=" ">
                                                                                    Handling Charge</label>
                                                                                <div class=" sf_columns input-icon">
                                                                                    <input type="text" class="span4" runat="server" disabled="disabled" value="0" onkeyup=" checkAlphaNUmeric( this.value)"
                                                                                        id="txt_handling" tabindex="1" /><asp:TextBox ID="TextBox1" CssClass="span2" runat="server"
                                                                                            data-placement="center" Enabled="false" Text="%"></asp:TextBox>
                                                                                    <input type="text" class="span4" runat="server" disabled="disabled" onkeyup=" checkAlphaNUmeric( this.value)"
                                                                                        id="lbl_handling" tabindex="1" style="text-align: right" />
                                                                                </div>
                                                                            </div>
                                                                            <div id="div49" class="col-sm-6 hidden">
                                                                                <label class=" ">
                                                                                    Courier Charge</label>
                                                                                <div class=" sf_columns input-icon">
                                                                                    <input type="text" class="mobile-phone10" runat="server" visible="false" onkeyup=" checkAlphaNUmeric( this.value)"
                                                                                        id="txt_courier" tabindex="1" value="0" />
                                                                                    <asp:TextBox ID="TextBox3" CssClass="mobile-phone91"
                                                                                            runat="server" data-placement="center" Enabled="false" Text="Rs"></asp:TextBox>
                                                                                    <input
                                                                                                type="text" class="mobile-phone10" runat="server" onkeyup="checkAlphaNUmeric(this.value)"
                                                                                                id="lbl_courier" tabindex="1" style="text-align: left" />
                                                                                </div>
                                                                            </div>
                                                                            <div id="div51" class="col-sm-6 " style="display: none;">
                                                                                <label class=" ">
                                                                                    M.E</label>
                                                                                <div class=" sf_columns input-icon">
                                                                                    <input type="text" class="span4" runat="server" value="0" visible="false" disabled="disabled"
                                                                                        onkeyup=" checkAlphaNUmeric( this.value)" id="txt_me" tabindex="1" /><%--<asp:TextBox ID="TextBox4" CssClass="span2" runat="server"
                                                                                    data-placement="center" Enabled="false" Text="%"></asp:TextBox>--%>
                                                                                    <input type="text" class="span10" runat="server" onkeyup=" checkAlphaNUmeric( this.value)"
                                                                                        id="lbl_me" tabindex="1" value="0" style="text-align: left" />
                                                                                </div>
                                                                            </div>
                                                                   
                                                                            <div id="div53" class="col-sm-4">
                                                                                <label class=" ">
                                                                                    Distributor Price
                                                                                </label>
                                                                                <div class="sf_columns input-icon">
                                                                                    <asp:TextBox ID="TextBox6" CssClass="mobile-phone91" runat="server" data-placement="center"
                                                                                        Enabled="false" Text="Rs"></asp:TextBox><input type="text" class="mobile-phone10" runat="server"
                                                                                            onkeyup="checkAlphaNUmeric(this.value)" id="txtSellerPrice" tabindex="1" />
                                                                                    <span id="span44"><i id="i40"></i></span>
                                                                                </div>
                                                                            </div>
                                                                            <div id="div61" class="col-sm-6" style="display: none">
                                                                                <label class=" ">
                                                                                    Offered Price</label>
                                                                                <div class="sf_columns input-icon">
                                                                                    <input type="text" class="span5" runat="server" value="0" onkeyup="checkInpOFerDerprice(this.value)"
                                                                                        id="txtOffredprice1" tabindex="1" />
                                                                                    <span id="span52">
                                                                                        <input type="text" readonly="readonly" class="span3" runat="server" onkeyup="checkInOffered(this.value)"
                                                                                            id="txtofferedDiscount" tabindex="1" value="0" />%</span>
                                                                                </div>
                                                                            </div>
                                                                            <div id="div63" class="col-sm-6" style="display: none">
                                                                                <label class=" ">
                                                                                    Offered Ending Date</label>
                                                                                <div class="sf_columns input-icon">
                                                                                    <input type="text" class="span8" id="ui_date_picker_range_toPRo" tabindex="1" />
                                                                                    <span id="span39" class="input-warning"><i class="icon-calendar"></i></span>
                                                                                </div>
                                                                            </div>
                                                                            <div id="div52" class="col-sm-6" style="display: none;">
                                                                                <label class=" ">
                                                                                    Discount</label>
                                                                                <div class=" sf_columns input-icon">
                                                                                    <input type="text" class="span4" runat="server" disabled="disabled" onkeyup=" checkAlphaNUmeric( this.value)"
                                                                                        id="txt_discount" tabindex="1" /><asp:TextBox ID="TextBox5" CssClass="span2" runat="server"
                                                                                            data-placement="center" Enabled="false" Text="%"></asp:TextBox>
                                                                                    =
                                                                            <input type="text" class="span4" runat="server" disabled="disabled" onkeyup=" checkAlphaNUmeric( this.value)"
                                                                                id="lbl_discount" tabindex="1" style="text-align: right" />
                                                                                </div>
                                                                            </div>
                                                                            <div id="div56" class="col-sm-6" style="display: none;">
                                                                                <label class=" ">
                                                                                    Offer Price</label>
                                                                                <div class=" sf_columns input-icon">
                                                                                    <input type="text" disabled="disabled" class="span10" value="0" runat="server" id="txtOffredprice"
                                                                                        tabindex="1" />
                                                                                </div>
                                                                            </div>
                                                                            <div id="div66" class="col-sm-6 hidden">
                                                                                <label class=" ">
                                                                                    Delivery Commission</label>
                                                                                <div class=" sf_columns input-icon">
                                                                                    <input type="text" class="mobile-phone10" runat="server" visible="false" disabled="disabled"
                                                                                        onkeyup=" checkAlphaNUmeric(this.value)" id="Text2" tabindex="1" /><%--<asp:TextBox ID="TextBox6" CssClass="span2"
                                                                                    runat="server" data-placement="center" Enabled="false" Text="%"></asp:TextBox>--%>
                                                                                    <asp:TextBox ID="TextBox18" CssClass="mobile-phone91" runat="server" data-placement="center"
                                                                                        Enabled="false" Text="Rs"></asp:TextBox><input type="text" class="mobile-phone10" runat="server"
                                                                                            onkeyup="checkAlphaNUmeric(this.value)" id="txtdeliverycommission" tabindex="1" style="text-align: left" />
                                                                                </div>
                                                                            </div>
                                                                            <div id="div54" class="col-sm-4">
                                                                                <label class=" ">
                                                                                    PV</label>
                                                                                <div class=" sf_columns input-icon">
                                                                                    <input type="text" class="mobile-phone10" runat="server" visible="false" disabled="disabled"
                                                                                        onkeyup=" checkAlphaNUmeric(this.value)" id="txt_subscription" tabindex="1" /><%--<asp:TextBox ID="TextBox6" CssClass="span2"
                                                                                    runat="server" data-placement="center" Enabled="false" Text="%"></asp:TextBox>--%>
                                                                                    <asp:TextBox ID="TextBox15" CssClass="mobile-phone91" runat="server" data-placement="center"
                                                                                        Enabled="false" Text=""></asp:TextBox><input type="text" class="mobile-phone10" runat="server"
                                                                                            onkeyup="checkAlphaNUmeric(this.value)" id="lbl_subscription" tabindex="1" style="text-align: left" />
                                                                                </div>
                                                                            </div>
                                                                            <div id="div57" class="col-sm-6" style="display: none;">
                                                                                <label class=" ">
                                                                                    Subscription Price</label>
                                                                                <div class=" sf_columns input-icon">
                                                                                    <input type="text" disabled="disabled" class="span10" value="0" runat="server" id="txtsubscriptionprice"
                                                                                        tabindex="1" />
                                                                                </div>
                                                                            </div>
                                                                        </div>
                                                                    </div>
                                                                    <br clear="all" />
                                                                </div>
                                                                <p align="center" id="progressbar">
                                                                </p>
                                                                <p align="center">
                                                            </div>
                                                                         <div class="modal-footer">
                                                                <div class="span12 center" align="right">
                                                                    <button class="btn btn-success" type="button" id="btn_addpricing" onclick="javascrip:updateProduct();"
                                                                        tabindex="10">
                                                                      Add Price</button>
                                                                    <button type="button" class="btn btn-danger" data-dismiss="modal" aria-hidden="true">
                                                                        Cancel</button>
                                                                </div>
                                                            </div>
                                                                     </div>
                                                                    <br clear="all" />
                                                                 </div>
                                                            </div>
                                                         </div>
                                                    </div>
                                                </div>
                                                <%--    product Update--%>
                                                <div class="mesages-lists">
								                    <div id="searchDir" class="stepsForm sf-theme-red tb-class-d">
                                                        <div id="UpdateProfile">
                                                            <div class="tabbable tabbable-custom">
                                                                <ul class="nav nav-tabs">
                                                                    <li class="active"><a href="#tabEdit_1_1" data-toggle="tab">
                                                                        <h5 id="H7">Edit Product</h5>
                                                                    </a></li>
                                                                    <li class="deactive"><a href="#PricungUpdate" data-toggle="tab">
                                                                        <h5 id="H8">Edit Pricing</h5>
                                                                    </a></li>
                                                                    <li class="deactive">
                                                                        <a href="#updateimage" data-toggle="tab" style="display: none">
                                                                            <h5 id="H9">Update Image</h5>
                                                                        </a>
                                                                    </li>                                    
                                                                </ul>
                                                
                                                                <div class="tab-content" style="overflow-y: scroll;">
                                                    <div id="errordiv1">
                                                    </div>
                                                    <div class="tab-pane active" id="tabEdit_1_1">
                                                        <%--    ---------------------------------------------------------------%>
                                                        <div class="modal-body" style="overflow: scroll;">
                                                                <div class="span12">
                                                                    <div id="div241" class="col-sm-6">
                                                                        <label class="span2">
                                                                            GST Commodity</label>
                                                                        <div class="sf_columns input-icon">
                                                                            <input type="text" aria-sf_columns="example" id="ddltaxheadedit" name="ddltaxheadedit" class="autosuggest1 span8  classic-search ui-autocomplete-input"
                                                                                autofocus="true" tabindex="1" aria-autocomplete="list" />
                                                                        </div>
                                                                    </div>
                                                                    <div id="div6" class="col-sm-6" style="display: none;">
                                                                    <label class="span2" >
                                                                        Commodity</label>
                                                                    <div class=" sf_columns input-icon">
                                                                        <select class="span5" id="dlcommodityEdit" tabindex="1" onchange="changecommodityEdit()">
                                                                        </select>
                                                                        <span id="span40" data-original-title="Enter Valid Product Code" class="tooltips"><i
                                                                            id="i32"></i></span>
                                                                    </div>
                                                                </div>
                                                                </div>
                                                                
                                                                <!--Brand-->
                                                                <div class="col-sm-12" >
                                                                    
                                                                        <div id="div1" class="col-sm-6">
                                                                            <label class="span5" style="width: 150px">
                                                                                Brand</label>
                                                                            <div class="sf_columns input-icon">
                                                                                <i id="i4">
                                                                                    <select class="span5" id="ddlpribrand" tabindex="1">
                                                                                    </select>
                                                                                </i>
                                                                            </div>
                                                                        </div>
                                                                        <div id="div64" class="col-sm-6">
                                                                            <label class="span2" style="width: 150px">
                                                                                Category</label>
                                                                            <div class="sf_columns input-icon">
                                                                                <select class="span5" id="ddtxtcatid" tabindex="1" onchange="changecategory()">
                                                                                </select>
                                                                                <span id="span37" data-original-title="Enter Valid Product Code" class="tooltips"><i
                                                                                    id="i25"></i></span>
                                                                            </div>
                                                                        </div>
                                                                </div>
                                                                
                                                                <!--Product-->
                                                                <div class="col-sm-6" >
                                                                        <div id="div64" class="col-sm-12">
                                                                            <label class="span8" style="width: 150px">
                                                                                Product Name</label>
                                                                            <div class="sf_columns input-icon">
                                                                                <input type="text" class="span5" maxlength="40" runat="server" id="txtpri_prod_name" tabindex="1" />
                                                                                <span id="span4" data-original-title="Enter Valid Product Code" class="tooltips"><i
                                                                                    id="i5"></i></span>
                                                                            </div>
                                                                        </div>
                                                                        <div id="div2" class="col-sm-12">
                                                                            <label class="span8" style="width: 150px">
                                                                                Code</label>
                                                                            <div class="sf_columns input-icon">
                                                                                <input type="text" class="span5" runat="server" id="txtpriprodcode" tabindex="1"
                                                                                    onkeyup="checkAlphaNUmericG(this.value);" />
                                                                                <span id="span3" data-original-title="Enter Valid Product Code" class="tooltips"><i
                                                                                    id="i3"></i></span>
                                                                            </div>
                                                                        </div>
                                                                        <div id="div23" class="col-sm-12">
                                                                            <label class="span5" style="width: 150px">
                                                                                URL</label>
                                                                            <div class=" span5 sf_columns input-icon" style="margin-left: 0px">
                                                                                <input type="text" class="span12" runat="server" id="txturll" onkeyup="checkAlphaNUmericurl(this.value)" />
                                                                                <span id="span28" data-original-title="Enter Valid url" class="tooltips"><i id="i22"></i></span>
                                                                            </div>
                                                                        </div>
                                                                        <div id="div273" class="col-sm-12 hidden">
                                                                            <label class="span5" style="width: 150px">
                                                                                Show on Home</label>
                                                                            <div class=" span5 sf_columns input-icon" style="margin-left: 0px">
                                                                                <input type="checkbox"  id="chHomeE"/>
                                                                                
                                                                            </div>
                                                                        </div>
                                                                    <div id="div4443" class="col-sm-6">
                                                                                <label class=" ">
                                                                                Combo
                                                                                </label>
                                                                                <div class="span7 sf_columns input-icon">
                                                                                    <input type="checkbox" id="asComboE" />
                                                                                </div>
                                                                    </div>
                                                                    <div id="divOH" class="col-sm-6">
                                                                                <label class=" ">
                                                                                On Home
                                                                                </label>
                                                                                <div class="span7 sf_columns input-icon">
                                                                                    <input type="checkbox" id="asOnHomeE" />
                                                                                </div>
                                                                    </div>

                                                                        <div id="div58" class="col-sm-12">
                                                                    <label class="span5">
                                                                        Select Status</label>
                                                                    <div class="sf-radio input-icon">
                                                                        <label>
                                                                            <input id="Radio_male" type="radio" name="optionsRadios_Gender" checked="checked"
                                                                                value="1" class="GenderRadioClass"><span></span>
                                                                            Active
                                                                        </label>

                                                                        &nbsp;&nbsp;<label><input id="Radio_female" type="radio" name="optionsRadios_Gender"
                                                                                value="0" class="GenderRadioClass"><span></span>
                                                                            Inactive
                                                                        </label>
                                                                    &nbsp;&nbsp;</div>
                                                                </div>
                                                            
                                                                </div>
                                                                
                                                                <!--description-->
                                                                <div id="div21" class="col-sm-6">
                                                                    <label class="span2">
                                                                        Short Description</label>
                                                                    <div class="sf_columns input-icon">
                                                                        <textarea type="text" rows="3" class="span9" style="height:235px" runat="server" id="txtprisort_des" tabindex="1" />
                                                                    </div>
                                                                </div>
                                                                    
                                                                <div class="span6 hidden">                                                                        
                                                                        <div id="div12" class="col-sm-6">
                                                                            <label class="span5" style="width: 150px">
                                                                                Bar Code</label>
                                                                            <div class="sf_columns input-icon">
                                                                                <input type="text" class="span5" runat="server" id="txtbarcode" onkeyup="checkInBarcodeG(this.value)"
                                                                                    tabindex="1" />
                                                                                <span id="span33" data-original-title="Enter Valid Product Code" class="tooltips"><i
                                                                                    id="i20"></i></span>
                                                                            </div>
                                                                        </div>
                                                                        
                                                                    </div>
                                                                
                                                                <div id="div45" class="col-sm-6" style="display: none">
                                                                    <label class="span5  ">
                                                                        Inventory Policy
                                                                    </label>
                                                                    <div class="sf_columns input-icon">
                                                                        <select class="span5" onchange="SetinventoryPolicyG(this.value);" id="ddltrackinventoryG"
                                                                            tabindex="2">
                                                                            <option value='0' selected="selected">Don't Track Inventory </option>
                                                                            <option value='1'>Track Inventory </option>
                                                                        </select>
                                                                        <span id="span35" data-original-title="Enter Valid Product Code" class="tooltips"><i
                                                                            id="i23"></i></span>
                                                                    </div>
                                                                </div>
                                                                <div id="div10" class="col-sm-6" style="display: none">
                                                                    <label class="span5">
                                                                        Avg Quantity</label>
                                                                    <div class="sf_columns input-icon">
                                                                        <input type="text" class="span5" runat="server" onkeyup="checkInAvgqtyG(this.value)"
                                                                            id="txtavgQty" tabindex="1" value="0" />
                                                                        <span id="span7" data-original-title="Enter Valid Product Code" class="tooltips"><i
                                                                            id="i12"></i></span>
                                                                    </div>
                                                                </div>

                                                                <div class="span5 hidden">
                                                                    <div id="div71" class="col-sm-6" style="display: none;">
                                                                        <label class="span5 ">
                                                                            Tax Head
                                                                        </label>
                                                                        <div class="sf_columns input-icon">
                                                                            <select class="span5" id="ddltaxheadedit1" tabindex="1">
                                                                            </select>
                                                                            <span id="span41" data-original-title="Enter Valid Product Code" class="tooltips"><i
                                                                                id="i33"></i></span>
                                                                        </div>
                                                                    </div>


                                                                    <div id="cxzasa" class="span12 col-sm-6" style=" display: none">
                                                                        <div id="chkInventoryDivG" class=" span12 sf_columns">
                                                                            <label class="checkbox" id="Label2" runat="server" style="display: inline; float: left">
                                                                                <input type="checkbox" id="chkInventoryG" tabindex="10" />
                                                                            </label>
                                                                            <label class="span8  " style="display: inline; float: left">
                                                                                Allow Customer To Purchase This Product When It's out of Stock</label>
                                                                        </div>
                                                                    </div>
                                                                    <div id="div8" class="col-sm-6" style="display: none">
                                                                        <label class="span5">
                                                                            Min Quantity</label>
                                                                        <div class="sf_columns input-icon">
                                                                            <input type="text" class="span5" value="0" runat="server" id="txtpriMINQuantity"
                                                                                onkeyup="checkInpminqtyG(this.value)" tabindex="1" />
                                                                            <span id="span5" data-original-title="Enter Valid Product Code" class="tooltips"><i
                                                                                id="i9"></i></span>
                                                                        </div>
                                                                    </div>
                                                                    <div id="div18" class="col-sm-6" style="display: none">
                                                                        <label class="span5">
                                                                            Re Order Quantity</label>
                                                                        <div class="sf_columns input-icon">
                                                                            <input type="text" class="span5" value="0" onkeyup="checkInpreorderQtyG(this.value)"
                                                                                runat="server" id="txtreotderQty" tabindex="1" />
                                                                            <span id="span8" data-original-title="Enter Valid Product Code" class="tooltips"><i
                                                                                id="i19"></i></span>
                                                                        </div>
                                                                    </div>
                                                                </div>
                                                                                                                       
                                                                <div></div>
                                                                <div id="progress1" class="span12 center"></div>
                                                        </div>
                                                        <div class="modal-footer">
                                                            <%--AddfeatureCategory()--%>
                                                            <button class="btn btn-success" type="button" id="Button2" onclick="javascript:AddfeatureCategory();"
                                                                tabindex="10">
                                                                <i class=" icon-plus icon-white"></i>Submit</button>
                                                        </div>
                                                    </div>
                                                    <div class="tab-pane " id="updateimage">
                                                        <div class="modal-body" style="overflow: hidden">
                                                            <div class="span10">
                                                                <p style="color: Red">
                                                                    ( * ) Maximum size limit is 4MB(750 px * 750 px)
                                                                </p>
                                                            </div>
                                                            <div class="span10">
                                                                <div id="div17" class="col-sm-6">
                                                                    <div class="span2">
                                                                        <div class="item">
                                                                            <a class="fancybox-button" data-rel="fancybox-button" title="Product Image" id="Large_productImg"
                                                                                href="../ProductImages/Default.jpg">
                                                                                <div class="zoom">
                                                                                    <img id="small_productImg" src="../ProductImages/Default.jpg" alt="Photo" />
                                                                                    <div class="zoom-icon">
                                                                                    </div>
                                                                                </div>
                                                                            </a>
                                                                        </div>
                                                                    </div>
                                                                    <div class="sf_columns input-icon" style="vertical-align: middle; text-align: right">
                                                                        <span id="span13" class="tooltips"><i id="i14">
                                                                            <asp:FileUpload ID="FileUpload2" runat="server" />
                                                                        </i></span>
                                                                        <label class="span3">
                                                                            Image 1</label>
                                                                    </div>
                                                                </div>
                                                            </div>
                                                            <div class="span10">
                                                                <div id="div25" class="col-sm-6">
                                                                    <div class="span2">
                                                                        <div class="item">
                                                                            <a class="fancybox-button" data-rel="fancybox-button" title="Product Image" id="A2"
                                                                                href="../ProductImages/Default.jpg">
                                                                                <div class="zoom">
                                                                                    <img id="Img1" src="../ProductImages/Default.jpg" alt="Photo" />
                                                                                    <div class="zoom-icon">
                                                                                    </div>
                                                                                </div>
                                                                            </a>
                                                                        </div>
                                                                    </div>
                                                                    <div class="sf_columns input-icon" style="vertical-align: middle; text-align: right">
                                                                        <span id="span18" class="tooltips"><i id="i16">
                                                                            <asp:FileUpload ID="FileUpload3" runat="server" />
                                                                        </i></span>
                                                                        <label class="span3">
                                                                            Image 2</label>
                                                                    </div>
                                                                </div>
                                                            </div>
                                                            <div class="span10">
                                                                <div id="div26" class="col-sm-6">
                                                                    <div class="span2">
                                                                        <div class="item">
                                                                            <a class="fancybox-button" data-rel="fancybox-button" title="Product Image" id="A3"
                                                                                href="../ProductImages/Default.jpg">
                                                                                <div class="zoom">
                                                                                    <img id="Img2" src="../ProductImages/Default.jpg" alt="Photo" />
                                                                                    <div class="zoom-icon">
                                                                                    </div>
                                                                                </div>
                                                                            </a>
                                                                        </div>
                                                                    </div>
                                                                    <div class="sf_columns input-icon" style="vertical-align: middle; text-align: right">
                                                                        <span id="span19" class="tooltips"><i id="i18">
                                                                            <asp:FileUpload ID="FileUpload4" runat="server" />
                                                                        </i></span>
                                                                        <label class="span3">
                                                                            Image 3</label>
                                                                    </div>
                                                                </div>
                                                            </div>
                                                            <div class="span10">
                                                                <div id="div27" class="col-sm-6">
                                                                    <div class="span2">
                                                                        <div class="item">
                                                                            <a class="fancybox-button" data-rel="fancybox-button" title="Product Image" id="A4"
                                                                                href="../ProductImages/Default.jpg">
                                                                                <div class="zoom">
                                                                                    <img id="Img3" src="../ProductImages/Default.jpg" alt="Photo">
                                                                                    <div class="zoom-icon">
                                                                                    </div>
                                                                                </div>
                                                                            </a>
                                                                        </div>
                                                                    </div>
                                                                    <div class="sf_columns input-icon" style="vertical-align: middle; text-align: right">
                                                                        <span id="span20" class="tooltips"><i id="i26">
                                                                            <asp:FileUpload ID="FileUpload5" runat="server" />
                                                                        </i></span>
                                                                        <label class="span3">
                                                                            Image 4</label>
                                                                    </div>
                                                                </div>
                                                            </div>
                                                            <div class="span10">
                                                                <div id="div28" class="col-sm-6">
                                                                    <div class="span2">
                                                                        <div class="item">
                                                                            <a class="fancybox-button" data-rel="fancybox-button" title="Product Image" id="A5"
                                                                                href="../ProductImages/Default.jpg">
                                                                                <div class="zoom">
                                                                                    <img id="Img4" src="../ProductImages/Default.jpg" alt="Photo" />
                                                                                    <div class="zoom-icon">
                                                                                    </div>
                                                                                </div>
                                                                            </a>
                                                                        </div>
                                                                    </div>
                                                                    <div class="sf_columns input-icon" style="vertical-align: middle; text-align: right">
                                                                        <span id="span21" class="tooltips"><i id="i27">
                                                                            <asp:FileUpload ID="FileUpload6" runat="server" />
                                                                        </i></span>
                                                                        <label class="span3">
                                                                            Image 5
                                                                        </label>
                                                                    </div>
                                                                </div>
                                                            </div>
                                                        </div>
                                                        <div class="modal-footer">
                                                            <asp:HiddenField ID="hdfpids" runat="server" />
                                                            <button id="btndupdate" type="button" class="btn btn-success" onclick="javascript:Updateimage();">
                                                                Update</button>
                                                            <button type="button" class="btn btn-danger" data-dismiss="modal" aria-hidden="true">
                                                                Cancel</button>
                                                        </div>
                                                    </div>
                                                    <div class="tab-pane" id="PricungUpdate">
                                                        <div class="modal-body" id="Div14" style="overflow: hidden">
                                                            <div class="widget-body  form-horizontal" >
                                                                <div class="span12">
                                                                </div>
                                                                <div class="span12">
                                                                    
                                                                        <div id="div19" class="col-sm-4">
                                                                            <label class=" ">
                                                                                Price(MRP)</label>
                                                                            <div class="sf_columns input-icon">
                                                                                <asp:TextBox ID="TextBox14" CssClass="mobile-phone91" runat="server" data-placement="center"
                                                                                    Enabled="false" Text="Rs"></asp:TextBox><input type="text" class="mobile-phone10" runat="server"
                                                                                        id="txtprice" tabindex="1" onkeyup="checkAlphaNUmeric(this.value)" />
                                                                                <span id="span9" data-original-title="Enter Valid Product Code" class="tooltips"><i
                                                                                    id="i13"></i></span>
                                                                            </div>
                                                                        </div>
                                                                        <div id="div32" class="col-sm-6" style="display: none">
                                                                            <label class=" ">
                                                                                Company Price
                                                                            </label>
                                                                            <div class="sf_columns input-icon">
                                                                                <input type="text" class="span5" runat="server" value="0" id="txtpriCompanyPrice"
                                                                                    tabindex="1" onkeyup="checkInpCompanypriceG(this.value)" />
                                                                                <span id="span16">
                                                                                    <input type="text" class="span3" readonly="readonly" runat="server" id="txtpri_som_discount"
                                                                                        tabindex="1" onkeyup="checkIncompaneyG(this.value)" />
                                                                                    % </span>
                                                                            </div>
                                                                        </div>
                                                                        <div id="div33" class="col-sm-6" style="display: none">
                                                                            <label class=" ">
                                                                                Offered Starting Date</label>
                                                                            <div class="sf_columns input-icon">
                                                                                <input type="text" class="span8" id="ui_date_picker_range_from" tabindex="1" />
                                                                                <span id="span17" class="input-warning"><i class="icon-calendar"></i></span>
                                                                            </div>
                                                                        </div>
                                                                        <div id="div34" class="col-sm-6 hidden">
                                                                            <label class=" ">
                                                                                Franchisee Margin</label>
                                                                            <div class=" sf_columns input-icon">
                                                                                <input type="text" class="mobile-phone10" runat="server" disabled="disabled" visible="false"
                                                                                    onkeyup=" checkAlphaNUmeric( this.value)" id="uptxt_cartmargin" tabindex="1"
                                                                                    value="0" /><asp:TextBox ID="TextBox7" CssClass="mobile-phone91" runat="server" data-placement="center"
                                                                                        Enabled="false" Text="Rs"></asp:TextBox><input type="text" class="mobile-phone10" runat="server"
                                                                                            onkeyup=" checkAlphaNUmeric(this.value)" id="uplbl_cartmargin" tabindex="1" value="0"
                                                                                            style="text-align: left" />
                                                                            </div>
                                                                        </div>
                                                                        <div id="div40" class="col-sm-6" style="display: none">
                                                                            <label class=" ">
                                                                                Handling Charge</label>
                                                                            <div class=" sf_columns input-icon">
                                                                                <input type="text" class="span4" runat="server" disabled="disabled" onkeyup=" checkAlphaNUmeric( this.value)"
                                                                                    id="uptxt_handling" tabindex="1" /><asp:TextBox ID="TextBox8" CssClass="span2" runat="server"
                                                                                        data-placement="center" Enabled="false" Text="%"></asp:TextBox>
                                                                                =
                                                                        <input type="text" class="span4" runat="server" disabled="disabled" onkeyup=" checkAlphaNUmeric( this.value)"
                                                                            id="uplbl_handling" tabindex="1" value="0" style="text-align: right" />
                                                                            </div>
                                                                        </div>
                                                                        <div id="div444" class="col-sm-6 hidden">
                                                                            <label class=" ">
                                                                                Courier Charge</label>
                                                                            <div class=" sf_columns input-icon">
                                                                                <input type="text" class="mobile-phone10" runat="server" value="0" visible="false" disabled="disabled"
                                                                                    onkeyup=" checkAlphaNUmeric( this.value)" id="uptxt_courier" tabindex="1" />
                                                                                <asp:TextBox ID="TextBox9" CssClass="mobile-phone91" runat="server" data-placement="center"
                                                                                    Enabled="false" Text="Rs"></asp:TextBox><input type="text" class="mobile-phone10" runat="server"
                                                                                        onkeyup="checkAlphaNUmeric(this.value)" id="uplbl_courier" tabindex="1" value="0"
                                                                                        style="text-align: left" />
                                                                            </div>
                                                                        </div>
                                                                        <div id="div59" class="col-sm-6 hidden" style="display: none">
                                                                            <label class=" ">
                                                                                M.E</label>
                                                                            <div class=" sf_columns input-icon">
                                                                                <input type="text" class="span4" runat="server" value="0" disabled="disabled" onkeyup=" checkAlphaNUmeric( this.value)"
                                                                                    id="uptxt_me" tabindex="1" /><asp:TextBox ID="TextBox10" CssClass="span2" runat="server"
                                                                                        data-placement="center" Enabled="false" Text="%"></asp:TextBox>
                                                                                =
                                                                        <input type="text" class="span4" runat="server" value="0" disabled="disabled" onkeyup=" checkAlphaNUmeric( this.value)"
                                                                            id="uplbl_me" tabindex="1" style="text-align: right" />
                                                                            </div>
                                                                        </div>
                                                                    
                                                                        <div id="div34" class="col-sm-4">
                                                                            <label class=" ">
                                                                                Distributor Price
                                                                            </label>
                                                                            <div class="sf_columns input-icon">
                                                                                <asp:TextBox ID="TextBox13" CssClass="mobile-phone91" runat="server" data-placement="center"
                                                                                    Enabled="false" Text="Rs"></asp:TextBox><input type="text" class="mobile-phone10" runat="server"
                                                                                        id="txtprisellerPrice" onkeyup="checkInpprice(this.value)" tabindex="1" />
                                                                                <span id="span25"><i id="i15"></i></span>
                                                                            </div>
                                                                        </div>
                                                                        <div id="div40" class="col-sm-6" style="display: none">
                                                                            <label class=" ">
                                                                                Offered Price</label>
                                                                            <div class="sf_columns input-icon">
                                                                                <input type="text" class="mobile-phone10" runat="server" value="0" id="txtpriOfferedPrice"
                                                                                    tabindex="1" onkeyup="checkInofferedpriceG(this.value)" />
                                                                                <span id="span26">
                                                                                    <input type="text" class="mobile-phone91" readonly="readonly" runat="server" id="txtpri_discount"
                                                                                        onkeyup="checkInOfferedG(this.value)" tabindex="1" />
                                                                                    % </span>
                                                                            </div>
                                                                        </div>
                                                                        <div id="div41" class="col-sm-6" style="display: none">
                                                                            <label class=" ">
                                                                                Offered Ending Date</label>
                                                                            <div class="sf_columns input-icon">
                                                                                <input type="text" class="span8 " id="ui_date_picker_range_to" tabindex="1" />
                                                                                <span id="span27" class="input-warning"><i class="icon-calendar"></i></span>
                                                                            </div>
                                                                        </div>
                                                                        <div id="div67" class="col-sm-6" style="display: none">
                                                                            <label class=" ">
                                                                                Discount</label>
                                                                            <div class=" sf_columns input-icon">
                                                                                <input type="text" class="span4" runat="server" disabled="disabled" onkeyup=" checkAlphaNUmeric( this.value)"
                                                                                    id="uptxt_discount" tabindex="1" value="0" /><asp:TextBox ID="TextBox11" CssClass="span2"
                                                                                        runat="server" data-placement="center" Enabled="false" Text="%"></asp:TextBox>
                                                                                =
                                                                        <input type="text" class="span4" runat="server" value="0" disabled="disabled" onkeyup=" checkAlphaNUmeric( this.value)"
                                                                            id="uplbl_discount" tabindex="1" style="text-align: right" />
                                                                            </div>
                                                                        </div>
                                                                        <div id="div68" class="col-sm-6" style="display: none">
                                                                            <label class=" ">
                                                                                Offer Price</label>
                                                                            <div class=" sf_columns input-icon">
                                                                                <input type="text" disabled="disabled" value="0" class="span10" runat="server" id="uptxtOffredprice"
                                                                                    tabindex="1" />
                                                                            </div>
                                                                        </div>
                                                                        <div id="div69" class="col-sm-6" style="display: none">
                                                                            <label class=" ">
                                                                                Subscription Discount</label>
                                                                            <div class=" sf_columns input-icon">
                                                                                <input type="text" class="span4" runat="server" disabled="disabled" onkeyup=" checkAlphaNUmeric( this.value)"
                                                                                    id="uptxt_subscription" tabindex="1" value="0" /><asp:TextBox ID="TextBox12" CssClass="span2"
                                                                                        runat="server" data-placement="center" Enabled="false" Text="%"></asp:TextBox>
                                                                                =
                                                                        <input type="text" class="span4" runat="server" disabled="disabled" onkeyup=" checkAlphaNUmeric( this.value)"
                                                                            id="uplbl_subscription" tabindex="1" value="0" style="text-align: right" />
                                                                            </div>
                                                                        </div>
                                                                        <div id="div9" class="col-sm-6 hidden">
                                                                            <label class=" ">
                                                                                Delivery Commission</label>
                                                                            <div class=" sf_columns input-icon">
                                                                                <input type="text" class="mobile-phone10" runat="server" visible="false" disabled="disabled"
                                                                                    onkeyup=" checkAlphaNUmeric(this.value)" id="Text1" tabindex="1" /><%--<asp:TextBox ID="TextBox6" CssClass="span2"
                                                                                runat="server" data-placement="center" Enabled="false" Text="%"></asp:TextBox>--%>
                                                                                <asp:TextBox ID="TextBox17" CssClass="mobile-phone91" runat="server" data-placement="center"
                                                                                    Enabled="false" Text="Rs"></asp:TextBox><input type="text" class="mobile-phone10" runat="server"
                                                                                        onkeyup="checkAlphaNUmeric(this.value)" id="txtdeliverycommissionEdit" tabindex="1"
                                                                                        style="text-align: left" />
                                                                            </div>
                                                                        </div>

                                                                        <div id="div70" class="col-sm-4">
                                                                            <label class=" ">
                                                                                PV</label>
                                                                            <div class=" sf_columns input-icon">
                                                                                <asp:TextBox ID="TextBox16" CssClass="mobile-phone91" runat="server" data-placement="center"
                                                                                    Enabled="false" Text=""></asp:TextBox><input type="text" class="mobile-phone10" runat="server"
                                                                                        id="uptxtsubscriptionprice" tabindex="1" onkeyup="checkInpprice(this.value)" />
                                                                            </div>
                                                                        </div>


                                                                    
                                                                </div>
                                                                <br clear="all" />
                                                            </div>
                                                            <p align="center" id="p1"></p>
                                                            <p align="center">
                                                        </div>
                                                        <div class="modal-footer">
                                                            <div class="span12 center" align="right">
                                                                <button class="btn btn-success" type="button" id="Button4" onclick="javascrip:AddProductPricing();"
                                                                    tabindex="10">
                                                                    <i class=" icon-plus icon-white"></i>Add Price</button>
                                                                <button type="button" class="btn btn-danger" data-dismiss="modal" aria-hidden="true">
                                                                    Cancel</button>
                                                            </div>
                                                        </div>
                                                        </p>
                                                    </div>
                                                    <div class="tab-pane" id="ProductCategoryEdit">
                                                        <div class="modal-body">
                                                            <div class="span10" style="padding-left: 20px">
                                                            </div>
                                                            <div id="Div42" class="span10">
                                                                <div id="div43" class="col-sm-6">
                                                                    <div class="sf_columns input-icon" style="vertical-align: middle; text-align: right">
                                                                        <asp:TreeView ID="TreeView1" runat="server" BorderColor="DarkGray" BorderStyle="None"
                                                                            CollapseImageUrl="~/image/minus.png" ExpandDepth="0" ExpandImageUrl="~/image/plus.png"
                                                                            Height="100%" ShowLines="True" Width="562px">
                                                                            <ParentNodeStyle Font-Bold="False" />
                                                                            <LeafNodeStyle Font-Bold="False" />
                                                                            <RootNodeStyle Font-Bold="false" />
                                                                            <NodeStyle Font-Names="Verdana" Font-Size="8pt" ForeColor="Black" />
                                                                            <HoverNodeStyle ForeColor="Blue" Font-Bold="true" BorderStyle="None" Font-Underline="True" />
                                                                            <SelectedNodeStyle ForeColor="Blue" BorderStyle="None" Font-Underline="False" />
                                                                        </asp:TreeView>
                                                                        <br />
                                                                    </div>
                                                                </div>
                                                            </div>
                                                        </div>
                                                        <div class="modal-footer">
                                                            <asp:HiddenField ID="HiddenField3" runat="server" />
                                                            <asp:UpdatePanel ID="UpdatePanel2" runat="server">
                                                                <ContentTemplate>
                                                                    <asp:Button class="btn btn-success" ID="Button6" runat="server" Text="Submit" OnClick="Button1_Click" />
                                                                    <button type="button" style="display: inline" class="btn btn-danger" data-dismiss="modal"
                                                                        aria-hidden="true">
                                                                        Cancel</button>
                                                                </ContentTemplate>
                                                            </asp:UpdatePanel>
                                                        </div>
                                                    </div>
                                                </div>
                                                            </div>
                                                        </div>
                                                    </div>
                                                </div>    
                                            </div>
                                        </div>
				                    </div>
                                </div>
                            </div> 
                       	</div>
                            <!-- END Enter Evoucher -->
                        <div id="errordiv2"></div>
                        <div id="error_Div2" runat="server"></div>
                        <div id="error_bal"></div>
                            <!-- Deposit In Account CONTENT -->
                        <div id="divProductList">
                          <div class="inbox-sec">
					        <div class="row">						
						        <div class="col-sm-12">
						        	<div class="inbox-lists">
                                        <div class="inbox-action mainheading">
                                            <div class="row">
                                                <div class="col-sm-6">
                                            <h4>
                                                <i class="fa fa-list"></i> Product List
                                            </h4>
                                                    </div>
                                                <div class="col-sm-6">
                                            <span class="tools"><a href="javascript:;" class="icon-download-alt element" data-original-title="Download"
                                                data-toggle="tooltip" data-placement="top"></a><a href="javascript:;" class="icon-print element"
                                                    data-original-title="Print" onclick="callPrint();" data-toggle="tooltip" data-placement="top"></a><a href="javascript:;" class="icon-chevron-down"></a>
                                                <!--<a href="javascript:;" class="icon-remove"></a>-->
                                            </span>
                                                    </div>
                                                </div>
                                        </div>
                                        <div class="mesages-lists">									
				        					<div class="slimScrollDiv" style="position: relative; overflow: hidden; width: 100%;">
								                <div class="row">
								                    <div class="col-sm-12">
								                        <div class="table-d">
                                                            <div class="widget-body" id="printT">
                                                            <div class="col-sm-12">
                                                                <div class="btn-group btn-5-group">
                                                                    <a href="#myModal7" data-toggle="modal" style="text-decoration: none; color: #fff;">
                                                                        <button id="Button3" onclick="return ProductmangeBox();" class="btn btn-success">
                                                                            <span class="hidden-phone">Add New </span>
                                                                        </button>
                                                                    </a>
                                                                    <a href="#myModal7" data-toggle="modal" style="text-decoration: none; color: #fff;">

                                                                        <button id="Button7" onclick="return ImportProduct();" class="btn btn-warning ">
                                                                            <span class="hidden-phone">Import </span>
                                                                        </button>
                                                                    </a>
                                                                </div>
                                                            </div>
                                                            <div id="progressdiv" class="span12 center"></div>
                                                                <div class="table-d">
                                                                    <div class="table-responsive">
                                                            <table class="table table-striped table-hover table-bordered" id="example">
                                                                <thead>
                                                                    <tr style="background-color: #F0F0F0">
                                                                        <th style="width: 5%;">#</th>
                                                                        <th style="width: 10%;">Code</th>
                                                                        <th style="width: 25%;">Product Name</th>
                                                                        <th style="width: 10%; text-align: center">MRP/DP</th>
                                                                        <th style="width: 10%; text-align: center;">PV</th>
                                                                        <th style="width: 10%; text-align: center">Combo</th>
                                                                        <th class="hidden-phone" style="width: 10%;">Status</th>
                                                                        <th style="width: 5%;">On Home</th>
                                                                        <th class="hidden-phone" style="width: 10%;">Options</th>
                                                                    </tr>
                                                                </thead>
                                                                <tbody id="RepMsg">
                                                                </tbody>
                                                            </table>
                                                        </div>
                                                                </div>
                                                            </div>
                                                        </div>
                                                    </div>
                                                </div>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                            </div>
                            <!-- Start Genrel Pricing page -->
                            <!-- End Genrel Pricing -->
                            <!-- Start Features page -->
                            <div id="myModal4" class="modalpro hide fade" tabindex="-1" role="dialog" aria-labelledby="myModalLabel2"
                                aria-hidden="true">
                                <div class="modal-header">
                                    <button type="button" class="close" data-dismiss="modal" aria-hidden="true">
                                        ×</button>
                                    <h3 id="H1">Features</h3>
                                </div>
                                <div class="modal-body">
                                    <div class="widget-body" id="Div13">
                                        <div class="clearfix">
                                            <div id="div15" class="col-sm-6">
                                                <label class="span5" style="text-align: right; padding-right: 20px">
                                                    Feature Category</label>
                                                <div class="sf_columns input-icon">
                                                    <select id="ddlfeaturecat" onchange="GetProductFeature(this.value)" class="span3">
                                                    </select>
                                                </div>
                                            </div>
                                            <div class="span12" style="text-align: center">
                                                <table class="table table-striped table-hover table-bordered" id="exampladdfeture">
                                                    <thead>
                                                    </thead>
                                                    <tbody id="RepAddMsg">
                                                    </tbody>
                                                </table>
                                            </div>
                                            <div class="space15">
                                            </div>
                                            <table style="width: 900px;" aria-describedby="editable-sample_info" class="table table-striped table-hover table-bordered dataTable"
                                                id="editable-sample">
                                                <thead>
                                                    <tr role="row">
                                                        <th aria-label="Username" style="width: 10px;" colspan="1" rowspan="1" role="columnheader"
                                                            class="sorting_disabled">#
                                                        </th>
                                                        <th aria-label="Full Name: activate to sort column descending" aria-sort="ascending"
                                                            style="width: 100px;" colspan="1" rowspan="1" aria-sf_columns="editable-sample"
                                                            tabindex="0" role="columnheader" class="sorting_asc">Description
                                                        </th>
                                                        <th aria-label="Notes: activate to sort column ascending" style="width: 100px;" colspan="1"
                                                            rowspan="1" aria-sf_columns="editable-sample" tabindex="0" role="columnheader"
                                                            class="sorting">Value
                                                        </th>
                                                        <th aria-label="Edit: activate to sort column ascending" style="width: 30px;" colspan="1"
                                                            rowspan="1" aria-sf_columns="editable-sample" tabindex="0" role="columnheader"
                                                            class="sorting">Edit
                                                        </th>
                                                        <th aria-label="Edit: activate to sort column ascending" style="width: 30px;" colspan="1"
                                                            rowspan="1" aria-sf_columns="editable-sample" tabindex="0" role="columnheader"
                                                            class="sorting">Delete
                                                        </th>
                                                    </tr>
                                                </thead>
                                                <tbody id="RepFetMsg" aria-relevant="all" aria-live="polite" role="alert">
                                                </tbody>
                                            </table>
                                            <asp:HiddenField ID="hdfpid" runat="server" />
                                            <asp:HiddenField ID="fcatids" runat="server" />
                                            <asp:HiddenField ID="featureid" runat="server" />
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div> </div>
                    </div>                    
                </ContentTemplate>
            </asp:UpdatePanel>
        </div>
    </div>
</asp:Content>
