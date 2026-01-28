<%@ Page Title="" Language="C#" MasterPageFile="~/BOA/AdminMaster.master" AutoEventWireup="true" CodeFile="ManageCity.aspx.cs" Inherits="BOA_ManageCity" %>

<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="ajax" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server">
    <script src="d_newdhr/js/jquery-2.1.3.js"></script>
    

    <!-- jQuery library -->
    <script src="https://ajax.googleapis.com/ajax/libs/jquery/3.3.1/jquery.min.js"></script>

    <!-- Latest compiled JavaScript -->
    <script src="https://maxcdn.bootstrapcdn.com/bootstrap/3.3.7/js/bootstrap.min.js"></script>

    <script>

        var setsid;
        function ProductmangeBox() {

            $('#hidetitle').removeClass('DisplayNone');
            $('#div_hidetitle').show();
            $('#ManageProductBox').removeClass('DisplayNone');
            $("#btn_update").hide();
            $("#btn_add").show();
            $('#Ddl_Category').val(173);
            return false;
        }

        //________________________ Document Ready
        $(document).ready(function () {



            getcountry();
            //             $('#progressdiv').html('<img src="../img/progress_loading.GIF" />');
            //             setTimeout(function () { getcitylist(0); }, 200);
           // Ddl_Category_SelectedIndexChanged(96);
            //Ddl_ProductCode_SelectedIndexChanged(0);
            $("#btn_update").hide();
            $("#btn_add").show();

            $('#hidedistlist').addClass('DisplayNone');
            $('#hidetitle').addClass('DisplayNone');
            $('#div_hidetitle').hide();
            $('#ManageProductBox').addClass('DisplayNone');
            $('#fileuploadDiv').addClass('DisplayNone');

        });

        function SearchSpacifyField() {
            if (Validate() == true) {
                $('#example').dataTable().fnDestroy();
                $('#progressdiv').html('<img src="../img/progress_loading.GIF" />');
                setTimeout(function () { getcitylist($('#ddlsearchstate').val(), $('#ddlSerdistrict').val()); }, 200);
            }
        }

        function getcitylist(CID, distid) {

            $.ajax({
                type: "POST",
                url: "getData.asmx/filterdisState",
                //Pass the "Count" parameter, via JSON object.
                data: "{sid:'" + CID + "',distid:'" + distid + "'}",

                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: BuildTable,
                error: function (xhr, status, error) {
                    $("#btn_update").removeAttr("disabled");
                    $('html, body').animate({ scrollTop: 0 }, '0.2');
                    $('#errorDiv').show();
                    $('#errorDiv').removeClass().addClass('alert alert-danger');
                    $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Error , </strong>There are some technical error. Please Try Again.");
                    $('#progressdiv').html("");
                }

            });
        }

        function BuildTable(msg) {
            $('#hidedistlist').removeClass('DisplayNone');
            var table = '';
            var jsonData = msg.d;
            $('#example').dataTable().fnDestroy();
            for (var iCount = 0; iCount < jsonData.length; iCount++) {
                var row = '<tr>';

                row += '<td>' + (iCount + 1) + '</td>';
                row += '<td>' + jsonData[iCount].DistName + ' </td>';
                row += '<td>' + jsonData[iCount].cityName + '</td>';
                row += '<td>' + jsonData[iCount].pincode + '</td>';
                row += '<td> <span class="label label-' + jsonData[iCount].Activeclass + '">' + jsonData[iCount].Active + '</span></td>';
                row += '<td><a href="#!" onclick="return Edit(' + jsonData[iCount].CTID + ',' + jsonData[iCount].SID + ',' + jsonData[iCount].distID + ');" style="text-decoration:none;"><i class="icon-pencil"></i><span class="hidden-phone"> Edit</span> </a> | <a href="#myModal2" data-toggle="modal" onclick="return ChangeStatus(' + jsonData[iCount].CTID + ',' + jsonData[iCount].SID + ',' + jsonData[iCount].distID + ');" style="text-decoration:none;"><i class="' + jsonData[iCount].statusIcon + '"></i><span class="hidden-phone"> ' + jsonData[iCount].statusText + '</span> </a></td>';
                row += '</tr>';

                table += row;

            }

            $('#RepMsg').html(table);
            $('#example').dataTable().val(table);
            $('#progressdiv').html("");

        }


        //______________   Bind CountryList ________________

        function getcountry(CountryId) {

            $.ajax({
                type: "POST",
                url: "getData.asmx/GetCountryList",
                //Pass the "Count" parameter, via JSON object.
                data: "{CountryId:'0'}",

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
            var table = '<option  value="0" >  Select country  </option>';
            var jsonData = result.d;
            for (var iCount = 0; iCount < jsonData.length; iCount++) {
                table += '<option value=' + jsonData[iCount].cid + '>' + jsonData[iCount].Countryname + '</option>';
            }
            $('#Ddl_Category').html(table);
            $('#ddlsearchCountry').html(table);
            $('#ddlsearchCountry').val(173);
            Ddl_Category_SelectedIndexChanged(173);


        }

        //______________________ Category  Dropdownlist Selected Index Changed _____________________

        function Ddl_Category_SelectedIndexChanged(value) {

           // $('#Ddl_Pcode').removeAttr('<option value=0>Loading...</option>');
            var _Category = {};
            _Category.CountryId = value;
            $.ajax({
                type: "POST",
                url: "getData.asmx/getStateList",
                data: "{CountryId:'" + value + "' }",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: BuildProductCodeDropDownList,
                error: function (xhr, status, error) {
                    $('html, body').animate({ scrollTop: 0 }, '0.2');
                    $('#errorDiv').show();
                    $('#errorDiv').removeClass().addClass('alert alert-danger');
                    $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Error , </strong>There are some technical error. Please Try Again2.");
                }
            });
        }
        function BuildProductCodeDropDownList(PcodeResult) {
            $('#Ddl_Pcode').html('');
            var JoinCtr = 0;
            var RechargeCtr = 0;
            var table = '<option  value="0" >  Select State  </option>';
            var table1 = '<option  value="0" >  Select District  </option>';
            var jsonData = PcodeResult.d;
            if (jsonData.length > 0) {
                $('#Ddl_Pcode').removeAttr("disabled");
                $('#ddlsearchstate').removeAttr("disabled");

                for (var iCount = 0; iCount < jsonData.length; iCount++) {
                    table += '<option value=' + jsonData[iCount].sid + '>' + jsonData[iCount].Statename + '</option>';
                }
            }
            else {
                $('#Ddl_Pcode').html('');
                $('#Ddl_Pcode').attr("disabled", "disabled");
                $('#ddlSerdistrict').attr("disabled", "disabled");
                table = '<option  value="0" >  Not Found  </option>';
                table1 = '<option  value="0" >  Not Found  </option>';
            }
            $('#ddlsearchstate').html(table);
            $('#Ddl_Pcode').html(table);
            $('#ddlSerdistrict').html(table1);

        }


        //--------------------------

        function Ddl_ProductCode_SelectedIndexChanged(value) {

            $('#Select1').html('<option value=0>Loading...</option>');
            $('#ddlSerdistrict').html('<option value=0>Loading...</option>');

            var _Category = {};

            _Category.CountryId = value;
            $.ajax({
                type: "POST",
                url: "getData.asmx/getdistrictList",
                data: "{CountryId:'" + value + "' }",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: BuilddistricDropDownList,
                error: function (xhr, status, error) {
                    $('html, body').animate({ scrollTop: 0 }, '0.2');
                    $('#errorDiv').show();
                    $('#errorDiv').removeClass().addClass('alert alert-danger');
                    $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Error , </strong>There are some technical error. Please Try Again.");
                }
            });
        }
        function BuilddistricDropDownList(pResult) {
            $('#Select1').html('');
            $('#ddlSerdistrict').html('');

            var JoinCtr = 0;
            var RechargeCtr = 0;
            var table = '<option  value="0" >  Select District  </option>';
            var jsonData = pResult.d;
            if (jsonData.length > 0) {
                $('#Select1').removeAttr("disabled");
                $('#ddlSerdistrict').removeAttr("disabled");
                for (var iCount = 0; iCount < jsonData.length; iCount++) {
                    table += '<option value=' + jsonData[iCount].distID + '>' + jsonData[iCount].DistName + '</option>';
                }
            }
            else {
                $('#Select1').html('');
                $('#Select1').attr("disabled", "disabled");
                $('#ddlSerdistrict').html('');
                $('#ddlSerdistrict').attr("disabled", "disabled");
                table = '<option  value="0" >  Not Found  </option>';
                ddlSerdistrict
            }
            $('#Select1').html(table);
            $('#ddlSerdistrict').html(table);
        }

        //______________________ Category  Dropdownlist Selected Index Changed _____________________
        var eddistid;
        function editedBinddistrict(sid, distid) {
            eddistid = distid;
            $('#Select1').html('<option value=0>Loading...</option>');
            $('#ddlSerdistrict').html('<option value=0>Loading...</option>');

            var _Category = {};

            _Category.CountryId = sid;
            $.ajax({
                type: "POST",
                url: "getData.asmx/getdistrictList",
                data: "{CountryId:'" + sid + "' }",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: BuilddistricDropDownList,
                error: function (xhr, status, error) {
                    $('html, body').animate({ scrollTop: 0 }, '0.2');
                    $('#errorDiv').show();
                    $('#errorDiv').removeClass().addClass('alert alert-danger');
                    $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Error , </strong>There are some technical error. Please Try Again2.");
                }
            });
        }
        function BuilddistricDDlList(pResult) {
            $('#Select1').html('');


            var JoinCtr = 0;
            var RechargeCtr = 0;
            var table = '<option  value="0" >Loading......... </option>';
            var jsonData = pResult.d;
            if (jsonData.length > 0) {
                $('#Select1').removeAttr("disabled");
                $('#ddlSerdistrict').removeAttr("disabled");
                for (var iCount = 0; iCount < jsonData.length; iCount++) {
                    table += '<option value=' + jsonData[iCount].distID + '>' + jsonData[iCount].DistName + '</option>';
                }
            }
            else {
                $('#Select1').html('');
                $('#Select1').attr("disabled", "disabled");
                $('#ddlSerdistrict').html('');
                $('#ddlSerdistrict').attr("disabled", "disabled");
                table = '<option  value="0" >  Not Found  </option>';
                ddlSerdistrict
            }
            $('#Select1').html(table);
            $('#Select1').val(eddistid)
        }




        //__________________________________AddCity_________________________   

        function AddProduct() {
            if (ValidateForm() == true) {
                $('#example').dataTable().fnDestroy();
                var Product = {};
                Product.CTID = "0";
                Product.Querytype = "Insert";
                Product.CID = $('#Ddl_Category').val();
                Product.SID = $('#Ddl_Pcode').val();
                Product.distID = $('#Select1').val();
                Product.cityName = $("#<%=txtstatename.ClientID%>").val();
                var isChecked = $('#StatusCheckbox:checked').val() ? true : false;
                Product.Active = isChecked;
                Product.Pincode = $("#<%=txtpincode.ClientID%>").val();
                $.ajax({
                    type: "POST",
                    url: "getData.asmx/InsertCity",
                    data: "{proParam:" + JSON.stringify(Product) + " }",
                    contentType: "application/json; charset=utf-8",
                    dataType: "json",
                    success: citySucessInsert,
                    error: function (xhr, status, error) {
                        //                        $("#btn_add").removeAttr("disabled");
                        //                        $('html, body').animate({ scrollTop: 0 }, '0.2');
                        //                        $('#errorDiv').show();
                        //                        $('#errorDiv').removeClass().addClass('alert alert-danger');
                        //                      $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Error , </strong>There are some technical error. Please Try Again.");
                    }

                });
            }
            else {

            }

        }

        function citySucessInsert(statesuccessmsg) {
            //  alert("Insert in Sucess Message");
            $("#btn_add").attr("disabled", "disabled");
            var resultss = statesuccessmsg.d;
            if (resultss == 1) {
                $('html, body').animate({ scrollTop: 0 }, '0.2');
                $('#errorDiv').show();
                $('#errorDiv').removeClass().addClass('alert alert-success');
                $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Success , </strong>city Added Successfully.");
                getcitylist($('#Ddl_Pcode').val(), $('#Select1').val());
            }
            else if (resultss == 2) {
                $('html, body').animate({ scrollTop: 0 }, '0.2');
                $('#errorDiv').show();
                $('#errorDiv').removeClass().addClass('alert alert-danger');
                $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Failed , </strong>City Already Exist.");
                getcitylist($('#Ddl_Pcode').val(), $('#Select1').val());
            }
            else if (resultss == 3) {
                $('html, body').animate({ scrollTop: 0 }, '0.2');
                $('#errorDiv').show();
                $('#errorDiv').removeClass().addClass('alert alert-danger');
                $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Failed , </strong>Please Enter Pincode");
                getcitylist($('#Ddl_Pcode').val(), $('#Select1').val());
            }
            else {


                $('html, body').animate({ scrollTop: 0 }, '0.2');
                $('#errorDiv').show();
                $('#errorDiv').removeClass().addClass('alert alert-danger');
                $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Failed , </strong>city Not Added Successfully.");
            }
        }





        function Validate() {
            var errorText = "";
            var country = "";
            var state = "";
            var city = "";
            var isChecked = "";


            var country = $('#ddlsearchCountry').val();
            var state = $('#ddlsearchstate').val();
            var district = $('#ddlSerdistrict').val();





            if (country <= 0) {
                errorText += '&nbsp;<strong>* </strong> Please Select Counrty</br>';
                $('#Ddl_Category').focus();
            }
            if (state <= 0) {
                errorText += '&nbsp;<strong>* </strong> Please Select State</br>';
                $('#Ddl_Pcode').focus();
            }
            if (district<=0) {
                errorText += '<strong>*</strong>Please select District</br>';
            }




            if (errorText != '') {
                $('html, body').animate({ scrollTop: 0 }, '0.2');
                $('#errorDiv').show();
                $('#errorDiv').removeClass().addClass('alert alert-danger');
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


        // _________________________ Validate Form _____________

        function ValidateForm() {
            var errorText = "";
            var country = "";
            var state = "";
            var city = "";
            var isChecked = "";

            var country = $('#Ddl_Category').val();
            var state = $('#Ddl_Pcode').val();
            var dist = $('#Select1').val();
            var city = $("#<%=txtstatename.ClientID%>").val();
            var isChecked = $('#StatusCheckbox:checked').val() ? true : false;
            var pincode = $("#<%=txtpincode.ClientID%>").val();


            if (country <= 0) {
                errorText += '&nbsp;<strong>* </strong> Please Select Country</br>';
                $('#Ddl_Category').focus();
            }
            if (state <= 0) {
                errorText += '&nbsp;<strong>* </strong> Please Select State</br>';
                $('#Ddl_Pcode').focus();
            }
            if (dist <= 0) {
                errorText += '&nbsp;<strong>* </strong> Enter District Name </br>';
                $('#Select1').focus();
            }
            if (city == '') {
                errorText += '&nbsp;<strong>* </strong> Enter City Name </br>';
                $("#<%=txtstatename.ClientID%>").focus();
            }
            if (pincode == '') {
                errorText += '&nbsp;<strong>* </strong>Please Enter Pincode </br>';
                $("#<%=txtpincode.ClientID%>").focus();
            }



            if (errorText != '') {
                $('html, body').animate({ scrollTop: 0 }, '0.2');
                $('#errorDiv').show();
                $('#errorDiv').removeClass().addClass('alert alert-danger');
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








        //______________________________ Edit  ____________________

        var productID = 0;
        function Edit(CID, sid, distid) {
            setsid = sid;
            editedBinddistrict(sid, distid);
            // alert("dsfdhfjh");
            $('#hidetitle').removeClass('DisplayNone');
            $('#div_hidetitle').show();
            $('#ManageProductBox').removeClass('DisplayNone');

            $('html, body').animate({ scrollTop: 0 }, '0.2');
            $("#btn_update").removeAttr("disabled");

            productID = CID;

            $.ajax({
                type: "POST",
                url: "getData.asmx/Getcitys",
                data: "{CID:'" + CID + "'}",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: BindProductTextBox,
                error: function (xhr, status, error) {

                    $('html, body').animate({ scrollTop: 0 }, '0.2');
                    $('#errorDiv').show();
                    $('#errorDiv').removeClass().addClass('alert alert-danger');
                    $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Error , </strong>Edit are some technical error. Please Try Again.");
                }

            });
        }

        function BindProductTextBox(productResult) {
            //  alert("hello");
            $("#btn_update").show();
            $("#btn_add").hide();
            $('#errorDiv').hide();
            var jsonData = productResult.d;
            $('#Ddl_Category').val(jsonData[0].CID);
            $('#Ddl_Pcode').val(jsonData[0].SID);
            $('#Select1').val(jsonData[0].distID);
            $("#<%=txtstatename.ClientID%>").val(jsonData[0].cityName);
            $("#<%=txtpincode.ClientID%>").val(jsonData[0].pincode);

            StatusCheckbox
            if (jsonData[0].Active == "Active") {
                $('#uniform-StatusCheckbox').addClass("focus");
                $("#StatusCheckbox1").parent("span").removeClass().addClass("checked");
                $("#StatusCheckbox1").attr('checked', 'checked');
                $('#uniform-StatusCheckbox1').removeClass("focus");
                $("#StatusCheckbox").parent("span").removeClass();
                $("#StatusCheckbox").removeAttr('checked')
            }
            else {
                $('#uniform-StatusCheckbox').addClass("focus");
                $("#StatusCheckbox").parent("span").removeClass().addClass("checked");
                $("#StatusCheckbox").attr('checked', 'checked');
                $('#uniform-StatusCheckbox').removeClass("focus");
                $("#StatusCheckbox1").parent("span").removeClass();
                $("#StatusCheckbox1").removeAttr('checked')
            }


        }

        //_______________________________________________________________________________
        function jsDecimals(e) {

            var evt = (e) ? e : window.event;
            var key = (evt.keyCode) ? evt.keyCode : evt.which;
            if (key != null) {
                key = parseInt(key, 10);
                if ((key < 48 || key > 57) && (key < 96 || key > 105)) {
                    if (!jsIsUserFriendlyChar(key, "Decimals")) {
                        return false;
                    }
                }
                else {
                    if (evt.shiftKey) {
                        return false;
                    }
                }
            }
            return true;
        }

        // Function to check for user friendly keys  
        //------------------------------------------
        function jsIsUserFriendlyChar(val, step) {
            // Backspace, Tab, Enter, Insert, and Delete  
            if (val == 8 || val == 9 || val == 13 || val == 45 || val == 46) {
                return true;
            }
            // Ctrl, Alt, CapsLock, Home, End, and Arrows  
            if ((val > 16 && val < 21) || (val > 34 && val < 41)) {
                return true;
            }
            if (step == "Decimals") {
                if (val == 190 || val == 110) {  //Check dot key code should be allowed
                    return true;
                }
            }
            // The rest  
            return false;
        }
        //________________________________________________________________________________





        //_______________________________UpdateState ____________________________

        function UpdateCitys() {
            if (ValidateForm() == true) {

                var Product = {};
                Product.Querytype = "Update";
                Product.CTID = productID;
                Product.CID = $('#Ddl_Category').val();
                Product.SID = $('#Ddl_Pcode').val();
                Product.distID = $('#Select1').val();
                Product.cityName = $("#<%=txtstatename.ClientID%>").val();
                var isChecked = $('#StatusCheckbox:checked').val() ? true : false;
                Product.Active = isChecked;
                Product.Pincode = $("#<%=txtpincode.ClientID%>").val();



                $.ajax({
                    type: "POST",
                    url: "getData.asmx/UpdateCity",
                    data: "{proParam:" + JSON.stringify(Product) + " }",
                    contentType: "application/json; charset=utf-8",
                    dataType: "json",
                    success: ProductUpdate,
                    error: function (xhr, status, error) {
                        $("#btn_update").removeAttr("disabled");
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
        function ProductUpdate(updatemsg) {
            $("#btn_update").attr("disabled", "disabled");
            var result = updatemsg.d;
            if (result == 1) {
                $('html, body').animate({ scrollTop: 0 }, '0.2');
                $('#errorDiv').show();
                $('#errorDiv').removeClass().addClass('alert alert-success');
                $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Success , </strong>City Updated Successfully.");
                $('#example').dataTable().fnDestroy();
                getcitylist(setsid, 0);

            }
            else if (result == 2) {
                $('html, body').animate({ scrollTop: 0 }, '0.2');
                $('#errorDiv').show();
                $('#errorDiv').removeClass().addClass('alert alert-danger');
                $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Failed , </strong>City Already Exist.");
                getcitylist(setsid, 0);
            }
            else if (result == 3) {
                $('html, body').animate({ scrollTop: 0 }, '0.2');
                $('#errorDiv').show();
                $('#errorDiv').removeClass().addClass('alert alert-danger');
                $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button><strong>Failed , </strong>Required Pincode.");
                getcitylist(setsid, 0);
            }
            else {
                $('html, body').animate({ scrollTop: 0 }, '0.2');
                $('#errorDiv').show();
                $('#errorDiv').removeClass().addClass('alert alert-danger');
                $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Failed , </strong>City Not Updated Successfully.");
            }
        }









        //____________________________ ChangeStatus ________________
        var UpdateStatusproductid = 0;
        var distids
        function ChangeStatus(CTID, sid, distid) {
            setsid = sid;
            distids = distid;
            UpdateStatusproductid = CTID;
        }
        function UpdateConfirmation() {
            var Product = {};
            Product.QueryType = "ChangeStatus";
            Product.CTID = UpdateStatusproductid;

            $.ajax({
                type: "POST",
                url: "getData.asmx/InsertCity",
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
                $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Success , </strong>City status change successfully.");
                $('#example').dataTable().fnDestroy();
                getcitylist(setsid, distids);
            }

            else {
                $('html, body').animate({ scrollTop: 0 }, '0.2');
                $('#errorDiv').show();
                $('#errorDiv').removeClass().addClass('alert alert-danger');
                $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Failed , </strong>City status not changed.");
            }
        }



        //_____________________ Reset Button _______

        function Reset() {
            window.location = "AManagecity.aspx";
        }
        //_______________________________________________ Print _________________________________________


        function callPrint() {
            w = window.open("printwelcome.htm?name=Product Category List", "", "location=0,status=1,scrollbars=1,width=1000,height=650");
            w.moveTo(0, 0);
        }

    </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">

    <div class="main-content">
        <div class="breadcrumbs">
            <ul>
                <li><a href="#/" title="">Home</a></li>
                <li><a href="#/" title="">Manage CITY</a></li>
            </ul>
        </div>
        <div class="heading-sec">
            <div class="row">
                <div class="col-md-4 column">
                    <div class="heading-profile">
                        <h2>Manage CITY</h2>
                        <span>Manage your city</span>
                    </div>
                </div>
                <div class="col-md-8 column">
                    <div class="top-bar-chart">
                        <div class="quick-report">
                            <div class="quick-report-infos">
                               <p>Total Business</p>
                <h3><%= Session["A_CurrencySymbol"]%><asp:Label ID="lblTotalAmount" runat="server" Text="XXXXX"></asp:Label></h3>
                            </div>
                            <span class="bar2">5,7,4,6,9,10,13,6,5,4,7,6,5,3</span>
                        </div>
                        <div class="quick-report">
                            <div class="quick-report-infos">
                               <p>Amount Distributed</p>
                                <h3><%= Session["A_CurrencySymbol"]%><asp:Label ID="lblAmountDistributed" runat="server" Text="XXXXX"></asp:Label></h3>
            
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
                          <div class="row">
		<div class="col-md-12">
                            <ul class="breadcrumb" style="display:none;">
                                <li><a href="Default.aspx"><i class="icon-home"></i></a><span class="divider">&nbsp;</span>
                                </li>
                                <li><a href="#">Master</a><span class="divider">&nbsp;</span></li>
                                <li><a href="ManageCity.aspx">Manage city</a><span class="divider-last">&nbsp;</span></li>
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
                        
                    <!-- END PAGE HEADER-->
                    <!--Enter Evoucher -->
                    <div id="errorDiv">
                    </div>
                    <div id="errorT" runat="server">
                    </div>


            
			<div class="inbox-sec">
				<div class="row">
                    <div class="col-sm-12">
						<div class="inbox-lists">
                                <div class="inbox-action mainheading" id="Div2">
                                    <h4>
                                        <i class="fa fa-filter"></i>Search And Filter</h4>
                                   
                                </div>
                                <div class="mesages-lists">
                            <div class=""  id="searchDir" >
                                <div class="stepsForm sf-theme-red "
                                <div class="widget-body  form-horizontal ng-pristine ng-valid">
                                    <div class="row">
                                        <div class="col-sm-6">
                                            <div class="sf_columns">
                                                <label>
                                                    Country</label>
                                                    <select class="span5" id="ddlsearchCountry" onchange="Ddl_Category_SelectedIndexChanged(this.value);"
                                                        tabindex="1">
                                                    </select>
                                               
                                            </div>
                                        </div>
                                        <div class="col-sm-6">
                                            <div id="div5" class="sf_columns">
                                                <label>
                                                    State</label>
                                                    <select class="span5" id="ddlsearchstate" onchange="Ddl_ProductCode_SelectedIndexChanged(this.value);"
                                                        tabindex="1">
                                                    </select>
                                            </div>
                                        </div>
                                        <div class="col-sm-4" style="display:none">
                                            <div id="div4" class="sf_columns">
                                                <label>
                                                    District</label>
                                                    <select class="span5" id="ddlSerdistrict" tabindex="1">
                                                    </select>
                                            </div>
                                        </div>
                                        <div class="col-sm-12 text-center textbuttondiv" align="center">
                                            <button class="btn btn-success" type="button" id="Button1" onclick="javascript:SearchSpacifyField();"
                                                tabindex="10">
                                                <i class=" icon-search icon-white"></i>Search</button>
                                        </div>
                                    </div>
                                    </div>
                                     </div>
                                    </div>
                                        <div id="progressdiv" class="span12 center" style="text-align: center;">
                                        </div>
                                    </div>
                                    </div>
                                    <br clear="all">
                                    <p align="center" id="p1">
                                    </p>
                                    <p align="center">
                                    </p>
                                </div>
                            

                    </div>
                </div>
            <div class="inbox-sec">
				<div class="row">
            <div class="col-sm-12" id="div_hidetitle">
						<div class="inbox-lists">


                            
                                <div class="inbox-action mainheading" id="hidetitle">
                                    <h4>
                                        <i class="fa fa-map-signs"></i>  Manage City</h4>
                                </div>

                            <div class="mesages-lists">

                                <div id="searchDir" class="stepsForm sf-theme-red">
                                <div class=" ng-pristine ng-valid" id="ManageProductBox">

                                    <div class="widget-body  form-horizontal">
                                        <div class="row">
                                            <div class="col-sm-4">
                                            <div class="sf_columns">
                                                <label>
                                                    Country</label>
                                                    <select class="" id="Ddl_Category" onchange="Ddl_Category_SelectedIndexChanged(this.value);"
                                                        tabindex="1">
                                                    </select>
                                            </div>
                                            </div>
                                            <div class="col-sm-4">
                                            <div id="div1" class="sf_columns">
                                                <label>
                                                    District</label>
                                                    <select class="span8" id="Select1" disabled="disabled" tabindex="3">
                                                        <option value="0">Select District </option>
                                                    </select>
                                            </div>
                                            </div>
                                            <div class="col-sm-4">
                                            <div class="sf_columns">
                                                <label>
                                                    Pin Code</label>
                                                    <asp:TextBox ID="txtpincode" onpaste="return false" onkeydown="return jsDecimals(event);"
                                                        CssClass="span8   tooltips" runat="server" TabIndex="5" data-placement="right"
                                                        data-original-title="Enter Pin Code"></asp:TextBox>
                                             
                                            </div>
                                    </div>
                                            <div class="col-sm-4">
                                            <div id="div8" class="sf_columns">
                                                <label>
                                                    State</label>
                                                    <select class="span8" id="Ddl_Pcode" onchange="Ddl_ProductCode_SelectedIndexChanged(this.value);"
                                                        disabled="disabled" tabindex="2">
                                                        <option value="0">Select State </option>
                                                    </select>
                                             
                                            </div>
                                            </div>
                                            <div class="col-sm-4">
                                            <div class="sf_columns">
                                                <label>
                                                    Enter City</label>
                                                    <asp:TextBox ID="txtstatename" CssClass="span8   tooltips" onpaste="return false"
                                                        TabIndex="4" runat="server" data-placement="right" data-original-title="Enter name Of city"></asp:TextBox>
                                            
                                            </div>
                                            </div>
                                            <div class="col-sm-4">
                                                 <label>
                                                    Select Status</label>
                                            <div class="sf-radio">
                                               
                                                    <label class="checkbox">
                                                        <input type="radio" id="StatusCheckbox" tabindex="6" name="Status" checked="checked" /><span></span>
                                                        Activate
                                                    </label>
                                                    <label class="checkbox">
                                                        <input type="radio" id="StatusCheckbox1" tabindex="7" name="Status" /><span></span>
                                                        De-Active
                                                    </label>
                                               
                                            </div>
                                        </div>
                                            </div>
                                    </div>


                                    <div class="span12 center" align="center">
                                        <button class="btn btn-success" type="button" id="btn_add" onclick="javascrip:AddProduct();"
                                            tabindex="8">
                                           Add City</button>
                                        <button class="btn btn-info" type="button" id="btn_update" onclick="javascrip:UpdateCitys();"
                                            tabindex="10">
                                            Update</button>
                                        <button class="btn btn-danger" runat="server" type="reset" tabindex="9" id="btn_reset"
                                            onclick="Reset();">
                                            Reset</button>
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
               </div>
                
                  </div>
                </div>
                    <!-- END Enter Evoucher -->
                    
                    <div id="error_Div2" runat="server">
                    </div>
                    <div id="error_bal">
                    </div>
                    <!-- Deposit In Account CONTENT -->



















              <div class="inbox-sec">
				<div class="row">
                    <div class="col-sm-12">
						<div class="inbox-lists">
                             <div class="inbox-action mainheading">
								<div class="row">
                                 <div class="col-sm-6">
							
								<h4><i class="fa fa-list"></i> User Details</h4>
							</div>
                            <div class="col-sm-6">
                            <div class="d-rightbuttonadd">
                                <button id="Button3" onclick="return ProductmangeBox();" class="btn purple-skin">
                                               <i class="fa fa-plus"></i>  Add New 
                                            </button>
                            </div>
                                </div>
                            </div>
							</div>
                                

                            <div class="mesages-lists">
                                <div class="row">
                            <div class="col-sm-12">
                            <div class="table-d">
                            <div class="table-responsive">
                                <div class="widget-body" id="printT">
                                  
                                    <table class="table table-striped table-hover table-bordered" id="example">
                                        <thead>
                                            <tr style="background-color: #F0F0F0">
                                                <th>#
                                                </th>
                                                <th style="display:none">DistrictName
                                                </th>
                                                <th>CityName
                                                </th>
                                                <th>PinCode
                                                </th>
                                                <th>Status
                                                </th>
                                                <th>Option
                                                </th>
                                            </tr>
                                        </thead>
                                        <tbody id="RepMsg">
                                        </tbody>
                                    </table>
                                </div>
                            </div>
                                   <div id="myModal2" class="modal fade" tabindex="-1" role="dialog" aria-labelledby="myModalLabel2"
                        aria-hidden="true">
                                       <div class="modal-dialog">
                        <div class="modal-content">
                        <div class="modal-header">
                            <button type="button" class="close" data-dismiss="modal" aria-hidden="true">
                                ×</button>
                            <h3 id="myModalLabel2">Change City Status</h3>
                        </div>
                        <div class="modal-body">
                            <p>
                                Are you sure you want to change the status.
                            </p>
                        </div>
                        <div class="modal-footer">
                            <button data-dismiss="modal" class="btn btn-primary" onclick="UpdateConfirmation();">
                                Yes</button>
                            <button type="button" class="btn btn-primary" data-dismiss="modal" aria-hidden="true">
                                NO</button>
                        </div>
                    </div>
                                           </div>
                                       </div>
                    <!-- END Deposit In Account CONTENT -->
                    <%--Success Div Begin--%>
                    <%--  Success Div End--%>
                </div>
                <!-- END PAGE CONTAINER-->
            
        </div>
    
		</div>
                               </div>
    
		</div> </div>
    
		</div>
                               </div>
    
		</div>
            </div>
    
		</div>
	</div>

    </div>

</asp:Content>

