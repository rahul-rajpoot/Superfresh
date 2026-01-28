<%@ Page Title="" Language="C#" MasterPageFile="~/BOM/newMaster.master" EnableEventValidation="false" AutoEventWireup="true" CodeFile="ProfileEdit.aspx.cs" Inherits="BOM_newProfileEdit" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server">
    <link rel="stylesheet" type="text/css" href="../assets/gritter/css/jquery.gritter.css" />
    <link rel="stylesheet" type="text/css" href="../assets/uniform/css/uniform.default.css" />
    <link rel="stylesheet" type="text/css" href="../assets/chosen-bootstrap/chosen/chosen.css" />
    <link rel="stylesheet" type="text/css" href="../assets/bootstrap-daterangepicker/daterangepicker.css" />
    <link rel="stylesheet" type="text/css" href="../assets/bootstrap-datepicker/css/datepicker.css" />
    <link rel="stylesheet" href="../assets/data-tables/DT_bootstrap.css" />
    <style>
        .input-group-prepend-dha .form-control {
            padding-left: 3px;
        }
    </style>
    <script type="text/javascript">
          $(window).load(function () {
              $('.is-shown7').addClass('active');
              $('.nav-item').removeClass('active');
          });
    </script>    
    
    <script>
        //________________________________________________ Document ready _________________________________
        var ViewstateUsername = '';
            $(document).ready(function () {
                ViewstateUsername = '<%= Session["MloginiD"]  %>';
                getquestion(0);
                GetMember_Profile(ViewstateUsername);
                Profile_caption();
            });
        //_______________________________ get Question and answer _______________________________
        function getquestion(QID) {
            $.ajax({
                type: "POST",
                url: "GetData_member.asmx/GetQuestionList",
                //Pass the "Count" parameter, via JSON object.
                data: "{QID:'" + QID + "' }",

                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: BuildQuestionDropDownList,
                error: function (xhr, status, error) {
                }
            });
        }
        function BuildQuestionDropDownList(result) {
            var JoinCtr = 0;
            var RechargeCtr = 0;
            var table = '<option  value="0" >  Select Question  </option>';
            var jsonData = result.d;
            for (var iCount = 0; iCount < jsonData.length; iCount++) {
                table += '<option value=' + jsonData[iCount].qid + '>' + jsonData[iCount].question + '</option>';
            }
            $('#ddlquestion').html(table);
        }
        function GetMember_Profile(username) {

            $.ajax({
                type: "POST",
                url: "Getdata_member.asmx/ViewProfile_Member",
                data: "{ username:'" + username + "' }",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: BindMemberProfileDetailsSuccess,
                error: function (xhr, status, error) {
                    document.getElementById("btSubmit").disabled = true;
                    $('html, body').animate({ scrollTop: 0 }, '0.2');
                    $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> " + '<%=  MSG.Show("Invalid_DistributorID") %>' + "");
                    $('#errorDiv').removeClass().addClass("alert alert-error");
                    $('#errorDiv').show();
                }

            });
        }
        var fullnameofmember = '';
        function BindMemberProfileDetailsSuccess(Result) {
            var jsonData = Result.d;

            switch (jsonData[0].ResultStatus) {
                case "1":

                    $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> Welcome <strong> " + jsonData[0].title + " " + jsonData[0].fname + " " + jsonData[0].lname + "  </strong>, your username is <strong>  " + jsonData[0].loginid + " </strong>.");
                    $('#errorDiv').removeClass().addClass("alert alert-info");
                    $('#errorDiv').show();
                    break;
                case "4":

                    $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button>" + '<%=  MSG.Show("Invalid_Norecord") %>' + "");
                    $('#errorDiv').removeClass().addClass("alert alert-error");
                    $('#errorDiv').show();
                    break;
                case "5":

                    $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button>" + '<%=  MSG.Show("Member_Deactivation") %>' + "");
                    $('#errorDiv').removeClass().addClass("alert alert-error");
                    $('#errorDiv').show();
                    break;
                case "3":

                    $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button>" + '<%=  MSG.Show("Required_username") %>' + "");
                    $('#errorDiv').removeClass().addClass("alert alert-error");
                    $('#errorDiv').show();
                    break;
            }

            $("#<%=txtfname.ClientID%>").val(jsonData[0].fname);
            $('#ddlquestion').val(jsonData[0].firstS_Qid);
            // *************   Personal Details 
            $("#<%= ddltitle.ClientID%>").val(jsonData[0].title);
            $("#<%= txtpan.ClientID%>").val(jsonData[0].pancard);
            var pancard1 = $("#<%= txtpan.ClientID%>").val();
            if (pancard1 == "") {

            }
            else {

                $("#<%= txtpan.ClientID%>").attr('disabled', 'disabled');
            }
            $("#<%= txtfname.ClientID%>").val(jsonData[0].fname);
            $("#<%= txtMName.ClientID%>").val(jsonData[0].mName);
            $("#<%= txtlname.ClientID%>").val(jsonData[0].lname);
            $("#<%= txtfh.ClientID%>").val(jsonData[0].fat_husName);

            if (jsonData[0].Gender == 0 || jsonData[0].Gender == "0") {
                $("#<%= ddlgender.ClientID%>").val(0)
            }
            if (jsonData[0].Gender == 1 || jsonData[0].Gender == "1") {
                $("#<%= ddlgender.ClientID%>").val(1)
            }
            if (jsonData[0].Gender == 2 || jsonData[0].Gender == "2") {
                $("#<%= ddlgender.ClientID%>").val(2)
            }


            $("#txtdob").val(jsonData[0].dob);
            $("#<%= txtmobilecode.ClientID%>").val();
            $("#<%= txtmobile.ClientID%>").val(jsonData[0].mobile);
            $("#<%= txtemail.ClientID%>").val(jsonData[0].emailID);

            //*********************** Login Details
            $("#<%= txtusername.ClientID%>").val(jsonData[0].loginid);
            $('#ddlquestion').val(jsonData[0].firstS_Qid);
            $("#<%= txtanswer.ClientID%>").val(jsonData[0].firstS_ANS);

            //************************ Address Details
            $("#<%= txtaddress.ClientID%>").val(jsonData[0].address);

            $("#<%= txtpincode.ClientID%>").val(jsonData[0].pincode);
            $("#<%= ddlstate.ClientID%>").val(jsonData[0].sid);

            
            
            <%--$("#<%= ddlDsistrict.ClientID%>").val(jsonData[0].pancheck);--%>

            //********************** Bank Details
            $("#<%= txtbankname.ClientID%>").val(jsonData[0].coreBank);
            $("#<%= txtifsccode.ClientID%>").val(jsonData[0].IFSCCode);
            $("#<%= txtaccountno.ClientID%>").val(jsonData[0].accountNo);
            $("#<%= txtbankaddress.ClientID%>").val(jsonData[0].branchCode);

            $("#<%= txtTIN.ClientID%>").val(jsonData[0].TIN);
            $("#<%= txtSSS.ClientID%>").val(jsonData[0].SSS);
            $("#<%= txtMotherName.ClientID%>").val(jsonData[0].motherName);
            $("#<%= txtMName.ClientID%>").val(jsonData[0].mName);
            $("#<%= txtNationality.ClientID%>").val(jsonData[0].Nationality);
            $("#<%= txtPlaceOfBirth.ClientID%>").val(jsonData[0].PlaceOfBirth);

            $("#<%= ddlcity.ClientID%>").val(jsonData[0].oCity);


            UpdateRequired();
        }
        //_______________________________________________ Cancel Button _____________________________

        function BindCity() {
            var CID = $("#<%= ddlstate.ClientID%>").val();
            alert(CID);
            $.ajax({
                type: "POST",
                url: "../BOA/Getdata.asmx/Getcity",
                data: "{ CID:'" + CID + "' }",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: BindCity,
                error: function (xhr, status, error) {
                    alert('aa');
                }

            });
        }
        function BindCity(Result) {
                var table = '<option  value="0" >  Select City  </option>';
                var jsonData = Result.d;
                for (var iCount = 0; iCount < jsonData.length; iCount++) {
                    table += '<option value=' + jsonData[iCount].CTID + '>' + jsonData[iCount].cityName + '</option>';
                }
                $("#<%= ddlcity.ClientID%>").html(table);
        }
        

        function Cancel() {
            window.location.assign("Default.aspx");
        }

        //__________________________________________________Update Required__________________________

        function UpdateRequired() {
            var tilte = "";
            var First_name = "";
            var Middle_name = "";
            var last_name = "";
            var gender = "";
            var genderID = "";
            var gendername = "";
            var dateofbirth = "";
            var fatherhusband = "";
            var country_Code_mobile = "";
            var mobile_no = "";
            var email_id = "";
            var pancard = "";

            var PlaceOfBirth = "";
            var TIN = "";
            var SSS = "";
            var Nationality = "";
            var MothersMaidenName = "";


            tilte = $("#<%= ddltitle.ClientID%>").val();
            First_name = $("#<%= txtfname.ClientID%>").val();
            Middle_name = $("#<%= txtMName.ClientID%>").val();
            last_name = $("#<%= txtlname.ClientID%>").val();
            fatherhusband = $("#<%= txtfh.ClientID%>").val();
            var gndr = document.getElementById('<%= ddlgender.ClientID %>')
            var genderID = gndr.options[gndr.selectedIndex].value;
            var gendername = gndr.options[gndr.selectedIndex].text;
            dateofbirth = $("#txtdob").val();
            
            countrycode = document.getElementById('<%=txtmobilecode.ClientID%>')
            country_Code_mobile = countrycode.options[countrycode.selectedIndex].text;
            <%--//$("#<%= txtmobilecode.ClientID%>").val(Text);--%>
            mobile_no = $("#<%= txtmobile.ClientID%>").val();
            email_id = $("#<%= txtemail.ClientID%>").val();
            pancard = $("#<%= txtpan.ClientID%>").val();

            mName = $("#<%= txtMName.ClientID%>").val();
            PlaceOfBirth = $("#<%=txtPlaceOfBirth.ClientID%>").val();
            TIN = $("#<%= txtTIN.ClientID%>").val();
            SSS = $("#<%= txtSSS.ClientID%>").val();
            Nationality = $("#<%= txtNationality.ClientID%>").val();
            MothersMaidenName = $("#<%= txtMotherName.ClientID%>").val();


            // Address Details Added
            var country = "";
            var state = "";
            var city = "";
            var address = "";
            var landmark = "";
            var pincode = "";
            var parm = document.getElementById('<%= ddlcountry.ClientID %>')
            var Countryid = parm.options[parm.selectedIndex].value;
            var CountryName = parm.options[parm.selectedIndex].text;
            var parm2 = document.getElementById('<%= ddlstate.ClientID %>');
            var stateid = "0";//parm2.options[parm2.selectedIndex].value;
            var Statename = parm2.options[parm2.selectedIndex].text;
            var parmD = document.getElementById('<%= ddlDsistrict.ClientID %>');
            var distID = parmD.options[parmD.selectedIndex].value;
            var distName = parmD.options[parmD.selectedIndex].text;
           // var parm3 = document.getElementById('<%= ddlcity.ClientID %>');
            var CityID = '0'// parm3.options[parm3.selectedIndex].value;
            var Cityname = $("#<%= ddlcity.ClientID%>").val();
            address = $("#<%= txtaddress.ClientID%>").val();

            pincode = $("#<%= txtpincode.ClientID%>").val();
            // Login Details Added
            var username = "";
            var password = "";
            var transactioncode = "";
            var QuestionID = "";
            var QuestionName = "";
            var Answer = "";
            username = $("#<%= txtusername.ClientID%>").val();

            var QuestionID = $('#ddlquestion').val();
            // QuestionName = parm4.options[parm4.selectedIndex].text;

            Answer = "" // $("#<%= txtanswer.ClientID%>").val("AA");
            //   Bank Details Added
            var Bankname = "";
            var Branchcode = "";
            var ifsccvode = "";
            var accountnumber = "";
            var bankaddress = "";
            Bankname = $("#<%= txtbankname.ClientID%>").val();
            Branchcode = "";
            ifsccvode = $("#<%= txtifsccode.ClientID%>").val();
            accountnumber = $("#<%= txtaccountno.ClientID%>").val();
            bankaddress = $("#<%= txtbankaddress.ClientID%>").val();
            if (tilte == "" || First_name == "" || last_name == "" || dateofbirth == "" || genderID == "" || mobile_no == "" || email_id == "" || stateid == "" || Statename == "" || CityID == "" || Cityname == "" || pincode == "" || address == "" || landmark == "" || Bankname == "" || bankaddress == "" || ifsccvode == "" || accountnumber == "" || Countryid == "" || fatherhusband == "" || distID == "" || distName == "" || pancard == "" || nomnames == "" || relations == "") {
                $('#div_U').show();

            }

        }
        //_______________________________________________ Save Button _____________________________

        function SaveData() {
            debugger;
            var errorText = '';
            //  Personal Details Added
            // Validation
            var tilte = "";
            var First_name = "";
            //var Middle_name = "";
            var last_name = "";
            var gender = "";
            var genderID = "";
            var gendername = "";
            var dateofbirth = "";
            var fatherhusband = "";
            var country_Code_mobile = "";
            var mobile_no = "";
            var email_id = "";
            var pancard = "";
            var nomnames = "";
            var relations = "";

            var mName = "";
            var PlaceOfBirth = "";
            var TIN = "";
            var SSS = "";
            var Nationality = "";
            var MothersMaidenName = "";


            tilte = $("#<%= ddltitle.ClientID%>").val();
            First_name = $("#<%= txtfname.ClientID%>").val();
            //Middle_name = $("#<%= txtMName.ClientID%>").val();
            last_name = $("#<%= txtlname.ClientID%>").val();
            fatherhusband = $("#<%= txtfh.ClientID%>").val();
            var gndr = document.getElementById('<%= ddlgender.ClientID %>')
            var genderID = gndr.options[gndr.selectedIndex].value;
            var gendername = gndr.options[gndr.selectedIndex].text;           
            dateofbirth = $("#txtdob").val();
            countrycode = document.getElementById('<%=txtmobilecode.ClientID%>')
            country_Code_mobile = countrycode.options[countrycode.selectedIndex].text; <%--//$("#<%= txtmobilecode.ClientID%>").val(Text);--%>
            mobile_no = $("#<%= txtmobile.ClientID%>").val();
            email_id = $("#<%= txtemail.ClientID%>").val();
            pancard = $("#<%= txtpan.ClientID%>").val();

            mName = $("#<%= txtMName.ClientID%>").val();
            PlaceOfBirth = $("#<%=txtPlaceOfBirth.ClientID%>").val();
            TIN = $("#<%= txtTIN.ClientID%>").val();
            SSS = $("#<%= txtSSS.ClientID%>").val();
            Nationality = $("#<%= txtNationality.ClientID%>").val();
            MothersMaidenName = $("#<%= txtMotherName.ClientID%>").val();

            // Address Details Added
            var country = "";
            var state = "";
            var city = "";
            var address = "";
            var landmark = "";
            var pincode = "";
            var parm = document.getElementById('<%= ddlcountry.ClientID %>')
            var Countryid = parm.options[parm.selectedIndex].value;
            var CountryName = parm.options[parm.selectedIndex].text;

            var parm2 = document.getElementById('<%= ddlstate.ClientID %>');
            var stateid = parm2.options[parm2.selectedIndex].value;
            var Statename = parm2.options[parm2.selectedIndex].text;

            <%--  var parmD = document.getElementById('<%= ddlDsistrict.ClientID %>');--%>
            var distID = 0; //parmD.options[parmD.selectedIndex].value;
            var distName = $("#<%= ddlDsistrict.ClientID%>").val();//parmD.options[parmD.selectedIndex].text;

            //var parm3 = document.getElementById('<%= ddlcity.ClientID %>');
            var CityID = "0";//parm3.options[parm3.selectedIndex].value;
            var Cityname = $("#<%= ddlcity.ClientID %>").val(); ;// parm3.options[parm3.selectedIndex].text;

            address = $("#<%= txtaddress.ClientID%>").val();
            pincode = $("#<%= txtpincode.ClientID%>").val();
            // Login Details Added
            var username = "";
            var password = "";
            var transactioncode = "";
            var QuestionID = "";
            var QuestionName = "";
            var Answer = "";
            username = $("#<%= txtusername.ClientID%>").val();

            var QuestionID = $('#ddlquestion').val();
            // QuestionName = parm4.options[parm4.selectedIndex].text;

            Answer = "" // $("#<%= txtanswer.ClientID%>").val("AA");
            //   Bank Details Added
            var Bankname = "";
            var Branchcode = "";
            var ifsccvode = "";
            var accountnumber = "";
            var bankaddress = "";
            Bankname = $("#<%= txtbankname.ClientID%>").val();
            Branchcode = "";
            ifsccvode = $("#<%= txtifsccode.ClientID%>").val();
            accountnumber = $("#<%= txtaccountno.ClientID%>").val();
            bankaddress = $("#<%= txtbankaddress.ClientID%>").val();

            //___________________________ Validate
            if (tilte == "") {
                errorText = "" + '<%=  MSG.Show("Valid_Title") %>' + " <br>";
            }
            if (First_name == "") {
                errorText = "" + '<%=  MSG.Show("Valid_FName") %>' + "<br>";
            }
           <%-- if (last_name == "") {
                errorText = "" + '<%=  MSG.Show("Valid_LName") %>' + "<br>";
            }--%>
            if (genderID == "") {
                errorText = "" + '<%=  MSG.Show("Select_Gender") %>' + " <br>";
            }
            if (dateofbirth == "") {
                errorText = "" + '<%=  MSG.Show("Valid_DOB") %>' + "<br>";
            }
            <%--if (country_Code_mobile == "") {
                errorText = "" + '<%=  MSG.Show("Valid_MobCode") %>' + "<br>";
            }--%>
            if (mobile_no == "") {
                errorText = "" + '<%=  MSG.Show("Valid_MobNo") %>' + "<br>";
            }
            if (email_id == "") {
                errorText = "" + '<%=  MSG.Show("Invalid_Email") %>' + "<br>";
            }
            if (Countryid == "") {
                errorText = "" + '<%=  MSG.Show("Valid_Country") %>' + "<br>";
            }
           <%-- if (stateid == "") {
                errorText = "" + '<%=  MSG.Show("Valid_State") %>' + "<br>";
            }--%>
           <%-- if (CityID == "") {
                errorText = "" + '<%=  MSG.Show("Valid_City") %>' + "<br>";
            }--%>
            if (address == "") {
                errorText = "" + '<%=  MSG.Show("Valid_Address") %>' + "<br>";
            }
            if (pincode == "") {
                errorText = "" + '<%=  MSG.Show("Valid_Pincode") %>' + "<br>";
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
            <%--if ($("span").hasClass("input-error")) {
                $('html, body').animate({ scrollTop: 0 }, '0.2');
                $('#errorDiv').html(" <button data-dismiss='alert' class='close'>×</button>" + '<%=  MSG.Show("Remove_Error") %>' + "");
                $('#errorDiv').removeClass().addClass("alert alert-error");
                $('#errorDiv').show();
                return false;
            }--%>

            Update_Profile_Save(tilte, First_name, last_name, fatherhusband, dateofbirth, genderID, mobile_no, country_Code_mobile, email_id, stateid, Statename, CityID, Cityname, pincode, address, '', ViewstateUsername, QuestionID, Answer, Bankname, bankaddress, ifsccvode, accountnumber, Countryid, distID, distName, pancard, nomnames, relations, mName, PlaceOfBirth, TIN, SSS, Nationality, MothersMaidenName)


        }

        function Update_Profile_Save(tilte, First_name, last_name, fatherhusband, dateofbirth, genderID, mobile_no, country_Code_mobile, email_id, stateid, Statename, CityID, Cityname, pincode, address, landmark, ViewstateUsername, QuestionID, Answer, Bankname, bankaddress, ifsccvode, accountnumber, Countryid, distID, distName, pancard, nomnames, relations, mName, PlaceOfBirth, TIN, SSS, Nationality, MothersMaidenName) {
            debugger;
            $.ajax({
                type: "POST",
                url: "Getdata_member.asmx/UpdateMemberProfile1",
                data: "{regno:'',QueryType:'update' ,intResult:'0',title:'" + tilte + "',fname:'" + First_name + "', lname:'" + last_name + "',fatherName:'" + fatherhusband + "',dob:'" + dateofbirth + "',Gender:'" + genderID + "',mobile:'" + mobile_no + "', mobcode: '" + country_Code_mobile + "', emailID:'" + email_id + "',sid:'" + stateid + "',oState:'" + Statename + "',Ctid:'" + CityID + "',oCity:'" + Cityname + "',pincode:'" + pincode + "',address:'" + address + "',LandMark:'" + landmark + "',LoginID:'" + ViewstateUsername + "',firstS_Qid:'" + QuestionID + "',firstS_ANS:'" + Answer + "',coreBank:'" + Bankname + "',bankaddress:'" + bankaddress + "',IFSCCode:'" + ifsccvode + "',accountNo:'" + accountnumber + "',CountryID:'" + Countryid + "',distid:'" + distID + "',distName:'" + distName + "',pancard:'" + pancard + "',nomname:'" + nomnames + "',relation:'" + relations + "', mName:'"+ mName +"', PlaceOfBirth:'"+ PlaceOfBirth +"', TIN:'"+ TIN +"', SSS:'"+ SSS +"', Nationality:'"+ Nationality +"', MothersMaidenName:'"+ MothersMaidenName +"'}",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: SavDetailsSuccess,
                error: function (xhr, status, error) {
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
                    $('html, body').animate({ scrollTop: 0 }, '0.2');
                    $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button>" + '<%=  MSG.Show("Invalid_UpdateProfile") %>' + "");
                    $('#errorDiv').removeClass().addClass("alert alert-error");
                    $('#errorDiv').show();
                    $('#InfoDiv').hide();
                    break;
                case "1":
                    $("#btSubmit").attr("disabled", "disabled");
                    $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button>" + '<%=  MSG.Show("Valid_UpdateProfile") %>' + "");
                    $('#errorDiv').removeClass().addClass("alert alert-success");
                    $('#errorDiv').show();

                    $('#InfoDiv').html("<button data-dismiss='alert' class='close'>×</button>" + '<%=  MSG.Show("Valid_UpdateProfile") %>' + "");
                    $('#InfoDiv').removeClass().addClass("alert alert-success");
                    $('#InfoDiv').show();
                    alert("Congratulations Your Profile had Updated Successfully.");
                    return false;
                    break;
            }



        }


        function Profile_caption() {
            $.ajax({
                type: "POST",
                url: "../BOA/Getdata.asmx/GetprofileCation",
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
            if (jsonData[6].keyword == "Personal") {
                $('#header_login').html(jsonData[6].headername);
            }
            if (jsonData[9].keyword == "fName") {
                $('#lblfname').html(jsonData[9].headername);


            }
            if (jsonData[10].keyword == "lName") {
                $('#lname').html(jsonData[10].headername);

            }
            if (jsonData[11].keyword == "gender") {
                $('#lbl_gender').html(jsonData[11].headername);

            }
            if (jsonData[12].keyword == "Mobile") {
                $("#lb_mobile_No").html(jsonData[12].headername);

            }
            if (jsonData[7].keyword == "Email") {
                $('#lbl_email_address').html(jsonData[7].headername);
            }
            //if (jsonData[8].keyword == "Pan") {
            //    $('#lab_pan_NO').html(jsonData[8].headername);

            //}

            if (jsonData[13].keyword == "Login") {
                $('#login_header').html(jsonData[13].headername);

            }

            if (jsonData[14].keyword == "username") {
                $('#lbl_usernamelogin').html(jsonData[14].headername);

            }
            if (jsonData[17].keyword == "SecurityPin") {
                $('#lbl_security').html(jsonData[17].headername);

            }
            if (jsonData[15].keyword == "password") {
                $('#lbl_password').html(jsonData[15].headername);

            }
            if (jsonData[16].keyword == "confPassword") {
                $('#lbl_repass').html(jsonData[16].headername);

            }
            if (jsonData[18].keyword == "confSecurityPin") {
                $('#lbl_confirmsecurity').html(jsonData[18].headername);

             }


            if (jsonData[9].sponserlbl == "Deactive") {

                $('#div_border_fname').addClass("hidden");


            }
            if (jsonData[10].sponserlbl == "Deactive") {

                $('#div_border_lname').addClass("hidden");

            }
            if (jsonData[11].sponserlbl == "Deactive") {

                $('#div_gender').addClass("hidden");

            }
            if (jsonData[12].sponserlbl == "Deactive") {

                $('#div1_mo').addClass("hidden");

            }

            if (jsonData[14].sponserlbl == "Deactive") {

                $('#div1_username').addClass("hidden");

            }
            if (jsonData[15].sponserlbl == "Deactive") {

                $('#div1_pass').addClass("hidden");

            }
            if (jsonData[7].sponserlbl == "Deactive") {

                $('#div1_email').addClass("hidden");

            }
            if (jsonData[8].sponserlbl == "Deactive") {

                $('#div1_pan').addClass("hidden");

            }
            if (jsonData[17].sponserlbl == "Deactive") {

                $('#div4').addClass("hidden");

            }







        }
    </script>
    <script>
        function ValidatePAN(Obj) {
            /************/
            //debugger;
            pancardno = $("#<%= txtpan.ClientID%>").val();
            if (pancardno.length > 0) {
                if (pancardno.length >= 11) {
                    $('#div1_pan').removeClass("success").addClass("error");
                    $('#span1_pan').removeClass("input-warning tooltips input-success tooltips").addClass("text-error ");
                    $('#i1_pan').removeClass("icon-warning-sign icon-ok").addClass("icon-exclamation-sign");
                    $('#span1_pan').html("Please Enter  10 Digit Pan No ");
                   // document.getElementById("div1_pan").style.color = "red";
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
                            //document.getElementById("div1_pan").style.color = "red";
                            return false;
                        }
                        if (code.test(code_chk) == false) {
                            $('#div1_pan').removeClass("success").addClass("error");
                            $('#span1_pan').removeClass("input-warning tooltips input-success tooltips").addClass("text-error");
                            $('#i1_pan').removeClass("icon-warning-sign icon-ok").addClass("icon-exclamation-sign");
                            $('#span1_pan').html("Please Enter Valid Pan No ");
                           // document.getElementById("div1_pan").style.color = "red";
                            return false;
                        }
                        $('#div1_pan').removeClass("error").addClass("success");
                        $('#span1_pan').removeClass("input-error tooltips input-warning tooltips").addClass("input-success tooltips");
                        $('#i1_pan').removeClass("icon-warning-sign icon-exclamation-sign").addClass("icon-ok");
                        $('#span1_pan').html("");
                       // document.getElementById("div1_pan").style.color = "green";
                        CHECKPANCARD(pancardno);
                        return true;
                    }

                }
            }
            else {
                $('#div1_pan').addClass("error");
                $('#span1_pan').removeClass("input-success tooltips input-error tooltips").addClass("text-error ");
                $('#i1_pan').removeClass("icon-exclamation-sign icon-ok").addClass("icon-warning-sign");
                $('#span1_pan').html("Please Enter Pan No ");
               // document.getElementById("div1_pan").style.color = "red";
            }


        }
        function CHECKPANCARD(PANNO) {
            var loginid = PANNO;
            $.ajax({
                type: "POST",
                url: "../BOM/Getdata_member.asmx/CheckPancard",
                data: "{ username:'" + loginid + "' }",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: Successfun2,
                error: function (xhr, status, error) {
                    alert(error);
                }

            });
        }
        function Successfun2(Result2) {
            var jsonData = Result2.d;
            switch (Result2.d) {
                case "true":
                    $('#div1_pan').removeClass("success").addClass(" error");
                    $('#span1_pan').removeClass("input-warning tooltips input-success tooltips").addClass("input-danger tooltips");
                    $('#i1_pan').removeClass("icon-warning-sign icon-ok").addClass("icon-exclamation-sign");
                    $('#span1_pan').html("Pan No already Exist ");
                    //document.getElementById("div1_pan").style.color = "red";
                    return true;
                    break;
                case "false":
                    $('#div1_pan').removeClass("error").addClass("success");
                    $('#span1_pan').removeClass("input-danger tooltips input-warning tooltips").addClass("input-success tooltips");
                    $('#i1_pan').removeClass("icon-warning-sign icon-exclamation-sign").addClass("icon-ok");
                    //document.getElementById("div1_pan").style.color = "green";
                    return false;
                    break;
            }

        }
        //__________________________________________________  Check First Name _________________________________
        function fnameValidate() {

            var fname = $("#<%=txtfname.ClientID%>").val();
            var letters = /^[A-Za-z]+$/;
            if (fname > 0 || fname == "" || !letters.test(fname)) {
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

            
            var lname = $("#<%= txtlname.ClientID%>").val();
          
            var letters = /^[A-Za-z ]+$/;

            if (lname > 0 || lname == "" || !letters.test(lname)) {
                $('#div_border_lname').removeClass("success ").addClass("error");
                $('#span_id_lname').removeClass("input-warning tooltips input-success tooltips").addClass("text-error");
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

     
        //__________________________________________________  Check Father  / Husband Name _________________________________
        function fhnameValidate() {

            var fhlname = $("#<%=txtfh.ClientID%>").val();
            var letters = /^[A-Za-z]+$/;

        }
        //__________________________________________________  Check Gender _________________________________

        function genderValidation() {
            //debugger;
            var a = document.getElementById("ctl00_ContentPlaceHolder1_ddlgender").value;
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

            var mobilenumber = document.getElementById("ctl00_ContentPlaceHolder1_txtmobile").value;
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
            var Emailid = document.getElementById("ctl00_ContentPlaceHolder1_txtemail").value;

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

            var address = $("#<%=txtaddress.ClientID%>").val();


            if (address.length <= 6 || address == "") {
                $('#div1_address').removeClass().addClass("control-group error");
                $('#span1_address').removeClass("input-warning tooltips input-success tooltips").addClass("input-error tooltips");
                $('#i1_address').removeClass("icon-warning-sign icon-ok").addClass("icon-exclamation-sign");
                return false;
            }
            else {

                $('#div1_address').removeClass().addClass("control-group success");
                $('#span1_address').removeClass("input-error tooltips input-warning tooltips").addClass("input-success tooltips");
                $('#i1_address').removeClass("icon-warning-sign icon-exclamation-sign").addClass("icon-ok");
                return false;
            }
        }

        //__________________________________________________  Check PinCode  _________________________________
        function PinValidate() {

            var Pin = $("#<%=txtpincode.ClientID%>").val();
            if (Pin.length <= 5 || Pin > 7) {
                $('#div1_pin').removeClass().addClass("control-group success");
                $('#span1_pin').removeClass("input-error tooltips input-warning tooltips").addClass("input-success tooltips");
                $('#i1_pin').removeClass("icon-warning-sign icon-exclamation-sign").addClass("icon-ok");
                return false;
            }
            else {
                $('#div1_pin').removeClass().addClass("control-group error");
                $('#span1_pin').removeClass("input-warning tooltips input-success tooltips").addClass("input-error tooltips");
                $('#i1_pin').removeClass("icon-warning-sign icon-ok").addClass("icon-exclamation-sign");
                return false;
            }
        }
        //__________________________________________________  Check  Password    _________________________________
        function Password() {


            pass = "";

            if (pass == "") {
                $('#div1_pass').removeClass().addClass("control-group error");
                $('#span1_pass').removeClass("input-warning tooltips input-success tooltips").addClass("input-error tooltips");
                $('#i1_pass').removeClass("icon-warning-sign icon-ok").addClass("icon-exclamation-sign");
                return false;
            }
            if (pass.length <= 3) {
                $('#div1_pass').removeClass().addClass("control-group warning");
                $('#span1_pass').removeClass("input-success tooltips input-error tooltips").addClass("input-warning tooltips");
                $('#i1_pass').removeClass("icon-exclamation-sign icon-ok").addClass("icon-warning-sign");
            }
            else {
                $('#div1_pass').removeClass().addClass("control-group success");
                $('#span1_pass').removeClass("input-error tooltips input-warning tooltips").addClass("input-success tooltips");
                $('#i1_pass').removeClass("icon-warning-sign icon-exclamation-sign").addClass("icon-ok");
                return false;
            }


        }

        //__________________________________________________  Check Repassword    _________________________________
        function Repassword() {


            re = "";
            pass = "";
            if (re == pass) {
                $('#div1_re').removeClass().addClass("control-group success");
                $('#span1_re').removeClass("input-error tooltips input-warning tooltips").addClass("input-success tooltips");
                $('#i1_re').removeClass("icon-warning-sign icon-exclamation-sign").addClass("icon-ok");
                return false;
            }
            if (re.length < 3) {
                $('#div1_re').removeClass().addClass("control-group error");
                $('#span1_re').removeClass("input-warning tooltips input-success tooltips").addClass("input-error tooltips");
                $('#i1_re').removeClass("icon-warning-sign icon-ok").addClass("icon-exclamation-sign");
                return false;
            }
            else {
                $('#div1_re').removeClass().addClass("control-group error");
                $('#span1_re').removeClass("input-warning tooltips input-success tooltips").addClass("input-error tooltips");
                $('#i1_re').removeClass("icon-warning-sign icon-ok").addClass("icon-exclamation-sign");
                return false;
            }
        }
    </script>
    <script>

        //_____________________________ Link Click on Change Passsword

        function link_changepassword2() {
            document.getElementById("PasswordTransactionSubmit").disabled = false;
            $('#ErrorDiv_Popup12').html("<button data-dismiss='alert' class='close'>×</button> Are You Sure Change Security Pin To This User '<strong>" + ViewstateUsername + "<strong>'  ?");
            $('#ErrorDiv_Popup12').removeClass().addClass("alert alert-warning");
            $('#ErrorDiv_Popup12').show();


        }

        //______________________________________ Submit Button Change Password


        function changepassword2() {

            <%--if ($("span").hasClass("input-error")) {
                $('#ErrorDiv_Popup12').html(" <button data-dismiss='alert' class='close'>×</button> " + '<%=  MSG.Show("Remove_Error") %>' + "");
                $('#ErrorDiv_Popup12').removeClass().addClass("alert alert-error");
                $('#ErrorDiv_Popup12').show();
            }
            else {
                $('#ErrorDiv_Popup12').hide();--%>
                updatePassword2();
            //}

        }
        function updatePassword2(Loginid) {
            var loginid = ViewstateUsername;
            var oldpassword = $("#<%=txt_p_old2.ClientID%>").val();
            var newPassword = $("#<%=txt_p_new2.ClientID%>").val();

            var repassword = $("#<%=txt_p_re2.ClientID%>").val();
            if (oldpassword == "") {
                $('#ErrorDiv_Popup12').html("<button data-dismiss='alert' class='close'>×</button>Please Enter Previous Pin");
                $('#ErrorDiv_Popup12').removeClass().addClass("alert alert-error");
                $('#ErrorDiv_Popup12').show();
                return false;
            }

            if (newPassword == "") {
                $('#ErrorDiv_Popup12').html("<button data-dismiss='alert' class='close'>×</button>Please Enter New Pin");
                $('#ErrorDiv_Popup12').removeClass().addClass("alert alert-error");
                $('#ErrorDiv_Popup12').show();
                return false;
            }

            if (newPassword != repassword) {
                $('#ErrorDiv_Popup12').html("<button data-dismiss='alert' class='close'>×</button>Re-Pin Not Match");
                $('#ErrorDiv_Popup12').removeClass().addClass("alert alert-error");
                $('#ErrorDiv_Popup12').show();
                return false;
            }



            $.ajax({
                type: "POST",
                url: "getData_member.asmx/UpdateTransPasswordMember",
                data: "{loginid:'" + loginid + "',oldpassword:'" + oldpassword + "' ,newpassword:'" + newPassword + "'}",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: updatepasswordSuccess2,
                error: function (xhr, status, error) {
                    $('#ErrorDiv_Popup12').html("<button data-dismiss='alert' class='close'>×</button>" + '<%=  MSG.Show("Technical_Error") %>' + "");
                    $('#ErrorDiv_Popup12').removeClass().addClass("alert alert-error");
                    $('#ErrorDiv_Popup12').show();
                }

            });

            }

            function updatepasswordSuccess2(ResultUpdatePassword2) {
                var jsonData = ResultUpdatePassword2.d;
                switch (ResultUpdatePassword2.d) {
                    case "false":
                        $('#ErrorDiv_Popup12').html("<button data-dismiss='alert' class='close'>×</button>" + '<%=  MSG.Show("Invalid_Transchange") %>' + "");
                        $('#ErrorDiv_Popup12').removeClass().addClass("alert alert-error");
                        $('#ErrorDiv_Popup12').show();
                        break;
                    case "true":
                       // document.getElementById("PasswordTransactionSubmit").disabled = true;
                        $('#ErrorDiv_Popup12').html("<button data-dismiss='alert' class='close'>×</button> Congratulations, <strong" + ViewstateUsername + "</strong> Your have been Successfully Changed. !!");
                        $('#ErrorDiv_Popup12').removeClass().addClass("alert alert-success");
                        $('#ErrorDiv_Popup12').show();
                        break;
                }


            }

            function NewPassword2() {
                pass = $("#<%=txt_p_new2.ClientID%>").val();
                if (pass == "") {
                    $('#div1_new2').removeClass().addClass("control-group error");
                    $('#span1_new2').removeClass().addClass("input-error tooltips");
                    $('#i1_new2').removeClass().addClass("icon-exclamation-sign");
                    $('#span1_new2').html("Please Enter Pin");
                    return false;
                }
                if (pass.length <= 3) {
                    $('#div1_new2').removeClass().addClass("control-group warning");
                    $('#span1_new2').removeClass().addClass("input-warning tooltips");
                    $('#i1_new2').removeClass().addClass("icon-warning-sign");
                    $('#span1_new2').html("Pin Should Be More Then 3 Latter");
                    return false;
                }
                else {
                    $('#div1_new2').removeClass().addClass("control-group success");
                    $('#span1_new2').removeClass().addClass("input-success tooltips");
                    $('#i1_new2').removeClass().addClass("icon-ok");
                    $('#span1_new2').html("");
                    return false;
                }
            }
            //________________________________________________ Check Previoue Password _________________________________


            function checkoldPassword2() {
                var old_password2 = $("#<%=txt_p_old2.ClientID%>").val();
                $.ajax({
                    type: "POST",
                    url: "../BOA/getData.asmx/CheckOldTransPassword",
                    data: "{ loginid:'" + ViewstateUsername + "',oldpassword:'" + old_password2 + "'}",
                    contentType: "application/json; charset=utf-8",
                    dataType: "json",
                    success: checkoldPasswordSuccess2,
                    error: function (xhr, status, error) {

                    }

                });
            }
            function checkoldPasswordSuccess2(Resultold2) {
                var jsonData = Resultold2.d;
                switch (Resultold2.d) {
                    case "true":
                        $('#div1_old2').removeClass().addClass("control-group success");
                        $('#span1_old2').removeClass().addClass("input-success tooltips");
                        $('#i1_old2').removeClass().addClass("icon-ok");
                        $('#span1_old2').html("");
                        break;
                    case "false":
                        $('#div1_old2').removeClass().addClass("control-group error");
                        $('#span1_old2').removeClass().addClass("input-error tooltips");
                        $('#i1_old2').removeClass().addClass("icon-exclamation-sign");
                        $('#span1_old2').html("Please Enter Correct Pin");
                        break;
                }

            }
            //________________________________________________ Check Repassword  Password _________________________________
            function RepasswordP2() {
                repa2 = $("#<%=txt_p_re2.ClientID%>").val();
                pass2 = $("#<%=txt_p_new2.ClientID%>").val();
                if (pass2 != repa2) {
                    $('#div1_repassword2').removeClass().addClass("control-group error");
                    $('#span1_repassword2').removeClass().addClass("input-error tooltips");
                    $('#i1_repassword2').removeClass().addClass("icon-exclamation-sign");
                    $('#span1_repassword2').html("Re-Pin Not Match");
                    return false;
                }
                if (repa2.length <= 3) {
                    $('#div1_repassword2').removeClass().addClass("control-group warning");
                    $('#span1_repassword2').removeClass().addClass("input-warning tooltips");
                    $('#i1_repassword2').removeClass().addClass("icon-warning-sign");
                    $('#span1_repassword2').html("Re-Pin Not Match");
                    return false;
                }
                else {
                    $('#div1_repassword2').removeClass().addClass("control-group success");
                    $('#span1_repassword2').removeClass().addClass("input-success tooltips");
                    $('#i1_repassword2').removeClass().addClass("icon-ok");
                    $('#span1_repassword2').html("");
                    return false;
                }
            }

    </script>
    <script>

        //_____________________________ Link Click on Change Passsword

        function link_changepassword() {
            document.getElementById("btSubmit").disabled = false;
            $('#ErrorDiv_Popup1').html("<button data-dismiss='alert' class='close'>×</button> Are You Sure Change Paswssword to this user '<strong>" + ViewstateUsername + "<strong>'  ?");
            $('#ErrorDiv_Popup1').removeClass().addClass("alert alert-warning");
            $('#ErrorDiv_Popup1').show();


        }
           
        function isNumber(evt) {
            evt = (evt) ? evt : window.event;
            var charCode = (evt.which) ? evt.which : evt.keyCode;
            if (charCode > 31 && (charCode < 48 || charCode > 57)) {
                return false;
            }
            return true;
        }

    </script>
    <script>

        function NewPassword() {
            pass = $("#<%=txt_p_new.ClientID%>").val();
            if (pass == "") {
                $('#div1_new').removeClass().addClass("control-group error");
                $('#span1_new').removeClass().addClass("input-error tooltips");
                $('#i1_new').removeClass().addClass("icon-exclamation-sign");
                $('#span1_new').html("Please Enter Password");
                return false;
            }
            if (pass.length <= 3) {
                $('#div1_new').removeClass().addClass("control-group warning");
                $('#span1_new').removeClass().addClass("input-warning tooltips");
                $('#i1_new').removeClass().addClass("icon-warning-sign");
                $('#span1_new').html("Password Should Be More Then 3 Latter");
                return false;
            }
            else {
                $('#div1_new').removeClass().addClass("control-group success");
                $('#span1_new').removeClass().addClass("input-success tooltips");
                $('#i1_new').removeClass().addClass("icon-ok");
                $('#span1_new').html("");
                return false;
            }
        }


        function RepasswordP() {
            repa = $("#<%=txt_p_re.ClientID%>").val();
            pass = $("#<%=txt_p_new.ClientID%>").val();
            if (pass != repa) {
                $('#div1_repassword').removeClass().addClass("control-group error");
                $('#span1_repassword').removeClass().addClass("input-error tooltips");
                $('#i1_repassword').removeClass().addClass("icon-exclamation-sign");
                $('#span1_repassword').html("RePassword Not Match");
                return false;
            }
            if (repa.length <= 3) {
                $('#div1_repassword').removeClass().addClass("control-group warning");
                $('#span1_repassword').removeClass().addClass("input-warning tooltips");
                $('#i1_repassword').removeClass().addClass("icon-warning-sign");
                $('#span1_repassword').html("RePassword Not Match");
                return false;
            }
            else {
                $('#div1_repassword').removeClass().addClass("control-group success");
                $('#span1_repassword').removeClass().addClass("input-success tooltips");
                $('#i1_repassword').removeClass().addClass("icon-ok");
                $('#span1_repassword').html("");
                return false;
            }
        }


        //______________________________________ Submit Button Change Password


        function changepassword1() {

            <%--if ($("span").hasClass("input-error")) {
                $('#ErrorDiv_Popup1').html(" <button data-dismiss='alert' class='close'>×</button>" + '<%=  MSG.Show("Remove_Error") %>' + "");
                $('#ErrorDiv_Popup1').removeClass().addClass("alert alert-error");
                $('#ErrorDiv_Popup1').show();
            }
            else {
                $('#ErrorDiv_Popup1').hide();--%>
                updatePassword();
            //}

        }
        function updatePassword() {
           // debugger;
            var loginid = ViewstateUsername;
            var oldpassword = $("#<%=txt_p_old.ClientID%>").val();
            var newPassword = $("#<%=txt_p_new.ClientID%>").val();
            var repassword = $("#<%=txt_p_re.ClientID%>").val();
            if (oldpassword == "") {
                $('#ErrorDiv_Popup1').html("<button data-dismiss='alert' class='close'>×</button>Please Enter Previous Password");
                $('#ErrorDiv_Popup1').removeClass().addClass("alert alert-error");
                $('#ErrorDiv_Popup1').show();
                return false;
            }

            if (newPassword == "") {
                $('#ErrorDiv_Popup1').html("<button data-dismiss='alert' class='close'>×</button>Please Enter New Password");
                $('#ErrorDiv_Popup1').removeClass().addClass("alert alert-error");
                $('#ErrorDiv_Popup1').show();
                return false;
            }

            if (newPassword != repassword) {
                $('#ErrorDiv_Popup1').html("<button data-dismiss='alert' class='close'>×</button>Re-Password Not Match");
                $('#ErrorDiv_Popup1').removeClass().addClass("alert alert-error");
                $('#ErrorDiv_Popup1').show();
                return false;
            }
            
            $.ajax({
                type: "POST",
                url: "getData_member.asmx/UpdatePasswordMember",
                data: "{loginid:'" + loginid + "',oldpassword:'" + oldpassword + "' ,newpassword:'" + newPassword + "'}",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: updatepasswordSuccess,
                error: function (xhr, status, error) {
                    $('#ErrorDiv_Popup1').html("<button data-dismiss='alert' class='close'>×</button>" + '<%=  MSG.Show("Technical_Error") %>' + "");
                    $('#ErrorDiv_Popup1').removeClass().addClass("alert alert-error");
                    $('#ErrorDiv_Popup1').show();
                }

            });

            }

            function updatepasswordSuccess(ResultUpdatePassword) {
                var jsonData = ResultUpdatePassword.d;
                debugger;
                switch (ResultUpdatePassword.d) {

                    case "false":
                        $('#ErrorDiv_Popup1').html("<button data-dismiss='alert' class='close'>×</button>" + '<%=  MSG.Show("Invalid_changes") %>' + "");
                        $('#ErrorDiv_Popup1').removeClass().addClass("alert alert-error");
                        $('#ErrorDiv_Popup1').show();
                        break;
                    case "true":
                        //   document.getElementById("btSubmit").disabled = true;
                        $('#ErrorDiv_Popup1').html("<button data-dismiss='alert' class='close'>×</button> Congratulations, <strong" + ViewstateUsername + "</strong> Your have been Successfully Changed. !!");
                        $('#ErrorDiv_Popup1').removeClass().addClass("alert alert-success");
                        $('#ErrorDiv_Popup1').show();
                        break;
                }


            }

            function checkoldPassword() {
                debugger;
                var old_password = $("#<%=txt_p_old.ClientID%>").val();
            $.ajax({
                type: "POST",
                url: "../BOA/getData.asmx/CheckOldPassword",
                data: "{ loginid:'" + ViewstateUsername + "',oldpassword:'" + old_password + "'}",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: checkoldPasswordSuccess,
                error: function (xhr, status, error) {

                }

            });
        }
        function checkoldPasswordSuccess(Resultold) {
            var jsonData = Resultold.d;
            switch (Resultold.d) {
                case "true":
                    $('#div1_old').removeClass("error").addClass("success");
                    $('#span1_old').removeClass().addClass("input-success tooltips");
                    $('#i1_old').removeClass().addClass("icon-ok");
                    $('#span1_old').html("");
                    break;
                case "false":
                    $('#div1_old').removeClass("success").addClass("error");
                    $('#span1_old').removeClass().addClass("text-error");
                    $('#i1_old').removeClass().addClass("icon-exclamation-sign");
                    $('#span1_old').html("Please Enter Correct Password");
                    break;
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
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">
    <div class="app-content content">
        <div class="content-wrapper">
            <div class="content-header row">
                <div class="content-header-left col-md-6 col-12 mb-2 breadcrumb-new">
                    <h3 class="content-header-title mb-0 d-inline-block">Profile Edit</h3>
                    <div class="row breadcrumbs-top d-inline-block">
                        <div class="breadcrumb-wrapper col-12">
                            <ol class="breadcrumb">
                                <li class="breadcrumb-item"><a href="Default.aspx">Home</a>
                                </li>
                                <li class="breadcrumb-item"><a href="#">Profile Manager </a>
                                </li>
                                <li class="breadcrumb-item active"><a href="#">Profile Edit </a>
                                </li>
                            </ol>
                        </div>
                    </div>
                </div>

            </div>
            <div class="content-body">
                <!-- Basic form layout section start -->
                
                    <div class="row match-height">
                        <div class="col-sm-12">
                                <div id="errorDiv"></div>
                        </div>
                        <div class="col-md-6">
                            <div class="card">
                                <div class="card-header">
                                    <h4 class="card-title ft-user" id="header_login">Personal</h4>
                                    <a class="heading-elements-toggle"><i class="la la-ellipsis-v font-medium-3"></i></a>
                                    <div class="heading-elements">
                                        <ul class="list-inline mb-0">
                                            <li><a data-action="collapse"><i class="ft-minus"></i></a></li>
                                            <li><a data-action="reload"><i class="ft-rotate-cw"></i></a></li>
                                            <li><a data-action="expand"><i class="ft-maximize"></i></a></li>
                                            <li><a data-action="close"><i class="ft-x"></i></a></li>
                                        </ul>
                                    </div>
                                    <%--<div id="errorDiv">
                                    </div>--%>
                                </div>
                                <div class="card-content collapse show">
                                    <div class="card-body card-bodyother">

                                        <form class="form">
                                            <div class="form-body">
                                                <div class="row">
                                                    <div class="col-md-6">
                                                <div class="form-group">
                                                    <label>Title</label>
                                                    <asp:DropDownList ID="ddltitle" runat="server" class="form-control" TabIndex="-1"
                                                        data-placement="right" data-original-title="Select Title">
                                                        <asp:ListItem Value="Mr.">Mr.</asp:ListItem>
                                                        <asp:ListItem Value="Mrs.">Mrs.</asp:ListItem>
                                                        <asp:ListItem Value="Ms.">Ms.</asp:ListItem>
                                                        <asp:ListItem Value="Proff.">Proff.</asp:ListItem>
                                                        <asp:ListItem Value="Dr.">Dr.</asp:ListItem>
                                                        <asp:ListItem Value="M/s.">M/s.</asp:ListItem>
                                                        <asp:ListItem Value="Other">Other</asp:ListItem>
                                                    </asp:DropDownList>
                                                </div>
                                                        </div>
                                                    
                                                        <div id="div_border_fname" class="form-group mb-2 col-md-6" style="color:red">
                                                            <label id="lblfname">First </label>&nbsp*
                                                            <asp:TextBox ID="txtfname" CssClass="form-control" runat="server" onkeypress="return onlyAlphabet(event);" onkeyup="fnameValidate();"
                                                                data-placement="right" data-original-title="Enter First Name"></asp:TextBox>
                                                            <span id="span_id_fname" data-original-title="please write a valid First Name"></span>
                                                        </div>
                                                  
                                                    </div>


                                                <div class="row">
                                                    <div class="col-md-6">
                                                        <div class="form-group">
                                                            <label>Middle Name</label>
                                                            <asp:TextBox ID="txtMName" CssClass="form-control" runat="server" data-placement="right"
                                                                data-original-title="Enter Middle Name"></asp:TextBox>
                                                            <span id="span_id_mname" data-original-title="Please write a valid Middle Name"></span>
                                                        </div>
                                                    </div>
                                                    
                                                        <div id="div_border_lname" class="form-group mb-2 col-md-6" style="color:red">
                                                            <label id="lname">Last </label>&nbsp*
                                                            <asp:TextBox ID="txtlname" CssClass="form-control" runat="server" onkeypress="return onlyAlphabet(event);" onkeyup="lnameValidate();" data-placement="right"
                                                                data-original-title="Enter Last Name"></asp:TextBox>
                                                            <span id="span_id_lname" data-original-title="please write a valid Last Name"></span>
                                                        </div>
                                                   
                                                </div>
                                                <div class="row">
                                                    
                                                        <div class="form-group mb-2 col-sm-6" id="div_gender"  style="color: red;">
                                                            <label id="lbl_gender">Select </label>&nbsp*
                                                            <asp:DropDownList ID="ddlgender" runat="server" onchange="genderValidation();" CssClass="form-control" data-placement="right"
                                                                data-original-title="Select Gender">
                                                                <asp:ListItem Value="NULL">-- Select Gender --</asp:ListItem>
                                                                <asp:ListItem Value="1">Male</asp:ListItem>
                                                                <asp:ListItem Value="0">Female</asp:ListItem>                                                        
                                                            </asp:DropDownList>
                                                            <span id="span_id_gender_error" data-original-title="please Select Gender.">
                                                                                                <!--Tooltip-->
                                                                                                <i id="icon_id_gender"></i>
                                                                                                </span>
                                                        </div>
                                                    
                                                    <div class="col-md-6">
                                                        <div class="form-group">
                                                            <label>Place of Birth</label>
                                                            <asp:TextBox ID="txtPlaceOfBirth" runat="server" CssClass="form-control" data-placement="right" data-original-title="Enter Place of birth"></asp:TextBox>
                                                        </div>
                                                    </div>
                                                    </div>

                                                <div class="row">
                                                    <div class="col-md-6">
                                                        <div class="form-group">
                                                            <label>Date of Birth</label>
                                                            <%--<asp:TextBox ID="txtdob" CssClass="form-control" data-mask="99/99/9999" placeholder="DD/MM/YYYY" runat="server" data-placement="right" data-original-title="Enter DOB Ex- DD/MM/YYYY"></asp:TextBox>--%>
                                                            <input type="text" class="form-control" placeholder="Date of birth" id="txtdob" />
                                                        </div>
                                                    </div>
                                                    <div class="col-md-6">
                                                        <div class="form-group">
                                                            <label>Spouse Name</label>
                                                            <asp:TextBox ID="txtfh" CssClass="form-control" onkeyup="fhnameValidate();" runat="server"
                                                                data-placement="right" data-original-title="Enter Spouse Name"></asp:TextBox>
                                                            <span id="span_fh" data-original-title="Please write a valid Spouse Name">
                                                                </span>
                                                        </div>
                                                    </div>
                                                </div>
                                                <div class="row">
                                                    
                                                        <div id="div1_mo"  class="form-inline mb-2 col-sm-6" style="color:red;">
                                                            <label  id="lb_mobile_No" style="padding-bottom: 7px;"> No</label>&nbsp*
                                                            <div class="input-group-prepend-dha">
                                                            <asp:DropDownList ID="txtmobilecode" CssClass="form-control col-sm-3" style="width: 28rem;"  runat="server"></asp:DropDownList>
                                                            <asp:TextBox ID="txtmobile" MaxLength="10" onkeypress="return isNumber(event);" data-mask="9999999999" onkeyup="moValidate();" CssClass="form-control col-sm-4"  runat="server" data-placement="right" data-original-title="Enter Mobile No"></asp:TextBox>
                                                            </div>
                                                             <span id="span1_mo" data-original-title="please write a valid Mobile No.">
                                                                                                        <!--Tooltip-->
                                                                                                        <i id="i1_mo"></i></span>
                                                       
                                                    </div>
                                                    
                                                        <div id="div1_email"  class="form-group mb-2 col-sm-6" style="color: red;">
                                                            <label id="lbl_email_address">Email ID</label>&nbsp*
                                                            <input class="form-control" id="txtemail" onkeyup="EmailValidate()" type="text" placeholder="Email Address" runat="server" />
                                                            
                                                        </div>
                                                    
                                                </div>


                                                <div class="row hidden" >
                                                    <div class="col-md-6">
                                                        <div class="form-group">
                                                            <label>TIN</label>
                                                            <asp:TextBox ID="txtTIN" CssClass="form-control" runat="server" data-placement="right"
                                                                data-original-title="Enter TIN"></asp:TextBox>
                                                        </div>
                                                    </div>
                                                    <div class="col-md-6">
                                                        <div class="form-group">
                                                            <label>SSS</label>
                                                            <asp:TextBox ID="txtSSS" CssClass="form-control" runat="server" data-placement="right" data-original-title="Enter SSS"></asp:TextBox>
                                                        </div>
                                                    </div>
                                                </div>

                                                <div class="row hidden" >
                                                    <div class="col-md-6">
                                                        <div class="form-group">
                                                            <label>Nationality</label>
                                                            <asp:TextBox ID="txtNationality" CssClass="form-control" runat="server" data-placement="right"
                                                                data-original-title="Enter Nationality"></asp:TextBox>
                                                        </div>
                                                    </div>
                                                    <div class="col-md-6">
                                                        <div class="form-group">
                                                            <label>Mother's Maiden Name</label>
                                                            <asp:TextBox ID="txtMotherName" CssClass="form-control" runat="server" data-placement="right" data-original-title="Enter Mother's Maiden Name"></asp:TextBox>
                                                        </div>
                                                    </div>
                                                </div>


                                            </div>
                                        </form>
                                    </div>
                                </div>
                            </div>
                        </div>

                        <div class="col-md-6">
                            <div class="card">
                                <div class="card-header">
                                    <h4 class="card-title"><i class="ft-file-text"></i> Account Details</h4>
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
                                <div class="card-content collapse show">
                                    <div class="card-body card-bodyother">

                                        <form class="form">
                                            <div class="form-body">
                                                <div class="form-group">
                                                    <label>Address</label>
                                                    <asp:TextBox ID="txtaddress" onkeyup="AddressValidate();" CssClass="form-control"
                                                        runat="server" data-placement="right" TextMode="MultiLine" data-original-title="Enter Address" Rows="2"></asp:TextBox>
                                                    <span id="span1_address" data-original-title="please write a valid Addrress">
                                                </div>

                                                <div class="form-group">
                                                    <label>Select Country</label>
                                                    <asp:DropDownList ID="ddlcountry" runat="server" CssClass="form-control" data-placement="right"
                                                        data-original-title="Select Country" OnSelectedIndexChanged="Country_DropDownList">
                                                    </asp:DropDownList>
                                                </div>
                                                <%--<asp:UpdatePanel ID="up1" runat="server">
                                                    <ContentTemplate>--%>

                                                <div class="form-group">
                                                    <label>Select State</label>                                                		
                                                    <asp:DropDownList ID="ddlstate" runat="server" CssClass="form-control" data-placement="right" data-original-title="Select State" OnSelectedIndexChanged="State_DropDownList"></asp:DropDownList>
                                                </div>


                                                <div class="form-group">
                                                    <label>Enter City</label>
                                                    <asp:TextBox ID="ddlcity" runat="server" CssClass="form-control" data-placement="right" data-original-title="Enter City">
                                                    </asp:TextBox>
                                                </div>
                                                
                                                  <%--  </ContentTemplate>
                                                </asp:UpdatePanel>--%>

                                                <div class="form-group hidden" >
                                                    <label>Enter District</label>
                                                    <asp:TextBox ID="ddlDsistrict" 
                                                        CssClass="form-control" runat="server" data-placement="right" data-original-title="Enter City"></asp:TextBox>
                                                    <%--<asp:DropDownList ID="ddlDsistrict" runat="server" CssClass="form-control" data-placement="right" AutoPostBack="true"
                                                        data-original-title="Select District" OnSelectedIndexChanged="District_DropDownList">
                                                    </asp:DropDownList>--%>
                                                </div>

                                                
                                                <div class="form-group">
                                                    <label>Zip Code</label>
                                                    <asp:TextBox ID="txtpincode" onkeypress="return isNumber(event)" onkeyup="PinValidate();" placeholder="Enter zip code"
                                                        CssClass="form-control" runat="server" data-placement="right" data-original-title="Enter Pincode"></asp:TextBox>
                                                    <span id="span1_pin" data-original-title="Please write a valid zip code">
                                                </div>
                                            </div>
                                        </form>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>

                    <div class="row match-height">
                            <div class="col-md-12">
                            <div class="card">
                                <div class="card-header">
                                    <h4 class="card-title"><i class="ft-file-text"></i>Bank Details</h4>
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
                                <div class="card-content collapse show">
                                    <div class="card-body card-bodyother">

                                        <form class="form">
                                            <div class="form-body">
                                                <div class="row">
                                                    <div class="col-sm-6">

                                                    
                                                <div class="form-group">
                                                    <label>Bank Name</label>
                                                    <asp:TextBox ID="txtbankname" CssClass="form-control" runat="server" data-placement="right"
                                                        data-original-title="Enter Bank Name"></asp:TextBox>
                                                </div>
                                                        </div>
                                                    <div class="col-sm-6">
                                

                                                <div class="form-group">
                                                    <label>Account Number</label>
                                                    <asp:TextBox ID="txtaccountno" CssClass="form-control" runat="server" data-placement="right"
                                                        data-original-title="Enter Account Number"></asp:TextBox>
                                                </div>
                                                 </div> </div>

                                            <div class="row">
                                                    <div class="col-sm-6">
                                                <div class="form-group">
                                                    <label>IFSC Code</label>
                                                    <asp:TextBox ID="txtifsccode" CssClass="form-control" runat="server" style="text-transform:capitalize;" data-placement="right" data-original-title="Enter IFSC Code"></asp:TextBox>
                                                </div>
                                            </div>
                                                    <div class="col-sm-6 hidden">
                                                <div class="form-group">
                                                    <label>Bank Address</label>
                                                    <asp:TextBox ID="txtbankaddress" CssClass="form-control" runat="server" data-placement="right"
                                                        data-original-title="Enter Bank Address"></asp:TextBox>

                                                </div></div>
                                                
                                                <div class="form-group mb-2 col-sm-6" id="div1_pan" style="color:red;">
                                                    <label id="lab_pan_NO">PAN No</label>&nbsp
                                                    <asp:TextBox ID="txtpan" CssClass="form-control" runat="server" onkeyup="ValidatePAN(this);"
                                                        data-placement="right" data-original-title="Enter Pancard No." Style="text-transform: uppercase;"></asp:TextBox>
                                                    <span id="span1_pan" data-original-title="please write a valid PAN No">
                                                        </span>
                                                </div>

                                            </div>
                                                            

                                                <div class="controls">
                                                    <asp:TextBox ID="txtanswer" Visible="false" CssClass="form-control" runat="server" data-placement="right"
                                                        data-original-title="Enter Answer"></asp:TextBox>
                                                </div>




                                            </div>


                                        </form>
                                    </div>
                                </div>
                            </div>
                        </div>

                        <div class="col-md-12">
                            <div class="card">
                                <div class="card-header">
                                    <h4 class="card-title ft-lock" id="login_header">Login </h4>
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
                                <div class="card-content collapse show">
                                    <div class="card-body card-bodyother">

                                        <form class="form">
                                            <div class="form-body">
                                                <div class="form-group" id="div1_username">
                                                    <label id="lbl_usernamelogin">Username</label>
                                                    <asp:TextBox ID="txtusername" onkeyup="NewCheckusernameaAvailbilty();" CssClass="form-control"
                                                        runat="server" Enabled="false" data-placement="right" data-original-title="Enter username"></asp:TextBox>
                                                    <span id="span1_username" data-original-title="please write a valid Username">
                                                        </span>
                                                </div>
                                                <div>
                                                    <select style="display: none" class="form-control" id="ddlquestion">
                                                    </select>
                                                </div>

                                                <div class="row">
                                                    <div class="col-md-6">
                                                        <div class="form-group" id="div1_pass">
                                                    <label id="lbl_password" class="w-100">Password</label>                                                  
                                                    <label class="w-100"><a role="button" data-toggle="modal" href="#myModal2" class="form-control w-100">Change Password</a></label>
                                                </div>

                                                    </div>
                                                    <div class="col-md-6">
                                                        <div class="form-group" id="div4">
                                                            <label id="lbl_security" class="w-100">Security Pin</label>
                                                            <label class="w-100"><a role="button" data-toggle="modal" href="#myModal3" class="form-control w-100">Change Security Pin</a></label>
                                                        </div>
                                                    </div>
                                                </div>                                               

                                                
                                            </div>
                                        </form>
                                    </div>
                                </div>
                            </div>
                        </div>

                    

                        <div class="col-md-12">
                            <div class="card">
                                <div class="card-content collapse show">
                                    <div class="card-body card-bodyother text-center">
                                        <div class=" center">
                                            <button class="btn btn-success" type="button" id="btSubmit" onclick="javascrip:SaveData();">
                                                <i class="la la-check-square-o"></i>Update
                                            </button>
                                            <button class="btn btn-danger" runat="server" type="button" onclick="Cancel();" id="btCancel">
                                                <i class="ft-x"></i>Cancel
                                            </button>

                                        </div>

                                    </div>
                                </div>
                            </div>

                        </div>
                    </div>


                    <div id="myModal2" class="modal fade bs-example-modal-sm" tabindex="-1" role="dialog"
                        aria-labelledby="myModalLabel2" aria-hidden="true" aria-hidden="true" style="display: none;">
                        <div class="modal-dialog">
                            <div class="modal-content">
                                <div class="modal-header">
                                    <h4 id="myModalLabel2">Change Password</h4>
                                    <button type="button" class="close" data-dismiss="modal" aria-hidden="true">
                                        ×</button>
                                    
                                </div>
                                <div class="modal-body">
                                    <div id="ErrorDiv_Popup1">
                                    </div>
                                    <div class="form-horizontal">
                                        <div id="div1_old" class="control-group" style="color:red;">
                                            <!--Border Color-->
                                            <label class="control-label">
                                                Previous Password.</label>&nbsp*
                                            <div class="controls input-icon">
                                                <!--Icon put within Textbox-->
                                                <asp:TextBox ID="txt_p_old" onkeyup="checkoldPassword();" TextMode="Password" CssClass="col-12 form-control tooltips"
                                                    runat="server" data-placement="right" data-original-title="Enter Previous Password"></asp:TextBox>
                                                <span id="span1_old" data-original-title="please write a valid Previous Password">
                                                    <!--Tooltip-->
                                                    <i id="i1_old"></i>
                                                    <!--Icon-->
                                                </span>
                                            </div>
                                        </div>
                                        <div id="div1_new" class="control-group" style="color:red;">
                                            <!--Border Color-->
                                            <label  class="control-label">
                                                New Password</label>&nbsp*
                                            <div class="controls input-icon">
                                                <!--Icon put within Textbox-->
                                                <asp:TextBox ID="txt_p_new" onkeyup="NewPassword();" CssClass="col-12 form-control tooltips" TextMode="Password"
                                                    runat="server" data-placement="right" data-original-title="Enter New Password"></asp:TextBox>
                                                <span id="span1_new" data-original-title="please write a valid New Password">
                                                    <!--Tooltip-->
                                                    <i id="i1_new"></i>
                                                    <!--Icon-->
                                                </span>
                                            </div>
                                        </div>
                                        <div id="div1_repassword" class="control-group" style="color:red;">
                                            <!--Border Color-->
                                            <label id="lbl_repass" class="control-label">
                                                Re-Password</label>&nbsp*
                                            <div class="controls input-icon">
                                                <!--Icon put within Textbox-->
                                                <asp:TextBox ID="txt_p_re" onkeyup="RepasswordP();" CssClass="col-12 form-control tooltips" TextMode="Password"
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
                                <div class="modal-footer">
                                    <button class="btn btn-success" type="button" id="PasswordSubmit" onclick="javascrip:changepassword1();">
                                        <i class="icon-ok icon-white"></i>Change Password</button>
                                    <button class="btn btn-danger" data-dismiss="modal" runat="server" type="button"
                                        id="Button2">
                                        <i class="icon-ban-circle icon-white"></i>Cancel</button>
                                </div>
                            </div>
                        </div>
                    </div>
                    <div id="myModal3" class="modal fade bs-example-modal-sm" tabindex="-1" role="dialog"
                        aria-labelledby="myModalLabel2" aria-hidden="true" aria-hidden="true" style="display: none;">
                        <div class="modal-dialog">
                            <div class="modal-content">
                                <div class="modal-header">
                                    <h4 id="H1">Change Security Pin</h4>
                                    <button type="button" class="close" data-dismiss="modal" aria-hidden="true">
                                        ×</button>
                                    
                                </div>
                                <div class="modal-body">
                                    <div id="ErrorDiv_Popup12">
                                    </div>
                                    <div class="form-horizontal">
                                        <div id="div1_old2" class="control-group" style="color:red;">
                                            <!--Border Color-->
                                            <label class="control-label">
                                                Previous Pin</label>&nbsp*
                                            <div class="controls input-icon">
                                                <!--Icon put within Textbox-->
                                                <asp:TextBox ID="txt_p_old2" onkeyup="checkoldPassword2();" TextMode="Password" CssClass="col-12 form-control tooltips"
                                                    runat="server" data-placement="right" data-original-title="Enter Previous Pin"></asp:TextBox>
                                                <span id="span1_old2" data-original-title="please write a valid Previous Pin">
                                                    <!--Tooltip-->
                                                    <i id="i1_old2"></i>
                                                    <!--Icon-->
                                                </span>
                                            </div>
                                        </div>
                                        <div id="div1_new2" class="control-group" style="color:red;">
                                            <!--Border Color-->
                                            <label class="control-label">
                                                New Pin</label>&nbsp*
                                            <div class="controls input-icon">
                                                <!--Icon put within Textbox-->
                                                <asp:TextBox ID="txt_p_new2" onkeyup="NewPassword2();" CssClass="col-12 form-control tooltips"
                                                    TextMode="Password" runat="server" data-placement="right" data-original-title="Enter New Pin"></asp:TextBox>
                                                <span id="span1_new2" data-original-title="please write a valid New Pin">
                                                    <!--Tooltip-->
                                                    <i id="i1_new2"></i>
                                                    <!--Icon-->
                                                </span>
                                            </div>
                                        </div>
                                        <div id="div1_repassword2" class="control-group" style="color:red;">
                                            <!--Border Color-->
                                            <label id="lbl_confirmsecurity" class="control-label">
                                                Re-Pin</label>&nbsp*
                                            <div class="controls input-icon">
                                                <!--Icon put within Textbox-->
                                                <asp:TextBox ID="txt_p_re2" onkeyup="RepasswordP2();" CssClass="col-12 form-control tooltips" TextMode="Password"
                                                    runat="server" data-placement="right" data-original-title="Enter Re-Pin"></asp:TextBox>
                                                <span id="span1_repassword2" data-original-title="please write a valid Re-Pin">
                                                    <!--Tooltip-->
                                                    <i id="i1_repassword2"></i>
                                                    <!--Icon-->
                                                </span>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                                <div class="modal-footer">
                                    <button class="btn btn-success" type="button" id="PasswordTransactionSubmit" onclick="javascrip:changepassword2();">
                                        <i class="icon-ok icon-white"></i>Change Pin</button>
                                    <button class="btn btn-danger" data-dismiss="modal" runat="server" type="button"
                                        id="Button4">
                                        <i class="icon-ban-circle icon-white"></i>Cancel</button>
                                </div>
                            </div>
                        </div>
                    </div>
            </div>

                <!-- // Basic form layout section end -->
        </div>
    </div>
    <!-- ////////////////////////////////////////////////////////////////////////////-->

</asp:Content>
<asp:Content ID="Content3" ContentPlaceHolderID="ContentPlaceHolder2" runat="Server">
    <%--<script>
        $(function () {
            $("#txtdob").datepicker();
        });
    </script>--%>

</asp:Content>

