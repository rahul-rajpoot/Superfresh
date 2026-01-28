<%@ Page Title="" Language="C#" MasterPageFile="~/BOA/AdminMaster.master" EnableEventValidation="false" AutoEventWireup="true" CodeFile="Catagory.aspx.cs" Inherits="BOA_Category" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server">
     <script src="../js/uplodify/jquery.uploadify.js" type="text/javascript"></script>
    <link rel="stylesheet" href="../assets/data-tables/DT_bootstrap.css" />
    <link href="../assets/fancybox/source/jquery.fancybox.css" rel="stylesheet"/>
    <script src="../assets/chosen-bootstrap/chosen/chosen.jquery.min.js" type="text/javascript"></script>
    <link rel="stylesheet" type="text/css" href="../assets/chosen-bootstrap/chosen/chosen.css" />
    <link rel="stylesheet" type="text/css" href="../assets/uniform/css/uniform.default.css" />
    <style>
         .text-error{ 
            color:Red;
        }
    </style>
    <script>
        var CategoryCode = 0;
        var productCode = "indexr";        

        function Edit() { 
            return false;
        }
        
        function checkAlphaNUmeric(num)
        {
            var errorText = "";
            if (num == "")
            {

                $('html, body').animate({ scrollTop: 0 }, '0.2');
                $('#errorDiv').show();
                $('#errorDiv').removeClass().addClass('alert alert-error');
                $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Empty, </strong> Enter Url");
                return false;
            }
            var x = num;
            var regex = /^[a-zA-Z0-9_-]+$/;
            if (!x.match(regex)) {

                errorText = "Enter Valid URL";
            }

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

         

        var cattype = "";
        function ProductmangeBox() {

            document.getElementById("lbltitle").innerText = "Manage Category";
            document.getElementById("lblcaption").innerText = "Enter Category Name";
            document.getElementById("lblbtn").innerText = "Add Category";
            cattype = "SelectedSubNode";

            if (hdf != null) {

                $('#ManageProductBox').removeClass('DisplayNone');

                $("#btn_add").show();
                return false;
            }
        }
        function ProductmangeBoxSubcategory() {
            $("#maincat").show();
            var errorText = '';
            if (hdf != "") {
                document.getElementById("lbltitle").innerText = "Manage Sub Category";
                document.getElementById("lblcaption").innerText = "Enter Sub Category Name";
                document.getElementById("lblbtn").innerText = "Add Sub Category";
                cattype = "SelectedSubNode";
                productCode = 'index';
                CategoryCode = hdf;
                //uploadImages();
                $('#ManageProductBox').removeClass('DisplayNone');

                $("#btn_add").show();
                return false;
            }
            else {
                cattype = "SelectedSubNode";
                errorText = "Select Parent Category";

            }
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
        function ProductmangeBoxCategory() {

            $("#maincat").show();
            document.getElementById("lbltitle").innerText = "Manage Root Category";
            document.getElementById("lblcaption").innerText = "Enter Root Category* :";
            document.getElementById("lblbtn").innerText = "Add Root Category";
            cattype = "RootNode";
            CategoryCode = 0;
            productCode = 'indexr';
            //uploadImages();

            $('#ManageProductBox').removeClass('DisplayNone');

            $("#btn_add").show();
            return false;

        }




        function NodeClick(catid) {
            
            hdf = catid;

            CategoryCode = catid;
            $("#<%=hdffield.ClientID%>").val(CategoryCode);
           
            $("#<%=lblonhomehide.ClientID%>").hide();
            $("#<%=lblShowinhide.ClientID%>").hide();
            $("#<%=lblradiohide.ClientID%>").hide();
            $("#<%=lblradiohide1.ClientID%>").hide();
            $("#<%=lblFifthPairHide.ClientID%>").hide();
            $("#<%=lblLifeStyleHide.ClientID%>").hide();


            $("#<%=lblshowinmenu.ClientID%>").show();
            $("#<%=lblonhome.ClientID%>").show();
            $("#<%=lbllable.ClientID%>").show();
            $("#<%=lblLifeStyle.ClientID%>").show();
            $("#<%=lbl5thPair.ClientID%>").show();

            $("#btnedit").show();
            $("#btnupdate").hide();
            $("#btncancel").hide();
            $("#<%=lblcategoryname.ClientID%>").attr("disabled", "disabled");
            $("#<%=lblurl.ClientID%>").attr("disabled", "disabled");
            $("#<%=lblshowinmenu.ClientID%>").attr("disabled", "disabled");

            
            $("#<%=lbl5thPair.ClientID%>").attr("disabled", "disabled");
            $("#<%=lblLifeStyle.ClientID%>").attr("disabled", "disabled");

            $("#<%=lblonhome.ClientID%>").attr("disabled", "disabled");
            $("#<%=lbllable.ClientID%>").attr("disabled", "disabled");
            $("#editcat").show();
            $('html, body').animate({ scrollTop: 600 }, '0.2').removeClass('body');
            $.ajax({

                type: "POST",
                url: "getData.asmx/GetProdCategoryList",
                data: "{categoryId:'" + catid + "' }",
                contentType: "application/json; charset=utf-8",
                dataType: "json",

                success: treeviewlist,

                error: function (xhr, status, error) {

                    $("#btn_add").removeAttr("disabled");
                    $('html, body').animate({ scrollTop: 0 }, '0.2');
                    $('#errorDiv').show();
                    $('#errorDiv').removeClass().addClass('alert alert-error');
                    $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Error , </strong>There are some technical error. Please Try Again..");
                }

            });
        }

        //________________________ Document Ready

        var hdf = "";
        $(document).ready(function () {
            $("#maincat").hide();
            $("#editcat").hide();    
            var errorText = '';

            //   $('#uploadeimage').html(imgcontrol);
            $("#<%=lblonhomehide.ClientID%>").hide();
            $("#<%=lblShowinhide.ClientID%>").hide();
            //add link basket 
            $("#<%=lblradiohide.ClientID%>").hide();
            $("#<%=lblradiohide1.ClientID%>").hide();





            $("#div1mg").hide();

            $("#btnupdate").hide();
            $("#btncancel").hide();
            $("#<%=lblcategoryname.ClientID%>").attr("disabled", "disabled");
            $("#<%=lblurl.ClientID%>").attr("disabled", "disabled");
            $("#<%=lblshowinmenu.ClientID%>").attr("disabled", "disabled");
            //add linkbasket 

            $("#<%=lblonhome.ClientID%>").attr("disabled", "disabled");
            $("#<%=lbllable.ClientID%>").attr("disabled", "disabled");

            $("#<%=lbl5thPair.ClientID%>").attr("disabled", "disabled");
            $("#<%=lblLifeStyle.ClientID%>").attr("disabled", "disabled");

            if (hdf != "" && cattype == "SelectedSubNode") {

                ProductmangeBoxSubcategory();



            }

            else {
                $('#ManageProductBox').addClass('DisplayNone');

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



        });



        //____________________________ Pcode Check ______________

        function treeviewlist(msg) {
            
            var jsonData = msg.d;
            for (var iCount = 0; iCount < jsonData.length; iCount++) {

                $("#<%=lbllable.ClientID%>").val(jsonData[0].catStatus)
                $("#<%=lblonhome.ClientID%>").val(jsonData[0].OnHomeStatus)
                $("#<%=lblshowinmenu.ClientID%>").val(jsonData[0].InNavigation)
                $("#<%=lbl5thPair.ClientID%>").val(jsonData[0].thPair)
                $("#<%=lblLifeStyle.ClientID%>").val(jsonData[0].lifeStyle)

                //add link basket
                
                $("#<%=lblurl.ClientID%>").val(jsonData[0].caturl)
                $("#<%=lblcategoryname.ClientID%>").val(jsonData[0].catname)

                if (jsonData[0].catStatus == "Active") {

                    $('#uniform-radiobtnstatus1').addClass("focus");
                    $("#radiobtnstatus1").parent("span").removeClass().addClass("checked");
                    $("#radiobtnstatus1").attr('checked', 'checked');
                    $('#uniform-radiobtnstatus1').removeClass("focus");
                    $("#radiobtnstatus2").parent("span").removeClass();
                    $("#radiobtnstatus2").removeAttr('checked')
                }
                else {
                    $('#uniform-radiobtnstatus1').addClass("focus");
                    $("#radiobtnstatus2").parent("span").removeClass().addClass("checked");
                    $("#radiobtnstatus2").attr('checked', 'checked');
                    $('#uniform-radiobtnstatus2').removeClass("focus");
                    $("#radiobtnstatus1").parent("span").removeClass();
                    $("#radiobtnstatus1").removeAttr('checked')


                }

                if (jsonData[0].OnHomeStatus == "Show") {
                    $('#uniform-CheckboxONhome').addClass("focus");
                    $("#CheckboxONhome").parent("span").removeClass().addClass("checked");
                    $("#CheckboxONhome").attr('checked', 'checked');
                }
                else {
                    $('#uniform-CheckboxONhome').removeClass("focus");
                    $("#CheckboxONhome").parent("span").removeClass();
                    $("#CheckboxONhome").removeAttr('checked')
                }
                if (jsonData[0].InNavigation == "Show In Menu") {
                    $('#uniform-CheckboxInmenu').addClass("focus");
                    $("#CheckboxInmenu").parent("span").removeClass().addClass("checked");
                    $("#CheckboxInmenu").attr('checked', 'checked');
                }
                else {
                    $('#uniform-CheckboxInmenu').removeClass("focus");
                    $("#CheckboxInmenu").parent("span").removeClass();
                    $("#CheckboxInmenu").removeAttr('checked')
                }

                if (jsonData[0].thPair == "5th Pair") {
                    $('#uniform-Checkbox5th').addClass("focus");
                    $("#Checkbox5th").parent("span").removeClass().addClass("checked");
                    $("#Checkbox5th").attr('checked', 'checked');
                }
                else {
                    $('#uniform-Checkbox5th').removeClass("focus");
                    $("#Checkbox5th").parent("span").removeClass();
                    $("#Checkbox5th").removeAttr('checked')
                }

                if (jsonData[0].lifeStyle == "Lifestyle") {
                    $('#uniform-CheckboxLifeStyle').addClass("focus");
                    $("#CheckboxLifeStyle").parent("span").removeClass().addClass("checked");
                    $("#CheckboxLifeStyle").attr('checked', 'checked');
                }
                else {
                    $('#uniform-CheckboxLifeStyle').removeClass("focus");
                    $("#CheckboxLifeStyle").parent("span").removeClass();
                    $("#CheckboxLifeStyle").removeAttr('checked')
                }

                //add link basket
                if (jsonData[0].LinkToLocalBasket == "Link To My Basket") {
                    $('#uniform-LinkBasketCheckEdit').addClass("focus");
                    $("#LinkBasketCheckEdit").parent("span").removeClass().addClass("checked");
                    $("#LinkBasketCheckEdit").attr('checked', 'checked');
                  //  alert('1');
                }
                else {
                   // alert('0');
                    $('#uniform-LinkBasketCheckEdit').removeClass("focus");
                    $("#LinkBasketCheckEdit").parent("span").removeClass();
                    $("#LinkBasketCheckEdit").removeAttr('checked')
                }


                $("#<%=lblcategoryname.ClientID%>").attr("disabled", "disabled");
                $("#<%=lblurl.ClientID%>").attr("disabled", "disabled");
                $("#<%=lblshowinmenu.ClientID%>").attr("disabled", "disabled");

                // add link to basket
             <%--   $("#<%=LinkBasketCheckEdit.ClientID%>").attr("disabled", "disabled");--%>

                $("#<%=lblonhome.ClientID%>").attr("disabled", "disabled");
                $("#<%=lbl5thPair.ClientID%>").attr("disabled", "disabled");
                $("#<%=lblLifeStyle.ClientID%>").attr("disabled", "disabled");
                $("#<%=lbllable.ClientID%>").attr("disabled", "disabled");


            }

        }




        //function isLinkChecked()
        //{

        //    //if (islinkBasket == true)
        //    //{
        //    //    product.LinkBasket = 1;
        //    //}
        //    //else {
        //    //    Product.LinkBasket = 0;
        //}


        //__________________________________AddProduct_________________________   

        function AddProduct()
        {
            
           
            if (ValidateForm() == true)
            {
                
                var Product = {};
                Product.Querytype = "Insert";
                Product.catname = $("#<%=Ddl_Category.ClientID%>").val();
                Product.url = $("#<%=txturl.ClientID%>").val();
                Product.margin = '0';
                Product.handling = '0';
                Product.shipping = '0';
                Product.me = '0';
                Product.subscription = '0';
                Product.discount = '0';
                
                //add Images
            <%--   Product.Imgname = $("#<%=uploadeimage.ClientID%>").val();--%>


                if (hdf == "")
                {
                    Product.pid = 0;
                }
                else
                {
                    Product.pid = hdf;

                }
                Product.CatType = cattype;
                var isChecked = $('#StatusCheckbox:checked').val() ? true : false;
                Product.Active = isChecked;
                var isCheckedOnHome = $('#chkOnHomeStatus:checked').val() ? true : false;
                Product.onHome = isCheckedOnHome;
                //-------------------------lifestyle and 5th pair---------------------------
                var isCheckedpair = $('#chkonpair:checked').val() ? true : false;
                Product.Activepair = isCheckedpair;
                var isCheckedLS = $('#chkonLS:checked').val() ? true : false;
                Product.ActiveLS = isCheckedLS;



                //var islinkBasket = $('#LinkBasketCheck:checked').val() ? true : false;
                //Product.LinkBasket = islinkBasket;
                var islinkBasket = $('#LinkBasketCheck:checked').val() ? true :false;
                Product.LinkBasket = islinkBasket;
                if (islinkBasket == true) {
                    Product.LinkBasket = 1;
                }
                else {

                    Product.LinkBasket = 0;
                }



                var ismenu = $('#Checkbox1:checked').val() ? true : false;
                if (ismenu == true) {
                    Product.Smenu = 1;
                }
                else {

                    Product.Smenu = 0;
                }


                ////------------
                //var islinkBasket = $('#LinkBasketCheck:checked').val() ? true : false;
                //if (islinkBasket == true)
                //{
                //    product.LinkBasket = 1;
                //}
                //else {
                //    Product.LinkBasket = 0;
                //}

                $.ajax({
                   
                    type: "POST",
                    url: "getData.asmx/ManageProductCatgory",
                    data: "{proParam:" + JSON.stringify(Product) + " }",
                    contentType: "application/json; charset=utf-8",
                    dataType: "json",

                    success: ProductAddSuccessMsg,

                    error: function (xhr, status, error)
                    {

                        $("#btn_add").removeAttr("disabled");
                        $('html, body').animate({ scrollTop: 0 }, '0.2');
                        $('#errorDiv').show();
                        $('#errorDiv').removeClass().addClass('alert alert-error');
                        $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Error , </strong>There are some technical error. Please Try Again..");
                    }

                });
            }
            else {

            }
        }

        function ProductAddSuccessMsg(successmsg) {
            $("#btn_add").attr("disabled", "disabled");
            var result = successmsg.d;
            if (result == 1) {
                $('html, body').animate({ scrollTop: 0 }, '0.2');
                $('#errorDiv').show();
                $('#errorDiv').removeClass().addClass('alert alert-success');
                $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Success , </strong>Product Category Added Successfully.");

                //                '<%= Session["catid"] %>' = null;
            }
            else if (result == 2) {
                $('html, body').animate({ scrollTop: 0 }, '0.2');
                $('#errorDiv').show();
                $('#errorDiv').removeClass().addClass('alert alert-error');
                $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Success , </strong>Product Category Already Exist");
                //'<%= Session["catid"] %>' = null;
            }
            else {
                $('html, body').animate({ scrollTop: 0 }, '0.2');
                $('#errorDiv').show();
                $('#errorDiv').removeClass().addClass('alert alert-error');
                $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Failed , </strong>Product Category Not Added Successfully.");
            }
        }

        // _________________________ Validate Form _____________

        function ValidateForm() {

            var errorText = "";
            var category = 0;
            var productQuantity = 0;
            category = $("#<%=Ddl_Category.ClientID%>").val();

            var isChecked = $('#StatusCheckbox:checked').val() ? true : false;
            var urlcat = $("#<%=txturl.ClientID%>").val();
            var margin = '0';
            var handling = '0';
            var shipping = '0';
            var me = '0';
            var discount = '0';

            var discription = '';

            if (category == '') {
                errorText += '<strong>Required ,</strong> Enter the Category Name </br>';
                $("#<%=Ddl_Category.ClientID%>").focus();

            }

            if (urlcat == '') {
                errorText += '<strong>Required ,</strong> Enter URL </br>';
                $("#<%=txturl.ClientID%>").focus();
            }
            

            //****************value b/w 1 to 100*******************//
            
            //***********************************//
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


        function ValidateFormUP() {

            var errorText = "";
            var category = 0;
            var productQuantity = 0;
            category = $("#<%=lblcategoryname.ClientID%>").val();

            var isChecked = $('#StatusCheckbox:checked').val() ? true : false;
            var urlcat = $("#<%=lblurl.ClientID%>").val();
            var margin = '0';
            var handling ='0';
            var shipping = '0';
            var me = '0';
            var discription = '';
            var discount = '0';

            if (category == '') {
                errorText += '&nbsp;<strong>Required ,</strong> Enter the Category Name </br>';
                $("#<%=Ddl_Category.ClientID%>").focus();
            }

            if (urlcat == '') {
                errorText += '&nbsp;<strong>Required ,</strong> Enter URL </br>';
                $("#<%=txturl.ClientID%>").focus();
            }
            //***********************************//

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

        //_____________________ Reset Button _______

        function Reset() {
            window.location = "Catagory.aspx";
        }
        //_______________________________________________ Print _________________________________________


        function callPrint() {
            w = window.open("printwelcome.htm?name=Product Category List", "", "location=0,status=1,scrollbars=1,width=1000,height=650");
            w.moveTo(0, 0);
        }

        function btn_add_onclick() {
            
            if (hdf != "") {

                $("#div1mg").show();
                $("#<%=lblonhomehide.ClientID%>").show();
                $("#<%=lblShowinhide.ClientID%>").show();
                $("#<%=lblFifthPairHide.ClientID%>").show();
                $("#<%=lblLifeStyleHide.ClientID%>").show();

                $("#<%=lblradiohide.ClientID%>").show();
                $("#<%=lblradiohide1.ClientID%>").show();

                

                // add linkbasket 

                $("#<%=lblonhome.ClientID%>").hide();
                $("#<%=lblLifeStyle.ClientID%>").hide();
                $("#<%=lbl5thPair.ClientID%>").hide();
                $("#<%=lbllable.ClientID%>").hide();
                $("#<%=lblshowinmenu.ClientID%>").hide();
                $("#<%=lblcategoryname.ClientID%>").removeAttr("disabled");
                $("#<%=lblurl.ClientID%>").removeAttr("disabled");
                
                

                $("#btnupdate").show();
                $("#btncancel").show();

                $("#btnedit").hide();
                productCode = 'index';
                CategoryCode = hdf;

                //image
                //uploadImagesUPDATE();
               // $('html, body').animate({ scrollTop: 0 }, '0.2');
                $('#errorDiv').show();
                //            $('#errorDiv').removeClass().addClass('alert alert-Warning');
                $('#errorDiv').html('');
                return false;
            }
            else {
                $('html, body').animate({ scrollTop: 0 }, '0.2');
                $('#errorDiv').show();
                $('#errorDiv').removeClass().addClass('alert alert-Warning');
                $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Warning , </strong>Please Select Category First");
            }
        }

        function btn_add_Cancel() {
            $("#<%=lblonhomehide.ClientID%>").hide();
            $("#<%=lblFifthPairHide.ClientID%>").hide();
            $("#<%=lblLifeStyleHide.ClientID%>").hide();
            $("#<%=lblShowinhide.ClientID%>").hide();
            $("#<%=lblradiohide.ClientID%>").hide();
            $("#<%=lblradiohide1.ClientID%>").hide();

            $("#<%=lblshowinmenu.ClientID%>").show();
            // add linkbasket  

            $("#<%=lblonhome.ClientID%>").show();
            $("#<%=lbl5thPair.ClientID%>").show();
            $("#<%=lblLifeStyle.ClientID%>").show();
            $("#<%=lbllable.ClientID%>").show();
            $("#<%=lblcategoryname.ClientID%>").attr("disabled", "disabled");
            $("#<%=lblurl.ClientID%>").attr("disabled", "disabled");
            $("#btnedit").show();
            $("#btncancel").hide();
            $("#btnupdate").hide();
            return false;
        }
        function btn_Update_onclick() {
            debugger;
            if (ValidateFormUP() == true) {
                
                var Product = {};
                Product.Querytype = "Update";
                Product.catname = $("#<%=lblcategoryname.ClientID%>").val();
                Product.url = $("#<%=lblurl.ClientID%>").val();
                Product.margin = '0';
                Product.handling ='0';
                Product.shipping = '0';
                Product.me = '0';
                Product.subscription = '0';
                Product.discount = '0';


                if (hdf == "") {
                    Product.pid = 0;
                }
                else {
                    Product.pid = hdf;
                    Product.categoryid = hdf;
                }

                
                Product.CatType = cattype;
                var isChecked = $('#radiobtnstatus1:checked').val() ? true : false;

                Product.Active = isChecked;

                var isCheckedOnHome = $('#CheckboxONhome:checked').val() ? true : false;
                Product.onHome = isCheckedOnHome;

                var isChecked5thPair = $('#Checkbox5th:checked').val() ? true : false;
                Product.Activepair = isChecked5thPair;


                var isCheckedLifeStyle = $('#CheckboxLifeStyle:checked').val() ? true : false;
                Product.ActiveLS = isCheckedLifeStyle;



                // add link basket
                var islinkBasketE = $('#LinkBasketCheckEdit:checked').val() ? true : false;


                //alert(islinkBasketE);
                if (islinkBasketE == true) {
                    Product.LinkBasket = 1;
                  //  alert('1');
                }
                else {
                  //  alert('0');
                    Product.LinkBasket = 0;
                }

              //  Product.LinkBasket = islinkBasketE;
            //    alert(islinkBasketE);
                var ismenu = $('#CheckboxInmenu:checked').val() ? true : false;

                if (ismenu == true) {
                    Product.Smenu = 1;
                }
                else {

                    Product.Smenu = 0;
                }

                $.ajax({

                    type: "POST",
                    url: "getData.asmx/ManageProductCatgory",
                    data: "{proParam:" + JSON.stringify(Product) + " }",
                    contentType: "application/json; charset=utf-8",
                    dataType: "json",

                    success: ProductUpdateSuccessMsg,

                    error: function (xhr, status, error) {

                        $("#btn_add").removeAttr("disabled");
                        $('html, body').animate({ scrollTop: 0 }, '0.2');
                        $('#errorDiv').show();
                        $('#errorDiv').removeClass().addClass('alert alert-error');
                        $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Error , </strong>There are some technical error. Please Try Again..");
                    }

                });
            }
            else {

            }

        }

        function ProductUpdateSuccessMsg(successmsg) {
            $("#btn_add").attr("disabled", "disabled");
            var result = successmsg.d;
            if (result == 1) {
                $('html, body').animate({ scrollTop: 0 }, '0.2');
                $('#errorDiv').show();
                $('#errorDiv').removeClass().addClass('alert alert-success');
                $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Success , </strong>Product Category Updated Successfully.");

                //                '<%= Session["catid"] %>' = null;
            }
            else if (result == 2) {
                $('html, body').animate({ scrollTop: 0 }, '0.2');
                $('#errorDiv').show();
                $('#errorDiv').removeClass().addClass('alert alert-error');
                $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Success , </strong>Product Category Already Exist");
                //'<%= Session["catid"] %>' = null;
            }
            else {
                $('html, body').animate({ scrollTop: 0 }, '0.2');
                $('#errorDiv').show();
                $('#errorDiv').removeClass().addClass('alert alert-error');
                $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Failed , </strong>Product Category Not Updated Successfully.");
            }
        }
        function viewurl() {
            document.getElementById("lblurl").innerText = "" + $("#<%=txturl.ClientID%>").val(); +"";
        }
        //____________________ Enter only Numeric_______________________

        var specialKeys = new Array();
        specialKeys.push(8); //Backspace
        function IsNumeric(e) {
            var keyCode = e.which ? e.which : e.keyCode
            var ret = ((keyCode >= 48 && keyCode <= 57) || specialKeys.indexOf(keyCode) != -1);
            document.getElementById("span2").style.display = ret ? "none" : "inline";
            return ret;
        }
    </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">
     <div class="main-content">
        <div class="breadcrumbs">
            <ul>
                <li><a href="Default.aspx" title="">Home</a></li>
                <li><a href="#" title="">Product Manager</a></li>
                <li><a href="#" title="">Manage Catagory</a></li>
            </ul>                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                          
        </div>
        <div class="heading-sec">
            <div class="row">
                <div class="col-md-4 column">
                    <div class="heading-profile">
                        <h2>Manage Category</h2>
                        <span>Manage your Category</span>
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
            <div id="main-content">
                <!-- BEGIN PAGE CONTAINER-->

                <!-- BEGIN PAGE HEADER-->

                <!-- END PAGE HEADER-->
                <!--Enter Evoucher -->
                <div id="errorDiv">
                </div>
                <div id="errorT" runat="server">
                </div>


                <div class="row">
                    <div class="col-md-12">
                        <div class="inbox-sec" id="maincat">
                            <div class="row">

                                <div class="col-sm-12">
                                    <div class="inbox-lists">
                                        <div class="inbox-action mainheading">
                                            <h4>
                                                <i class="fa fa-edit"></i>
                                                <label style="font-weight: bold; display: inline" id="lbltitle">
                                                    Manage Sub Category
                                                </label>
                                            </h4>
                                        </div>

                                        <div class="mesages-lists" id="ManageProductBox">
                                            <div id="searchDir" class="stepsForm sf-theme-red">
                                                <div class=" ng-pristine ng-valid">

                                                    <div class="row" >
                                                        <span class="text-error" style="width: 100%; float: left; padding: 0px 11px 20px 11px; color: #ff6b6b;">Star ( * ) are mendatory</span>

                                                        <div id="div1" class="col-sm-6">
                                                            <label class="control-label" id="lblcaption">
                                                                Enter Sub Category Name<span class="text-error">*</span> &nbsp 
                                                            </label>
                                                            <div class="sf_columns input-icon">
                                                                <asp:TextBox class="span8" runat="server" ID="Ddl_Category" TabIndex="1"></asp:TextBox>
                                                                <span id="span1" data-original-title="Enter Valid Product Code" class="tooltips"><i
                                                                    id="i1"></i></span>
                                                            </div>
                                                        </div>

                                                        <div id="div2" class="col-sm-6">
                                                            <label class="control-label" id="Label1" style="width: 180px">
                                                                URL<span class="text-error">*</span> &nbsp 
                                                            </label>
                                                            <div class="sf_columns input-icon">
                                                                <asp:TextBox class="mobile-phone10" runat="server" ID="txturl" onkeyup="checkAlphaNUmeric(this.value)"
                                                                    TabIndex="1"></asp:TextBox>
                                                                <a onclick="viewurl();" role="button" data-toggle="modal" href="#myModal2"
                                                                    class="mobile-phone91 sky-skin btn-10">View</a>
                                                            </div>
                                                        </div>

                                                        <div id="div4" class="col-sm-3 hidden">
                                                            <label class="control-label">
                                                                Show In Menu &nbsp
                                                            </label>
                                                            <div class="sf-check">
                                                                <label>
                                                                    <input type="checkbox" checked="checked" id="Checkbox1" tabindex="10" /><span></span>
                                                                </label>
                                                            </div>
                                                        </div>

                                                        <div id="div_border_add" class="col-sm-3 hidden">
                                                            <label class="control-label">
                                                                On Home &nbsp
                                                            </label>
                                                            <div class="sf-check">
                                                                <label>
                                                                    <input type="checkbox" id="chkOnHomeStatus" tabindex="10" /><span></span>
                                                                </label>
                                                            </div>
                                                        </div>

                                                        <div id="div_border_add1" class="col-sm-3  hidden">
                                                            <label class="control-label">
                                                                5th Pair &nbsp
                                                            </label>
                                                            <div class="sf-check">
                                                                <label>
                                                                    <input type="checkbox" id="chkonpair" tabindex="10" /><span></span>
                                                                </label>
                                                            </div>
                                                        </div>
                                                        <div id="div10" class="col-sm-3  hidden">
                                                            <label class="control-label">
                                                                Life Style &nbsp
                                                            </label>
                                                            <div class="sf-check">
                                                                <label>
                                                                    <input type="checkbox"  id="chkonLS" tabindex="10" /><span></span>
                                                                </label>
                                                            </div>
                                                        </div>



                                                        <div id="div3" class="col-sm-6" style="padding-top:18px">
                                                            <label class="control-label">
                                                                Category Image &nbsp
                                                            </label>
                                                            <div class="sf_columns input-icon">
                                                                  <asp:FileUpload ID="uploadeimage" runat="server" />
                                          
                                                                  <asp:Image ID="impPrev" runat="server" Height="200px" /> 

                                                            </div>
                                                        </div>

                                                        <div class="col-sm-6" style="padding-top:18px">
                                                            <label class="control-label">
                                                                Select Status<span class="text-error">*</span> &nbsp
                                                            </label>
                                                            <div class="sf-radio">
                                                                <label>
                                                                    <input type="radio" id="StatusCheckbox" tabindex="9" name="Status" checked="checked" /><span></span> Activate
                                                                </label>
                                                                <label>
                                                                    <input type="radio" id="StatusCheckbox1" tabindex="9" name="Status" /><span></span> Inactive
                                                                </label>
                                                            </div>
                                                        </div>

                                                        
                                                        



                                                        <div class="col-sm-12 center" align="center">
                                                            <button class="btn btn-success" type="button" id="btn_add" onclick="javascrip:AddProduct();"
                                                                tabindex="10" onclick="return btn_add_onclick()">

                                                                <label id="lblbtn" style="display: inline">
                                                                    Add Category</label>
                                                            </button>
                                                            <button class="btn btn-danger" runat="server" type="reset" id="btn_reset" onclick="Reset();">
                                                                Reset</button>
                                                        </div>

                                                        <p align="center" id="progressbar">
                                                        </p>
                                                        <p align="center">
                                                            <asp:HiddenField runat="server" ID="hdffield" />
                                                        </p>
                                                    </div>

                                                </div>
                                            </div>
                                        </div>


                                    </div>
                                </div>
                            </div>
                        </div>



                        <!-- END Enter Evoucher -->
                        <div id="error_Div2" runat="server">
                        </div>
                        <div id="error_bal">
                        </div>
                        <!-- Deposit In Account CONTENT -->
                        <div id="container">
                            <div class="inbox-sec">
                                <div class="row">

                                    <div class="col-sm-12">
                                        <div class="inbox-lists">
                                            <div class="inbox-action mainheading">
                                                <div class="row">
                                                    <div class="col-sm-6">
                                                        <h4>
                                                            <i class="fa fa-eye"></i> Category View
                                                        </h4>
                                                    </div>
                                                    <div class="col-sm-6">
                                                        <span class="tools"><a href="javascript:;" class="icon-download-alt element" data-original-title="Download"
                                                            onclick="tableToExcel('example', 'CATEGORY' , 'CATEGORY LIST')" data-toggle="tooltip"
                                                            data-placement="top"></a><a href="javascript:;" class="icon-print element" data-original-title="Print"
                                                                onclick="callPrint();" data-toggle="tooltip" data-placement="top"></a><a href="javascript:;"
                                                                    class="icon-chevron-down"></a>
                                                            <!--<a href="javascript:;" class="icon-remove"></a>-->
                                                        </span>
                                                    </div>
                                                </div>
                                            </div>


                                            <div class="mesages-lists">
                                                <div id="searchDir" class="stepsForm sf-theme-red">
                                                    <div class=" ng-pristine ng-valid">

                                                        <div class="row" id="Div10">

                                                            <div class="col-sm-12">
                                                                <button id="Button3" type="button" style="display: inline" onclick="return ProductmangeBoxCategory();"
                                                                    class="btn btn-success">
                                                                    Add Root Category
                                                                </button>
                                                                <button id="Button1" onclick="return ProductmangeBoxSubcategory();" class="btn btn-warning"
                                                                    value=" Add Sub Category">
                                                                    Add Sub Category 
                                                                </button>
                                                            </div>


                                                            <div class="widget-body  form-horizontal">

                                                                <div class="span4">
                                                                    <%-- <asp:UpdatePanel ID="UpdatePanel1" runat="server">
                                            <ContentTemplate>
                                                <asp:Panel ID="panel1" runat="server" >--%>
                                                                    <asp:TreeView ID="tView" runat="server" PopulateNodesFromClient="true" BorderColor="DarkGray"
                                                                        BorderStyle="None" CollapseImageUrl="~/image/minus.png" ExpandDepth="0" ExpandImageUrl="~/image/plus.png"
                                                                        Height="100%" ShowLines="True" Width="562px" OnSelectedNodeChanged="tView_SelectedNodeChanged">
                                                                        <ParentNodeStyle Font-Bold="False" />
                                                                        <LeafNodeStyle Font-Bold="False" />
                                                                        <RootNodeStyle Font-Bold="false" />
                                                                        <NodeStyle Font-Names="Verdana" Font-Size="8pt" ForeColor="Black" />
                                                                        <HoverNodeStyle ForeColor="Blue" Font-Bold="true" BorderStyle="None" Font-Underline="True" />
                                                                        <SelectedNodeStyle ForeColor="Blue" Font-Bold="true" BorderStyle="None" Font-Underline="False" />
                                                                    </asp:TreeView>
                                                                    <br />
                                                                    <%--         </asp:Panel>
                                         </ContentTemplate>
                                        </asp:UpdatePanel>--%>
                                                                </div>
                                                                <div class="span6" id="dhtmltooltip" style="left: 0px; top: 0px">
                                                                </div>

                                                                <p align="center" id="p2">
                                                                </p>
                                                                <p align="center">
                                                                    <asp:HiddenField runat="server" ID="HiddenField2" />
                                                                </p>
                                                            </div>
                                                        </div>



                                                    </div>
                                                </div>
                                            </div>

                                        </div>
                                    </div>
                                </div>
                            </div>


                            <div class="inbox-sec" id="editcat">
                                <div class="row">

                                    <div class="col-sm-12">
                                        <div class="inbox-lists">

                                            <div class="inbox-action mainheading">
                                                <div class="row">
                                                    <div class="col-sm-6">
                                                        <h4>
                                                            <i class="fa fa-list"></i> Selected Category Details
                                                        </h4>
                                                    </div>
                                                    <div class="col-sm-6">
                                                        <span class="tools"><a href="javascript:;" class="icon-download-alt element" data-original-title="Download"
                                                            onclick="tableToExcel('example', 'CATEGORY' , 'CATEGORY LIST')" data-toggle="tooltip"
                                                            data-placement="top"></a><a href="javascript:;" class="icon-print element" data-original-title="Print"
                                                                onclick="callPrint();" data-toggle="tooltip" data-placement="top"></a><a href="javascript:;"
                                                                    class="icon-chevron-down"></a>
                                                            <!--<a href="javascript:;" class="icon-remove"></a>-->
                                                        </span>
                                                    </div>
                                                </div>
                                            </div>


                                            <div class="mesages-lists">
                                                <div id="searchDir" class="stepsForm sf-theme-red">
                                                    <div class=" ng-pristine ng-valid" action="#">
                                                        <div class="widget-body" id="Div8">
                                                            <div class="row">
                                                                    <div id="div5" class=" col-sm-6">
                                                                        <label class="control-label" id="Label2">
                                                                            Category Name<span class="text-error">*</span>
                                                                        </label>
                                                                        <div class=" sf_columns input-icon">
                                                                            <input id="lblcategoryname" runat="server" class="span12" />
                                                                        </div>
                                                                    </div>
                                                                    <div id="div9" class=" col-sm-6">
                                                                        <label class="control-label">
                                                                            URL<span class="text-error">*</span>
                                                                        </label>
                                                                        <div class="  sf_columns">
                                                                            <input id="lblurl" runat="server" class="" />
                                                                        </div>
                                                                    </div>
                                                            </div>        
                                                            <div class="row hidden">
                                                                    <div id="div6" class="col-sm-3">
                                                                        <label class="control-label">
                                                                            On Home
                                                                        </label>
                                                                        <div class="sf_columns" id="Divonhome">
                                                                            <input id="lblonhome" runat="server" />
                                                                            <div class="sf-check">
                                                                            <label class="checkbox" id="lblonhomehide" runat="server">
                                                                                <input type="checkbox" id="CheckboxONhome" class="" tabindex="10" /><span></span>
                                                                            </label>
                                                                                </div>
                                                                        </div>
                                                                    </div>
                                                                <div id="div7" class="col-sm-3 hidden">
                                                                        <label>
                                                                            Show In Menu
                                                                        </label>
                                                                        <div class=" span5 sf_columns">
                                                                            <input id="lblshowinmenu" class="span12" runat="server" style="display: inline; border-style: none; margin-left: 0px" />
                                                                            <div class="sf-check">
                                                                                <label id="lblShowinhide" runat="server">
                                                                                    <input type="checkbox" id="CheckboxInmenu" tabindex="10" /><span></span>
                                                                                </label>
                                                                            </div>
                                                                        </div>
                                                                    </div>
                                                                <div id="div8" class="col-sm-3 hidden">
                                                                        <label>
                                                                            5th Pair
                                                                        </label>
                                                                        <div class=" span5 sf_columns">
                                                                            <input id="lbl5thPair" class="span12" runat="server" style="display: inline; border-style: none; margin-left: 0px" />
                                                                            <div class="sf-check">
                                                                            <label id="lblFifthPairHide" runat="server">
                                                                                <input type="checkbox" id="Checkbox5th" tabindex="10" /><span></span>
                                                                            </label>
                                                                                </div>
                                                                        </div>
                                                                    </div>
                                                                <div id="div119" class="col-sm-3 hidden">
                                                                        <label>
                                                                            Lifestyle
                                                                        </label>
                                                                        <div class=" span5 sf_columns">
                                                                            <input id="lblLifeStyle" class="span12" runat="server" style="display: inline; border-style: none; margin-left: 0px" />
                                                                            <div class="sf-check">
                                                                            <label id="lblLifeStyleHide" runat="server">
                                                                                <input type="checkbox" id="CheckboxLifeStyle" tabindex="10" /><span></span>
                                                                            </label>
                                                                                </div>
                                                                        </div>
                                                                    </div>


                                                            </div>
                                                            <div class="row">
                                                                    
                                                                    <div class="col-sm-6">
                                                                        <label class="span6 control-label">
                                                                            Status
                                                                        </label>
                                                                        <div class="span5 sf_columns">
                                                                            <input class="span12" id="lbllable" runat="server" style="border-style: none; display: inline; margin-left: 0px" />
                                                                            <div class="sf-radio">
                                                                            <label  id="lblradiohide1" runat="server">
                                                                                <input type="radio" id="radiobtnstatus1" tabindex="9" name="Status" checked="checked" /> <span></span>
                                                                                Activate
                                                                            </label>
                                                                                </div>
                                                                            <div class="sf-radio">
                                                                            <label  id="lblradiohide" runat="server">
                                                                                <input type="radio" id="radiobtnstatus2" tabindex="9" name="Status" /> <span></span>
                                                                                Inactive
                                                                            </label>
                                                                                </div>
                                                                        </div>
                                                                    </div>
                                                            
                                                                    <div class="col-sm-6">
                                                                        <label class="span6 control-label" style="width: 180px">
                                                                            Category Image
                                                                        </label>
                                                                     <%--   <div id="uploadeimageUPDATE" class=" span8 sf_columns">
                                                                        </div>--%>
                                                                        <asp:FileUpload ID="FileUpload3" runat="server"  />
                                                                    <%--//   </div>--%>
                                                                <asp:Button ID="fff" runat="server" Text="saveimage" OnClick="fff_Click" />
                                                                    </div>
                                                                    <div class="col-sm-12 text-center">
                                                                        <button id="btnedit" onclick="return btn_add_onclick();" type="button" class="btn btn-warning"
                                                                            value="Click To Edit Seect Category">
                                                                            Edit
                                                                        </button>
                                                                        <button id="btnupdate" onclick="return btn_Update_onclick();" type="button" class="btn btn-success"
                                                                            value="Click To Update">
                                                                            Update
                                                                        </button>
                                                                        <button id="btncancel" onclick="return btn_add_Cancel();" type="button" class="btn btn-Warning"
                                                                            value="Click To Cancel">
                                                                            Cancel
                                                                        </button>
                                                                    </div>
                                                            </div>
                                                                <p align="center" id="p1"></p>
                                                                <p align="center"><asp:HiddenField runat="server" ID="HiddenField1" /></p>
                                                         </div>                                                        
                                                    </div>
                                                </div>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                            </div>




                        </div>
                        <div id="myModal2" class="modal fade" tabindex="-1" role="dialog" aria-labelledby="myModalLabel2"
                            aria-hidden="true">
                                <div class="modal-dialog">
    
      <!-- Modal content-->
      <div class="modal-content">
                            <div class="modal-header">
                                <button type="button" class="close" data-dismiss="modal" aria-hidden="true">
                                    ×</button>
                                <h3 id="myModalLabel2">Your Category URL</h3>
                            </div>
                            <div class="modal-body">
                                <p>
                                    <b></b>
                                    <label style="font-weight: bold; display: inline; color: Red" id="lblurl">
                                    /
                                </p>
                            </div>
                           
                        </div></div>
                            </div>
                    </div>
                    <!-- END PAGE CONTAINER-->

                </div>
            </div>
        </div>

    </div>
      <script type="text/javascript">

          /***********************************************
          * Cool DHTML tooltip script- © Dynamic Drive DHTML code library (www.dynamicdrive.com)
          * This notice MUST stay intact for legal use
          * Visit Dynamic Drive at http://www.dynamicdrive.com/ for full source code
          ***********************************************/

          var offsetxpoint = -60 //Customize x offset of tooltip
          var offsetypoint = 20 //Customize y offset of tooltip
          var ie = document.all
          var ns6 = document.getElementById && !document.all
          var enabletip = false
          if (ie || ns6)
              var tipobj = document.all ? document.all["dhtmltooltip"] : document.getElementById ? document.getElementById("dhtmltooltip") : ""

          function ietruebody() {
              return (document.compatMode && document.compatMode != "BackCompat") ? document.documentElement : document.body
          }

          function ddrivetip(thetext) {
              if (ns6 || ie) {
                  if (typeof thewidth != "undefined") tipobj.style.width = thewidth + "px"
                  if (typeof thecolor != "undefined" && thecolor != "") tipobj.style.backgroundColor = thecolor
                  tipobj.innerHTML = thetext
                  enabletip = true
                  return false
              }
          }

          function positiontip(e) {
              if (enabletip) {
                  var curX = (ns6) ? e.pageX : event.clientX + ietruebody().scrollLeft;
                  var curY = (ns6) ? e.pageY : event.clientY + ietruebody().scrollTop;
                  //Find out how close the mouse is to the corner of the window
                  var rightedge = ie && !window.opera ? ietruebody().clientWidth - event.clientX - offsetxpoint : window.innerWidth - e.clientX - offsetxpoint - 20
                  var bottomedge = ie && !window.opera ? ietruebody().clientHeight - event.clientY - offsetypoint : window.innerHeight - e.clientY - offsetypoint - 20

                  var leftedge = (offsetxpoint < 0) ? offsetxpoint * (-1) : -1000

                  //if the horizontal distance isn't enough to accomodate the width of the context menu
                  if (rightedge < tipobj.offsetWidth)
                      //move the horizontal position of the menu to the left by it's width
                      tipobj.style.left = ie ? ietruebody().scrollLeft + event.clientX - tipobj.offsetWidth + "px" : window.pageXOffset + e.clientX - tipobj.offsetWidth + "px"
                  else if (curX < leftedge)
                      tipobj.style.left = "5px"
                  else
                      //position the horizontal position of the menu where the mouse is positioned
                      tipobj.style.left = curX + offsetxpoint + "px"

                  //same concept with the vertical position
                  if (bottomedge < tipobj.offsetHeight)
                      tipobj.style.top = ie ? ietruebody().scrollTop + event.clientY - tipobj.offsetHeight - offsetypoint + "px" : window.pageYOffset + e.clientY - tipobj.offsetHeight - offsetypoint + "px"
                  else
                      tipobj.style.top = curY + offsetypoint + "px"
                  tipobj.style.visibility = "visible"
              }
          }

          function hideddrivetip() {
              if (ns6 || ie) {
                  enabletip = false
                  tipobj.style.visibility = "hidden"
                  tipobj.style.left = "-1000px"
                  tipobj.style.backgroundColor = 'White'
                  tipobj.style.width = '50%'
                  tipobj.style.height = '30%'
                  tipobj.style.border = '1px solid #0099CC'

                  tipobj.offsetParent = '20%'

              }
          }

          document.onmousemove = positiontip

        </script>
        <script type="text/javascript" src="../assets/data-tables/jquery.dataTables.js"></script>
        <script type="text/javascript" src="../assets/data-tables/DT_bootstrap.js"></script>
        <script type="text/javascript" src="../assets/uniform/jquery.uniform.min.js"></script>
        <script type="text/javascript" src="../assets/fancybox/source/jquery.fancybox.pack.js"></script>
        <script src="../js/scripts.js"></script>
     </label>
</asp:Content>

