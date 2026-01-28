<%@ Page Title="" Language="C#" MasterPageFile="~/BOA/AdminMaster.master" AutoEventWireup="true" CodeFile="CompanySetting.aspx.cs" Inherits="BOA_CompanySetting" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server">
    <script>
        //_______________________________________________ Cancel Button _____________________________

        function Cancel() {
            window.location.assign("Default.aspx");
        }
        //_______________________________________________ Save Button _____________________________

        function SaveData() {
            var errorText = '';

            //  Personal Details Added
            // Validation
            var company_name = "";
            var company_mobile = "";
            var company_phone = "";
            var company_service = "";
            var company_address = "";
            var company_country = "";
            var company_landmark = "";
            var company_pin = "";
            var company_city = "";
            var company_state = "";
            var company_email = "";
            var sender_email = "";
            var sender_pass = "";
            var sender_smtp = "";
            company_name = $("#<%= txtcompantname.ClientID%>").val();
            company_mobile = $("#<%= txtmobile.ClientID%>").val();
            company_phone = $("#<%= txtphone.ClientID%>").val();
            company_service = $("#<%= txtservice.ClientID%>").val();
            company_address = $("#<%= txtaddress.ClientID%>").val();
            company_country = $("#<%= txtcountry.ClientID%>").val();
            company_landmark = $("#<%= txtlandmark.ClientID%>").val();
            company_pin = $("#<%= txtpin.ClientID%>").val();
            company_city = $("#<%= txtcity.ClientID%>").val();
            company_state = $("#<%= txtstate.ClientID%>").val();
            company_email = $("#<%= txtmail.ClientID%>").val();
            sender_email = $("#<%= txtsender.ClientID%>").val();
            sender_pass = $("#<%= txtsmtp.ClientID%>").val();
            sender_smtp = $("#<%= txtpassword.ClientID%>").val();


            //___________________________ Validate
            if (company_name == "") {
                errorText = "" + '<%=  MSG.Show("Fill_ComName") %>' + " <br>";
            }
            if (company_mobile == "") {
                errorText = "" + '<%=  MSG.Show("Fill_ComMob") %>' + "<br>";
            }
            if (company_phone == "") {
                errorText = "" + '<%=  MSG.Show("Fill_ComPhone") %>' + "<br>";
            }
            if (company_service == "") {
                errorText = "" + '<%=  MSG.Show("Fill_ComService") %>' + " <br>";
            }
            if (company_address == "") {
                errorText = "" + '<%=  MSG.Show("Fill_ComAddress") %>' + "<br>";
            }
            if (company_country == "") {
                errorText = "" + '<%=  MSG.Show("Fill_ComCountry") %>' + "<br>";
            }
            if (company_landmark == "") {
                errorText = "" + '<%=  MSG.Show("Valid_LadMark") %>' + "<br>";
            }
            if (company_pin == "") {
                errorText = "" + '<%=  MSG.Show("Valid_Pincode") %>' + "<br>";
            }
            if (company_city == "") {
                errorText = "" + '<%=  MSG.Show("Valid_City") %>' + "<br>";
            }
            if (company_state == "") {
                errorText = "" + '<%=  MSG.Show("Valid_State") %>' + "<br>";
            }
            if (company_email == "") {
                errorText = "" + '<%=  MSG.Show("Valid_City") %>' + "<br>";
            }
            if (sender_email == "") {
                errorText = "" + '<%=  MSG.Show("Fill_ComSemail") %>' + "<br>";
            }
            if (sender_pass == "") {
                errorText = "" + '<%=  MSG.Show("Fill_ComSEmailPass") %>' + "<br>";
            }
            if (sender_smtp == "") {
                errorText = "" + '<%=  MSG.Show("Fill_ComEmailHost") %>' + "<br>";
            }

            if (errorText != '') {
                $('html, body').animate({ scrollTop: 0 }, '-10.2');
                $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button>" + errorText);
                $('#errorDiv').removeClass().addClass("alert alert-error");
                $('#errorDiv').show();
                return false;
            }
            else {
                $('#errorDiv').hide();
            }
            if ($("span").hasClass("input-error")) {
                $('html, body').animate({ scrollTop: 0 }, '0.2');
                $('#errorDiv').html(" <button data-dismiss='alert' class='close'>×</button>" + '<%=  MSG.Show("Remove_Error") %>' + "");
                $('#errorDiv').removeClass().addClass("alert alert-error");
                $('#errorDiv').show();
                return false;
            }

            Update_Company_Setting_Save(company_name, company_mobile, company_phone, company_service, company_address, company_country, company_landmark, company_pin, company_city, company_state, company_email, sender_email, sender_pass, sender_smtp);


        }

        function Update_Company_Setting_Save(company_name, company_mobile, company_phone, company_service, company_address, company_country, company_landmark, company_pin, company_city, company_state, company_email, sender_email, sender_pass, sender_smtp) {

            $.ajax({
                type: "POST",
                url: "getdata.asmx/UpdateCompanySetting",
                data: "{intResult:'0',company_name:'" + company_name + "',company_mobile:'" + company_mobile + "',company_phone:'" + company_phone + "',company_service:'" + company_service + "',company_address:'" + company_address + "',company_country:'" + company_country + "',company_landmark:'" + company_landmark + "',company_pin:'" + company_pin + "',company_city:'" + company_city + "',company_state:'" + company_state + "',company_email:'" + company_email + "',sender_email:'" + sender_email + "',sender_pass:'" + sender_pass + "',sender_smtp:'" + sender_smtp + "'}",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: SavDetailsSuccess,
                error: function (xhr, status, error) {
                    alert('errror');
                    $('html, body').animate({ scrollTop: 0 }, '0.2');
                    $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button>" + '<%=  MSG.Show("Technical_Error") %>' + "");
                    $('#errorDiv').removeClass().addClass("alert alert-error");
                    $('#errorDiv').show();
                }

            });
        }
        function SavDetailsSuccess(Result) {

            var jsonData = Result.d;
            switch (Result.d) {
                case "0":
                    $('html, body').animate({ scrollTop: 2 }, '0.2');
                    $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button>" + '<%=  MSG.Show("Invalid_UpdateProfile") %>' + "");
                    $('#errorDiv').removeClass().addClass("alert alert-error");
                    $('#errorDiv').show();
                    $('#InfoDiv').hide();
                    break;
                case "1":
                    $("#btSubmit").attr("disabled", "disabled");
                    $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button><Strong>Congratulation ,</strong>Your Company Settings Saved Successfully.");
                    $('#errorDiv').removeClass().addClass("alert alert-success");
                    $('#errorDiv').show();

                    $('#InfoDiv').html("<button data-dismiss='alert' class='close'>×</button>" + '<%=  MSG.Show("Valid_UpdateProfile") %>' + "");
                    $('#InfoDiv').removeClass().addClass("alert alert-success");
                    $('#InfoDiv').show();

                    return false;
                    break;
            }



        }
        //________________________________________________ Document ready _________________________________

        function fnameValidate() {

            var fname = $("#<%=txtcompantname.ClientID%>").val();
            var letters = /^[A-Za-z]+$/;
            if (fname.length <= 1) {
                $('#div_border_fname').removeClass().addClass("col-sm-4 warning");
                $('#span_id_fname').removeClass("input-success tooltips input-error tooltips").addClass("input-warning tooltips");
                $('#icon_id_fname').removeClass("icon-exclamation-sign icon-ok").addClass("icon-warning-sign");

                return false;
            }

            if (fname == 0 || fname == "") {
                $('#div_border_fname').removeClass().addClass("col-sm-4 error");
                $('#span_id_fname').removeClass("input-warning tooltips input-success tooltips").addClass("input-error tooltips");
                $('#icon_id_fname').removeClass("icon-warning-sign icon-ok").addClass("icon-exclamation-sign");

                return false;
            }

            if (fname.length > 1) {
                $('#div_border_fname').removeClass().addClass("col-sm-4 success");
                $('#span_id_fname').removeClass().addClass("input-success tooltips");
                $('#icon_id_fname').removeClass().addClass("icon-ok");
                return false;
            }


        }
        //__________________________________________________  Check Mobile No _________________________________
        function moValidate() {

            var mobilenumber = $("#<%=txtmobile.ClientID%>").val();
            var letters = /^[0-9]+$/;
            if (mobilenumber.length <= 6 || mobilenumber.length > 12) {
                $('#div1_mo').removeClass().addClass("col-sm-4 warning");
                $('#span1_mo').removeClass("input-success tooltips input-error tooltips").addClass("input-warning tooltips");
                $('#i1_mo').removeClass("icon-exclamation-sign icon-ok").addClass("icon-warning-sign");
                return false;
            }
            if (mobilenumber.match(letters)) {
                $('#div1_mo').removeClass().addClass("col-sm-4 success");
                $('#span1_mo').removeClass("input-error tooltips input-warning tooltips").addClass("input-success tooltips");
                $('#i1_mo').removeClass("icon-warning-sign icon-exclamation-sign").addClass("icon-ok");
                return false;
            }

            else {
                $('#div1_mo').removeClass().addClass("col-sm-4 error");
                $('#span1_mo').removeClass("input-warning tooltips input-success tooltips").addClass("input-error tooltips");
                $('#i1_mo').removeClass("icon-warning-sign icon-ok").addClass("icon-exclamation-sign");
                return false;
            }
        }
        //__________________________________________________  Check Address  _________________________________
        function AddressValidate() {

            var address = $("#<%=txtaddress.ClientID%>").val();


            if (address.length <= 6 || address == "") {
                $('#div1_address').removeClass().addClass("col-sm-4 error");
                $('#span1_address').removeClass("input-warning tooltips input-success tooltips").addClass("input-error tooltips");
                $('#i1_address').removeClass("icon-warning-sign icon-ok").addClass("icon-exclamation-sign");
                return false;
            }
            else {

                $('#div1_address').removeClass().addClass("col-sm-4 success");
                $('#span1_address').removeClass("input-error tooltips input-warning tooltips").addClass("input-success tooltips");
                $('#i1_address').removeClass("icon-warning-sign icon-exclamation-sign").addClass("icon-ok");
                return false;
            }
        }
        //__________________________________________________  Check LandMark  _________________________________
        function LandMarkValidate() {

            var landmark = $("#<%=txtlandmark.ClientID%>").val();
            if (landmark.length <= 3 || landmark == "") {
                $('#div1_landmark').removeClass().addClass("col-sm-4 error");
                $('#span1_landmark').removeClass("input-warning tooltips input-success tooltips").addClass("input-error tooltips");
                $('#i1_landmark').removeClass("icon-warning-sign icon-ok").addClass("icon-exclamation-sign");
                return false;
            }
            else {

                $('#div1_landmark').removeClass().addClass("col-sm-4 success");
                $('#span1_landmark').removeClass("input-error tooltips input-warning tooltips").addClass("input-success tooltips");
                $('#i1_landmark').removeClass("icon-warning-sign icon-exclamation-sign").addClass("icon-ok");
                return false;
            }
        }
        //__________________________________________________  Country  _________________________________
        function CountryValidate() {

            var landmark = $("#<%=txtcountry.ClientID%>").val();
            if (landmark.length <= 3 || landmark == "") {
                $('#div_country').removeClass().addClass("col-sm-4 error");
                $('#span_id_country').removeClass("input-warning tooltips input-success tooltips").addClass("input-error tooltips");
                $('#i1_country').removeClass("icon-warning-sign icon-ok").addClass("icon-exclamation-sign");
                return false;
            }
            else {

                $('#div_country').removeClass().addClass("col-sm-4 success");
                $('#span_id_country').removeClass("input-error tooltips input-warning tooltips").addClass("input-success tooltips");
                $('#i1_country').removeClass("icon-warning-sign icon-exclamation-sign").addClass("icon-ok");
                return false;
            }
        }
        //__________________________________________________  City  _________________________________
        function CityValidate() {

            var landmark = $("#<%=txtcity.ClientID%>").val();
            if (landmark.length <= 3 || landmark == "") {
                $('#div_city').removeClass().addClass("col-sm-4 error");
                $('#span_id_city').removeClass("input-warning tooltips input-success tooltips").addClass("input-error tooltips");
                $('#i3_city').removeClass("icon-warning-sign icon-ok").addClass("icon-exclamation-sign");
                return false;
            }
            else {

                $('#div_city').removeClass().addClass("col-sm-4 success");
                $('#span_id_city').removeClass("input-error tooltips input-warning tooltips").addClass("input-success tooltips");
                $('#i3_city').removeClass("icon-warning-sign icon-exclamation-sign").addClass("icon-ok");
                return false;
            }
        }
        //__________________________________________________  State _________________________________
        function StateValidate() {

            var landmark = $("#<%=txtstate.ClientID%>").val();
            if (landmark.length <= 3 || landmark == "") {
                $('#div_state').removeClass().addClass("col-sm-4 error");
                $('#span_id_state').removeClass("input-warning tooltips input-success tooltips").addClass("input-error tooltips");
                $('#i4_state').removeClass("icon-warning-sign icon-ok").addClass("icon-exclamation-sign");
                return false;
            }
            else {

                $('#div_state').removeClass().addClass("col-sm-4 success");
                $('#span_id_state').removeClass("input-error tooltips input-warning tooltips").addClass("input-success tooltips");
                $('#i4_state').removeClass("icon-warning-sign icon-exclamation-sign").addClass("icon-ok");
                return false;
            }
        }
        //__________________________________________________  Check PinCode  _________________________________
        function PinValidate() {

            var Pin = $("#<%=txtpin.ClientID%>").val();
            if (Pin.length <= 5 || Pin.legth > 7) {
                $('#div1_pin').removeClass().addClass("col-sm-4 success");
                $('#span1_pin').removeClass("input-error tooltips input-warning tooltips").addClass("input-success tooltips");
                $('#i1_pin').removeClass("icon-warning-sign icon-exclamation-sign").addClass("icon-ok");
                return false;
            }
            else {
                $('#div1_pin').removeClass().addClass("col-sm-4 error");
                $('#span1_pin').removeClass("input-warning tooltips input-success tooltips").addClass("input-error tooltips");
                $('#i1_pin').removeClass("icon-warning-sign icon-ok").addClass("icon-exclamation-sign");
                return false;
            }
        }
        //__________________________________________________  Check Company Email No _________________________________
        function EmailValidate() {

            var Emailid = $("#<%=txtmail.ClientID%>").val();
            var letters = /^\w+([\.-]?\w+)*@\w+([\.-]?\w+)*(\.\w{2,3})+$/;

            if (Emailid.match(letters)) {
                $('#div1_email').removeClass().addClass("col-sm-4 success");
                $('#span1_email').removeClass("input-error tooltips input-warning tooltips").addClass("input-success tooltips");
                $('#i1_email').removeClass("icon-warning-sign icon-exclamation-sign").addClass("icon-ok");
                return false;
            }
            else {
                $('#div1_email').removeClass().addClass("col-sm-4 error");
                $('#span1_email').removeClass("input-warning tooltips input-success tooltips").addClass("input-error tooltips");
                $('#i1_email').removeClass("icon-warning-sign icon-ok").addClass("icon-exclamation-sign");
                return false;
            }
        }
        //__________________________________________________  Check Sender Email No _________________________________
        function EmailValidate1() {

            var Emailid = $("#<%=txtsender.ClientID%>").val();
            var letters = /^\w+([\.-]?\w+)*@\w+([\.-]?\w+)*(\.\w{2,3})+$/;

            if (Emailid.match(letters)) {
                $('#div1_email1').removeClass().addClass("col-sm-4 success");
                $('#span1_email1').removeClass("input-error tooltips input-warning tooltips").addClass("input-success tooltips");
                $('#i1_email1').removeClass("icon-warning-sign icon-exclamation-sign").addClass("icon-ok");
                return false;
            }
            else {
                $('#div1_email1').removeClass().addClass("col-sm-4 error");
                $('#span1_email1').removeClass("input-warning tooltips input-success tooltips").addClass("input-error tooltips");
                $('#i1_email1').removeClass("icon-warning-sign icon-ok").addClass("icon-exclamation-sign");
                return false;
            }
        }

        //__________________________________________________  Check Sender SMTP mail _________________________________
        function SmtpValidate() {

            var smtp = $("#<%=txtsmtp.ClientID%>").val();
            if (smtp.length <= 3 || landmark == "") {
                $('#div_country').removeClass().addClass("col-sm-4 error");
                $('#span_id_country').removeClass("input-warning tooltips input-success tooltips").addClass("input-error tooltips");
                $('#i1_country').removeClass("icon-warning-sign icon-ok").addClass("icon-exclamation-sign");
                return false;
            }
            else {

                $('#div_country').removeClass().addClass("col-sm-4 success");
                $('#span_id_country').removeClass("input-error tooltips input-warning tooltips").addClass("input-success tooltips");
                $('#i1_country').removeClass("icon-warning-sign icon-exclamation-sign").addClass("icon-ok");
                return false;
            }
        }
        //__________________________________________________  Check Sender Password _________________________________
        function SenderEmailValidate() {

            var senderpass = $("#<%=txtpassword.ClientID%>").val();
            if (senderpass.length <= 3 || senderpass == "") {
                $('#div_sendermailpass').removeClass().addClass("col-sm-4 error");
                $('#span_id_sendermailpass').removeClass("input-warning tooltips input-success tooltips").addClass("input-error tooltips");
                $('#i7_sendermailpass').removeClass("icon-warning-sign icon-ok").addClass("icon-exclamation-sign");
                return false;
            }
            else {

                $('#div_sendermailpass').removeClass().addClass("col-sm-4 success");
                $('#span_id_sendermailpass').removeClass("input-error tooltips input-warning tooltips").addClass("input-success tooltips");
                $('#i7_sendermailpass').removeClass("icon-warning-sign icon-exclamation-sign").addClass("icon-ok");
                return false;
            }
        }
    </script>
    <script>



        jQuery(document).ready(function () {

        });


        function ClientValidate() {

            //  Personal Details Added
            var tilte = "";
            var companyname = "";
            var companymobile = "";
            var companyphone = "";
            var companyservice = "";
            var companyaddress = "";
            var companycountry = "";
            var companylandmark = "";
            var companyPin = "";
            var companycity = "";
            var companystate = "";
            var companymail = "";
            var sendermail = "";
            var sendermailpassword = "";
            var sendersmtp = "";
            companyname = $("#<%= txtcompantname.ClientID%>").val();
             if (companyname.length <= 0) {

                 $('#errorDiv_Step2').html("<button data-dismiss='alert' class='close'>×</button> <Strong>Required ,</strong>" + '<%=  MSG.Show("Fill_ComName") %>' + "");
                 $('#errorDiv_Step2').addClass("alert alert-error");
                 $('#errorDiv_Step2').show();
                 $("#<%= txtcompantname.ClientID%>").focus();
                 $('html, body').animate({ scrollTop: 0 }, '0.2');
                 return false;
             }
             if ($("#span_id_company").hasClass("input-error")) {

                 $('#errorDiv_Step2').html(" <button data-dismiss='alert' class='close'>×</button> <strong>Sorry ,</strong>" + '<%=  MSG.Show("Invalid_Fname") %>' + " ");
                 $('#errorDiv_Step2').removeClass().addClass("alert alert-error");
                 $('#errorDiv_Step2').show();
                 $("#<%= txtcompantname.ClientID%>").focus();
                 $('html, body').animate({ scrollTop: 0 }, '0.2');
                 return false;
             }

             companymobile = $("#<%= txtmobile.ClientID%>").val();
             if (companymobile.length <= 0) {

                 $('#errorDiv_Step2').html("<button data-dismiss='alert' class='close'>×</button> <Strong>Required ,</strong>" + '<%=  MSG.Show("Fill_ComMob") %>' + "");
                 $('#errorDiv_Step2').addClass("alert alert-error");
                 $('#errorDiv_Step2').show();
                 $("#<%= txtmobile.ClientID%>").focus();
                 $('html, body').animate({ scrollTop: 0 }, '0.2');
                 return false;
             }
             if ($("#span_id_mobile").hasClass("input-error")) {

                 $('#errorDiv_Step2').html(" <button data-dismiss='alert' class='close'>×</button> <strong>Sorry ,</strong>" + '<%=  MSG.Show("Invalid_Fname") %>' + " ");
                 $('#errorDiv_Step2').removeClass().addClass("alert alert-error");
                 $('#errorDiv_Step2').show();
                 $("#<%= txtmobile.ClientID%>").focus();
                 $('html, body').animate({ scrollTop: 0 }, '0.2');
                 return false;
             }
             companyphone = $("#<%= txtphone.ClientID%>").val();
             if (companyphone.length <= 0) {

                 $('#errorDiv_Step2').html("<button data-dismiss='alert' class='close'>×</button> <Strong>Required ,</strong>" + '<%=  MSG.Show("Fill_ComPhone") %>' + "");
                 $('#errorDiv_Step2').addClass("alert alert-error");
                 $('#errorDiv_Step2').show();
                 $("#<%= txtphone.ClientID%>").focus();
                 $('html, body').animate({ scrollTop: 0 }, '0.2');
                 return false;
             }
             if ($("#span_id_phone").hasClass("input-error")) {

                 $('#errorDiv_Step2').html(" <button data-dismiss='alert' class='close'>×</button> <strong>Sorry ,</strong>" + '<%=  MSG.Show("Invalid_Fname") %>' + " ");
                 $('#errorDiv_Step2').removeClass().addClass("alert alert-error");
                 $('#errorDiv_Step2').show();
                 $("#<%= txtphone.ClientID%>").focus();
                 $('html, body').animate({ scrollTop: 0 }, '0.2');
                 return false;
             }
             companyservice = $("#<%= txtservice.ClientID%>").val();
             if (companyservice.length <= 0) {

                 $('#errorDiv_Step2').html("<button data-dismiss='alert' class='close'>×</button> <Strong>Required ,</strong>" + '<%=  MSG.Show("Fill_ComService") %>' + "");
                 $('#errorDiv_Step2').addClass("alert alert-error");
                 $('#errorDiv_Step2').show();
                 $("#<%= txtservice.ClientID%>").focus();
                 $('html, body').animate({ scrollTop: 0 }, '0.2');
                 return false;
             }
             if ($("#span_id_service").hasClass("input-error")) {

                 $('#errorDiv_Step2').html(" <button data-dismiss='alert' class='close'>×</button> <strong>Sorry ,</strong>" + '<%=  MSG.Show("Invalid_Fname") %>' + " ");
                 $('#errorDiv_Step2').removeClass().addClass("alert alert-error");
                 $('#errorDiv_Step2').show();
                 $("#<%= txtservice.ClientID%>").focus();
                 $('html, body').animate({ scrollTop: 0 }, '0.2');
                 return false;
             }

             companyaddress = $("#<%= txtaddress.ClientID%>").val();
             if (companyaddress.length <= 0) {

                 $('#errorDiv_Step2').html("<button data-dismiss='alert' class='close'>×</button> <Strong>Required ,</strong>" + '<%=  MSG.Show("Fill_ComAddress") %>' + "");
                 $('#errorDiv_Step2').addClass("alert alert-error");
                 $('#errorDiv_Step2').show();
                 $("#<%= txtaddress.ClientID%>").focus();
                 $('html, body').animate({ scrollTop: 0 }, '0.2');
                 return false;
             }
             if ($("#span_id_address").hasClass("input-error")) {

                 $('#errorDiv_Step2').html(" <button data-dismiss='alert' class='close'>×</button> <strong>Sorry ,</strong>" + '<%=  MSG.Show("Invalid_Fname") %>' + " ");
                 $('#errorDiv_Step2').removeClass().addClass("alert alert-error");
                 $('#errorDiv_Step2').show();
                 $("#<%= txtaddress.ClientID%>").focus();
                 $('html, body').animate({ scrollTop: 0 }, '0.2');
                 return false;
             }
             companycountry = $("#<%= txtcountry.ClientID%>").val();
             if (companycountry.length <= 0) {

                 $('#errorDiv_Step2').html("<button data-dismiss='alert' class='close'>×</button> <Strong>Required ,</strong>" + '<%=  MSG.Show("Fill_ComCountry") %>' + "");
                 $('#errorDiv_Step2').addClass("alert alert-error");
                 $('#errorDiv_Step2').show();
                 $("#<%= txtcountry.ClientID%>").focus();
                 $('html, body').animate({ scrollTop: 0 }, '0.2');
                 return false;
             }
             if ($("#span_id_country").hasClass("input-error")) {

                 $('#errorDiv_Step2').html(" <button data-dismiss='alert' class='close'>×</button> <strong>Sorry ,</strong>" + '<%=  MSG.Show("Invalid_Fname") %>' + " ");
                 $('#errorDiv_Step2').removeClass().addClass("alert alert-error");
                 $('#errorDiv_Step2').show();
                 $("#<%= txtcountry.ClientID%>").focus();
                 $('html, body').animate({ scrollTop: 0 }, '0.2');
                 return false;
             }
             companylandmark = $("#<%= txtlandmark.ClientID%>").val();
             if (companylandmark.length <= 0) {

                 $('#errorDiv_Step2').html("<button data-dismiss='alert' class='close'>×</button> <Strong>Required ,</strong>" + '<%=  MSG.Show("Valid_LadMark") %>' + "");
                 $('#errorDiv_Step2').addClass("alert alert-error");
                 $('#errorDiv_Step2').show();
                 $("#<%= txtlandmark.ClientID%>").focus();
                 $('html, body').animate({ scrollTop: 0 }, '0.2');
                 return false;
             }
             if ($("#span_id_landmark").hasClass("input-error")) {

                 $('#errorDiv_Step2').html(" <button data-dismiss='alert' class='close'>×</button> <strong>Sorry ,</strong>" + '<%=  MSG.Show("Invalid_Fname") %>' + " ");
                 $('#errorDiv_Step2').removeClass().addClass("alert alert-error");
                 $('#errorDiv_Step2').show();
                 $("#<%= txtlandmark.ClientID%>").focus();
                 $('html, body').animate({ scrollTop: 0 }, '0.2');
                 return false;
             }
             companyPin = $("#<%= txtpin.ClientID%>").val();
             if (companyPin.length <= 0) {

                 $('#errorDiv_Step2').html("<button data-dismiss='alert' class='close'>×</button> <Strong>Required ,</strong>" + '<%=  MSG.Show("Valid_Pincode") %>' + "");
                 $('#errorDiv_Step2').addClass("alert alert-error");
                 $('#errorDiv_Step2').show();
                 $("#<%= txtpin.ClientID%>").focus();
                 $('html, body').animate({ scrollTop: 0 }, '0.2');
                 return false;
             }
             if ($("#span_id_pin").hasClass("input-error")) {

                 $('#errorDiv_Step2').html(" <button data-dismiss='alert' class='close'>×</button> <strong>Sorry ,</strong>" + '<%=  MSG.Show("Valid_Pincode") %>' + " ");
                 $('#errorDiv_Step2').removeClass().addClass("alert alert-error");
                 $('#errorDiv_Step2').show();
                 $("#<%= txtpin.ClientID%>").focus();
                 $('html, body').animate({ scrollTop: 0 }, '0.2');
                 return false;
             }
             companycity = $("#<%= txtcity.ClientID%>").val();
             if (companycity.length <= 0) {

                 $('#errorDiv_Step2').html("<button data-dismiss='alert' class='close'>×</button> <Strong>Required ,</strong>" + '<%=  MSG.Show("Valid_City") %>' + "");
                 $('#errorDiv_Step2').addClass("alert alert-error");
                 $('#errorDiv_Step2').show();
                 $("#<%= txtcity.ClientID%>").focus();
                 $('html, body').animate({ scrollTop: 0 }, '0.2');
                 return false;
             }
             if ($("#span_id_city").hasClass("input-error")) {

                 $('#errorDiv_Step2').html(" <button data-dismiss='alert' class='close'>×</button> <strong>Sorry ,</strong>" + '<%=  MSG.Show("Invalid_Fname") %>' + " ");
                 $('#errorDiv_Step2').removeClass().addClass("alert alert-error");
                 $('#errorDiv_Step2').show();
                 $("#<%= txtcity.ClientID%>").focus();
                 $('html, body').animate({ scrollTop: 0 }, '0.2');
                 return false;
             }
             companystate = $("#<%= txtstate.ClientID%>").val();
             if (companystate.length <= 0) {

                 $('#errorDiv_Step2').html("<button data-dismiss='alert' class='close'>×</button> <Strong>Required ,</strong>" + '<%=  MSG.Show("Valid_State") %>' + "");
                 $('#errorDiv_Step2').addClass("alert alert-error");
                 $('#errorDiv_Step2').show();
                 $("#<%= txtstate.ClientID%>").focus();
                 $('html, body').animate({ scrollTop: 0 }, '0.2');
                 return false;
             }
             if ($("#span_id_state").hasClass("input-error")) {

                 $('#errorDiv_Step2').html(" <button data-dismiss='alert' class='close'>×</button> <strong>Sorry ,</strong>" + '<%=  MSG.Show("Invalid_Fname") %>' + " ");
                 $('#errorDiv_Step2').removeClass().addClass("alert alert-error");
                 $('#errorDiv_Step2').show();
                 $("#<%= txtstate.ClientID%>").focus();
                 $('html, body').animate({ scrollTop: 0 }, '0.2');
                 return false;
             }
             companymail = $("#<%= txtmail.ClientID%>").val();
             if (companymail.length <= 0) {

                 $('#errorDiv_Step2').html("<button data-dismiss='alert' class='close'>×</button> <Strong>Required ,</strong>" + '<%=  MSG.Show("Fill_ComEmail") %>' + "");
                 $('#errorDiv_Step2').addClass("alert alert-error");
                 $('#errorDiv_Step2').show();
                 $("#<%= txtmail.ClientID%>").focus();
                 $('html, body').animate({ scrollTop: 0 }, '0.2');
                 return false;
             }
             if ($("#span_id_email").hasClass("input-error")) {

                 $('#errorDiv_Step2').html(" <button data-dismiss='alert' class='close'>×</button> <strong>Sorry ,</strong>" + '<%=  MSG.Show("Invalid_Fname") %>' + " ");
                 $('#errorDiv_Step2').removeClass().addClass("alert alert-error");
                 $('#errorDiv_Step2').show();
                 $("#<%= txtmail.ClientID%>").focus();
                 $('html, body').animate({ scrollTop: 0 }, '0.2');
                 return false;
             }
             sendermail = $("#<%= txtsender.ClientID%>").val();
             if (sendermail.length <= 0) {

                 $('#errorDiv_Step2').html("<button data-dismiss='alert' class='close'>×</button> <Strong>Required ,</strong>" + '<%=  MSG.Show("Fill_ComSemail") %>' + "");
                 $('#errorDiv_Step2').addClass("alert alert-error");
                 $('#errorDiv_Step2').show();
                 $("#<%= txtsender.ClientID%>").focus();
                 $('html, body').animate({ scrollTop: 0 }, '0.2');
                 return false;
             }
             if ($("#span_id_sender").hasClass("input-error")) {

                 $('#errorDiv_Step2').html(" <button data-dismiss='alert' class='close'>×</button> <strong>Sorry ,</strong>" + '<%=  MSG.Show("Invalid_Fname") %>' + " ");
                 $('#errorDiv_Step2').removeClass().addClass("alert alert-error");
                 $('#errorDiv_Step2').show();
                 $("#<%= txtsender.ClientID%>").focus();
                 $('html, body').animate({ scrollTop: 0 }, '0.2');
                 return false;
             }
             sendermailpassword = $("#<%= txtpassword.ClientID%>").val();
             if (sendermailpassword.length <= 0) {

                 $('#errorDiv_Step2').html("<button data-dismiss='alert' class='close'>×</button> <Strong>Required ,</strong>" + '<%=  MSG.Show("Fill_ComSEmailPass") %>' + "");
                 $('#errorDiv_Step2').addClass("alert alert-error");
                 $('#errorDiv_Step2').show();
                 $("#<%= txtpassword.ClientID%>").focus();
                 $('html, body').animate({ scrollTop: 0 }, '0.2');
                 return false;
             }
             if ($("#span_id_senderpass").hasClass("input-error")) {

                 $('#errorDiv_Step2').html(" <button data-dismiss='alert' class='close'>×</button> <strong>Sorry ,</strong>" + '<%=  MSG.Show("Invalid_Fname") %>' + " ");
                 $('#errorDiv_Step2').removeClass().addClass("alert alert-error");
                 $('#errorDiv_Step2').show();
                 $("#<%= txtpassword.ClientID%>").focus();
                 $('html, body').animate({ scrollTop: 0 }, '0.2');
                 return false;
             }
             sendersmtp = $("#<%= txtsmtp.ClientID%>").val();
             if (sendersmtp.length <= 0) {

                 $('#errorDiv_Step2').html("<button data-dismiss='alert' class='close'>×</button> <Strong>Required ,</strong>" + '<%=  MSG.Show("Fill_ComEmailHost") %>' + "");
                 $('#errorDiv_Step2').addClass("alert alert-error");
                 $('#errorDiv_Step2').show();
                 $("#<%= txtsmtp.ClientID%>").focus();
                 $('html, body').animate({ scrollTop: 0 }, '0.2');
                 return false;
             }
             if ($("#span_id_smtp").hasClass("input-error")) {

                 $('#errorDiv_Step2').html(" <button data-dismiss='alert' class='close'>×</button> <strong>Sorry ,</strong>" + '<%=  MSG.Show("Fill_ComEmailHost") %>' + " ");
                 $('#errorDiv_Step2').removeClass().addClass("alert alert-error");
                 $('#errorDiv_Step2').show();
                 $("#<%= txtsmtp.ClientID%>").focus();
                 $('html, body').animate({ scrollTop: 0 }, '0.2');
                 return false;
             }
             $('#errorDiv_Step2').html("");
             $('#errorDiv_Step2').removeClass();
             return true;


         }
    </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">

    <div class="main-content">
        <div class="breadcrumbs">
            <ul>
                <li><a href="Default.aspx" title="">Home</a></li>
                <li><a href="#/" title="">Settings</a></li>
                <li><a href="#/" title="">General Settings</a></li>
            </ul>
        </div>
        <div class="heading-sec">
            <div class="row">
                <div class="col-md-4 column">
                    <div class="heading-profile">
                        <h2>Company Settings</h2>
                        <span>Company Settings</span>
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

            <div id="errorDiv">
            </div>
            <div id="errorT" runat="server">
            </div>
            <div id="errorDiv_Step1"></div>
            <div id="div_msg" runat="server"></div>
            <div id="div_error" runat="server"></div>
            <div id="errorDiv_Step2"></div>
            <!-- END Enter Evoucher -->
            <!-- Deposit In Account CONTENT -->
          
                    <div class="inbox-sec">
                        <div class="row">

                          
                                <div class="inbox-lists">

                                    <div class="inbox-action mainheading">
                                        <h4>
                                            <i class=" fa fa-pencil"></i>Company Details</h4>
                                    </div>

                                    <div class="mesages-lists">
                                        <div id="searchDir" class="stepsForm sf-theme-red">
                                            <div class=" ng-pristine ng-valid">
                                                <div id="div_EvoucherDetails" class="row">

                                                    <div id="div_border_fname" class="col-sm-6">
                                                        <!--Border Color-->
                                                        <label>CompanyName <span class="text-error">*</span></label>
                                                        <div class="sf_columns input-icon">
                                                            <!--Icon put within Textbox-->
                                                            <asp:TextBox ID="txtcompantname" CssClass="span8 tooltips" runat="server" data-placement="right" onkeyup="fnameValidate();" data-original-title="Enter Company Name"></asp:TextBox>
                                                            <span id="span_id_fname" data-original-title="please write a valid Company Name">
                                                                <!--Tooltip-->
                                                                <i id="icon_id_fname"></i>
                                                                <!--Icon-->
                                                        </div>
                                                    </div>
                                                    <div id="div1_mo" class="col-sm-6">
                                                        <!--Border Color-->
                                                        <label>
                                                            Company Mobile No.</label>
                                                        <div class="sf_columns input-icon">
                                                            <!--Icon put within Textbox-->
                                                            <asp:TextBox ID="txtmobile" onkeyup="moValidate();" CssClass="span8 tooltips"
                                                                runat="server" data-placement="right" data-original-title="Enter Mobile No"></asp:TextBox>
                                                            <span id="span1_mo" data-original-title="please write a valid Mobile No.">
                                                                <!--Tooltip-->
                                                                <i id="i1_mo"></i>
                                                                <!--Icon-->
                                                        </div>
                                                    </div>

                                                    <div id="div11" class="col-sm-6">
                                                        <!--Border Color-->
                                                        <label>Company Phone <span class="text-error">*</span></label>
                                                        <div class="sf_columns input-icon">
                                                            <!--Icon put within Textbox-->
                                                            <asp:TextBox ID="txtphone" CssClass="span8 tooltips" runat="server" data-placement="right" onkeyup="lnameValidate();" data-original-title="Enter Company Phone"></asp:TextBox>
                                                            <span id="span_id_phone" data-original-title="please write a valid Last Name">
                                                                <!--Tooltip-->
                                                                <i id="i8"></i>
                                                                <!--Icon-->
                                                        </div>
                                                    </div>
                                                    <div id="div12" class="col-sm-6">
                                                        <!--Border Color-->
                                                        <label>Service Number<span class="text-error">*</span></label>
                                                        <div class="sf_columns input-icon">
                                                            <!--Icon put within Textbox-->
                                                            <asp:TextBox ID="txtservice" CssClass="span8 tooltips" runat="server" data-placement="right" onkeyup="lnameValidate();" data-original-title="Enter Company Service"></asp:TextBox>
                                                            <span id="span_id_service" data-original-title="please write a valid Last Name">
                                                                <!--Tooltip-->
                                                                <i id="i9"></i>
                                                                <!--Icon-->
                                                        </div>
                                                    </div>
                                                    <div id="div1_address" class="col-sm-6" >
                                                        <!--Border Color-->
                                                        <label>Company Address <span class="text-error">*</span></label>
                                                        <div class="sf_columns input-icon" style="height: 12px;" >
                                                            <!--Icon put within Textbox-->
                                                            <asp:TextBox ID="txtaddress" CssClass="form859" runat="server"
                                                                data-placement="right" onkeyup="AddressValidate();"
                                                                data-original-title="Enter Company Address" TextMode="MultiLine"></asp:TextBox>
                                                            <span id="span1_address" data-original-title="please write a valid Last Name">
                                                                <!--Tooltip-->
                                                                <i id="i1_address"></i>
                                                                <!--Icon-->
                                                        </div>
                                                    </div>

                                                    <div id="div_country" class="col-sm-6">
                                                        <!--Border Color-->
                                                        <label>Country <span class="text-error">*</span></label>
                                                        <div class="sf_columns input-icon">
                                                            <!--Icon put within Textbox-->
                                                            <asp:TextBox ID="txtcountry" CssClass="span8 tooltips" runat="server" data-placement="right" onkeyup="CountryValidate();" data-original-title="Enter Company Country"></asp:TextBox>
                                                            <span id="span_id_country" data-original-title="please write a valid Last Name">
                                                                <!--Tooltip-->
                                                                <i id="i1_country"></i>
                                                                <!--Icon-->
                                                        </div>
                                                    </div>
                                                    <div id="div1_landmark" class="col-sm-6">
                                                        <!--Border Color-->
                                                        <label>Landmark <span class="text-error">*</span></label>
                                                        <div class="sf_columns input-icon">
                                                            <!--Icon put within Textbox-->
                                                            <asp:TextBox ID="txtlandmark" CssClass="span8 tooltips" runat="server" data-placement="right" onkeyup="LandMarkValidate();" data-original-title="Enter Company Landmark"></asp:TextBox>
                                                            <span id="span1_landmark" data-original-title="please write a valid Last Name">
                                                                <!--Tooltip-->
                                                                <i id="i1_landmark"></i>
                                                                <!--Icon-->
                                                        </div>
                                                    </div>
                                                    <div id="div1_pin" class="col-sm-6">
                                                        <!--Border Color-->
                                                        <label>Pin Code <span class="text-error">*</span></label>
                                                        <div class="sf_columns input-icon">
                                                            <!--Icon put within Textbox-->
                                                            <asp:TextBox ID="txtpin" data-mask="999999" onkeyup="PinValidate();" CssClass="span8   tooltips" runat="server" data-placement="right" data-original-title="Enter Pincode"></asp:TextBox>
                                                            <span id="span1_pin" data-original-title="please write a valid Pin">
                                                                <!--Tooltip-->
                                                                <i id="i1_pin"></i>
                                                                <!--Icon-->
                                                        </div>
                                                    </div>
                                                    <div id="div_city" class="col-sm-6">
                                                        <!--Border Color-->
                                                        <label>City <span class="text-error">*</span></label>
                                                        <div class="sf_columns input-icon">
                                                            <!--Icon put within Textbox-->
                                                            <asp:TextBox ID="txtcity" CssClass="span8 tooltips" runat="server" data-placement="right" onkeyup="CityValidate();" data-original-title="Enter Company City"></asp:TextBox>
                                                            <span id="span_id_city" data-original-title="please write a valid Last Name">
                                                                <!--Tooltip-->
                                                                <i id="i3_city"></i>
                                                                <!--Icon-->
                                                        </div>
                                                    </div>
                                                    <div id="div_state" class="col-sm-6">
                                                        <!--Border Color-->
                                                        <label>State <span class="text-error">*</span></label>
                                                        <div class="sf_columns input-icon">
                                                            <!--Icon put within Textbox-->
                                                            <asp:TextBox ID="txtstate" CssClass="span8 tooltips" runat="server" data-placement="right" onkeyup="StateValidate();" data-original-title="Enter Company State"></asp:TextBox>
                                                            <span id="span_id_state" data-original-title="please write a valid Last Name">
                                                                <!--Tooltip-->
                                                                <i id="i4_state"></i>
                                                                <!--Icon-->
                                                        </div>
                                                    </div>
                                                    <div id="div_border_lname" class="col-sm-6">
                                                        <!--Border Color-->
                                                        <label style="width: 100%;">
                                                            Company Logo.</label>
                                                        <div class="imgjk">
                                                            <asp:Image ID="profile_long_Image" AlternateText="No Image Found" Width="100px" Height="100px" runat="server" />

                                                            <li style="list-style: none;"><a style="font-size: 11px;" role="button" data-toggle="modal" href="#myModal3"><i class="icon-paper-clip"></i>Change Company logo</a></li>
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

                    <div class="inbox-sec">
                        <div class="row">

                            <div class="col-sm-12">
                                <div class="inbox-lists">

                                    <div class="inbox-action mainheading">
                                        <h4>
                                            <i class=" icon-pencil"></i>Email Details:</h4>
                                    </div>

                                    <div class="mesages-lists">
                                        <div id="searchDir" class="stepsForm sf-theme-red">
                                            <div class=" ng-pristine ng-valid">
                                                <div id="div6" class="row">
                                                    <div class="row">
                                                        <div id="div1_email" class="col-sm-6">
                                                            <!--Border Color-->
                                                            <label>Company Email <span class="text-error">*</span></label>
                                                            <div class="sf_columns input-icon">
                                                                <!--Icon put within Textbox-->
                                                                <asp:TextBox ID="txtmail" CssClass="span8 tooltips" runat="server" data-placement="right" onkeyup="EmailValidate();" data-original-title="Enter Company Email"></asp:TextBox>
                                                                <span id="span1_email" data-original-title="please write a valid Last Name">
                                                                    <!--Tooltip-->
                                                                    <i id="i1_email"></i>
                                                                    <!--Icon-->
                                                            </div>
                                                        </div>

                                                        <div id="div1_email1" class="col-sm-6">
                                                            <!--Border Color-->
                                                            <label>Sender Email <span class="text-error">*</span></label>
                                                            <div class="sf_columns input-icon">
                                                                <!--Icon put within Textbox-->
                                                                <asp:TextBox ID="txtsender" CssClass="span8 tooltips" runat="server" data-placement="right" onkeyup="EmailValidate1();" data-original-title="Enter Email Password"></asp:TextBox>
                                                                <span id="span1_email1" data-original-title="please write a valid Last Name">
                                                                    <!--Tooltip-->
                                                                    <i id="i1_email1"></i>
                                                                    <!--Icon-->
                                                            </div>
                                                        </div>


                                                        <div id="div_sendermailpass" class="col-sm-6">
                                                            <!--Border Color-->
                                                            <label>Sender Email Password <span class="text-error">*</span></label>
                                                            <div class="sf_columns input-icon">
                                                                <!--Icon put within Textbox-->
                                                                <asp:TextBox ID="txtpassword" CssClass="span8 tooltips" runat="server" data-placement="right" onkeyup="SenderEmailValidate();" data-original-title="Enter Sender Email Password"></asp:TextBox>
                                                                <span id="span_id_sendermailpass" data-original-title="please write a valid Last Name">
                                                                    <!--Tooltip-->
                                                                    <i id="i7_sendermailpass"></i>
                                                                    <!--Icon-->
                                                            </div>
                                                        </div>
                                                        <div id="div_smtp" class="col-sm-6">
                                                            <!--Border Color-->
                                                            <label>Sender Email SMTP <span class="text-error">*</span></label>
                                                            <div class="sf_columns input-icon">
                                                                <!--Icon put within Textbox-->
                                                                <asp:TextBox ID="txtsmtp" CssClass="span8 tooltips" runat="server" data-placement="right" onkeyup="SmtpValidate();" data-original-title="Enter Sender Email SMTP"></asp:TextBox>
                                                                <span id="span_id_smtp" data-original-title="please write a valid Last Name">
                                                                    <!--Tooltip-->
                                                                    <i id="i6_smptp"></i>
                                                                    <!--Icon-->
                                                            </div>
                                                        </div>
                                                        <div id="myModal3" class="modal fade" tabindex="-1" role="dialog" aria-labelledby="myModalLabel2" aria-hidden="true">
                                                            <div class="modal-dialog">
                                                                <div class="modal-content">
                                                                    <div class="modal-header">
                                                                        <button type="button" class="close" data-dismiss="modal" aria-hidden="true">
                                                                            ×</button>
                                                                        <h4 id="H1">Change Profile Image</h4>
                                                                    </div>
                                                                    <div class="modal-body">
                                                                        <div id="ErrorDiv_Popup2">
                                                                        </div>

                                                                        <div class="form-horizontal">

                                                                            <div id="div1_repassword2">
                                                                                <!--Border Color-->
                                                                                <label>Select Image </label>
                                                                                <div class="sf_columns input-icon">
                                                                                    <!--Icon put within Textbox-->
                                                                                    <%--      <asp:TextBox ID="txt_p_re2" onkeyup="RepasswordP2();" CssClass="span6 tooltips" TextMode="Password" runat="server"     data-placement="right"  data-original-title="Enter Re-Password"  ></asp:TextBox>--%>
                                                                                    <asp:FileUpload ID="FileUpload1" runat="server" />
                                                                                    <span id="span1_repassword2" data-original-title="please write a valid Re-Password">
                                                                                        <!--Tooltip-->
                                                                                        <i id="i1_repassword2"></i>
                                                                                        <!--Icon-->
                                                                                    </span>
                                                                                </div>
                                                                            </div>
                                                                        </div>

                                                                    </div>

                                                                    <div class="modal-footer">
                                                                        <asp:Label ID="lblMessage" runat="server" ForeColor="Red"
                                                                            EnableViewState="False"></asp:Label>
                                                                        
                                                                        <asp:Button ID="button1" runat="server" Text="submit" class="btn btn-success"
                                                                            OnClick="button2_Click" /><i class="icon-ban-circle icon-white"></i>
                                                                        <button class="btn btn-danger" data-dismiss="modal" runat="server" type="button" id="Button4"><i class="icon-ban-circle icon-white"></i>Cancel</button>
                                                                    </div>
                                                                </div>
                                                            </div>
                                                        </div>

                                                        <div id="myModal2" class="modal fade" tabindex="-1" role="dialog" aria-labelledby="myModalLabel2"
                                                            aria-hidden="true">
                                                            <div class="modal-dialog">
                                                                <div class="modal-content">
                                                                    <div class="modal-header">
                                                                        <button type="button" class="close" data-dismiss="modal" aria-hidden="true">
                                                                            ×</button>
                                                                        <h4 id="myModalLabel2">Update Company Settings</h4>
                                                                    </div>
                                                                    <div class="modal-body">
                                                                        <div id="ErrorDiv_Popup">
                                                                        </div>
                                                                        <div class="form-horizontal">
                                                                            <div id="div1_new">
                                                                                <!--Border Color-->
                                                                                <label>
                                                                                    LoginId</label>
                                                                                <div class="sf_columns input-icon">
                                                                                    <!--Icon put within Textbox-->
                                                                                    <asp:TextBox ID="txt_p_new" CssClass="span6 tooltips"
                                                                                        runat="server" data-placement="right" data-original-title="Enter New Password"></asp:TextBox>
                                                                                    <span id="span1_new" data-original-title="please write a valid New Password">
                                                                                        <!--Tooltip-->
                                                                                        <i id="i1_new"></i>
                                                                                        <!--Icon-->
                                                                                    </span>
                                                                                </div>
                                                                            </div>
                                                                            <div id="div1_repassword" class="col-sm-4">
                                                                                <!--Border Color-->
                                                                                <label>
                                                                                    Password</label>
                                                                                <div class="sf_columns input-icon">
                                                                                    <!--Icon put within Textbox-->
                                                                                    <asp:TextBox ID="txt_p_re" CssClass="span6 tooltips" TextMode="Password"
                                                                                        runat="server" data-placement="right" data-original-title="Enter Re-Password"></asp:TextBox>
                                                                                    <span id="span1_repassword" data-original-title="please write a valid Re-Password">
                                                                                        <!--Tooltip-->
                                                                                        <i id="i1_repassword"></i>
                                                                                        <!--Icon-->
                                                                                    </span>
                                                                                </div>
                                                                            </div>
                                                                        </div>
                                                                    </div>
                                                                </div>
                                                            </div>
                                                        </div>



                                                    </div>
                                                    <div class="col-sm-12 text-center">

                                                        <button type="button" id="Submit_Button" class="btn btn-success" runat="server" onserverclick="Submit_Click" onclick="if(!ClientValidate()) return false;">
                                                            Update</button>

                                                        <button class="btn btn-danger" runat="server" type="button" onclick="Cancel();" id="btCancel">
                                                            Cancel</button>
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
           
</asp:Content>

