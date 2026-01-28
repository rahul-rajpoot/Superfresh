
<%@ Page Language="C#" AutoEventWireup="true" EnableEventValidation="false" CodeFile="JoinMember_Details.aspx.cs" Inherits="newJoinMember_Details" %>

<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="ajax" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
    <link href="https://fonts.googleapis.com/css?family=Open+Sans:300,300i,400,400i,600,600i,700,700i%7CQuicksand:300,400,500,700" rel="stylesheet" />
    <link rel="stylesheet" type="text/css" href="BOM/d_newcss/css/vendors.css" />
    <link rel="stylesheet" type="text/css" href="BOM/d_newcss/vendors/css/weather-icons/climacons.min.css" />
    <link rel="stylesheet" type="text/css" href="BOM/d_newcss/fonts/meteocons/style.css" />
    <link rel="stylesheet" type="text/css" href="BOM/d_newcss/fonts/font/css/all.css" />
    <link rel="stylesheet" type="text/css" href="BOM/d_newcss/vendors/css/charts/morris.css" />
    <link rel="stylesheet" type="text/css" href="BOM/d_newcss/vendors/css/charts/chartist.css" />
    <link rel="stylesheet" type="text/css" href="BOM/d_newcss/vendors/css/charts/chartist-plugin-tooltip.css" />
    <!-- END VENDOR CSS-->
    <!-- BEGIN MODERN CSS-->
    <link rel="stylesheet" type="text/css" href="BOM/d_newcss/css/app.css" />
    <!-- END MODERN CSS-->
    <!-- BEGIN Page Level CSS-->
    <link rel="stylesheet" type="text/css" href="BOM/d_newcss/css/core/menu/menu-types/vertical-menu-modern.css" />
    <link rel="stylesheet" type="text/css" href="BOM/d_newcss/css/core/colors/palette-gradient.css" />
    <link rel="stylesheet" type="text/css" href="BOM/d_newcss/fonts/simple-line-icons/style.css" />
    <link rel="stylesheet" type="text/css" href="BOM/d_newcss/fonts/line-awesome/css/line-awesome.css" />
    <link rel="stylesheet" type="text/css" href="BOM/d_newcss/css/core/colors/palette-gradient.css" />
    <link rel="stylesheet" type="text/css" href="BOM/d_newcss/css/pages/timeline.css" />
    <link rel="stylesheet" type="text/css" href="BOM/d_newcss/css/pages/dashboard-ecommerce.css" />
    <!-- END Page Level CSS-->
    <!-- BEGIN Custom CSS-->
    <link rel="stylesheet" type="text/css" href="BOM/d_newcss/css/style.css" />
    <!-- END Custom CSS-->
    <!----JQUERY------->
    <script src="../js/jquery-1.8.2.min.js"></script>
    <style>
        /*Form wizard*/

        .form-wizard .progress {
            margin-bottom: 30px;
        }

        .form-wizard .steps {
            padding: 10px 0;
            margin-bottom: 15px;
        }

            .form-wizard .steps .navbar-inner {
                background-color: #fff !important;
                background-image: none !important;
                filter: none !important;
                border: 0px;
                box-shadow: none !important;
            }

                .form-wizard .steps .navbar-inner li a {
                    background-color: #252525 !important;
                    background-image: none !important;
                    filter: none !important;
                    border: 0px;
                    box-shadow: none !important;
                    border-radius: 30px;
                    -moz-border-radius: 30px;
                    -webkit-border-radius: 30px;
                }

        .navbar .nav > .active > a, .navbar .nav > .active > a:hover, .navbar .nav > .active > a:focus {
            color: #f9f9f9;
        }

        .form-wizard .step:hover {
            text-decoration: none;
        }

            .form-wizard .step:hover .navbar-inner li a {
                color: #f9f9f9;
            }

        .form-wizard .step .number {
            background-color: #ccc;
            display: inline-block;
            font-size: 16px;
            font-weight: 300;
            padding: 12px 25px !important;
            margin-right: 10px;
            -webkit-border-radius: 30px 0 0 30px !important;
            -moz-border-radius: 30px 0 0 30px !important;
            border-radius: 30px 0 0 30px !important;
        }

        .form-wizard .navbar .nav > li > a {
            width: 100%;
            float: left;
        }

        .form-wizard .step .desc {
            display: inline-block;
            font-size: 14px;
            font-weight: 300;
            color: #ccc;
        }

        .form-wizard .active .step .number {
            background-color: #A5D16C;
            color: #fff;
        }

        .form-wizard .active .step .desc {
            font-weight: 400;
            color: #fff;
        }

        .form-wizard .step i {
            display: none;
        }

        .form-wizard .done .step .number {
            background-color: #39C0CD;
            color: #fff;
        }

        .form-wizard .done .step .desc {
            font-weight: 400;
        }

        .form-wizard .done .step i {
            font-size: 12px;
            font-weight: normal;
            color: #999;
            display: inline-block;
        }

        .form-wizard .tab-pane h4 {
            margin-bottom: 20px !important;
        }

        .form-wizard .tab-pane .chzn-container {
            position: absolute !important;
        }

        #header {
            background: #fff;
            /*background: url(https://www.blockchainvalley.com/client/images/icon/bg-pattern-02.jpg) center center/cover no-repeat;*/
            box-shadow: 1px 0px 17px #000;
        }

        ul.nav.pull-right.top-menu {
            margin-top: 5px;
        }

            ul.nav.pull-right.top-menu li {
            }

                ul.nav.pull-right.top-menu li a {
                }

        .form-wizard .navbar .nav > li {
            width: 33%;
        }

        .border-dha select {
            border-radius: 0.25rem 0 0 0.25rem;
        }

        .border-dha input {
            border-radius: 0 0.25rem 0.25rem 0;
        }

        #txtmobilecode {
            border-radius: 0.25rem 0 0 0.25rem;
        }
    </style>
    <script type="text/javascript">

        function onlyAplhabet_and_Space(ID) {
            var isValid = false;
            var regex = /^[a-zA-Z ]*$/;
            isValid = regex.test($('#' + ID).val());

            return isValid;
        }

        function isNumber(evt) {
            evt = (evt) ? evt : window.event;
            var charCode = (evt.which) ? evt.which : evt.keyCode;
            if (charCode > 31 && (charCode < 48 || charCode > 57)) {
                return false;
            }
            return true;
        }

        jQuery(document).ready(function () {
            Profile_caption();
        });

        function ClientValidate() {
            // debugger;
            //  Personal Details Added
            var packages = "";
            var tilte = "";
            var First_name = "";
            var last_name = "";
            var gender = "";
            var dateofbirth = "";
            var fatherhusband = "";
            var country_Code_mobile = "";
            var mobile_no = "";
            var email_id = "";
            var NomnieeName = "";
            var NomnieeRelation = "";
            var landmark = "";
            var Bankname = "";
            var ifsccode = "";
            var accountno = "";
            var Bankaddress = "";
            var pancardno = "";
            tilte = $("#<%= ddltitle.ClientID%>").val();
            First_name = $("#<%= txtfname.ClientID%>").val();
            packages = $("#<%=ddlpackage.ClientID%>").val();

            if (packages == 0) {
                //$('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Warning , </strong>Color name alreday added.");
                $('#errorDiv_Step2').html("<button data-dismiss='alert' class='close'>×</button> <Strong>Required ,</strong>Please Select Package ");
                $('#errorDiv_Step2').addClass("alert alert-error");
                $('#errorDiv_Step2').show();
                $("#<%= ddlpackage.ClientID%>").focus();
                $('html, body').animate({ scrollTop: 0 }, '0.2');
                return false;
            }
            <%--if ($("#span_id_fname").hasClass("input-error")) {

                $('#errorDiv_Step2').html(" <button data-dismiss='alert' class='close'>×</button> <strong>Sorry ,</strong>" + '<%=  MSG.Show("valid_package") %>' + " ");
                $('#errorDiv_Step2').addClass("alert alert-error");
                $('#errorDiv_Step2').show();
                $("#<%= txtfname.ClientID%>").focus();
                $('html, body').animate({ scrollTop: 0 }, '0.2');
                return false;
            }--%>

            if (First_name.length <= 0) {

                $('#errorDiv_Step2').html("<button data-dismiss='alert' class='close'>×</button> <Strong>Required ,</strong>" + '<%=  MSG.Show("Valid_FName") %>' + "");
                $('#errorDiv_Step2').addClass("alert alert-error");
                $('#errorDiv_Step2').show();
                $("#<%= txtfname.ClientID%>").focus();
                $('html, body').animate({ scrollTop: 0 }, '0.2');
                return false;
            }
            if ($("#span_id_fname").hasClass("input-error")) {

                $('#errorDiv_Step2').html(" <button data-dismiss='alert' class='close'>×</button> <strong>Sorry ,</strong>" + '<%=  MSG.Show("Invalid_Fname") %>' + " ");
                $('#errorDiv_Step2').addClass("alert alert-error");
                $('#errorDiv_Step2').show();
                $("#<%= txtfname.ClientID%>").focus();
                $('html, body').animate({ scrollTop: 0 }, '0.2');
                return false;
            }
            last_name = $("#<%= txtlname.ClientID%>").val();
            //         if (last_name.length <= 0) {

            //             $('#errorDiv_Step2').html("<button data-dismiss='alert' class='close'>×</button> <Strong>Required ,</strong>" + '<%=  MSG.Show("Valid_LName") %>' + "");
            //             $('#errorDiv_Step2').addClass("alert alert-error");
            //             $('#errorDiv_Step2').show();
            //             $("#<%= txtlname.ClientID%>").focus();
            //             $('html, body').animate({ scrollTop: 0 }, '0.2');
            //             return false;
            //         }
            if ($("#span_id_lname").hasClass("input-error")) {

                $('#errorDiv_Step2').html(" <button data-dismiss='alert' class='close'>×</button> <strong>Sorry ,</strong> " + '<%=  MSG.Show("Invalid_Lname") %>' + " ");
                $('#errorDiv_Step2').addClass("alert alert-error");
                $('#errorDiv_Step2').show();
                $("#<%= txtlname.ClientID%>").focus();
                $('html, body').animate({ scrollTop: 0 }, '0.2');
                return false;
            }
            gender = $("#<%= ddlgender.ClientID%>").val();
            if (document.getElementById('<%=ddlgender.ClientID%>').selectedIndex == 0) {

                $('#errorDiv_Step2').html("<button data-dismiss='alert' class='close'>×</button> <Strong>Sorry ,</strong> " + '<%=  MSG.Show("Select_Gender") %>' + "");
                $('#errorDiv_Step2').addClass("alert alert-error");
                $('#errorDiv_Step2').show();
                $("#<%= ddlgender.ClientID%>").focus();
                $('html, body').animate({ scrollTop: 0 }, '0.2');
                return false;
            }
            dateofbirth = $("#<%= txtdob.ClientID%>").val();
        <%-- if (dateofbirth.length <= 0) {

             $('#errorDiv_Step2').html("<button data-dismiss='alert' class='close'>×</button> <Strong>Sorry ,</strong> " + '<%=  MSG.Show("Valid_DOB") %>' + "");
             $('#errorDiv_Step2').addClass("alert alert-error");
             $('#errorDiv_Step2').show();
             $("#<%= txtdob.ClientID%>").focus();
             $('html, body').animate({ scrollTop: 0 }, '0.2');
             return false;
         }--%>

            // regular expression to match required date format
            re = /^(\d{1,2})\/(\d{1,2})\/(\d{4})$/;

       <%--  if (dateofbirth != '') {
             if (regs = dateofbirth.match(re)) {
                 // day value between 1 and 31
                 if (regs[1] < 1 || regs[1] > 31) {
                     alert("Invalid value for day: " + regs[1]);

                     $('#errorDiv_Step2').html("<button data-dismiss='alert' class='close'>×</button> <Strong>Sorry ,</strong> Invalid Date of Birth for day: " + regs[1]);
                     $('#errorDiv_Step2').addClass("alert alert-error");
                     $('#errorDiv_Step2').show();
                     $("#<%= txtdob.ClientID%>").focus();
                     $('html, body').animate({ scrollTop: 0 }, '0.2');
                     return false;
                 }
                 // month value between 1 and 12
                 if (regs[2] < 1 || regs[2] > 12) {
                     alert("Invalid value for month: " + regs[2]);
                     $('#errorDiv_Step2').html("<button data-dismiss='alert' class='close'>×</button> <Strong>Sorry ,</strong> Invalid Date of Birth for month: " + regs[2]);
                     $('#errorDiv_Step2').addClass("alert alert-error");
                     $('#errorDiv_Step2').show();
                     $("#<%= txtdob.ClientID%>").focus();
                     $('html, body').animate({ scrollTop: 0 }, '0.2');
                     return false;
                 }
                 // year value between 1902 and 2015
                 if (regs[3] < 1902 || regs[3] > (new Date()).getFullYear()) {
                     alert("Invalid value for year: " + regs[3] + " - must be between 1902 and " + (new Date()).getFullYear());
                     $('#errorDiv_Step2').html("<button data-dismiss='alert' class='close'>×</button> <Strong>Sorry ,</strong> Invalid Date of Birth for year: " + regs[3] + " - must be between 1902 and " + (new Date()).getFullYear());
                     $('#errorDiv_Step2').addClass("alert alert-error");
                     $('#errorDiv_Step2').show();
                     $("#<%= txtdob.ClientID%>").focus();
                     $('html, body').animate({ scrollTop: 0 }, '0.2');
                     return false;
                 }
             } else {
                 alert("Invalid date format: " + dateofbirth);
                 $("#<%= txtdob.ClientID%>").focus();
                 return false;
             }
         }--%>

            fatherhusband = $("#<%= txtfh.ClientID%>").val();
            //         if (fatherhusband.length <= 0) {

            //             $('#errorDiv_Step2').html("<button data-dismiss='alert' class='close'>×</button> <Strong>Sorry ,</strong>  Please Enter Father/husband Name.");
            //             $('#errorDiv_Step2').addClass("alert alert-error");
            //             $('#errorDiv_Step2').show();
            //             $("#<%= txtfh.ClientID%>").focus();
            //             $('html, body').animate({ scrollTop: 0 }, '0.2');
            //             return false;
            //         }

            country_Code_mobile = $("#<%= txtmobilecode.ClientID%>").val();
            if (country_Code_mobile.length <= 0) {
                $('#errorDiv_Step2').html("<button data-dismiss='alert' class='close'>×</button> <Strong>Sorry ,</strong>" + '<%=  MSG.Show("Fill_MobNo") %>' + "");
                $('#errorDiv_Step2').addClass("alert alert-error");
                $('#errorDiv_Step2').show();
                $("#<%= txtmobilecode.ClientID%>").focus();
                $('html, body').animate({ scrollTop: 0 }, '0.2');
                return false;
            }

            mobile_no = $("#<%= txtmobile.ClientID%>").val();
            if (mobile_no.length <= 0) {
                $('#errorDiv_Step2').html("<button data-dismiss='alert' class='close'>×</button> <Strong>Sorry ,</strong>" + '<%=  MSG.Show("Fill_MobNo") %>' + "");
                $('#errorDiv_Step2').addClass("alert alert-error");
                $('#errorDiv_Step2').show();
                $("#<%= txtmobile.ClientID%>").focus();
                $('html, body').animate({ scrollTop: 0 }, '0.2');
                return false;
            }
            if ($("#span1_mo").hasClass("input-error")) {

                $('#errorDiv_Step2').html(" <button data-dismiss='alert' class='close'>×</button> <strong>Sorry ,</strong>  " + '<%=  MSG.Show("Valid_MobNo") %>' + "");
                $('#errorDiv_Step2').addClass("alert alert-error");
                $('#errorDiv_Step2').show();
                $("#<%= txtmobile.ClientID%>").focus();
                $('html, body').animate({ scrollTop: 0 }, '0.2');
                return false;
            }
            <%-- email_id = $("#<%= txtemail.ClientID%>").val();
          if (email_id.length <= 0) {
             $('#errorDiv_Step2').html("<button data-dismiss='alert' class='close'>×</button> <Strong>Required ,</strong>  " + '<%=  MSG.Show("Required_emailid") %>' + "");
             $('#errorDiv_Step2').addClass("alert alert-error");
             $('#errorDiv_Step2').show();
             $("#<%= txtemail.ClientID%>").focus();
             $('html, body').animate({ scrollTop: 0 }, '0.2');
             return false;
         }--%>
            //         if (email_id.match(letters)) {
            //             $('#errorDiv_Step2').html("<button data-dismiss='alert' class='close'>×</button> <Strong>Required ,</strong>  " + '<%=  MSG.Show("Invalid_Email") %>' + "");
            //             $('#errorDiv_Step2').addClass("alert alert-error");
            //             $('#errorDiv_Step2').show();
            //             $('html, body').animate({ scrollTop: 0 }, '0.2');
            //             return false;
            //         }

            if (document.getElementById('<%=ddlcountry.ClientID%>').selectedIndex == 0) {
                $('#errorDiv_Step2').html("<button data-dismiss='alert' class='close'>×</button> <Strong>Required ,</strong>" + '<%=  MSG.Show("Valid_Country") %>' + "");
                $('#errorDiv_Step2').addClass("alert alert-error");
                $('#errorDiv_Step2').show();
                $('#ddlcountry').focus();
                $('html, body').animate({ scrollTop: 0 }, '0.2');
                return false;
            }

         <%--   if (document.getElementById('<%=ddlstate.ClientID%>').selectedIndex == 0) {
                $('#errorDiv_Step2').html("<button data-dismiss='alert' class='close'>×</button> <Strong>Required ,</strong>" + '<%=  MSG.Show("Valid_State") %>' + "");
                $('#errorDiv_Step2').addClass("alert alert-error");
                $('#errorDiv_Step2').show();
                $('#ddlstate').focus();
                $('html, body').animate({ scrollTop: 0 }, '0.2');
                return false;
            }--%>

            if (document.getElementById('<%=ddlcountry.ClientID%>').selectedIndex != 96) {
                if ($('#<%=txtCityName.ClientID%>').val() == "") {

                    $('#errorDiv_Step2').html("<button data-dismiss='alert' class='close'>×</button> <Strong>Required ,</strong>" + 'City Name!!!!' + "");
                    $('#errorDiv_Step2').addClass("alert alert-error");
                    $('#errorDiv_Step2').show();
                    $('#ddlstate').focus();
                    $('html, body').animate({ scrollTop: 0 }, '0.2');
                    return false;
                }

                postalcode = document.getElementById('<%=txtpostal.ClientID%>').value;
                if (postalcode.length < 0) {
                    $('#errorDiv_Step2').html("<button data-dismiss='alert' class='close'>×</button> <Strong>Required ,</strong>" + 'Postal Code!!!!' + "");
                    $('#errorDiv_Step2').addClass("alert alert-error");
                    $('#errorDiv_Step2').show();
                    $('#ddlstate').focus();
                    $('html, body').animate({ scrollTop: 0 }, '0.2');
                    return false;
                }
            }

            pancardno = $("#<%= txtPAN.ClientID%>").val();
            if (document.getElementById('<%=ddlcountry.ClientID%>').selectedIndex == 96) {
                if (pancardno.length > 0) {
                    if (pancardno == null) pancardno = window.event.srcElement;
                    if (pancardno.value != "") {

                        var panPat = /^([a-zA-Z]{5})(\d{4})([a-zA-Z]{1})$/;
                        var code = /([C,P,H,F,A,T,B,L,J,G])/;
                        var code_chk = pancardno.substring(3, 4).toUpperCase();
                        if (pancardno.search(panPat) == -1) {
                            $('#errorDiv_Step2').html("<button data-dismiss='alert' class='close'>×</button> <Strong>Required ,</strong>  Invalid Pan No.");
                            $('#errorDiv_Step2').addClass("alert alert-error");
                            $('#errorDiv_Step2').show();
                            $("#<%= txtPAN.ClientID%>").focus();
                            $('html, body').animate({ scrollTop: 0 }, '0.2');
                            return false;
                        }
                        if (code.test(code_chk) == false) {

                            $('#errorDiv_Step2').html("<button data-dismiss='alert' class='close'>×</button> <Strong>Required ,</strong> Invaild PAN Card No.");
                            $('#errorDiv_Step2').addClass("alert alert-error");
                            $('#errorDiv_Step2').show();
                            $("#<%= txtPAN.ClientID%>").focus();
                            $('html, body').animate({ scrollTop: 0 }, '0.2');
                            return false;
                        }
                    }
                }

                <%--if (document.getElementById('<%=ddlDsistrict.ClientID%>').selectedIndex == 0) {
                    $('#errorDiv_Step2').html("<button data-dismiss='alert' class='close'>×</button> <Strong>Required ,</strong> Please Select District.");
                    $('#errorDiv_Step2').addClass("alert alert-error");
                    $('#errorDiv_Step2').show();
                    $('#ddlDsistrict').focus();
                    $('html, body').animate({ scrollTop: 0 }, '0.2');
                    return false;
                }

                if (document.getElementById('<%=ddlcity.ClientID%>').selectedIndex == 0) {
                    $('#errorDiv_Step2').html("<button data-dismiss='alert' class='close'>×</button> <Strong>Required ,</strong> " + '<%=  MSG.Show("Valid_City") %>' + "");
                    $('#errorDiv_Step2').addClass("alert alert-error");
                    $('#errorDiv_Step2').show();
                    $('#ddlcity').focus();
                    $('html, body').animate({ scrollTop: 0 }, '0.2');
                    return false;
                }--%>
                pincode = $("#<%= txtpincode.ClientID%>").val();
                if (pincode.length <= 0) {
                    $('#errorDiv_Step2').html("<button data-dismiss='alert' class='close'>×</button> <Strong>Required ,</strong> " + '<%=  MSG.Show("Fill_Pincode") %>' + "");
                    $('#errorDiv_Step2').addClass("alert alert-error");
                    $('#errorDiv_Step2').show();
                    $("#<%= txtpincode.ClientID%>").focus();
                    $('html, body').animate({ scrollTop: 0 }, '0.2');
                    return false;
                }

                if ($("#span1_pin").hasClass("input-error")) {
                    $('#errorDiv_Step2').html(" <button data-dismiss='alert' class='close'>×</button> <strong>Sorry ,</strong> " + '<%=  MSG.Show("Valid_Pincode") %>' + "");
                    $('#errorDiv_Step2').addClass("alert alert-error");
                    $('#errorDiv_Step2').show();
                    $("#<%= txtpincode.ClientID%>").focus();
                    $('html, body').animate({ scrollTop: 0 }, '0.2');
                    return false;
                }
            }
            address = $("#<%= txtaddress.ClientID%>").val();
            if (address.length <= 0) {
                $('#errorDiv_Step2').html("<button data-dismiss='alert' class='close'>×</button> <Strong>Required ,</strong>  " + '<%=  MSG.Show("Fill_Address") %>' + "");
                $('#errorDiv_Step2').addClass("alert alert-error");
                $('#errorDiv_Step2').show();
                $("#<%= txtaddress.ClientID%>").focus();
                $('html, body').animate({ scrollTop: 0 }, '0.2');
                return false;
            }
            if ($("#span1_address").hasClass("input-error")) {
                $('#errorDiv_Step2').html(" <button data-dismiss='alert' class='close'>×</button> <strong>Sorry ,</strong> " + '<%=  MSG.Show("Invalid_Address") %>' + "  ");
                $('#errorDiv_Step2').addClass("alert alert-error");
                $('#errorDiv_Step2').show();
                $("#<%= txtaddress.ClientID%>").focus();
                $('html, body').animate({ scrollTop: 0 }, '0.2');
                return false;
            }
            landmark = $("#<%= txtlandmark.ClientID%>").val();
            //         if (landmark.length <= 0) {

            //             $('#errorDiv_Step2').html("<button data-dismiss='alert' class='close'>×</button> <Strong>Sorry ,</strong>  Please Enter Landmark.");
            //             $('#errorDiv_Step2').addClass("alert alert-error");
            //             $('#errorDiv_Step2').show();
            //             $("#<%= txtlandmark.ClientID%>").focus();
            //             $('html, body').animate({ scrollTop: 0 }, '0.2');
            //             return false;
            //         }

       <%--  NomnieeName = $("#<%= txtnomnieename.ClientID%>").val();
         if (NomnieeName.length <= 0) {

             $('#errorDiv_Step2').html("<button data-dismiss='alert' class='close'>×</button> <Strong>Sorry ,</strong>  Please Enter Nomniee Name.");
             $('#errorDiv_Step2').addClass("alert alert-error");
             $('#errorDiv_Step2').show();
             $("#<%= txtnomnieename.ClientID%>").focus();
             $('html, body').animate({ scrollTop: 0 }, '0.2');
             return false;
         }

         NomnieeRelation = $("#<%= txtnomnieeRelation.ClientID%>").val();
         if (NomnieeRelation.length <= 0) {

             $('#errorDiv_Step2').html("<button data-dismiss='alert' class='close'>×</button> <Strong>Sorry ,</strong>  Please Enter Nomniee Relation.");
             $('#errorDiv_Step2').addClass("alert alert-error");
             $('#errorDiv_Step2').show();
             $("#<%= txtnomnieeRelation.ClientID%>").focus();
             $('html, body').animate({ scrollTop: 0 }, '0.2');
             return false;
         }--%>
            var loginid = document.getElementById("txt_sponsor_username").value;
            if (loginid.length <= 0) {
                $('#errorDiv_Step2').html("<button data-dismiss='alert' class='close'>×</button> <Strong>Sorry ,</strong> " + '<%=  MSG.Show("Required_username") %>' + "");
                $('#errorDiv_Step2').addClass("alert alert-error");
                $('#errorDiv_Step2').show();
                $('#txt_sponsor_username').focus();
                $('html, body').animate({ scrollTop: 0 }, '0.2');
                return false;
            }
            if ($("#span1_username").hasClass("input-error")) {

                $('#errorDiv_Step2').html(" <button data-dismiss='alert' class='close'>×</button> <strong>Sorry ,</strong> " + '<%=  MSG.Show("Invalid_UserId") %>' + " ");
                $('#errorDiv_Step2').addClass("alert alert-error");
                $('#errorDiv_Step2').show();
                $('#txt_sponsor_username').focus();
                $('html, body').animate({ scrollTop: 0 }, '0.2');
                return false;
            }
            var repassword = $("#<%=txtrepassword.ClientID%>").val();
            var password = $("#<%=txtpassword.ClientID%>").val();

            if (password.length <= 0) {
                $('#errorDiv_Step2').html("<button data-dismiss='alert' class='close'>×</button> <Strong>Sorry ,</strong>" + '<%=  MSG.Show("Fill_Password") %>' + "");
                $('#errorDiv_Step2').addClass("alert alert-error");
                $('#errorDiv_Step2').show();
                $('#txtpassword').focus();
                $('html, body').animate({ scrollTop: 0 }, '0.2');
                return false;
            }
            if (repassword.length <= 0) {
                $('#errorDiv_Step2').html("<button data-dismiss='alert' class='close'>×</button> <Strong>Sorry ,</strong> " + '<%=  MSG.Show("Fill_Repassword") %>' + "");
                $('#errorDiv_Step2').addClass("alert alert-error");
                $('#errorDiv_Step2').show();
                $('#txtrepassword').focus();
                $('html, body').animate({ scrollTop: 0 }, '0.2');
                return false;
            }
            if ($("#span1_pass").hasClass("input-error")) {
                $('#errorDiv_Step2').html(" <button data-dismiss='alert' class='close'>×</button> <strong>Sorry ,</strong>  " + '<%=  MSG.Show("Valid_Password") %>' + " ");
                $('#errorDiv_Step2').addClass("alert alert-error");
                $('#errorDiv_Step2').show();
                $('#txtpassword').focus();
                $('html, body').animate({ scrollTop: 0 }, '0.2');
                return false;
            }
            if ($("#span1_re").hasClass("input-error")) {
                $('#errorDiv_Step2').html(" <button data-dismiss='alert' class='close'>×</button> <strong>Sorry ,</strong> " + '<%=  MSG.Show("Valid_Repassword") %>' + " ");
                $('#errorDiv_Step2').addClass("alert alert-error");
                $('#errorDiv_Step2').show();
                $('#txtrepassword').focus();
                $('html, body').animate({ scrollTop: 0 }, '0.2');
                return false;
            }
            var TransactionCode = $("#<%= txttransactioncode.ClientID%>").val();
            if (TransactionCode.length <= 0) {
                $('#errorDiv_Step2').html("<button data-dismiss='alert' class='close'>×</button> <Strong>Required ,</strong> " + '<%=  MSG.Show("Fill_Transactioncode") %>' + "");
                $('#errorDiv_Step2').addClass("alert alert-error");
                $('#errorDiv_Step2').show();
                $("#<%= txttransactioncode.ClientID%>").focus();
                $('html, body').animate({ scrollTop: 0 }, '0.2');
                return false;
            }

            var repin = $("#<%= txtrepin.ClientID%>").val();
            if (repin.length <= 0) {
                $('#errorDiv_Step2').html("<button data-dismiss='alert' class='close'>×</button> <Strong>Required ,</strong> " + '<%=  MSG.Show("Fill_Transactioncode") %>' + "");
                $('#errorDiv_Step2').addClass("alert alert-error");
                $('#errorDiv_Step2').show();
                $("#<%= txtrepin.ClientID%>").focus();
                $('html, body').animate({ scrollTop: 0 }, '0.2');
                return false;
            }

            Bankname = document.getElementById('<%=txtbankname.ClientID%>').selectedIndex;
            ifsccode = $("#<%= txtifsccode.ClientID%>").val();
            accountno = $("#<%= txtaccountno.ClientID%>").val();
            Bankaddress = $("#<%= txtbankaddress.ClientID%>").val();
            //if (document.getElementById('<%=txtbankname.ClientID%>').selectedIndex == 0) {
            /// $('#errorDiv_Step2').html("<button data-dismiss='alert' class='close'>×</button> <Strong>Required ,</strong>" + '<%=  MSG.Show("Valid_BankName") %>' + "");
            //$('#errorDiv_Step2').addClass("alert alert-error");
            // $('#errorDiv_Step2').show();
            // $('#ddlstate').focus();
            // $('html, body').animate({ scrollTop: 0 }, '0.2');
            // return false;
            // }

            var hdrtext = "***** If you have entred bank details then fill complete informations ***** <br /> ";
            if (Bankname > 0 || ifsccode.length > 0 || accountno.length > 0 || Bankaddress.length > 0) {
                if (document.getElementById('<%=txtbankname.ClientID%>').selectedIndex == 0) {
                    $('#errorDiv_Step2').html(hdrtext + "<button data-dismiss='alert' class='close'>×</button> <Strong>Required ,</strong>  Please Enter Bank Name.");
                    $('#errorDiv_Step2').addClass("alert alert-error");
                    $('#errorDiv_Step2').show();
                    $("#<%= txtbankname.ClientID%>").focus();
                    $('html, body').animate({ scrollTop: 0 }, '0.2');
                    return false;
                }
                //             if (ifsccode.length <= 0) {
                //                 $('#errorDiv_Step2').html(hdrtext+"<button data-dismiss='alert' class='close'>×</button> <Strong>Required ,</strong>  Please Enter IFSC Code.");
                //                 $('#errorDiv_Step2').addClass("alert alert-error");
                //                 $('#errorDiv_Step2').show();
                //                 $("#<%= txtifsccode.ClientID%>").focus();
                //                 $('html, body').animate({ scrollTop: 0 }, '0.2');
                //                 return false;
                //             }
                if (accountno.length <= 0) {
                    $('#errorDiv_Step2').html(hdrtext + "<button data-dismiss='alert' class='close'>×</button> <Strong>Required ,</strong>  Please Enter Account No..");
                    $('#errorDiv_Step2').addClass("alert alert-error");
                    $('#errorDiv_Step2').show();
                    $("#<%= txtaccountno.ClientID%>").focus();
                    $('html, body').animate({ scrollTop: 0 }, '0.2');
                    return false;
                }
                if (Bankaddress.length <= 0) {
                    $('#errorDiv_Step2').html(hdrtext + "<button data-dismiss='alert' class='close'>×</button> <Strong>Required ,</strong>  Please Enter Bank Address.");
                    $('#errorDiv_Step2').addClass("alert alert-error");
                    $('#errorDiv_Step2').show();
                    $("#<%= txtbankaddress.ClientID%>").focus();
                    $('html, body').animate({ scrollTop: 0 }, '0.2');
                    return false;
                }

            }

            if (document.getElementById("txt_sponsor_username").value.length < 4) {
                $('#errorDiv_Step2').html(hdrtext + "<button data-dismiss='alert' class='close'>×</button> <Strong>Required,</strong> User Name Should Be Four Character Min.");
                $('#errorDiv_Step2').addClass("alert alert-error");
                $('#errorDiv_Step2').show();
                $("#<%= txtbankaddress.ClientID%>").focus();
                $('html, body').animate({ scrollTop: 0 }, '0.2');
                return false;
            }

            $('#errorDiv_Step2').html("");
            $('#errorDiv_Step2');
            return true;

        }






        function Profile_caption() {
            $.ajax({
                type: "POST",
                url: "BOA/getdata.asmx/GetprofileCation",
                data: "{username:''}",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: BindProductTextBox,
                error: function (xhr, status, error) {

                    $('html, body').animate({ scrollTop: 0 }, '0.2');
                    $('#errorDiv').show();
                    $('#errorDiv').removeClass().addClass('alert alert-danger ');
                    $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Error , </strong>There are some technical error. Please Try Again.");
                }

            });
        }

        function BindProductTextBox(productResult) {
            //debugger;
            var jsonData = productResult.d;
            if (jsonData[0].keyword == "Sponsor") {
                $("#<%=headername.ClientID%>").html(jsonData[0].headername);
            }



            if (jsonData[2].keyword == "Sponsoruser") {
                $("#<%=lbl_user.ClientID%>").html(jsonData[2].headername);

            }
            if (jsonData[3].keyword == "SponsorName") {
                $("#<%=lblsponsor_username.ClientID%>").html(jsonData[3].headername);

            }
            if (jsonData[4].keyword == "Side") {
                $("#<%=lbl_placement.ClientID%>").html(jsonData[4].headername);

            }
            if (jsonData[6].keyword == "Personal") {
                $("#<%=personal_header.ClientID%>").html(jsonData[6].headername);

            }
            if (jsonData[7].keyword == "Email") {
                $("#<%=lbl_email_address.ClientID%>").html(jsonData[7].headername);



            }
<%--            if (jsonData[8].keyword == "Pan") {
                $("#<%=lab_pan_NO.ClientID%>").html(jsonData[8].headername);

            }--%>
            if (jsonData[9].keyword == "fName") {
                $("#<%=lblfname.ClientID%>").html(jsonData[9].headername);

            }
            if (jsonData[10].keyword == "lName") {
                $("#<%=lname.ClientID%>").html(jsonData[10].headername);

            }
            if (jsonData[11].keyword == "gender") {
                $("#<%=lbl_gender.ClientID%>").html(jsonData[11].headername);

            }
            if (jsonData[12].keyword == "Mobile") {
                $("#<%=lb_mobile_No.ClientID%>").html(jsonData[12].headername);

            }
            if (jsonData[13].keyword == "Login") {
                $("#<%=login_header.ClientID%>").html(jsonData[13].headername);

            }

            if (jsonData[14].keyword == "username") {
                $("#<%=lbl_usernamelogin.ClientID%>").html(jsonData[14].headername);

            }
            if (jsonData[15].keyword == "password") {
                $("#<%=lbl_password.ClientID%>").html(jsonData[15].headername);

            }
            if (jsonData[16].keyword == "confPassword") {
                $("#<%=lbl_repass.ClientID%>").html(jsonData[16].headername);

            }
            if (jsonData[17].keyword == "SecurityPin") {
                $("#<%=lbl_security.ClientID%>").html(jsonData[17].headername);

            }
            if (jsonData[18].keyword == "confSecurityPin") {
                $("#<%=lbl_confirmsecurity.ClientID%>").html(jsonData[18].headername);

            }
            if (jsonData[0].sponserlbl == "Deactive") {

                $("#<%=Div_Sponsor_details.ClientID%>").addClass("hidden");

            }
            if (jsonData[2].sponserlbl == "Deactive") {

                $("#<%=div_user.ClientID%>").addClass("hidden");

            }
            if (jsonData[3].sponserlbl == "Deactive") {

                $("#<%=div_sponsorusername.ClientID%>").addClass("hidden");

            }
            if (jsonData[4].sponserlbl == "Deactive") {

                $("#<%=div_placement.ClientID%>").addClass("hidden");

            }
            if (jsonData[6].sponserlbl == "Deactive") {

                $("#<%=Div_personal_details.ClientID%>").addClass("hidden");

            }
            if (jsonData[7].sponserlbl == "Deactive") {

                $("#<%=div1_email.ClientID%>").addClass("hidden");

            }
            if (jsonData[8].sponserlbl == "Deactive") {

                $("#<%=div1_pan.ClientID%>").addClass("hidden");

            }
            if (jsonData[9].sponserlbl == "Deactive") {

                $("#<%=div_border_fname.ClientID%>").addClass("hidden");

            }
            if (jsonData[10].sponserlbl == "Deactive") {

                $("#<%=div_border_lname.ClientID%>").addClass("hidden");

            }
            if (jsonData[11].sponserlbl == "Deactive") {

                $("#<%=div_gender.ClientID%>").addClass("hidden");

            }
            if (jsonData[12].sponserlbl == "Deactive") {

                $("#<%=div1_mo.ClientID%>").addClass("hidden");

            }
            if (jsonData[13].sponserlbl == "Deactive") {

                $("#<%=Div_login_form.ClientID%>").addClass("hidden");

            }
            if (jsonData[14].sponserlbl == "Deactive") {

                $('#div1_username').addClass("hidden");

            }
            if (jsonData[15].sponserlbl == "Deactive") {

                $('#div1_pass').addClass("hidden");

            }
            if (jsonData[16].sponserlbl == "Deactive") {

                $('#div1_re').addClass("hidden");

            }
            if (jsonData[17].sponserlbl == "Deactive") {

                $('#div4').addClass("hidden");

            }
            if (jsonData[18].sponserlbl == "Deactive") {

                $('#div2').addClass("hidden");

            }





        }
    </script>
    <script>

        //________________________________________________ Check Username Availbility _________________________________

        function CheckusernameaAvailbilty() {
            //var loginid = document.getElementById("txt_sponsor_username").value;
            //$.ajax({
            //    type: "POST",
            //    url: "BOM/Getdata_member.asmx/Checkusername",
            //    data: "{ username:'" + loginid + "' }",
            //    contentType: "application/json; charset=utf-8",
            //    dataType: "json",
            //    success: Successfun,
            //    error: function (xhr, status, error) {

            //    }

            //});
        }
        function Successfun(Result) {
            var jsonData = Result.d;
            switch (Result.d) {
                case "true":
                    $('#div_border').addClass("control-group success");
                    $('#span_id').removeClass("input-error tooltips input-warning tooltips").addClass("input-success tooltips");
                    $('#icon_id').removeClass("icon-warning-sign icon-exclamation-sign").addClass("icon-ok");
                    return false;
                    break;
                case "false":
                    $('#div_border').addClass("control-group error");
                    $('#span_id').removeClass("input-warning tooltips input-success tooltips").addClass("input-error tooltips");
                    $('#icon_id').removeClass("icon-warning-sign icon-ok").addClass("icon-exclamation-sign");
                    return false;
                    break;
            }

        }
    </script>

    <script>

        //__________________________________________________  Check First Name _________________________________
        function fnameValidate() {
            debugger;
            // return onlyAplhabet_and_Space(event);
            var fname = document.getElementById("txtfname").value;
            var letters = /^[A-Za-z ]+$/;
            $("#<%= txtnoacc.ClientID%>").val(fname);
            
            if (fname > 0 || fname == "" || !letters.test(fname) ) {
                $('#div_border_fname').removeClass("success ").addClass("error");
                $('#span_id_fname').removeClass("input-warning tooltips input-success tooltips").addClass("text-error ");
                $('#icon_id_fname').removeClass("icon-warning-sign icon-ok").addClass("icon-exclamation-sign");
                $('#span_id_fname').html("Please Enter First Name");
                return false;

            }
            else {
                $('#div_border_fname').removeClass("error").addClass("success");
                $('#span_id_fname').removeClass("input-warning tooltips input-success tooltips").addClass("input-error tooltips");
                $('#icon_id_fname').removeClass("icon-warning-sign icon-ok").addClass("icon-exclamation-sign");
                $('#span_id_fname').html("");
                return false;
            }

        }

        //__________________________________________________  Check Last Name _________________________________
        function lnameValidate() {

            var lname = document.getElementById("txtlname").value;
            var f1 = $("#<%= txtfname.ClientID%>").val();
            $("#<%= txtnoacc.ClientID%>").val(f1 + " " + lname);
            var letters = /^[A-Za-z ]+$/;
            //lname > 0 || lname == "" || 
			if (lname!=="")
			{
				if (!letters.test(lname)) {
					$('#div_border_lname').removeClass("success ").addClass("error");
					$('#span_id_lname').removeClass("input-warning tooltips input-success tooltips").addClass("input-error tooltips");
					$('#icon_id_lname').removeClass("icon-warning-sign icon-ok").addClass("icon-exclamation-sign");
					$('#span_id_lname').html("Please Enter Last Name");

					return false;
				}
				else {
					$('#div_border_lname').removeClass("error").addClass("success");
					$('#span_id_lname').removeClass("input-warning tooltips input-success tooltips").addClass("input-error tooltips");
					$('#icon_id_lname').removeClass("icon-warning-sign icon-ok").addClass("icon-exclamation-sign");
					$('#span_id_lname').html("");
					return false;
				}
			}
        }

        //__________________________________________________  Check Father  / Husband Name _________________________________
        function fhnameValidate() {

            var fhlname = document.getElementById("txtfh").value;
            var letters = /^[A-Za-z]+$/;
            //                                   if (fhlname.length <= 1) {
            //                                       $('#div_border_fhname').addClass("control-group warning");
            //                                       $('#span_fh').removeClass("input-success tooltips input-error tooltips").addClass("input-warning tooltips");
            //                                       $('#i_fh').removeClass("icon-exclamation-sign icon-ok").addClass("icon-warning-sign");
            //                                       return false;
            //                                   }
            //                                   if (fhlname.match(letters)) {
            //                                       $('#div_border_fhname').addClass("control-group success");
            //                                       $('#span_fh').removeClass("input-error tooltips input-warning tooltips").addClass("input-success tooltips");
            //                                       $('#i_fh').removeClass("icon-warning-sign icon-exclamation-sign").addClass("icon-ok");
            //                                       return false;
            //                                   }
            //                                   if (fhlname > 0 || fhlname == "" ) {
            //                                       $('#div_border_fhname').addClass("control-group error");
            //                                       $('#span_fh').removeClass("input-warning tooltips input-success tooltips").addClass("input-error tooltips");
            //                                       $('#i_fh').removeClass("icon-warning-sign icon-ok").addClass("icon-exclamation-sign");
            //                                       return false;
            //                                   }
            //                                   else {
            //                                       $('#div_border_fhname').addClass("control-group error");
            //                                       $('#span_fh').removeClass("input-warning tooltips input-success tooltips").addClass("input-error tooltips");
            //                                       $('#i_fh').removeClass("icon-warning-sign icon-ok").addClass("icon-exclamation-sign");
            //                                       return false;
            //                                   }
        }


        //__________________________________________________  Check Gender _________________________________

        function genderValidation() {
           // debugger;
            var a = document.getElementById("ddlgender").value;
            if (a == "NULL") {
                $('#div_gender').removeClass("success ").addClass("error");
               // $('#span_id_gender').removeClass("input-success tooltips input-error tooltips").addClass("text-error");
                $('#icon_id_gender').removeClass("icon-exclamation-sign icon-ok").addClass("icon-remove-sign");

                $('#span_id_gender_error').removeClass("input-success tooltips input-error tooltips").addClass("text-error");
                $('#span_id_gender_error').html("Please Select Gender");

                $("<%= ddlgender.ClientID %>").focus();
                //$('html, body').animate({ scrollTop: 0 }, '0.2');
                return false;
            }
            else {
                $('#div_gender').removeClass("error").addClass("success");
                $('#span_id_gender').removeClass("input-error tooltips input-warning tooltips").addClass("input-success tooltips");
                $('#icon_id_gender').removeClass("icon-remove-sign icon-exclamation-sign").addClass("icon-ok");
                $('#span_id_gender_error').html("");
            }
        }

        //__________________________________________________  Check Mobile No _________________________________
        function moValidate() {

            var mobilenumber = document.getElementById("txtmobile").value;
            var letters = /^[0-9]+$/;
            if (mobilenumber.length < 10) {
                $('#div1_mo').removeClass("success").addClass("error");
                $('#span1_mo').removeClass("input-success tooltips input-error tooltips").addClass("text-error");
                $('#i_fh').removeClass("icon-exclamation-sign icon-ok").addClass("icon-warning-sign");
                $('#span1_mo').html("Please Enter 10 Digit Mobile Number ");
                return false;
            }
            if (mobilenumber.match(letters)) {
                $('#div1_mo').removeClass("warning").addClass("success");
                $('#span1_mo').removeClass("input-error tooltips input-warning tooltips").addClass("input-success tooltips");
                $('#i1_mo').removeClass("icon-warning-sign icon-exclamation-sign").addClass("check-ok");
                $('#span1_mo').html("");
                //document.getElementById("txt_sponsor_username").value = mobilenumber;
                return false;
            }

            else {
                $('#div1_mo').removeClass("success").addClass("error");
                $('#span1_mo').removeClass("input-warning tooltips input-success tooltips").addClass("text-error ");
                $('#i1_mo').removeClass("icon-warning-sign icon-ok").addClass("icon-exclamation-sign");
                $('#span1_mo').html("Please Enter a valid Mobile ");
                return false;
            }
        }
        //__________________________________________________  Check Email No _________________________________
        function EmailValidate() {
            //debugger;
            var Emailid = document.getElementById("txtemail").value;

            var letters = /^\w+([\.-]?\w+)*@\w+([\.-]?\w+)*(\.\w{2,3})+$/;

            if (!letters.test(Emailid)) {
                //NewCheckemailAvailbilty();

                $('#div1_email').removeClass("success").addClass("error");
                $('#span1_email').removeClass("input-error tooltips input-warning tooltips").addClass("input-success tooltips");
                $('#i1_email').removeClass("icon-warning-sign icon-exclamation-sign").addClass("icon-ok");
                $('#span1_email').html("Please Enter  valid Email ");
                return false;
            }
            
            if (Emailid > 0 || Emailid == "") {
                $('#div1_email').removeClass("success").addClass("error");
                $('#span1_email').removeClass("input-warning tooltips input-success tooltips").addClass("text-error");
                $('#i1_email').removeClass("icon-warning-sign icon-ok").addClass("icon-exclamation-sign");
                $('#span1_email').html("Please Enter  valid Email ");
                return false;

            }
            else {
                $('#div1_email').removeClass("error").addClass(" success");
                $('#span1_email').removeClass("input-warning tooltips input-success tooltips").addClass("input-error tooltips");
                $('#i1_email').removeClass("icon-warning-sign icon-ok").addClass("icon-exclamation-sign");
                $('#span1_email').html("");
                return false;
            }

        }
        //__________________________________________________  Check Address  _________________________________
        function AddressValidate() {

            var address = document.getElementById("txtaddress").value;

            if (address.length <= 10 || address == "") {
                $('#div1_address').addClass("control-group error");
                $('#span1_address').removeClass("input-warning tooltips input-success tooltips").addClass("input-error tooltips");
                $('#i1_address').removeClass("icon-warning-sign icon-ok").addClass("icon-exclamation-sign");
                $('#span1_address').html("Please Enter Address having Latter greater then 10 ");
                return false;
            }
            else {

                $('#div1_address').addClass("control-group success");
                $('#span1_address').removeClass("input-error tooltips input-warning tooltips").addClass("input-success tooltips");
                $('#i1_address').removeClass("icon-warning-sign icon-exclamation-sign").addClass("icon-ok");
                $('#span1_address').html("");
                return false;
            }
        }
        //__________________________________________________  Check LandMark  _________________________________
        function LandMarkValidate() {

            var landmark = document.getElementById("txtlandmark").value;
            if (landmark.length > 100) {
                $('#div1_landmark').addClass("control-group error");
                $('#span1_landmark').removeClass("input-warning tooltips input-success tooltips").addClass("input-error tooltips");
                $('#i1_landmark').removeClass("icon-warning-sign icon-ok").addClass("icon-exclamation-sign");
                return false;
            }
            else {

                $('#div1_landmark').addClass("control-group success");
                $('#span1_landmark').removeClass("input-error tooltips input-warning tooltips").addClass("input-success tooltips");
                $('#i1_landmark').removeClass("icon-warning-sign icon-exclamation-sign").addClass("icon-ok");
                return false;
            }
        }
        //__________________________________________________  Check PinCode  _________________________________
        function PinValidate() {

            var Pin = document.getElementById("txtpincode").value;
            if (Pin.length <= 5 || Pin > 7) {
                $('#div1_pin').addClass("control-group success");
                $('#span1_pin').removeClass("input-error tooltips input-warning tooltips").addClass("input-success tooltips");
                $('#i1_pin').removeClass("icon-warning-sign icon-exclamation-sign").addClass("icon-ok");
                return false;
            }
            else {
                $('#div1_pin').addClass("control-group error");
                $('#span1_pin').removeClass("input-warning tooltips input-success tooltips").addClass("input-error tooltips");
                $('#i1_pin').removeClass("icon-warning-sign icon-ok").addClass("icon-exclamation-sign");
                return false;
            }
        }
        //__________________________________________________  Check  Password    _________________________________
        function ValidationPassword() {

            var pass = document.getElementById("txtpassword").value;

            if (pass == "") {
                $('#div1_pass').removeClass("success").addClass("error");
                $('#span1_pass').removeClass("input-warning tooltips input-success tooltips").addClass("text-error");
                $('#i1_pass').removeClass("icon-warning-sign icon-ok").addClass("icon-exclamation-sign");
                $('#span1_pass').html("Please Enter Password");
                return false;
            }
            if (pass.length <= 3) {
                $('#div1_pass').removeClass("success").addClass("error");
                $('#span1_pass').removeClass("input-success tooltips input-error tooltips").addClass("text-error");
                $('#i1_pass').removeClass("icon-exclamation-sign icon-ok").addClass("icon-warning-sign");
                $('#span1_pass').html("Password Should be greater then 3");
            }
            else {
                $('#div1_pass').removeClass("error").addClass("success");
                $('#span1_pass').removeClass("input-error tooltips input-warning tooltips").addClass("input-success tooltips");
                $('#i1_pass').removeClass("icon-warning-sign icon-exclamation-sign").addClass("icon-ok");
                $('#span1_pass').html("");
                return false;
            }

        }

        function validationSecuritypin() {

            var pin = document.getElementById("txttransactioncode").value;

            if (pin == "") {
                $('#div4').removeClass("success").addClass("error");
                $('#span4').removeClass("input-warning tooltips input-success tooltips").addClass("text-error ");
                $('#i4').removeClass("icon-warning-sign icon-ok").addClass("icon-exclamation-sign");
                $('#span4').html("Please Enter Security Pin");
                return false;
            }
            if (pin.length <= 3) {
                $('#div4').removeClass("success").addClass("error");
                $('#span4').removeClass("input-success tooltips input-error tooltips").addClass("text-error");
                $('#i4').removeClass("icon-exclamation-sign icon-ok").addClass("icon-warning-sign");
                $('#span4').html("Security Pin Should Be Greater then 3");
            }
            else {
                $('#div4').removeClass("error").addClass("success");
                $('#span4').removeClass("input-error tooltips input-warning tooltips").addClass("input-success tooltips");
                $('#i4').removeClass("icon-warning-sign icon-exclamation-sign").addClass("icon-ok");
                $('#span4').html("");
                return false;
            }

        }

        //__________________________________________________  Check Repassword    _________________________________
        function ValidationRepassword() {

            var re = $("#<%=txtrepassword.ClientID%>").val();
            var pass = $("#<%=txtpassword.ClientID%>").val();

            if (re == "") {
                $('#div1_re').removeClass("success").addClass("error");
                $('#span1_re').removeClass("input-warning tooltips input-success tooltips").addClass("text-error");
                $('#i1_re').removeClass("icon-warning-sign icon-ok").addClass("icon-exclamation-sign");
                $('#span1_re').html("Enter Confirm Password");
                return false;
            }

            if (re != pass) {
                $('#div1_re').removeClass("success").addClass("error");
                $('#span1_re').removeClass("input-warning tooltips input-success tooltips").addClass("text-error");
                $('#i1_re').removeClass("icon-warning-sign icon-ok").addClass("icon-exclamation-sign");
                $('#span1_re').html("Re-Password not match");
                return false;
            }

            if (re == pass) {
                $('#div1_re').removeClass("error").addClass("success");
                $('#span1_re').removeClass("input-error tooltips input-warning tooltips").addClass("input-success tooltips");
                $('#i1_re').removeClass("icon-warning-sign icon-exclamation-sign").addClass("icon-ok");
                $('#span1_re').html("");
                return false;
            }
            
            
        }

        //__________________________________________________  Check Repin    _________________________________
        function ValidationSecurityRepin() {

            var repin = document.getElementById("txtrepin").value;
            var pin = document.getElementById("txttransactioncode").value;

            if (repin == "") {
                $('#div2').removeClass("success").addClass("error");
                $('#spanpin').removeClass("input-warning tooltips input-success tooltips").addClass("text-error ");
                $('#ipin').removeClass("icon-warning-sign icon-ok").addClass("icon-exclamation-sign");
                $('#spanpin').html("Enter Re-Security Pin ");
                return false;
            }

            if (repin != pin) {
                $('#div2').removeClass("success").addClass("error");
                $('#spanpin').removeClass("input-warning tooltips input-success tooltips").addClass("text-error");
                $('#ipin').removeClass("icon-warning-sign icon-ok").addClass("icon-exclamation-sign");
                $('#spanpin').html("Re-Security Pin not match");
                return false;
            }

            if (repin == pin) {
                $('#div2').removeClass("error").addClass("success");
                $('#spanpin').removeClass("input-error tooltips input-warning tooltips").addClass("input-success tooltips");
                $('#ipin').removeClass("icon-warning-sign icon-exclamation-sign").addClass("icon-ok");
                $('#spanpin').html("");
                return false;
            }

            
           
        }
    </script>

    <script>

        //________________________________________________ Check New Username Available or Not _________________________________

        function checkuname() {
            var loginid = document.getElementById("txt_sponsor_username").value;
            var loginids = loginid.replace(/[!@;^=&\/\\#,+()$~%.'":*?<>{}]/g, '')

        }

        function NewCheckusernameaAvailbilty() {
           // debugger;
            var loginid = document.getElementById("txt_sponsor_username").value;
            var loginids = (loginid || "").replace(/[!@;^=&\/\\#,+()$~%.'":*?<>{} ]/g, "");
            document.getElementById("txt_sponsor_username").value = loginids;
            document.getElementById("txt_sponsor_username").value = loginids;
            if (document.getElementById("txt_sponsor_username").value.length < 4) {
                $('#div1_username').removeClass("success").addClass("error");
                $('#span1_username').removeClass("input-warning tooltips input-success tooltips").addClass("text-error ");
                $('#i1_username').removeClass("icon-warning-sign icon-ok").addClass("icon-exclamation-sign");
                $('#span1_username').html("Username should be greater then 4");
                return false;
            }
            if (document.getElementById("txt_sponsor_username").value =="") {
                $('#div1_username').removeClass("success").addClass("error");
                $('#span1_username').removeClass("input-warning tooltips input-success tooltips").addClass("text-error ");
                $('#i1_username').removeClass("icon-warning-sign icon-ok").addClass("icon-exclamation-sign");
                $('#span1_username').html("Please Enter User name");
                return false;
            }
            $.ajax({
                type: "POST",
                url: "BOM/Getdata_member.asmx/Checkusername",
                data: "{ username:'" + loginids + "' }",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: NewSuccessfun,
                error: function (xhr, status, error) {

                }

            });
        }
        function NewSuccessfun(Result) {
            debugger;
            var jsonData = Result.d;
            switch (Result.d) {
                case "true":
                    $('#div1_username').removeClass("success").addClass("error");
                    $('#span1_username').removeClass("input-warning tooltips input-success tooltips").addClass("text-error");
                    $('#i1_username').removeClass("icon-warning-sign icon-ok").addClass("icon-exclamation-sign");
                    $('#span1_username').html("Username Already Exist");
                    return false;
                    break;
                case "false":
                    $('#div1_username').removeClass("error").addClass("success");;
                    $('#span1_username').removeClass("input-error tooltips input-warning tooltips").addClass("input-success tooltips");
                    $('#i1_username').removeClass("icon-warning-sign icon-exclamation-sign").addClass("icon-ok");
                    $('#span1_username').html("");
                    return false;
                    break;
            }

        }
    </script>

    <script>
        //________________________________________________ Check New Email Available or Not _________________________________

        function NewCheckemailAvailbilty() {

            var loginid = document.getElementById("txtemail").value;

            $.ajax({
                type: "POST",
                url: "BOM/Getdata_member.asmx/Checkemailname",
                data: "{ username:'" + loginid + "' }",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: NewSuccessfun2,
                error: function (xhr, status, error) {

                }

            });
        }
        function NewSuccessfun2(Result1) {

            var jsonData = Result1.d;
            switch (Result1.d) {
                case "true":

                    $('#div1_email').addClass("control-group error");
                    $('#span1_email').removeClass("input-warning tooltips input-success tooltips").addClass("input-error tooltips");
                    $('#i1_email').removeClass("icon-warning-sign icon-ok").addClass("icon-exclamation-sign");
                    return false;
                    break;
                case "false":

                    $('#div1_email').addClass("control-group success");
                    $('#span1_email').removeClass("input-error tooltips input-warning tooltips").addClass("input-success tooltips");
                    $('#i1_email').removeClass("icon-warning-sign icon-exclamation-sign").addClass("icon-ok");

                    return false;
                    break;
            }

        }
    </script>
    <script type="text/javascript">
        function doClick(buttonName, e) {
            //the purpose of this function is to allow the enter key to
            //point to the correct button to click.
            var key;

            if (window.event)
                key = window.event.keyCode;     //IE
            else
                key = e.which;     //firefox

            if (key == 13) {
                //Get the button the user wants to have clicked
                var btn = document.getElementById(buttonName);
                if (btn != null) { //If we find the button click it
                    btn.click();
                    event.keyCode = 0
                }
            }
        }
    </script>
    <script>
        function isNumber(evt) {
            evt = (evt) ? evt : window.event;
            var charCode = (evt.which) ? evt.which : evt.keyCode;
            if (charCode > 31 && (charCode < 48 || charCode > 57)) {
                return false;
            }
            return true;
        }
        function onlyAlphabet(evt) {
            evt = (evt) ? evt : window.event;
            var charCode = (evt.which) ? evt.which : evt.keyCode;
            if (charCode > 32 && (charCode < 65 || charCode > 90) && (charCode < 97 || charCode > 122)) {
                return false;
            }
            return true;
        }
    </script>
</head>
<body>
    <form id="form1" runat="server">
        <asp:ScriptManager ID="ScriptManager1" runat="server">
        </asp:ScriptManager>
        <div>
            <div id="header" class="navbar navbar-inverse navbar-fixed-top">
                <!-- BEGIN TOP NAVIGATION BAR -->
                <div class="navbar-inner w-100">
                    <div class="container-fluid">
                        <!-- BEGIN LOGO -->
                        <a class="brand" width="37" href="#">
                            <img src="images/logo.png" height="56" alt="" />
                        </a>
                        <!-- END LOGO -->
                        <!-- BEGIN RESPONSIVE MENU TOGGLER -->
                        <ul class="nav pull-right top-menu">
                            <li class=" mtop7 hidden-phone"><a class="btn btn-success btn-min-width btn-glow mr-1" title="Go to homepage" data-placement="bottom" data-toggle="tooltip" href="index.aspx" data-original-title="Go Back To Home"><i class="icon-home"></i></a></li>
                            <li class="mtop7 hidden-phone"><a href="bom/login.aspx" id="ctl00_addnew" title="Already a Member go to login page" class="btn btn-danger btn-min-width " data-placement="bottom" target="_blank" data-toggle="tooltip" data-original-title="Already a Member">
                                <i class="icon-lock"></i></a></li>
                            <!-- BEGIN USER LOGIN DROPDOWN -->

                            <!-- END USER LOGIN DROPDOWN -->
                        </ul>
                        <!-- END RESPONSIVE MENU TOGGLER -->
                        <!-- END  NOTIFICATION -->
                        <div class="top-nav ">
                            <!-- END TOP NAVIGATION MENU -->
                        </div>
                    </div>

                </div>

                <!-- END TOP NAVIGATION BAR -->
            </div>

            <!-- BEGIN CONTAINER -->
            <div class="app-content content">
                <div class="content-wrapper">

                    <div class="content-header row">
                        <div class="content-header-left col-md-8 col-12 mb-2 breadcrumb-new">
                            <h3 class="content-header-title mb-0 d-inline-block">Registration for new member </h3>
                            <div class="row breadcrumbs-top d-inline-block">
                                <div class="breadcrumb-wrapper col-12">
                                    <ol class="breadcrumb">
                                        <li class="breadcrumb-item"><a href="#">Registration Process </a></li>
                                        <li class="breadcrumb-item active">Registration for new member </li>
                                    </ol>
                                </div>
                            </div>
                        </div>
                    </div>
                    <div class="content-header row"></div>
                    <div class="content-body">
                        <!-- eCommerce statistic -->
                        <!-- Basic Horizontal Timeline -->
                        <div class="match-height w-100">

                            <div id="container" class="row-fluid  sidebar-closed w-100">
                                <!-- BEGIN SIDEBAR -->
                                <div id="sidebar" class="nav-collapse collapse">

                                    <div class="navbar-inverse">
                                    </div>
                                </div>
                                <!-- END SIDEBAR -->
                                <!-- BEGIN PAGE -->
                                <div id="main-content" class="w-100">
                                    <!-- BEGIN PAGE HEADER-->

                                    <div class="row" id="form_wizard_1">
                                        <%--<asp:UpdatePanel ID="UpdatePanel1" runat="server" class="w-100">
                                            <ContentTemplate>--%>

                                        <div class="widget-body form w-100">
                                            <div action="#" class="form-horizontal">
                                                <div class="form-wizard">
                                                    <div class="col-xl-12 col-lg-12">
                                                        <div class="card">
                                                            <div class="card-header">
                                                                <h4 class="card-title">Distributor Registration - Step 2 of 4</h4>
                                                                <a class="heading-elements-toggle"><i class="la la-ellipsis-v font-medium-3"></i></a>
                                                                <div class="heading-elements">
                                                                    <ul class="list-inline mb-0">
                                                                        <li><a data-action="collapse"><i class="ft-minus"></i></a></li>
                                                                        <li><a data-action="reload"><i class="ft-rotate-cw"></i></a></li>
                                                                        <li><a data-action="expand"><i class="ft-maximize"></i></a></li>
                                                                        <li><a data-action="close"><i class="ft-x"></i></a></li>
                                                                    </ul>
                                                                </div>
                                                            </div>
                                                            <div class="card-content collpase show">
                                                                <div class="card-body card-bodyother">
                                                                    <div class="navbar steps">
                                                                        <div class="navbar-inner w-100">
                                                                            <ul class="row-fluid nav nav-pills">
                                                                                <li class="col-sm-3 done">
                                                                                    <a href="#tab1" data-toggle="tab" class="step active">
                                                                                        <span class="number">1</span>
                                                                                        <span class="desc"><i class="icon-ok"></i>Step 1</span>
                                                                                    </a>
                                                                                </li>
                                                                                <li class="col-sm-3  active">
                                                                                    <a href="#tab2" data-toggle="tab" class="step">
                                                                                        <span class="number">2</span>
                                                                                        <span class="desc"><i class="icon-ok"></i>Step 2</span>
                                                                                    </a>
                                                                                </li>
                                                                                <li class="col-sm-3  ">
                                                                                    <a href="#tab2" data-toggle="tab" class="step">
                                                                                        <span class="number">3</span>
                                                                                        <span class="desc"><i class="icon-ok"></i>Step 3</span>
                                                                                    </a>
                                                                                </li>

                                                                                <li class="col-sm-3 ">
                                                                                    <a href="#tab3" data-toggle="tab" class="step">
                                                                                        <span class="number">4</span>
                                                                                        <span class="desc"><i class="icon-ok"></i>Final Step</span>
                                                                                    </a>
                                                                                </li>
                                                                            </ul>
                                                                        </div>
                                                                    </div>

                                                                    <div id="bar" class="progress progress-striped">
                                                                        <div class="bar progress-bar bg-primary bar progress-bar-striped" style="width: 50%;">
                                                                            50%
                                                                        </div>
                                                                    </div>
                                                                </div>
                                                            </div>
                                                        </div>
                                                    </div>

                                                    <div class="tab-content col-xl-12 col-lg-12">
                                                        <div id="errorDiv_Step1"></div>
                                                        <div id="div_msg" runat="server">
                                                        </div>
                                                        <div id="div_error" runat="server">
                                                        </div>

                                                        <div id="errorDiv_Step2"></div>
                                                        <div class="tab-pane active" id="tab2">

                                                            <div class="row match-height">
                                                                <div class="col-xl-12 col-lg-12" id="Div_Sponsor_details" runat="server">
                                                                    <div class="card">
                                                                        <div class="card-header">
                                                                            <h4 class="card-title" id="headername" runat="server">Introducer Details </h4>
                                                                            <a class="heading-elements-toggle"><i class="la la-ellipsis-v font-medium-3"></i></a>
                                                                            <div class="heading-elements">
                                                                                <ul class="list-inline mb-0">
                                                                                    <li><a data-action="collapse"><i class="ft-minus"></i></a></li>
                                                                                    <li><a data-action="reload"><i class="ft-rotate-cw"></i></a></li>
                                                                                    <li><a data-action="expand"><i class="ft-maximize"></i></a></li>
                                                                                    <li><a data-action="close"><i class="ft-x"></i></a></li>
                                                                                </ul>
                                                                            </div>
                                                                        </div>
                                                                        <div class="card-content collpase show">
                                                                            <div class="card-body card-bodyother pt-0">
                                                                                <div class="row">
                                                                                    <div class="col-sm-12">
                                                                                        <div class="row">
                                                                                    <div class="form-group col-sm-6" id="div_user" runat="server">
                                                                                        <!--Border Color-->
                                                                                        <label class="control-label" id="lbl_user" runat="server"><span class="text-error" runat="server" visible="false" id="Span1">*</span></label><div class="input-icon">

                                                                                            <!--Icon put within Textbox-->
                                                                                            <%--   <i class="icon-envelope"></i>--%>
                                                                                            <input class="form-control" id="Susername" type="text" disabled="disabled" runat="server" />
                                                                                        </div>
                                                                                    </div>


                                                                                    <!-- <div class="span6">-->
                                                                                    <div class="form-group col-sm-6" id="div_sponsorusername" runat="server">
                                                                                        <!--Border Color-->
                                                                                        <label class="control-label" id="lblsponsor_username" runat="server">
                                                                                            <span class="text-error" runat="server" visible="false" id="Span8">*</span></label><div class="input-icon">

                                                                                            <!--Icon put within Textbox-->
                                                                                            <%--   <i class="icon-envelope"></i>--%>
                                                                                            <input class="form-control" id="Sname" type="text" disabled="disabled" runat="server" />
                                                                                        </div>
                                                                                    </div>
                                                                                            </div>
                                                                                    <!-- </div>-->

                                                                                    <!-- <div class="span6">-->
                                                                                    <div class="form-group mb-2 col-sm-4 " id="div_placement" runat="server">
                                                                                        <!--Border Color-->
                                                                                        <label class="control-label" id="lbl_placement" runat="server">Placement ON<span class="text-error" runat="server" visible="false" id="Span9">*</span></label>
                                                                                        <div class="input-icon">
                                                                                            <!--Icon put within Textbox-->
                                                                                            <%--   <i class="icon-envelope"></i>--%>
                                                                                            <input class="form-control" id="Sside" type="text" disabled="disabled" runat="server" />
                                                                                        </div>
                                                                                    </div>
                                                                                    </div>
                                                                                    <div class="col-sm-6 hidden">
                                                                                     <div class="form-group mb-2">
                                                                                        <!--Border Color-->
                                                                                        <label class="control-label">Username<span class="text-error" runat="server" visible="false" id="Span5">*</span></label><div class="input-icon">

                                                                                            <!--Icon put within Textbox-->
                                                                                            <%--   <i class="icon-envelope"></i>--%>
                                                                                            <input class="form-control" id="Pusername" type="text" disabled="disabled" runat="server" />
                                                                                        </div>
                                                                                    </div>
                                                                                        <div class="form-group mb-2">
                                                                                        <!--Border Color-->
                                                                                        <label class="control-label">Name<span class="text-error" runat="server" visible="false" id="Span6">*</span></label><div class="input-icon">

                                                                                            <!--Icon put within Textbox-->
                                                                                            <%--   <i class="icon-envelope"></i>--%>
                                                                                            <input class="form-control" id="Parentname" type="text" disabled="disabled" runat="server" />
                                                                                        </div>
                                                                                    </div>
                                                                                    </div>
                                                                                    </div>
                                                                            </div>
                                                                        </div>
                                                                    </div>
                                                                </div>

                                                                <div class="col-xl-6 col-lg-6 hidden">
                                                                    <div class="card">
                                                                        <div class="card-header">
                                                                            <h4 class="card-title">Placement Details</h4>
                                                                            <a class="heading-elements-toggle"><i class="la la-ellipsis-v font-medium-3"></i></a>
                                                                            <div class="heading-elements">
                                                                                <ul class="list-inline mb-0">
                                                                                    <li><a data-action="collapse"><i class="ft-minus"></i></a></li>
                                                                                    <li><a data-action="reload"><i class="ft-rotate-cw"></i></a></li>
                                                                                    <li><a data-action="expand"><i class="ft-maximize"></i></a></li>
                                                                                    <li><a data-action="close"><i class="ft-x"></i></a></li>
                                                                                </ul>
                                                                            </div>
                                                                        </div>
                                                                        <div class="card-content collpase show">
                                                                            <div class="card-body card-bodyother pt-0">

                                                                                <div class="span6">
                                                                                   
                                                                                </div>

                                                                                <div class="span6">
                                                                                    
                                                                                </div>

                                                                                <div class="span6 hidden">
                                                                                    <div class="form-group mb-2">
                                                                                        <!--Border Color-->
                                                                                        <label class="control-label">Group<span class="text-error" runat="server" visible="false" id="Span7">*</span></label><div class="input-icon">

                                                                                            <!--Icon put within Textbox-->
                                                                                            <%--   <i class="icon-envelope"></i>--%>
                                                                                            <input class="form-control" id="ParentSide" type="text" disabled="disabled" runat="server" />
                                                                                        </div>
                                                                                    </div>
                                                                                </div>
                                                                            </div>
                                                                        </div>
                                                                    </div>
                                                                </div>


                                                                <div class="col-xl-6 col-lg-6" id="Div_personal_details" runat="server">
                                                                    <div class="card">
                                                                        <div class="card-header">
                                                                            <h4 class="card-title" id="personal_header" runat="server">Personal Details </h4>
                                                                            <a class="heading-elements-toggle"><i class="la la-ellipsis-v font-medium-3"></i></a>
                                                                            <div class="heading-elements">
                                                                                <ul class="list-inline mb-0">
                                                                                    <li><a data-action="collapse"><i class="ft-minus"></i></a></li>
                                                                                    <li><a data-action="reload"><i class="ft-rotate-cw"></i></a></li>
                                                                                    <li><a data-action="expand"><i class="ft-maximize"></i></a></li>
                                                                                    <li><a data-action="close"><i class="ft-x"></i></a></li>
                                                                                </ul>
                                                                            </div>
                                                                        </div>
                                                                        <div class="card-content collpase show">
                                                                            <div class="card-body card-bodyother pt-0">

                                                                                <div class="span6">

                                                                                    <div class="row">
                                                                                        <div class="form-group mb-2 col-sm-6" style="display: none">
                                                                                            <label>Join as<span class="text-error">*</span></label>

                                                                                            <asp:DropDownList ID="ddlmembertype" TabIndex="1" AutoPostBack="true" runat="server" CssClass="form-control"
                                                                                                data-placement="right" data-original-title="Select Gender"
                                                                                                OnSelectedIndexChanged="ddlmembertype_SelectedIndexChanged">

                                                                                                <asp:ListItem Value="1">Individual</asp:ListItem>
                                                                                                <asp:ListItem Value="2">Company</asp:ListItem>
                                                                                            </asp:DropDownList>
                                                                                        </div>
                                                                                        <div id="div1_email" runat="server" class="form-group mb-2 col-sm-6" style="color: red;">
                                                                                            <!--Border Color-->
                                                                                            <label class="control-label" id="lbl_email_address" runat="server">Email</label>&nbsp
                                                                                            <div class="input-icon">

                                                                                                <!--Icon put within Textbox-->
                                                                                                <%--   <i class="icon-envelope"></i>--%>
                                                                                                <input class="form-control" id="txtemail" autocomplete="off" tabindex="1" onkeyup="EmailValidate();" type="text" placeholder="Email Address" runat="server">
                                                                                                <span id="span1_email" data-original-title="please write a valid Last Name">
                                                                                                    <!--Tooltip-->
                                                                                                    <i id="i1_email"></i>
                                                                                                    <!--Icon-->
                                                                                            </div>
                                                                                        </div>
                                                                                        <div class="form-group mb-2 col-sm-6 hidden">
                                                                                            <label>Package <span class="text-error">*</span></label>

                                                                                            <asp:DropDownList ID="ddlpackage" runat="server" CssClass="form-control" data-placement="right" data-original-title="Select package" tabindex="2">
                                                                                                <%--<asp:ListItem Value="0"> Select Package </asp:ListItem>--%>
                                                                                            </asp:DropDownList>
                                                                                            
                                                                                        </div>                                                                                   
                                                                                        <div id="div1_pan" runat="server" class="form-group mb-2 col-sm-6" style="color: red;">
                                                                                                <!--Border Color-->
                                                                                                <label id="lab_pan_NO" runat="server">
                                                                                                    PAN No.</label>

                                                                                            <!--Icon put within Textbox-->
                                                                                                <input class="form-control" id="txtPAN" tabindex="1" onkeyup="ValidatePAN(this);" type="text" placeholder="PAN No." runat="server" />
                                                                                                <span id="span1_pan" data-original-title="please write a valid PAN No">
                                                                                                    <!--Tooltip-->
                                                                                                    <i id="i1_pan"></i>
                                                                                                    <!--Icon-->
                                                                                                </span>
                                                                                            </div>
                                                                                    </div>

                                                                                    <div class="row">
                                                                                        <div id="div_border_fname" runat="server" class="form-group mb-2 col-sm-6" style="color: red;">
                                                                                            <!--Border Color-->
                                                                                            <label>
                                                                                                <asp:Label runat="server" ID="lblfname" tabndex="3" CssClass=""></asp:Label></label>&nbsp*

                                                                                            <!--Icon put within Textbox-->
                                                                                            <div class="col-sm-12">
                                                                                                <div class="row border-dha">

                                                                                                    <asp:DropDownList ID="ddltitle" runat="server" class="form-control col-sm-3" tabndex="2" data-placement="right" data-original-title="Select Title">
                                                                                                        <asp:ListItem Value="Mr.">Mr.</asp:ListItem>
                                                                                                        <asp:ListItem Value="Mrs.">Mrs.</asp:ListItem>
                                                                                                        <asp:ListItem Value="Ms.">Ms.</asp:ListItem>
                                                                                                        <asp:ListItem Value="Proff.">Proff.</asp:ListItem>
                                                                                                        <asp:ListItem Value="Dr.">Dr.</asp:ListItem>
                                                                                                        <asp:ListItem Value="M/s.">M/s.</asp:ListItem>
                                                                                                        <asp:ListItem Value="Other">Other</asp:ListItem>
                                                                                                    </asp:DropDownList>
                                                                                                    <script>
                                                                                                        $("#ddltitle").change(function () {
                                                                                                            var SelectVal = $('#<%= ddltitle.ClientID %>').val();
                                                                                                            if (SelectVal == "M/s.") {
                                                                                                                $('#<%= ddlgender.ClientID %>').val(2);
                                                                                                                $('#<%= ddlgender.ClientID %>').attr("disabled", "disabled");
                                                                                                                $('#fhnameCaption1').addClass('control-label hidden');
                                                                                                                $('#fhnameCaption2').addClass('control-label');
                                                                                                            }
                                                                                                            else {
                                                                                                                $('#<%= ddlgender.ClientID %>').val('NULL');
                                                                                                                $('#<%= ddlgender.ClientID %>').removeAttr("disabled");
                                                                                                                $('#fhnameCaption1').addClass('control-label');
                                                                                                                $('#fhnameCaption2').addClass('control-label hidden');
                                                                                                            }
                                                                                                        });
                                                                                                    </script>

                                                                                                    <asp:TextBox ID="txtfname" CssClass="form-control col-sm-9" runat="server" TabIndex="4" onkeypress="return onlyAlphabet(event);" onkeyup="fnameValidate();" data-placement="right" placeholder="First Name" data-original-title="Enter First Name"></asp:TextBox>
                                                                                                    <span id="span_id_fname" data-original-title="please write a valid First Name">
                                                                                                        <!--Tooltip-->
                                                                                                        <i id="icon_id_fname"></i>
                                                                                                        <!--Icon-->
                                                                                                    </span>
                                                                                                </div>
                                                                                            </div>
                                                                                        </div>
                                                                                        <div id="div1" runat="server" class="form-group mb-2  col-sm-6 hidden" style="color: red;">
                                                                                            <!--Border Color-->
                                                                                            <label class="control-label" id="Label1" runat="server">Middle</label>

                                                                                            <!--Icon put within Textbox-->
                                                                                            <asp:TextBox ID="txtMname" CssClass="form-control" TabIndex="5" runat="server" onkeypress="return onlyAlphabet(event);" data-placement="right" onkeyup="lnameValidate();" placeholder="Middle Name" data-original-title="Enter Middle Name"></asp:TextBox>
                                                                                            <span id="span_id_mname" data-original-title="Please write a valid Middle Name">
                                                                                                <!--Tooltip-->
                                                                                                <i id="icon_id_mname"></i>
                                                                                                <!--Icon-->
                                                                                                </span>
                                                                                        </div>
                                                                                        <div id="div_border_lname" runat="server" class="form-group mb-2  col-sm-6" style="color: red;">
                                                                                        <!--Border Color-->
                                                                                        <label class="control-label" id="lname" runat="server">Last</label>

                                                                                        <!--Icon put within Textbox-->
                                                                                        <asp:TextBox ID="txtlname" CssClass="form-control" TabIndex="5" runat="server" onkeypress="return onlyAlphabet(event);" data-placement="right" onkeyup="lnameValidate();" placeholder="Last Name" data-original-title="Enter Last Name"></asp:TextBox>
                                                                                        <span id="span_id_lname" data-original-title="please write a valid Last Name">
                                                                                            <!--Tooltip-->
                                                                                            <i id="icon_id_lname"></i>
                                                                                            <!--Icon-->
                                                                                    </div>
                                                                                    </div>
                                                                                    
                                                                                    <div class="row hidden">
                                                                                        
                                                                                        <script>
                                                                                                //__________________________________________________ PAN No Validation_______________________________
                                                                                                function ValidatePAN(Obj) {
                                                                                                    var PAN = document.getElementById("txtPAN").value;
                                                                                                    if (PAN.length > 0) {
                                                                                                        if (PAN.length >= 11) {
                                                                                                            $('#div1_pan').removeClass("success").addClass("error");
                                                                                                            $('#span1_pan').removeClass("input-warning tooltips input-success tooltips").addClass("text-error ");
                                                                                                            $('#i1_pan').removeClass("icon-warning-sign icon-ok").addClass("icon-exclamation-sign");
                                                                                                            $('#span1_pan').html("Please Enter  10 Digit Pan No ");
                                                                                                            return false;
                                                                                                        }
                                                                                                        else {

                                                                                                            if (Obj == null) Obj = window.event.srcElement;
                                                                                                            if (Obj.value != "") {
                                                                                                                ObjVal = Obj.value;
                                                                                                                var panPat = /^([a-zA-Z]{5})(\d{4})([a-zA-Z]{1})$/;
                                                                                                                var code = /([C,P,H,F,A,T,B,L,J,G])/;
                                                                                                                var code_chk = ObjVal.substring(3, 4).toUpperCase();

                                                                                                                if (ObjVal.search(panPat) == -1) {
                                                                                                                    $('#div1_pan').removeClass("success").addClass("error");
                                                                                                                    $('#span1_pan').removeClass("input-warning tooltips input-success tooltips").addClass("text-error");
                                                                                                                    $('#i1_pan').removeClass("icon-warning-sign icon-ok").addClass("icon-exclamation-sign");
                                                                                                                    $('#span1_pan').html("Please Enter Valid Pan No ");
                                                                                                                    return false;
                                                                                                                }
                                                                                                                if (code.test(code_chk) == false) {
                                                                                                                    $('#div1_pan').removeClass("success").addClass("error");
                                                                                                                    $('#span1_pan').removeClass("input-warning tooltips input-success tooltips").addClass("text-error");
                                                                                                                    $('#i1_pan').removeClass("icon-warning-sign icon-ok").addClass("icon-exclamation-sign");
                                                                                                                    $('#span1_pan').html("Please Enter Valid Pan No ");
                                                                                                                    return false;
                                                                                                                }
                                                                                                                $('#div1_pan').removeClass("error").addClass("success");
                                                                                                                $('#span1_pan').removeClass("input-error tooltips input-warning tooltips").addClass("input-success tooltips");
                                                                                                                $('#i1_pan').removeClass("icon-warning-sign icon-exclamation-sign").addClass("icon-ok");
                                                                                                                $('#span1_pan').html("");

                                                                                                                return true;
                                                                                                            }

                                                                                                        }
                                                                                                    }
                                                                                                    // else {
                                                                                                    //     $('#div1_pan').addClass("error");
                                                                                                    //     $('#span1_pan').removeClass("input-success tooltips input-error tooltips").addClass("text-error ");
                                                                                                    //     $('#i1_pan').removeClass("icon-exclamation-sign icon-ok").addClass("icon-warning-sign");
                                                                                                    //     $('#span1_pan').html("Please Enter Pan No ");
                                                                                                    // }
                                                                                                }
                                                                                            </script>
                                                                                        
                                                                                    </div>

                                                                                    <div id="div_border_fhname" class="form-group mb-2" style="display: none;">
                                                                                        <!--Border Color-->
                                                                                        <label class="control-label" runat="server" id="fhnameCaption1">Father's/Husband's Name  </label>

                                                                                        <!--Icon put within Textbox-->
                                                                                        <asp:TextBox ID="txtfh" CssClass="form-control" TabIndex="6" onkeypress="return onlyAlphabet(event);" runat="server" data-placement="right" data-original-title="Enter Ftaher or Husband Name"></asp:TextBox>

                                                                                        <span id="span_fh" data-original-title="Please write a valid Father Husband Name">
                                                                                            <!--Tooltip-->
                                                                                            <i id="i_fh"></i>
                                                                                            <!--Icon-->
                                                                                    </div>
                                                                                    <div class="row">
                                                                                        <div class="form-group mb-2 col-sm-6" id="div_gender" runat="server" style="color: red;">
                                                                                            <label class="control-label" id="lbl_gender" runat="server">Select Gender</label>&nbsp*

                                                                                            <asp:DropDownList ID="ddlgender" onchange="genderValidation();" runat="server" CssClass="form-control" TabIndex="7" data-placement="right" data-original-title="Select Gender">
                                                                                                <asp:ListItem Value="NULL">-- Select Gender --</asp:ListItem>
                                                                                                <asp:ListItem Value="1">Male</asp:ListItem>
                                                                                                <asp:ListItem Value="0">Female</asp:ListItem>
                                                                                                <asp:ListItem Value="2">Association</asp:ListItem>
                                                                                            </asp:DropDownList>
                                                                                            <span id="span_id_gender_error" data-original-title="please Select Gender.">
                                                                                                <!--Tooltip-->
                                                                                                <i id="icon_id_gender"></i>
                                                                                                <!--Icon-->
                                                                                        </div>

                                                                                        <div class="form-group mb-2" style="display: none;">
                                                                                            <label class="control-label">
                                                                                                Date of Birth</label>

                                                                                            <asp:TextBox ID="txtdob" TabIndex="8" CssClass="form-control" data-mask="99/99/9999" placeholder="DD/MM/YYYY"
                                                                                                runat="server" data-placement="right" data-original-title="Enter DOB Ex- DD/MM/YYYY"></asp:TextBox>
                                                                                        </div>

                                                                                        <div id="div1_mo" runat="server" class="form-group mb-2 col-sm-6" style="color:red;">
                                                                                            <!--Border Color-->
                                                                                            <label class="control-label" id="lb_mobile_No" runat="server">Mobile No</label>&nbsp*
                                                                                            <div class="col-sm-12">
                                                                                                <div class="row border-dha">
                                                                                                    <!--Icon put within Textbox-->
                                                                                                    <asp:DropDownList ID="txtmobilecode" CssClass="form-control col-sm-3" TabIndex="9" Style="padding-left: 7px;" runat="server" data-placement="right" data-original-title="Mobile Country Code"></asp:DropDownList>
                                                                                                    <asp:TextBox ID="txtmobile" data-mask="9999999999" TabIndex="9" onkeypress="return isNumber(event)" MaxLength="10" onkeyup="moValidate();" CssClass="form-control col-sm-9" runat="server" placeholder="Mobile No" data-placement="right" data-original-title="Enter Mobile No"></asp:TextBox>
                                                                                                    <span id="span1_mo" data-original-title="please write a valid Mobile No.">
                                                                                                        <!--Tooltip-->
                                                                                                        <i id="i1_mo"></i>
                                                                                                        <!--Icon-->
                                                                                                </div>
                                                                                            </div>
                                                                                        </div>

                                                                                    </div>

                                                                                </div>
                                                                            </div>
                                                                        </div>
                                                                    </div>
                                                                </div>
                                                                <div class="col-xl-6 col-lg-6" id="Div_login_form" runat="server">
                                                                    <div class="card">
                                                                        <div class="card-header">
                                                                            <h4 class="card-title" id="login_header" runat="server">Login </h4>
                                                                            <a class="heading-elements-toggle"><i class="la la-ellipsis-v font-medium-3"></i></a>
                                                                            <div class="heading-elements">
                                                                                <ul class="list-inline mb-0">
                                                                                    <li><a data-action="collapse"><i class="ft-minus"></i></a></li>
                                                                                    <li><a data-action="reload"><i class="ft-rotate-cw"></i></a></li>
                                                                                    <li><a data-action="expand"><i class="ft-maximize"></i></a></li>
                                                                                    <li><a data-action="close"><i class="ft-x"></i></a></li>
                                                                                </ul>
                                                                            </div>
                                                                        </div>
                                                                        <div class="card-content collpase show">
                                                                            <div class="card-body card-bodyother pt-0">

                                                                                <div class="span6">
																					<div class="row">				
                                                                                    <div id="div1_username" class="form-group mb-2 col-sm-12" style="color:red;">
                                                                                        <!--Border Color-->
                                                                                        <label class="control-label" id="lbl_usernamelogin" runat="server">Username </label>
                                                                                        &nbsp*

                                                                                        <!--Icon put within Textbox-->
                                                                                        <asp:TextBox ID="txt_sponsor_username" MaxLength="30" TabIndex="9" CssClass="form-control" runat="server" data-placement="right" onkeyup="NewCheckusernameaAvailbilty();" data-original-title="Enter username" placeholder="User Name"></asp:TextBox>
                                                                                        <span id="span1_username" data-original-title="please write a valid Username">
                                                                                            <!--Tooltip-->
                                                                                            <i id="i1_username"></i>
                                                                                            <!--Icon--></span>
                                                                                    </div></div>


                                                                                    <div class="row">
                                                                                        <div id="div1_pass" class="form-group mb-2 col-sm-6" style="color:red;">
                                                                                            <!--Border Color-->
                                                                                            <label class="control-label" id="lbl_password" runat="server">Pass</label>&nbsp*

                                                                                            <!--Icon put within Textbox-->
                                                                                            <asp:TextBox ID="txtpassword" onkeyup="ValidationPassword();" TabIndex="10" TextMode="Password" ViewStateMode="Enabled" EnableViewState="true" CssClass="form-control" runat="server" data-placement="right" data-original-title="Enter password"></asp:TextBox>
                                                                                            <span id="span1_pass" data-original-title="please write a valid Username">
                                                                                                <!--Tooltip-->
                                                                                                <i id="i1_pass"></i>
                                                                                                <!--Icon-->
                                                                                        </div>

                                                                                        <div id="div1_re" class="form-group mb-2 col-sm-6" style="color:red;">
                                                                                            <!--Border Color-->
                                                                                            <label class="control-label" id="lbl_repass" runat="server">Confirm   </label>&nbsp*

                                                                                            <!--Icon put within Textbox-->
                                                                                            <asp:TextBox ID="txtrepassword" onkeyup="ValidationRepassword();" TabIndex="11" CssClass="form-control" ViewStateMode="Enabled" EnableViewState="true" TextMode="Password" runat="server" data-placement="right" data-original-title="Enter Re-Password"></asp:TextBox>
                                                                                            <span id="span1_re" data-original-title="please write a valid Username">
                                                                                                <!--Tooltip-->
                                                                                                <i id="i1_re"></i>
                                                                                                <!--Icon-->
                                                                                        </div>
                                                                                    </div>


                                                                                    <div class="row">
                                                                                        <div class="form-group mb-2 col-sm-6" id="div4" style="color:red;">
                                                                                            <label class="control-label" id="lbl_security" runat="server">Security Pin </label>&nbsp*

                                                                                            <asp:TextBox ID="txttransactioncode" TabIndex="12" onkeyup="validationSecuritypin();" TextMode="Password" ViewStateMode="Enabled" CssClass="form-control" runat="server" data-placement="right" data-original-title="Enter Transaction Security Pin"></asp:TextBox>
                                                                                            <span id="span4">
                                                                                                <!--Tooltip-->
                                                                                                <i id="i4"></i>
                                                                                                <!--Icon-->
                                                                                        </div>

                                                                                        <div id="div2" class="form-group mb-2 col-sm-6" style="color:red;">
                                                                                            <!--Border Color-->
                                                                                            <label class="control-label" id="lbl_confirmsecurity" runat="server">Confirm   </label>
                                                                                            &nbsp*

                                                                                            <!--Icon put within Textbox-->
                                                                                            <asp:TextBox ID="txtrepin" onkeyup="ValidationSecurityRepin();" TabIndex="12" CssClass="form-control" ViewStateMode="Enabled" EnableViewState="true" TextMode="Password" runat="server" data-placement="right" data-original-title="Enter Re-Transaction Security Pin"></asp:TextBox>
                                                                                            <span id="spanpin">
                                                                                                <!--Tooltip-->
                                                                                                <i id="ipin"></i>
                                                                                                <!--Icon-->
                                                                                        </div>
                                                                                    </div>

                                                                                    <div class="form-group mb-2" style="display: none">
                                                                                        <label class="control-label">Security Question <span class="text-error">*</span></label>

                                                                                        <asp:DropDownList ID="ddlquestion" runat="server" CssClass="form-control" TabIndex="25" data-placement="right" data-original-title="Select Question">
                                                                                            <asp:ListItem Value="0"> Select Question </asp:ListItem>
                                                                                        </asp:DropDownList>
                                                                                        <ajax:CascadingDropDown ID="CascadingDropDown3" runat="server" TargetControlID="ddlquestion" PromptText="  Select Question  " Category="Question" LoadingText="Loading Question...." ServiceMethod="ddlquestionServices"></ajax:CascadingDropDown>
                                                                                    </div>

                                                                                    <div class="form-group mb-2" style="display: none">
                                                                                        <label class="control-label">Answer <span class="text-error">*</span></label>

                                                                                        <asp:TextBox ID="txtanswer" TabIndex="26" CssClass="form-control" runat="server" data-placement="right" data-original-title="Enter Answer" Text=""></asp:TextBox>
                                                                                    </div>
                                                                                </div>
                                                                            </div>
                                                                        </div>
                                                                    </div>
                                                                </div>

                                                                <div class="col-xl-12 col-lg-12">
                                                                    <div class="card">
                                                                        <div class="card-header">
                                                                            <h4 class="card-title">Address Details</h4>
                                                                            <a class="heading-elements-toggle"><i class="la la-ellipsis-v font-medium-3"></i></a>
                                                                            <div class="heading-elements">
                                                                                <ul class="list-inline mb-0">
                                                                                    <li><a data-action="collapse"><i class="ft-minus"></i></a></li>
                                                                                    <li><a data-action="reload"><i class="ft-rotate-cw"></i></a></li>
                                                                                    <li><a data-action="expand"><i class="ft-maximize"></i></a></li>
                                                                                    <li><a data-action="close"><i class="ft-x"></i></a></li>
                                                                                </ul>
                                                                            </div>
                                                                        </div>
                                                                        <div class="card-content collpase show">
                                                                            <div class="card-body card-bodyother pt-0">

                                                                                <div class="span6">
                                                                                    <div class="row">
                                                                                        <div class="col-md-6">
                                                                                        <div class="form-group mb-2">
                                                                                            <label class="control-label">Select Country<span class="text-error">*</span></label>

                                                                                            <asp:DropDownList ID="ddlcountry" runat="server" AutoPostBack="true" CssClass="form-control" data-placement="right" data-original-title="Select Country" TabIndex="13"></asp:DropDownList>
                                                                                            <ajax:CascadingDropDown ID="CascadingDropDown4" runat="server" TargetControlID="ddlcountry" SelectedValue="96" PromptText="  Select Country  " Category="Country" LoadingText="Loading Country...." ServiceMethod="ddlcountryServices"></ajax:CascadingDropDown>
                                                                                        </div>

                                                                                      </div>
                                                                                          <div class="col-md-6">
                                                                                              <div id="divState" runat="server" class="form-group mb-2">
                                                                                        <label class="control-label">Select State<span class="text-error">*</span></label>
                                                                                        <%-- <asp:TextBox ID="statesname"  TabIndex="13" CssClass="form-control" runat="server" data-placement="right" data-original-title="Enter State"  placeholder="Please Enter State name"></asp:TextBox>--%>
                                                                                        <asp:DropDownList ID="ddlstate" runat="server" CssClass="form-control" data-placement="right" data-original-title="Select Sate" TabIndex="13">
                                                                                        </asp:DropDownList>
                                                                                        <ajax:CascadingDropDown ID="CascadingDropDown1" runat="server" ParentControlID="ddlcountry" TargetControlID="ddlstate" PromptText="  Select State  " Category="State" LoadingText="Loading State...." ServiceMethod="ddlState2"></ajax:CascadingDropDown>
                                                                                    </div>

                                                                                          </div>
                                                                                    </div>
                                                                                    

                                                                                    
                                                                                    <div id="divDistrict" runat="server" class="form-group mb-2" style="display: none;">
                                                                                        <label class="control-label">Enter District</label>
                                                                                        <asp:TextBox ID="distname" TabIndex="14" CssClass="form-control" runat="server" data-placement="right" data-original-title="Enter District" placeholder="Please Enter District name"></asp:TextBox>
                                                                                        <%-- <asp:DropDownList ID="ddlDsistrict" runat="server" CssClass="form-control" data-placement="right" data-original-title="Select District" TabIndex="14">
                                                                                        </asp:DropDownList>
                                                                                        <ajax:CascadingDropDown ID="CascadingDropDown5" runat="server"
                                                                                            TargetControlID="ddlDsistrict" ParentControlID="ddlstate" PromptText="  Select District  "
                                                                                            Category="District" LoadingText="Loading District...." ServiceMethod="ddlDistrict">
                                                                                        </ajax:CascadingDropDown>--%>
                                                                                    </div>

                                                                                    <div class="row">
                                                                                        <div class="col-md-6">

                                                                                    <div runat="server" id="divddlCity" class="form-group mb-2">
                                                                                        <label class="control-label">Enter City</label>
                                                                                        <asp:TextBox ID="txtCityName" TabIndex="15" CssClass="form-control" runat="server" data-placement="right" data-original-title="Enter City" placeholder="Please Enter City name"></asp:TextBox>
                                                                                        <%--<asp:DropDownList ID="ddlcity" runat="server" CssClass="form-control" data-placement="right" data-original-title="Select City" TabIndex="15">
                                                                                        </asp:DropDownList>
                                                                                        <ajax:CascadingDropDown ID="CascadingDropDown2" runat="server"
                                                                                            TargetControlID="ddlcity" ParentControlID="ddlDsistrict" PromptText="  Select City  "
                                                                                            Category="City" LoadingText="loading City...." ServiceMethod="ddlCity2">
                                                                                        </ajax:CascadingDropDown>--%>
                                                                                    </div>
                                                                                            </div>
                                                                                        
                                                                                        <div class="col-md-6">
                                                                                    <div class="control-group" runat="server" id="divEnterCity" style="float: left; width: 500px;" visible="false">
                                                                                        <label class="control-label">Enter City<span class="text-error">*</span></label>
                                                                                        <div class="controls input-icon">
                                                                                            <!--Icon put within Textbox-->
                                                                                            <asp:TextBox ID="txtCityName1" Style="margin-top: -1px; margin-bottom: 13px;" TabIndex="18" placeholder="Enter City Name" CssClass="span10   tooltips" runat="server" data-placement="right" data-original-title="Enter City Name"></asp:TextBox>

                                                                                            <span id="span1_city" data-original-title="please enter city name">
                                                                                                <!--Tooltip-->
                                                                                                <i id="i1_city"></i>
                                                                                                <!--Icon-->
                                                                                        </div>
                                                                                    </div>

                                                                                    <%-- <script>
                                                                                        $("#ddlcity").change(function () {
                                                                                            var PinCtid = $("#<%=ddlcity.ClientID%>").val();
                                                                                            FillPinCodeCityWise(PinCtid);

                                                                                        });

                                                                                        function FillPinCodeCityWise(PinCtid) {

                                                                                            $.ajax({
                                                                                                type: "POST",
                                                                                                url: "BOA/getdata.asmx/GetPicCodeCityWise",
                                                                                                data: "{ PinCtid:'" + PinCtid + "' }",
                                                                                                contentType: "application/json; charset=utf-8",
                                                                                                dataType: "json",
                                                                                                success: FillPinCodeSuccess,
                                                                                                error: function (xhr, status, error) {

                                                                                                }

                                                                                            });
                                                                                        }
                                                                                        function FillPinCodeSuccess(PicodeRes) {

                                                                                            var jsonData = PicodeRes.d;
                                                                                            $("#<%=txtpincode.ClientID%>").val(jsonData);

                                                                                                }
                                                                                    </script>--%>

                                                                                    <div id="div1_address" class="form-group mb-2">
                                                                                        <!--Border Color-->
                                                                                        <label class="control-label">Address <span class="text-error">*</span></label>

                                                                                        <!--Icon put within Textbox-->
                                                                                        <asp:TextBox ID="txtaddress" onkeyup="AddressValidate();" TextMode="MultiLine" TabIndex="16" CssClass="form-control" runat="server" data-placement="right" data-original-title="Enter Address" Rows="1" placeholder="Please Enter minimum 10 characters"></asp:TextBox>
                                                                                        <span id="span1_address" data-original-title="please write a valid Addrress">
                                                                                            <!--Tooltip-->
                                                                                            <i id="i1_address"></i>
                                                                                            <!--Icon-->
                                                                                    </div>
                                                                                    </div>
                                                                                        </div>
                                                                                    <div id="div1_landmark" class="form-group mb-2" style="display: none">
                                                                                        <!--Border Color-->
                                                                                        <label class="control-label">Landmark <span class="text-error">*</span></label>

                                                                                        <!--Icon put within Textbox-->
                                                                                        <asp:TextBox ID="txtlandmark" onkeyup="LandMarkValidate();" TabIndex="17" CssClass="form-control" runat="server" data-placement="right" data-original-title="Enter Landmark"></asp:TextBox>
                                                                                        <span id="span1_landmark" data-original-title="please write a valid LandMark">
                                                                                            <!--Tooltip-->
                                                                                            <i id="i1_landmark"></i>
                                                                                    </div>
                                                                                    <div class="row">
                                                                                        <div class="col-md-6">
                                                                                    <div id="div_posatl1" runat="server" class="form-group mb-2">
                                                                                        <!--Border Color-->
                                                                                        <label class="control-label">ZIP Code <span class="text-error">*</span></label>

                                                                                        <!--Icon put within Textbox-->
                                                                                        <asp:TextBox ID="txtpostal" data-mask="999999" MaxLength="10" TabIndex="18" placeholder="Enter Postal Code" CssClass="form-control" runat="server" data-placement="right" data-original-title="Enter Pincode"></asp:TextBox>
                                                                                        <span id="span1_postal" data-original-title="please write a valid Pin">
                                                                                            <!--Tooltip-->
                                                                                            <i id="i1_postal"></i>
                                                                                            <!--Icon-->
                                                                                    </div>
                                                                                            </div>
                                                                                        </div>
                                                                                    <div id="div1_pin" runat="server" class="form-group mb-2"  style="display: none">
                                                                                        <!--Border Color-->
                                                                                        <label class="control-label">Zip Code </label>

                                                                                        <!--Icon put within Textbox-->
                                                                                        <asp:TextBox ID="txtpincode" data-mask="999999" MaxLength="6" onkeypress="return isNumber(event)" onkeyup="PinValidate();" TabIndex="18" placeholder="Enter 6 digit" CssClass="form-control" runat="server" data-placement="right" data-original-title="Enter Pincode"></asp:TextBox>
                                                                                        <span id="span1_pin" data-original-title="please write a valid Pin">
                                                                                            <!--Tooltip-->
                                                                                            <i id="i1_pin"></i>
                                                                                            <!--Icon-->
                                                                                    </div>

                                                                                    <div id="div5" runat="server" class="form-group mb-2" style="display: none">
                                                                                        <!--Border Color-->
                                                                                        <label class="control-label">
                                                                                            Nominee Name
                                                                                        </label>
                                                                                        <%--   <i class="icon-envelope"></i>--%>
                                                                                        <input class="form-control" id="txtnomnieename" onkeypress="return onlyAlphabet(event);" tabindex="19" type="text" placeholder="Nominee Name" runat="server">
                                                                                        <span id="span2" data-original-title="please write a Nominee Name.">
                                                                                            <!--Tooltip-->
                                                                                            <i id="i2"></i>
                                                                                            <!--Icon-->
                                                                                    </div>

                                                                                    <div id="div6" runat="server" class="form-group mb-2" style="display: none">
                                                                                        <!--Border Color-->
                                                                                        <label>
                                                                                            Nominee Relation</label>

                                                                                        <!--Icon put within Textbox-->
                                                                                        <%--   <i class="icon-envelope"></i>--%>
                                                                                        <input class="form-control" id="txtnomnieeRelation" onkeypress="return onlyAlphabet(event);" tabindex="20" type="text" placeholder="Nominee Relation" runat="server">
                                                                                        <span id="span3" data-original-title="please write a Nominee Relation.">
                                                                                            <!--Tooltip-->
                                                                                            <i id="i3"></i>
                                                                                            <!--Icon-->
                                                                                    </div>
                                                                                </div>
                                                                            </div>
                                                                        </div>
                                                                    </div>
                                                                </div>



                                                                <div class="col-xl-6 col-lg-6 hidden">
                                                                    <div class="card">
                                                                        <div class="card-header">
                                                                            <h4 class="card-title">Bank Details & Card Details</h4>
                                                                            <a class="heading-elements-toggle"><i class="la la-ellipsis-v font-medium-3"></i></a>
                                                                            <div class="heading-elements">
                                                                                <ul class="list-inline mb-0">
                                                                                    <li><a data-action="collapse"><i class="ft-minus"></i></a></li>
                                                                                    <li><a data-action="reload"><i class="ft-rotate-cw"></i></a></li>
                                                                                    <li><a data-action="expand"><i class="ft-maximize"></i></a></li>
                                                                                    <li><a data-action="close"><i class="ft-x"></i></a></li>
                                                                                </ul>
                                                                            </div>
                                                                        </div>
                                                                        <div class="card-content collpase show">
                                                                            <div class="card-body card-bodyother pt-0">

                                                                                <div class="span6">

                                                                                    <div class="form-group mb-2">
                                                                                        <label class="control-label">Name On Account  </label>

                                                                                        <asp:TextBox ID="txtnoacc" CssClass="form-control" runat="server" TabIndex="27" Enabled="true"></asp:TextBox>
                                                                                    </div>

                                                                                    <div class="form-group mb-2">
                                                                                        <label class="control-label">Bank Name </label>

                                                                                        <asp:DropDownList ID="txtbankname" runat="server" CssClass="form-control" data-placement="right" data-original-title="Select Bank" TabIndex="28">
                                                                                        </asp:DropDownList>
                                                                                        <ajax:CascadingDropDown ID="CascadingDropDown6" runat="server"
                                                                                            TargetControlID="txtbankname" PromptText="Select Bank" Category="bank" LoadingText="loading bank...." ServiceMethod="ddlbanks">
                                                                                        </ajax:CascadingDropDown>
                                                                                    </div>

                                                                                    <div class="form-group mb-2 hidden">
                                                                                        <label class="control-label">Branch Code</label>

                                                                                        <asp:TextBox ID="txtbranchcode" Text="0" CssClass="form-control" runat="server" TabIndex="29" data-placement="right" data-original-title="Enter Branch Code"></asp:TextBox>
                                                                                    </div>

                                                                                    <div class="form-group mb-2">
                                                                                        <label class="control-label">IFSC Code</label>

                                                                                        <asp:TextBox ID="txtifsccode" CssClass="form-control" runat="server" data-placement="right" TabIndex="30" data-original-title="Enter IFSC Code"></asp:TextBox>
                                                                                    </div>

                                                                                    <div class="form-group mb-2">
                                                                                        <label class="control-label">Account Number</label>

                                                                                        <asp:TextBox ID="txtaccountno" CssClass="form-control" runat="server" TabIndex="31" data-placement="right" data-original-title="Enter Account Number"></asp:TextBox>
                                                                                    </div>

                                                                                    <div class="form-group mb-2">
                                                                                        <label class="control-label">Bank Address</label>

                                                                                        <asp:TextBox ID="txtbankaddress" CssClass="form-control" runat="server" TabIndex="32" data-placement="right" data-original-title="Enter Bank Address"></asp:TextBox>
                                                                                    </div>

                                                                                    <div class="form-group mb-2 hidden">
                                                                                        <label class="control-label">Card No</label>

                                                                                        <asp:TextBox ID="txtcardno" Text="0" CssClass="form-control" runat="server" TabIndex="33" data-placement="right" data-original-title="Enter Card No."></asp:TextBox>
                                                                                    </div>

                                                                                    <div class="form-group mb-2 hidden">
                                                                                        <label class="control-label">Card Name</label>

                                                                                        <asp:TextBox ID="txtcardname" Text="0" CssClass="form-control" runat="server" data-placement="right" data-original-title="Enter name Of Card"></asp:TextBox>
                                                                                    </div>

                                                                                    <div class="form-group mb-2 hidden">
                                                                                        <label class="control-label">valid To</label>

                                                                                        <asp:TextBox ID="txtvalidto" Text="0" CssClass="form-control" data-mask="99/9999" placeholder="MM/YYYY" runat="server" data-placement="right" data-original-title="Enter Valid Date"></asp:TextBox>
                                                                                    </div>

                                                                                    <div class="form-group mb-2 hidden">
                                                                                        <label class="control-label">CVV No.</label>

                                                                                        <asp:TextBox ID="txtcvv" Text="0" CssClass="form-control" runat="server" data-placement="right" data-original-title="Enter CVV No."></asp:TextBox>
                                                                                    </div>
                                                                                </div>
                                                                            </div>
                                                                        </div>
                                                                    </div>
                                                                </div>
                                                            </div>
                                                            <div id="errorDiv_Step3"></div>
                                                        </div>
                                                    </div>
                                                </div>

                                                <div class="form-actionas center">

                                                    <div class="card p-3 center">
                                                        <div class="col-sm-12 text-center">

                                                            <button id="Cancel_Button" class="btn btn-success" runat="server" tabindex="33" onserverclick="Submit_Click"><i class="icon-ok icon-white"></i>Submit</button>
                                                            <button class="btn btn-danger" id="Reset_Button" runat="server" onserverclick="Reset_ButtonClick" type="reset" tabindex="34"><i class="icon-remove icon-white"></i>Reset</button>
                                                            <button class="btn btn-inverse" id="Update_Button" runat="server" onserverclick="Update_Click" tabindex="35"><i class="icon-refresh icon-white"></i>Back</button>
                                                            <button type="button" id="Submit_Button" class="btn btn-info" runat="server" onserverclick="Cancel_Click" tabindex="36">
                                                                <i class="icon-ban-circle icon-white"></i>Cancel</button>
                                                            <%--<button type="button" id="Submit_Button" class="btn btn-success"  runat="server" onserverclick="Submit_Click" ><i class="icon-ok icon-white"></i> Submit</button>--%>
                                                        </div>
                                                        <div class="span6 text-left">
                                                            <%--<asp:UpdateProgress ID="UpdateProgress1" AssociatedUpdatePanelID="UpdatePanel1" DisplayAfter="5" runat="server">
                                                                        <ProgressTemplate>
                                                                            <img src="assets/pre-loader/Search%20with%20arrow.gif" />
                                                                        </ProgressTemplate>
                                                                    </asp:UpdateProgress>--%>
                                                        </div>
                                                    </div>
                                                </div>
                                                <asp:HiddenField ID="SopnRegno" runat="server" />
                                                <asp:HiddenField ID="SponsorUsername" runat="server" />
                                                <asp:HiddenField ID="PlacementOn" runat="server" />
                                                <asp:HiddenField ID="EpinNo" runat="server" />
                                                <asp:HiddenField ID="EpinCode" runat="server" />
                                            </div>
                                        </div>
                                    </div>

                                    <%--</ContentTemplate>
                                        </asp:UpdatePanel>--%>
                                </div>
                            </div>
                            <!-- END PAGE -->
                        </div>
                    </div>
                    <!--/ Invoices table -->
                </div>
            </div>
        </div>

        <footer class="footer footer-static footer-light navbar-border navbar-shadow">
            <p class="clearfix blue-grey lighten-2 text-sm-center mb-0 px-2"><span class="d-block d-md-inline-block"><%=DateTime.Now.Year %> &copy; <a class="text-bold-800 grey darken-2" href="" target="_blank"><%=Application["Com_name"] %></a>, All rights reserved. </span></p>
        </footer>
    </form>

    <style>
        @media screen and (min-width: 100px) and (max-width: 768px) {

            .form-wizard .steps {
                padding: 10px 0;
                margin-bottom: 15px;
                display: none;
            }
        }
    </style>
</body>
</html>
