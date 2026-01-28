<%@ Page Title="" Language="C#" MasterPageFile="~/BOA/AdminMaster.master" EnableEventValidation="false" AutoEventWireup="true" CodeFile="ProfileEdit.aspx.cs" Inherits="BOM_newProfileEdit" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server">
    <script>
        //________________________________________________ Document ready _________________________________
        var ViewstateUsername = '';
        var s = "";
        var c = "";
        $(document).ready(function () {
            ViewstateUsername = '<%= Session["MloginiD"]  %>';
            getCountry(0);
            getquestion(0);
            Profile_caption();
            GetMember_Profile(ViewstateUsername);

        });
        function getCountry(cid) {
            $.ajax({
                type: "POST",
                url: "GetData.asmx/GetCountryList",
                //Pass the "Count" parameter, via JSON object.
                data: "{CountryId:'" + cid + "' }",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: BuildCountry,
                error: function (xhr, status, error) {
                }
            });
        }
        function BuildCountry(result) {

            var JoinCtr = 0;
            var RechargeCtr = 0;
            var table = '<option  value="0" >  Select Country  </option>';
            var jsonData = result.d;
            for (var iCount = 0; iCount < jsonData.length; iCount++) {
                table += '<option value=' + jsonData[iCount].cid + '>' + jsonData[iCount].Countryname + '</option>';
            }
            $('#<%=ddlcountry.ClientID%>').html(table);
            
        }

        function changeCountry() {
            s = "0";
            Getstate(96);
            
        }
        function Getstate(cid) {
            $.ajax({
                type: "POST",
                url: "GetData.asmx/Getstate",
                //Pass the "Count" parameter, via JSON object.
                data: "{CID:'" + cid + "' }",

                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: BuildState,
                error: function (xhr, status, error) {
                }
            });
        }
        function BuildState(result) {
            var JoinCtr = 0;
            var RechargeCtr = 0;
            var table = '<option  value="0" >  Select State  </option>';
            var jsonData = result.d;
            for (var iCount = 0; iCount < jsonData.length; iCount++) {
                table += '<option value=' + jsonData[iCount].SID + '>' + jsonData[iCount].Statename + '</option>';
            }
            $('#<%=ddlstate.ClientID%>').html(table);            
            $('#<%=ddlstate.ClientID%>').val(s);           
            changeState();
        }

        function changeState() {
            c = "0";
           // GetCity($("#<%=ddlstate.ClientID%>").val());
        }

        function GetCity(sid) {
            $.ajax({
                type: "POST",
                url: "GetData.asmx/GetCity",
                //Pass the "Count" parameter, via JSON object.
                data: "{CID:'" + sid + "' }",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: BuildCity,
                error: function (xhr, status, error) {
                }
            });
        }
        function BuildCity(result) {
            var JoinCtr = 0;
            var RechargeCtr = 0;
            var table = '<option  value="0" >  Select City  </option>';
            var jsonData = result.d;
            for (var iCount = 0; iCount < jsonData.length; iCount++) {
                table += '<option value=' + jsonData[iCount].CTID + '>' + jsonData[iCount].cityName + '</option>';
            }
            $('#<%=ddlcity.ClientID%>').html(table);
           // $('#<%=ddlcity.ClientID%>').val(c);
        }
        //_______________________________ get Question and answer _______________________________

        function getquestion(QID) {
            $.ajax({
                type: "POST",
                url: "GetData.asmx/GetQuestionList",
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
                url: "../BOM/Getdata_member.asmx/ViewProfile_Member",
                data: "{ username:'" + username + "' }",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: BindMemberProfileDetailsSuccess,
                error: function (xhr, status, error) {
                    document.getElementById("btSubmit").disabled = true;
                    $('html, body').animate({ scrollTop: 0 }, '0.2');
                    $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> " + '<%=  MSG.Show("Invalid_DistributorID") %>' + "");
                    $('#errorDiv').removeClass().addClass("alert alert-danger");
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
                    $('#errorDiv').removeClass().addClass("alert alert-danger");
                    $('#errorDiv').show();
                    break;
                case "5":

                    $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button>" + '<%=  MSG.Show("Member_Deactivation") %>' + "");
                    $('#errorDiv').removeClass().addClass("alert alert-danger");
                    $('#errorDiv').show();
                    break;
                case "3":

                    $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button>" + '<%=  MSG.Show("Required_username") %>' + "");
                    $('#errorDiv').removeClass().addClass("alert alert-danger");
                    $('#errorDiv').show();
                    break;
            }

            
            $('#<%=ddlcountry.ClientID%>').val(jsonData[0].cid);
            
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
            $("#<%= txtdob.ClientID%>").val(jsonData[0].dob);
            $("#<%= txtmobilecode.ClientID%>").val(jsonData[0].LandMark);
            $("#<%= txtmobile.ClientID%>").val(jsonData[0].mobile);
            $("#<%= txtemail.ClientID%>").val(jsonData[0].emailID);
            //*********************** Login Details
            $("#<%= txtusername.ClientID%>").val(jsonData[0].loginid);
            $('#ddlquestion').val(jsonData[0].firstS_Qid);
            $("#<%= txtanswer.ClientID%>").val(jsonData[0].firstS_ANS);
            //************************ Address Details
            $("#<%= txtaddress.ClientID%>").val(jsonData[0].address);
            $("#<%= txtpincode.ClientID%>").val(jsonData[0].pincode);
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
            
            s = jsonData[0].sid;                 
            Getstate(jsonData[0].cid);
            $('#<%=ddlstate.ClientID%>').val(s);           
            c = jsonData[0].oCity;                 
            GetCity(jsonData[0].sid);            
            $("#<%=ddlcity.ClientID%>").val(c);
        }
        //_______________________________________________ Cancel Button _____________________________

        function Cancel() {
            window.location.assign("Default.aspx");
        }

        //_______________________________________________ Save Button _____________________________

        function SaveData() {
            debugger;
            var errorText = '';
            //  Personal Details Added
            // Validation
            var tilte = "";
            var First_name = "";
            var last_name = "";
            var gender = "";
            var genderID = "0";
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
            last_name = $("#<%= txtlname.ClientID%>").val();
            fatherhusband = $("#<%= txtfh.ClientID%>").val();
            var gndr = document.getElementById('<%= ddlgender.ClientID %>')
            var genderID = gndr.options[gndr.selectedIndex].value;
            var gendername = gndr.options[gndr.selectedIndex].text;
            dateofbirth = $("#<%= txtdob.ClientID%>").val();
            country_Code_mobile = $("#<%= txtmobilecode.ClientID%>").val();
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

            var Countryid = $("#<%=ddlcountry.ClientID%>").val();
            if (Countryid == '0')
                Countryid = '96';
            var CountryName = $("#<%=ddlcountry.ClientID%>").text;
            var stateid = $("#<%=ddlstate.ClientID%>").val();
            var Statename = "";//$("#ddlstate").text;
            var distID = 0; //parmD.options[parmD.selectedIndex].value;
            var distName = "";
            var CityID = "0";////parm3.options[parm3.selectedIndex].value;
            var Cityname = $("#<%= ddlcity.ClientID%>").val();//parm3.options[parm3.selectedIndex].text;
            address = $("#<%= txtaddress.ClientID%>").val();

            pincode = $("#<%= txtpincode.ClientID%>").val();
            // Login Details Added
            var username = "";
            var password = "";
            var transactioncode = "";
            var QuestionID = "0";
            var QuestionName = "";
            var Answer = "";
            username = $("#<%= txtusername.ClientID%>").val();

            var QuestionID = "0";// $('#ddlquestion').val();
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
                $('html, body').animate({ scrollTop: 0 }, '-10.2');
                $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button>Select title");
                $('#errorDiv').removeClass().addClass("alert alert-danger");
                $('#errorDiv').show();
                return false;
            }
            if (First_name == "") {
                $('html, body').animate({ scrollTop: 0 }, '-10.2');
                $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button>Enter first name");
                $('#errorDiv').removeClass().addClass("alert alert-danger");
                $('#errorDiv').show();
                return false;
            }
            if (genderID == "") {
                $('html, body').animate({ scrollTop: 0 }, '-10.2');
                $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button>Select gender");
                $('#errorDiv').removeClass().addClass("alert alert-danger");
                $('#errorDiv').show();
                return false;
            }
            if (dateofbirth == "") {
                $('html, body').animate({ scrollTop: 0 }, '-10.2');
                $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button>Enter date of birth");
                $('#errorDiv').removeClass().addClass("alert alert-danger");
                $('#errorDiv').show();
                return false;
            }
            if (country_Code_mobile == "") {
                $('html, body').animate({ scrollTop: 0 }, '-10.2');
                $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button>Enter country code");
                $('#errorDiv').removeClass().addClass("alert alert-danger");
                $('#errorDiv').show();
                return false;
            }
            if (mobile_no == "") {
                $('html, body').animate({ scrollTop: 0 }, '-10.2');
                $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button>Enter mobile no");
                $('#errorDiv').removeClass().addClass("alert alert-danger");
                $('#errorDiv').show();
                return false;
            }
            if (email_id == "") {
                $('html, body').animate({ scrollTop: 0 }, '-10.2');
                $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button>Enter email id");
                $('#errorDiv').removeClass().addClass("alert alert-danger");
                $('#errorDiv').show();
                return false;
            }
            if (Countryid == "") {
                $('html, body').animate({ scrollTop: 0 }, '-10.2');
                $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button>Select country");
                $('#errorDiv').removeClass().addClass("alert alert-danger");
                $('#errorDiv').show();
                return false;
            }
            
            if (stateid == "0") {
                $('html, body').animate({ scrollTop: 0 }, '-10.2');
                $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button>Select state");
                $('#errorDiv').removeClass().addClass("alert alert-danger");
                $('#errorDiv').show();
                return false;
            }
            //if (CityID == "0") {
            //    $('html, body').animate({ scrollTop: 0 }, '-10.2');
            //    $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button>Select city");
            //    $('#errorDiv').removeClass().addClass("alert alert-danger");
            //    $('#errorDiv').show();
            //    return false;
            //}
            if (address == "") {
                $('html, body').animate({ scrollTop: 0 }, '-10.2');
                $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button>Enter Address");
                $('#errorDiv').removeClass().addClass("alert alert-danger");
                $('#errorDiv').show();
                return false;
            }
            if (pincode == "") {
                $('html, body').animate({ scrollTop: 0 }, '-10.2');
                $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button>Enter pincode");
                $('#errorDiv').removeClass().addClass("alert alert-danger");
                $('#errorDiv').show();
                return false;
            }

            Update_Profile_Save(tilte, First_name, last_name, fatherhusband, dateofbirth, genderID, mobile_no, country_Code_mobile, email_id, stateid, Statename, 0, Cityname, pincode, address, '', ViewstateUsername, 0, '', Bankname, bankaddress, ifsccvode, accountnumber, Countryid, 0, distName, pancard, '', '', mName, PlaceOfBirth, TIN, SSS, Nationality, MothersMaidenName)
        }

        function Update_Profile_Save(tilte, First_name, last_name, fatherhusband, dateofbirth, genderID, mobile_no, country_Code_mobile, email_id, stateid, Statename, CityID, Cityname, pincode, address, landmark, ViewstateUsername, QuestionID, Answer, Bankname, bankaddress, ifsccvode, accountnumber, Countryid, distID, distName, pancard, nomnames, relations, mName, PlaceOfBirth, TIN, SSS, Nationality, MothersMaidenName) {
            debugger;
            $.ajax({
                type: "POST",
                url: "../BOM/Getdata_member.asmx/UpdateMemberProfile1",
                data: "{regno:'',QueryType:'update' ,intResult:'0',title:'" + tilte + "',fname:'" + First_name + "',lname:'" + last_name + "',fatherName:'" + fatherhusband + "',dob:'" + dateofbirth + "',Gender:'" + genderID + "',mobile:'" + mobile_no + "',mobcode:'" + country_Code_mobile + "',emailID:'" + email_id + "',sid:'" + stateid + "',oState:'" + Statename + "',Ctid:'0',oCity:'" + Cityname + "',pincode:'" + pincode + "',address:'" + address + "',LandMark:'',LoginID:'" + ViewstateUsername + "',firstS_Qid:'0',firstS_ANS:'',coreBank:'" + Bankname + "',bankaddress:'" + bankaddress + "',IFSCCode:'" + ifsccvode + "',accountNo:'" + accountnumber + "',CountryID:'" + Countryid + "',distid:'0',distName:'',pancard:'" + pancard +"',nomname:'',relation:'', mName:'" + mName + "', PlaceOfBirth:'" + PlaceOfBirth + "', TIN:'" + TIN + "', SSS:'" + SSS + "', Nationality:'" + Nationality + "', MothersMaidenName:'" + MothersMaidenName + "'}",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: SavDetailsSuccess,
                error: function (xhr, status, error) {
                    $('html, body').animate({ scrollTop: 0 }, '0.2');
                    $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button>" + '<%=  MSG.Show("Technical_Error") %>' + "");
                    $('#errorDiv').removeClass().addClass("alert alert-danger");
                    $('#errorDiv').show();
                }
            });
        }
        function SavDetailsSuccess(Result) {
            var jsonData = Result.d;
            switch (Result.d) {
                case "0":
                    $('html, body').animate({ scrollTop: 0 }, '0.2');
                    $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button>Profile not updated");
                    $('#errorDiv').removeClass().addClass("alert alert-danger");
                    $('#errorDiv').show();
                    $('#InfoDiv').hide();
                    break;
                case "1":
                    $("#btSubmit").attr("disabled", "disabled");
                    $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button>Profile updated");
                    $('#errorDiv').removeClass().addClass("alert alert-success");
                    $('#errorDiv').show();

                    $('#InfoDiv').html("<button data-dismiss='alert' class='close'>×</button>Profile Updated");
                    $('#InfoDiv').removeClass().addClass("alert alert-success");
                    $('#InfoDiv').show();

                    return false;
                    break;
            }



        }
    </script>
    <script>
        function ValidatePAN(Obj) {
            /************/
            debugger;
            pancardno = $("#<%= txtpan.ClientID%>").val();
            if (pancardno.length > 0) {
                if (pancardno.length >= 11) {
                    $('#div1_pan').removeClass("success").addClass("error");
                    $('#span1_pan').removeClass("input-warning tooltips input-success tooltips").addClass("text-error ");
                    $('#i1_pan').removeClass("icon-warning-sign icon-ok").addClass("icon-exclamation-sign");
                    $('#span1_pan').html("Please Enter  10 Digit Pan No ");
                    document.getElementById("div1_pan").style.color = "red";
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
                            document.getElementById("div1_pan").style.color = "red";
                            return false;
                        }
                        if (code.test(code_chk) == false) {
                            $('#div1_pan').removeClass("success").addClass("error");
                            $('#span1_pan').removeClass("input-warning tooltips input-success tooltips").addClass("text-error");
                            $('#i1_pan').removeClass("icon-warning-sign icon-ok").addClass("icon-exclamation-sign");
                            $('#span1_pan').html("Please Enter Valid Pan No ");
                            document.getElementById("div1_pan").style.color = "red";
                            return false;
                        }
                        $('#div1_pan').removeClass("error").addClass("success");
                        $('#span1_pan').removeClass("input-error tooltips input-warning tooltips").addClass("input-success tooltips");
                        $('#i1_pan').removeClass("icon-warning-sign icon-exclamation-sign").addClass("icon-ok");
                        $('#span1_pan').html("");
                        document.getElementById("div1_pan").style.color = "green";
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
                document.getElementById("div1_pan").style.color = "red";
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
                    document.getElementById("div1_pan").style.color = "red";
                    return true;
                    break;
                case "false":
                    $('#div1_pan').removeClass("error").addClass("success");
                    $('#span1_pan').removeClass("input-danger tooltips input-warning tooltips").addClass("input-success tooltips");
                    $('#i1_pan').removeClass("icon-warning-sign icon-exclamation-sign").addClass("icon-ok");
                    document.getElementById("div1_pan").style.color = "green";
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
                $('#span_id_fname').removeClass("input-warning tooltips input-success tooltips").addClass("text-error");
                $('#icon_id_fname').removeClass("icon-warning-sign icon-ok").addClass("icon-exclamation-sign");
                $('#span_id_fname').html("Please Enter First Name");
                document.getElementById("div_border_fname").style.color = "red";
                return false;

            }

            else {
                $('#div_border_fname').removeClass("error").addClass("success");
                $('#span_id_fname').removeClass("input-warning tooltips input-success tooltips").addClass("input-error tooltips");
                $('#icon_id_fname').removeClass("icon-warning-sign icon-ok").addClass("icon-exclamation-sign");
                document.getElementById("div_border_fname").style.color = "green";
                $('#span_id_fname').html("");
                return false;
            }

        }


        function lnameValidate() {

            var lname = $("#<%=txtlname.ClientID%>").val();
           
            
             var letters = /^[A-Za-z ]+$/;

             if (lname > 0 || lname == "" || !letters.test(lname)) {
                 $('#div_border_lname').removeClass("success ").addClass("error");
                 $('#span_id_lname').removeClass("input-warning tooltips input-success tooltips").addClass("text-error ");
                 $('#icon_id_lname').removeClass("icon-warning-sign icon-ok").addClass("icon-exclamation-sign");
                 document.getElementById("div_border_lname").style.color = "red";
                 $('#span_id_lname').html("Please Enter Last Name");

                 return false;
             }
             else {
                 $('#div_border_lname').removeClass("error").addClass("success");
                 $('#span_id_lname').removeClass("input-warning tooltips input-success tooltips").addClass("input-error tooltips");
                 $('#icon_id_lname').removeClass("icon-warning-sign icon-ok").addClass("icon-exclamation-sign");
                 document.getElementById("div_border_lname").style.color = "green";
                 $('#span_id_lname').html("");
                 return false;
             }
        }



        //__________________________________________________  Check Gender _________________________________

        function genderValidation() {
           // debugger;
            var a = document.getElementById("ctl00_ContentPlaceHolder1_ddlgender").value;
            if (a == "NULL") {
                $('#div_gender').removeClass("success ").addClass("error");
        
                $('#icon_id_gender').removeClass("icon-exclamation-sign icon-ok").addClass("icon-remove-sign");

                $('#span_id_gender_error').removeClass("input-success tooltips input-error tooltips").addClass("text-error");
                $('#span_id_gender_error').html("Please Select Gender");
                document.getElementById("div_gender").style.color = "red";
                $("<%= ddlgender.ClientID %>").focus();
              
                return false;
            }
            else {
                $('#div_gender').removeClass("error").addClass("success");
                $('#span_id_gender').removeClass("input-error tooltips input-warning tooltips").addClass("input-success tooltips");
                $('#icon_id_gender').removeClass("icon-remove-sign icon-exclamation-sign").addClass("icon-ok");
                $('#span_id_gender_error').html("");
                document.getElementById("div_gender").style.color = "green";
            }
        }
        //__________________________________________________  Check Father  / Husband Name _________________________________
        function fhnameValidate() {

            var fhlname = $("#<%=txtfh.ClientID%>").val();
            var letters = /^[A-Za-z]+$/;

        }
        //__________________________________________________  Check Mobile No _________________________________
        function moValidate() {

            var mobilenumber = $("#<%=txtmobile.ClientID%>").val();
            var letters = /^[0-9]+$/;
            if (mobilenumber.length < 10) {
                $('#div1_mo').removeClass("success").addClass("error");
                $('#span1_mo').removeClass("input-success tooltips input-error tooltips").addClass("text-error");
                $('#i_fh').removeClass("icon-exclamation-sign icon-ok").addClass("icon-warning-sign");
                $('#span1_mo').html("Please Enter 10 Digit Mobile Number ");
                document.getElementById("div1_mo").style.color = "red";
                return false;
            }
            if (mobilenumber.match(letters)) {
                $('#div1_mo').removeClass("warning").addClass("success");
                $('#span1_mo').removeClass("input-error tooltips input-warning tooltips").addClass("input-success tooltips");
                $('#i1_mo').removeClass("icon-warning-sign icon-exclamation-sign").addClass("check-ok");
                $('#span1_mo').html("");
                document.getElementById("div1_mo").style.color = "green";
                return false;
            }

            else {
                $('#div1_mo').removeClass("success").addClass("error");
                $('#span1_mo').removeClass("input-warning tooltips input-success tooltips").addClass("text-error ");
                $('#i1_mo').removeClass("icon-warning-sign icon-ok").addClass("icon-exclamation-sign");
                $('#span1_mo').html("Please Enter a valid Mobile ");
                document.getElementById("div1_mo").style.color = "red";
                return false;
            }
        }
        //__________________________________________________  Check Email No _________________________________
        function EmailValidate() {

            var Emailid = $("#<%=txtemail.ClientID%>").val();
            var letters = /^\w+([\.-]?\w+)*@\w+([\.-]?\w+)*(\.\w{2,3})+$/;

            if (!letters.test(Emailid)) {
               

                $('#div1_email').removeClass("success").addClass("error");
                $('#span1_email').removeClass("input-error tooltips input-warning tooltips").addClass("input-success tooltips");
                $('#i1_email').removeClass("icon-warning-sign icon-exclamation-sign").addClass("icon-ok");
                $('#span1_email').html("Please Enter  valid Email ");
                document.getElementById("div1_email").style.color = "red";
                return false;
            }

            if (Emailid > 0 || Emailid == "") {
                $('#div1_email').removeClass("success").addClass("error");
                $('#span1_email').removeClass("input-warning tooltips input-success tooltips").addClass("text-error");
                $('#i1_email').removeClass("icon-warning-sign icon-ok").addClass("icon-exclamation-sign");
                $('#span1_email').html("Please Enter  valid Email ");
                document.getElementById("div1_email").style.color = "red";
                return false;

            }
            else {
                $('#div1_email').removeClass("error").addClass(" success");
                $('#span1_email').removeClass("input-warning tooltips input-success tooltips").addClass("input-error tooltips");
                $('#i1_email').removeClass("icon-warning-sign icon-ok").addClass("icon-exclamation-sign");
                $('#span1_email').html("");
                document.getElementById("div1_email").style.color = "green";
                return false;
            }
        }
        //__________________________________________________  Check Address  _________________________________
        function AddressValidate() {

            var address = $("#<%=txtaddress.ClientID%>").val();


            if (address.length <= 6 || address == "") {
                $('#div1_address').removeClass().addClass("control-group error");
                $('#span1_address').removeClass("input-warning tooltips input-success tooltips").addClass("input-danger tooltips");
                $('#i1_address').removeClass("icon-warning-sign icon-ok").addClass("icon-exclamation-sign");
                return false;
            }
            else {

                $('#div1_address').removeClass().addClass("control-group success");
                $('#span1_address').removeClass("input-danger tooltips input-warning tooltips").addClass("input-success tooltips");
                $('#i1_address').removeClass("icon-warning-sign icon-exclamation-sign").addClass("icon-ok");
                return false;
            }
        }

        //__________________________________________________  Check PinCode  _________________________________
        function PinValidate() {

            var Pin = $("#<%=txtpincode.ClientID%>").val();
            if (Pin.length <= 5 || Pin > 7) {
                $('#div1_pin').removeClass().addClass("control-group success");
                $('#span1_pin').removeClass("input-danger tooltips input-warning tooltips").addClass("input-success tooltips");
                $('#i1_pin').removeClass("icon-warning-sign icon-exclamation-sign").addClass("icon-ok");
                return false;
            }
            else {
                $('#div1_pin').removeClass().addClass("control-group error");
                $('#span1_pin').removeClass("input-warning tooltips input-success tooltips").addClass("input-danger tooltips");
                $('#i1_pin').removeClass("icon-warning-sign icon-ok").addClass("icon-exclamation-sign");
                return false;
            }
        }
        //__________________________________________________  Check  Password    _________________________________
        function Password() {


            pass = "";

            if (pass == "") {
                $('#div1_pass').removeClass().addClass("control-group error");
                $('#span1_pass').removeClass("input-warning tooltips input-success tooltips").addClass("input-danger tooltips");
                $('#i1_pass').removeClass("icon-warning-sign icon-ok").addClass("icon-exclamation-sign");
                return false;
            }
            if (pass.length <= 3) {
                $('#div1_pass').removeClass().addClass("control-group warning");
                $('#span1_pass').removeClass("input-success tooltips input-danger tooltips").addClass("input-warning tooltips");
                $('#i1_pass').removeClass("icon-exclamation-sign icon-ok").addClass("icon-warning-sign");
            }
            else {
                $('#div1_pass').removeClass().addClass("control-group success");
                $('#span1_pass').removeClass("input-danger tooltips input-warning tooltips").addClass("input-success tooltips");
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
                $('#span1_re').removeClass("input-danger tooltips input-warning tooltips").addClass("input-success tooltips");
                $('#i1_re').removeClass("icon-warning-sign icon-exclamation-sign").addClass("icon-ok");
                return false;
            }
            if (re.length < 3) {
                $('#div1_re').removeClass().addClass("control-group error");
                $('#span1_re').removeClass("input-warning tooltips input-success tooltips").addClass("input-danger tooltips");
                $('#i1_re').removeClass("icon-warning-sign icon-ok").addClass("icon-exclamation-sign");
                return false;
            }
            else {
                $('#div1_re').removeClass().addClass("control-group error");
                $('#span1_re').removeClass("input-warning tooltips input-success tooltips").addClass("input-danger tooltips");
                $('#i1_re').removeClass("icon-warning-sign icon-ok").addClass("icon-exclamation-sign");
                return false;
            }
        }


        function Profile_caption() {
            $.ajax({
                type: "POST",
                url: "getdata.asmx/GetprofileCation",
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
            if (jsonData[8].keyword == "Pan") {
                $('#lab_pan_NO').html(jsonData[8].headername);

            }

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
            updatePassword2();
            
        }
        function updatePassword2(Loginid) {
            var loginid = ViewstateUsername;
            var newPassword = $("#<%=txt_p_new2.ClientID%>").val();

            var repassword = $("#<%=txt_p_re2.ClientID%>").val();
            
            if (newPassword == "") {
                $('#ErrorDiv_Popup12').html("<button data-dismiss='alert' class='close'>×</button>Please Enter New Pin");
                $('#ErrorDiv_Popup12').removeClass().addClass("alert alert-danger");
                $('#ErrorDiv_Popup12').show();
                return false;
            }

            if (newPassword != repassword) {
                $('#ErrorDiv_Popup12').html("<button data-dismiss='alert' class='close'>×</button>Re-Pin Not Match");
                $('#ErrorDiv_Popup12').removeClass().addClass("alert alert-danger");
                $('#ErrorDiv_Popup12').show();
                return false;
            }



            $.ajax({
                type: "POST",
                url: "../BOA/getData.asmx/UpdateTransPasswordMember",
                data: "{loginid:'" + loginid + "', newpassword:'" + newPassword + "', oldpassword:'devSant'}",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: updatepasswordSuccess2,
                error: function (xhr, status, error) {
                    $('#ErrorDiv_Popup12').html("<button data-dismiss='alert' class='close'>×</button>" + '<%=  MSG.Show("Technical_Error") %>' + "");
                    $('#ErrorDiv_Popup12').removeClass().addClass("alert alert-danger");
                    $('#ErrorDiv_Popup12').show();
                }

            });

            }
        function updatepasswordSuccess2(ResultUpdatePassword2) {
                var jsonData = ResultUpdatePassword2.d;
                switch (ResultUpdatePassword2.d) {
                    case "false":
                        $('#ErrorDiv_Popup12').html("<button data-dismiss='alert' class='close'>×</button>" + '<%=  MSG.Show("Invalid_Transchange") %>' + "");
                        $('#ErrorDiv_Popup12').removeClass().addClass("alert alert-danger");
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
                    $('#div1_new2').removeClass("success").addClass("error");
                    $('#span1_new2').removeClass().addClass("text-error");
                    $('#i1_new2').removeClass().addClass("icon-exclamation-sign");
                    $('#span1_new2').html("Please Enter Pin");
                    document.getElementById("div1_new2").style.color = "red";
                    $('#PasswordTransactionSubmit').attr('disabled', 'disabled');
                    return false;
                }
                if (pass.length <= 3) {
                    $('#div1_new2').removeClass("success").addClass("error");
                    $('#span1_new2').removeClass().addClass("input-warning tooltips");
                    $('#i1_new2').removeClass().addClass("icon-warning-sign");
                    $('#span1_new2').html("Pin Should Be More Then 3 Latter");
                    document.getElementById("div1_new2").style.color = "red";
                    $('#PasswordTransactionSubmit').attr('disabled', 'disabled');
                    return false;
                }
                else {
                    $('#div1_new2').removeClass("error").addClass(" success");
                    $('#span1_new2').removeClass().addClass("input-success tooltips");
                    $('#i1_new2').removeClass().addClass("icon-ok");
                    $('#span1_new2').html("");
                    document.getElementById("div1_new2").style.color = "green";
                   // $('#PasswordTransactionSubmit').removeAttr('disabled');
                    return false;
                }
            }
        //________________________________________________ Check Repassword  Password _________________________________
        function RepasswordP2() {
                repa2 = $("#<%=txt_p_re2.ClientID%>").val();
                pass2 = $("#<%=txt_p_new2.ClientID%>").val();
                if (pass2 != repa2) {
                    $('#div1_repassword2').removeClass("success").addClass("error");
                    $('#span1_repassword2').removeClass().addClass("text-error");
                    $('#i1_repassword2').removeClass().addClass("icon-exclamation-sign");
                    $('#span1_repassword2').html("Re-Pin Not Match");
                    document.getElementById("div1_repassword2").style.color = "red";
                    $('#PasswordTransactionSubmit').attr('disabled', 'disabled');
                    return false;
                }
                if (repa2.length <= 3||repa2=="") {
                    $('#div1_repassword2').removeClass("success").addClass("error");
                    $('#span1_repassword2').removeClass().addClass("input-warning tooltips");
                    $('#i1_repassword2').removeClass().addClass("icon-warning-sign");
                    $('#span1_repassword2').html("Re-Pin Not Match");
                    document.getElementById("div1_repassword2").style.color = "red";
                    $('#PasswordTransactionSubmit').attr('disabled', 'disabled');
                    return false;
                }
            if (repa2 == pass2) {
                    $('#div1_repassword2').removeClass("error").addClass("success");
                    $('#span1_repassword2').removeClass().addClass("input-success tooltips");
                    $('#i1_repassword2').removeClass().addClass("icon-ok");
                $('#span1_repassword2').html("");
                document.getElementById("div1_repassword2").style.color = "green";
                $('#PasswordTransactionSubmit').removeAttr('disabled');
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
        function onlyAlphabet(evt) {
            evt = (evt) ? evt : window.event;
            var charCode = (evt.which) ? evt.which : evt.keyCode;
            if (charCode > 32 && (charCode < 65 || charCode > 90) && (charCode < 97 || charCode > 122)) {
                return false;
            }
            return true;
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

        function NewPasswordvalid() {
            //debugger;
            pass = $("#<%=txt_p_new.ClientID%>").val();
            if (pass == "") {
                $('#div1_new').removeClass("success").addClass("error");
                $('#span1_new').removeClass().addClass("text-error");
                $('#i1_new').removeClass().addClass("icon-exclamation-sign");
                $('#span1_new').html("Please Enter Password");
                $('#PasswordSubmit').attr('disabled', 'disabled');
                document.getElementById("div1_new").style.color = "red";
                return false;
            }
            if (pass.length <= 3) {
                $('#div1_new').removeClass("success").addClass("error");
                $('#span1_new').removeClass().addClass("text-error");
                $('#i1_new').removeClass().addClass("icon-warning-sign");
                $('#span1_new').html("Password Should Be More Then 3 Latter");
                document.getElementById("div1_new").style.color = "red";
                $('#PasswordSubmit').attr('disabled', 'disabled');
                return false;
            }
            else {
                $('#div1_new').removeClass("error").addClass("success");
                $('#span1_new').removeClass().addClass("input-success tooltips");
                $('#i1_new').removeClass().addClass("icon-ok");
                $('#span1_new').html("");
                document.getElementById("div1_new").style.color = "green";
                //$('#PasswordSubmit').removeAttr('disabled');
                return false;
            }
        }


        function RepasswordPvalidation() {
            repa = $("#<%=txt_p_re.ClientID%>").val();
            pass = $("#<%=txt_p_new.ClientID%>").val();
            if (pass != repa) {
                $('#div1_repassword').removeClass("success").addClass("error");
                $('#span1_repassword').removeClass().addClass("text-error");
                $('#i1_repassword').removeClass().addClass("icon-exclamation-sign");
                $('#span1_repassword').html("RePassword Not Match");
                document.getElementById("div1_repassword").style.color = "red";
                $('#PasswordSubmit').attr('disabled', 'disabled');
                return false;
            }
            if (repa.length <= 3) {
                $('#div1_repassword').removeClass("success").addClass("error");
                $('#span1_repassword').removeClass().addClass("text-error");
                $('#i1_repassword').removeClass().addClass("icon-warning-sign");
                $('#span1_repassword').html("RePassword Not Match");
                document.getElementById("div1_repassword").style.color = "red";
                $('#PasswordSubmit').attr('disabled', 'disabled');
                return false;
            }
            if (repa == pass) {
                $('#div1_repassword').removeClass("error").addClass("success");
                $('#span1_repassword').removeClass().addClass("input-success tooltips");
                $('#i1_repassword').removeClass().addClass("icon-ok");
                $('#span1_repassword').html("");
                document.getElementById("div1_repassword").style.color = "green";
                $('#PasswordSubmit').removeAttr('disabled');
                return false;
            }
        }

        //______________________________________ Submit Button Change Password

        function changepassword11() {
            
                updatePassword11();


        }
        function updatePassword11() {
            debugger;
            var loginid = '<%= Session["MloginiD"]  %>';
            var newPassword = $("#<%=txt_p_new.ClientID%>").val();
            var repassword = $("#<%=txt_p_re.ClientID%>").val();
            if (newPassword == "") {
                $('#ErrorDiv_Popup1').html("<button data-dismiss='alert' class='close'>×</button>Please Enter New Password");
                $('#ErrorDiv_Popup1').removeClass().addClass("alert alert-danger");
                $('#ErrorDiv_Popup1').show();
                return false;
            }

            if (newPassword != repassword) {
                $('#ErrorDiv_Popup1').html("<button data-dismiss='alert' class='close'>×</button>Re-Password Not Match");
                $('#ErrorDiv_Popup1').removeClass().addClass("alert alert-danger");
                $('#ErrorDiv_Popup1').show();
                return false;
            }

            $.ajax({                
                type: "POST",
                url: "getData.asmx/UpdatePasswordMember",
                data: "{loginid:'" + loginid + "',newpassword:'" + newPassword + "',oldpassword:'devSant'}",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: updatepasswordSuccess11,
                error: function (xhr, status, error) {
                    $('#ErrorDiv_Popup1').html("<button data-dismiss='alert' class='close'>×</button>Some technical error.");
                    $('#ErrorDiv_Popup1').removeClass().addClass("alert alert-danger");
                    $('#ErrorDiv_Popup1').show();
                }

            });

            }
        function updatepasswordSuccess11(ResultUpdatePassword) {
                var jsonData = ResultUpdatePassword.d;
            debugger;
            
                switch (ResultUpdatePassword.d) {

                    case "false":
                        $('#ErrorDiv_Popup1').html("<button data-dismiss='alert' class='close'>×</button>Password Not Changed");
                        $('#ErrorDiv_Popup1').removeClass().addClass("alert alert-danger");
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


        //****************************************
        function validateUsername() {

            var newUser = $("#<%=txtNewUser.ClientID%>").val();

            if (newUser.length < 4) {
                $('#div1_user3').removeClass("success").addClass("error");
                $('#span1_user3').removeClass("input-warning tooltips input-success tooltips").addClass("text-error");
                $('#i1_user3').removeClass("icon-warning-sign icon-ok").addClass("icon-exclamation-sign");
                $('#TransactionUser').attr('disabled', 'disabled');
                $('#span1_user3').html("Username should be greater then 4");
                document.getElementById("div1_user3").style.color = "red";
                return false;

            }
            if (newUser == "") {
                $('#div1_user3').removeClass("success").addClass("error");
                $('#span1_user3').removeClass("input-warning tooltips input-success tooltips").addClass("text-error");
                $('#i1_user3').removeClass("icon-warning-sign icon-ok").addClass("icon-exclamation-sign");
                $('#TransactionUser').attr('disabled', 'disabled');
                $('#span1_user3').html("Please Enter User name");
                document.getElementById("div1_user3").style.color = "red";
                return false;
            }
           

                $.ajax({
                    type: "POST",
                    url: "../BOM/Getdata_member.asmx/Checkusername",
                    data: "{ username:'" + newUser + "' }",
                    contentType: "application/json; charset=utf-8",
                    dataType: "json",
                    success: Successfun,
                    error: function (xhr, status, error) {
                        alert(error);
                    }

                });
            

            

        }
        function Successfun(Resultold) {
            var jsonData = Resultold.d;

            switch (jsonData) {
                case "false":
                    $('#div1_user3').removeClass("error").addClass("success");
                    $('#span1_user3').removeClass("input-danger tooltips input-warning tooltips").addClass("input-success tooltips");
                    $('#i1_user3').removeClass("icon-warning-sign icon-exclamation-sign").addClass("icon-ok");
                    $('#TransactionUser').removeAttr('disabled');
                    $('#span1_user3').html("");
                    document.getElementById("div1_user3").style.color = "green";
                    return false;
                    break;
                case "true":
                    $('#div1_user3').removeClass("success").addClass("error");
                    $('#span1_user3').removeClass("input-warning tooltips input-success tooltips").addClass("input-danger tooltips");
                    $('#i1_user3').removeClass("icon-warning-sign icon-ok").addClass("icon-exclamation-sign");
                    $('#TransactionUser').attr('disabled', 'disabled');
                    $('#span1_user3').html("Username Already Exist");
                    document.getElementById("div1_user3").style.color = "red";
                    return false;
                    break;
            }
        }

        function ChangeUsername() {
            var oldUser = $("#<%=txtusername.ClientID%>").val();
            var newUser = $("#<%=txtNewUser.ClientID%>").val();
            //alert(oldUser);
            //alert(newUser);
            $.ajax({
                type: "POST",
                url: "Getdata.asmx/ChangeUsername",
                data: "{ oldUserName:'" + oldUser + "', NewUserName:'" + newUser + "' }",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: SuccessU,
                error: function (xhr, status, error) {
                    alert(error);
                }

            });
        }
        function SuccessU(Resultold) {
            debugger;
            var jsonData = Resultold.d;
            if (jsonData == 0) {
                $('#div1_user4').html("Username updated successfully.")
                $('#div1_user4').removeClass().addClass("alert alert-success");
                $('#TransactionUser').removeAttr('disabled');
                return false;
            }
            else {
                $('#div1_user4').html("Username Not Updated.")
                $('#TransactionUser').attr('disabled', 'disabled');
                $('#div1_user4').removeClass().addClass("control-group error");
                return false;
            }

        }

            
    </script>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">
     
    <div class="main-content">

        <div class="breadcrumbs">
            <ul>
                <li><a href="Default.aspx" title="">Home</a></li>
                <li><a href="#" title="">User Manager</a></li>
                <li><a href="#" title="">Profile Edit</a></li>
            </ul>                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                          
        </div>

        <div class="heading-sec">
            <div class="row">
                <div class="col-md-4 column">
                    <div class="heading-profile">
                        <h2>Profile Edit</h2>
                        <span>List of all users</span>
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
                                    
        <div class="panel-content ng-scope">
               <div class="content-body">                
                   <div class="row match-height">                                

                        <div class="col-sm-12">
                             <div id="errorDiv"></div>
                        </div>
                        
                        <div class="row">
                            <div class="col-md-12">
                                <div class="inbox-sec">
                                    <div class="row">
                                        <div class="col-sm-12">
                                            <div class="inbox-lists">
                                                
                                                <div class="inbox-action mainheading">
                                                    <h4 id="header_login"><i class="icon-money"></i>Personal </h4>
                                                        <span class="tools">
                                                            <a href="javascript:;" class="icon-chevron-up"></a>
                                                         </span>
                                                </div>

                                                <div class="mesages-lists">
                                                    <div id="searchDir" class="stepsForm sf-theme-red">
                                                        <div class="row">
                                                            <div class="col-md-6">
                                                                <div id="errorDiv"></div>                                                               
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
                                                                                
                                                                                    <div class="form-group mb-2 col-sm-6" id="div_border_fname" style="color:green;">
                                                                                        <label id="lblfname">First</label>&nbsp*
                                                                                      <%-- <label> <asp:Label ID="lblfname"></asp:Label></label>&nbsp*--%>
                                                                                        <asp:TextBox ID="txtfname" CssClass="form-control" runat="server" onkeypress="return onlyAlphabet(event);" onkeyup="fnameValidate();"
                                                                                            data-placement="right" data-original-title="Enter First Name"></asp:TextBox>
                                                                                        <span id="span_id_fname" data-original-title="please write a valid First Name"></span>
                                                                                    </div>
                                                                               
                                                                                </div>
                                                                        

                                                                            <div class="row">
                                                                                <div class="col-md-6">
                                                                                    <div class="form-group">
                                                                                        <label>Middle Name</label>
                                                                                        <asp:TextBox ID="txtMName" CssClass="form-control" runat="server"  data-placement="right" onkeypress="return onlyAlphabet(event);" data-original-title="Enter Middle Name"></asp:TextBox>
                                                                                        <span id="span_id_mname" data-original-title="Please write a valid middle name"></span>
                                                                                    </div>
                                                                                </div>
                                                                                
                                                                                    <div class="form-group mb-2 col-sm-6" id="div_border_lname" style="color:green;">
                                                                                        <label id="lname">Last</label>&nbsp*
                                                                                        <asp:TextBox ID="txtlname" CssClass="form-control" runat="server" data-placement="right"
                                                                                            data-original-title="Enter Last Name" onkeypress="return onlyAlphabet(event);" onkeyup="lnameValidate();"></asp:TextBox>
                                                                                        <span id="span_id_lname" data-original-title="please write a valid Last Name"></span>
                                                                                    </div>
                                                                               
                                                                            </div>
                                                                            <div class="row">
                                                                                
                                                                                     <div class="form-group mb-2 col-sm-6" id="div_gender" style="color:green;">
                                                                                        <label id="lbl_gender">Select</label>&nbsp*
                                                                                        <asp:DropDownList ID="ddlgender" runat="server" CssClass="form-control" onchange="genderValidation();" data-placement="right"
                                                                                            data-original-title="Select Gender">
                                                                                            <asp:ListItem Value="NULL">-- Select Gender --</asp:ListItem>
                                                                                            <asp:ListItem Value="1">Male</asp:ListItem>
                                                                                            <asp:ListItem Value="0">Female</asp:ListItem>                                                                            
                                                                                        </asp:DropDownList>
                                                                                         <span id="span_id_gender_error" data-original-title="please Select Gender.">
                                                                                                <!--Tooltip-->
                                                                                                <i id="icon_id_gender"></i></span>
                                                                                    </div>
                                                                                
                                                                                <div class="col-md-6">
                                                                                     <div class="form-group">
                                                                                        <label>Place of Birth</label>
                                                                                        <asp:TextBox ID="txtPlaceOfBirth" runat="server" CssClass="form-control" data-placement="right" data-original-title="Enter Place of Birth"></asp:TextBox>
                                                                                    </div>
                                                                                </div>
                                                                            </div>

                                                                            <div class="row">
                                                                                <div class="col-md-6">
                                                                                    <div class="form-group">
                                                                                        <label>Date of Birth</label>
                                                                                        <asp:TextBox ID="txtdob" CssClass="form-control" data-mask="99/99/9999" placeholder="DD/MM/YYYY"
                                                                                            runat="server" data-placement="right" data-original-title="Enter DOB Ex- DD/MM/YYYY"></asp:TextBox>
                                                                                    </div>
                                                                                </div>
                                                                                <div class="col-md-6">
                                                                                    <div class="form-group">
                                                                                        <label>Spouse Name</label>
                                                                                        <asp:TextBox ID="txtfh" CssClass="form-control" onkeyup="fhnameValidate();" runat="server"
                                                                                            data-placement="right" data-original-title="Enter Spouse Name"></asp:TextBox>
                                                                                        <span id="span_fh" data-original-title="Please write a valid Spouse Name">
                                                                                    </div>
                                                                                </div>
                                                                            </div>

                                                                            <div class="row">
                                                                                <div class="col-md-2">
                                                                                    <div class="form-group">
                                                                                        <label>Mobile Code</label>                                                                           
                                                                                        <asp:TextBox ID="txtmobilecode" CssClass="form-d-text col-md-2" Text="+91" runat="server"></asp:TextBox>                                                                                                                                                                    
                                                                                   </div>
                                                                                 </div>
                                                                                
                                                                                    <div class="form-group mb-2 col-sm-4" id="div1_mo" style="color:green">
                                                                                        <label id="lb_mobile_No"> No</label> &nbsp*                                                                          
                                                                                    <asp:TextBox ID="txtmobile" MaxLength="10" onkeypress="return isNumber(event);" data-mask="9999999999" onkeyup="moValidate();" CssClass="form-control"
                                                                                        runat="server" data-placement="right" data-original-title="Enter Mobile No"></asp:TextBox>  
                                                                                        <span id="span1_mo" data-original-title="please write a valid Mobile No.">
                                                                                                        <!--Tooltip-->
                                                                                                        <i id="i1_mo"></i></span>
                                                                                  </div>
                                                                              
                                                                                 
                                                                                        <div class="form-group mb-2 col-md-6" id="div1_email" style="color:green;">
                                                                                            <label id="lbl_email_address">Email ID</label>&nbsp*
                                                                                            <input class="form-control" id="txtemail" onkeyup="EmailValidate()" type="text" placeholder="Email Address" runat="server" />
                                                                                            <span id="span1_email" data-original-title="please write a valid Last Name">
                                                                                                </span>
                                                                                      
                                                                                    </div>
                                                                            </div>
                                                                            

                                                                            <div class="row hidden">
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

                                                                            <div class="row hidden">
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
                                                                                        <asp:TextBox ID="txtMotherName" CssClass="form-control" runat="server" data-placement="right" data-original-title="Enter SSS"></asp:TextBox>
                                                                                    </div>
                                                                                </div>
                                                                            </div>



                                                                        </div>                                                            
                                                                    </form>                                                        
                                                             </div>                                                        

                                                            <div class="col-md-6">
                                                                 <form class="form">
                                                                    <div class="form-body">
                                                                
                                                                <div class="row">
                                                                    <div class="col-md-12">
                                                                        <div class="form-group">
                                                                    <label>Address</label>
                                                                    <asp:TextBox ID="txtaddress" onkeyup="AddressValidate();" CssClass="form-control"
                                                                        runat="server" data-placement="right" TextMode="MultiLine" data-original-title="Enter Address" Rows="2"></asp:TextBox>
                                                                            </div>
                                                                    </div>
                                                                </div>
                                                                
                                                               <div class="row">
                                                                   <div class="col-md-12">
                                                                        <div class="form-group">
                                                                    <label>Select Country</label>
                                                                    <asp:DropDownList ID="ddlcountry" Enabled="false" CssClass="form-control" data-placement="right"  data-original-title="Select Country" runat="server"></asp:DropDownList>
                                                                            </div>
                                                                       </div>
                                                                </div>
                                                               <div class="row">
                                                                    <label>Select State</label>
                                                                   <asp:DropDownList ID="ddlstate" CssClass="form-control" runat="server" onchange ="changeState();" data-placement="right" data-original-title="Select State"></asp:DropDownList>                                              
                                                                </div>
                                                               <div class="form-group">
                                                                    <label>Enter City</label>
                                                                    <asp:TextBox ID="ddlcity" CssClass="form-control" runat="server" data-placement="right" data-original-title="Enter City"></asp:TextBox>                                              

                                                                </div>         
                                                                
                                                                <div class="form-group">
                                                                    <label>Pin Code</label>
                                                                    <asp:TextBox ID="txtpincode" MaxLength="6" onkeypress="return isNumber(event)" data-mask="999999"  onkeyup="PinValidate();" CssClass="form-control" runat="server" data-placement="right" data-original-title="Enter Zip Code"></asp:TextBox>
                                                                    <span id="span1_pin" data-original-title="please write a valid Pin">
                                                                </div>
                                                                        <div class="row">
                                                                                <div class="col-md-12" id="div1_pan">
                                                                                    <div class="form-group ">
                                                                                        <label id="lab_pan_NO">PAN</label>&nbsp*
                                                                                        <asp:TextBox ID="txtpan" CssClass="form-control" runat="server" onkeyup="ValidatePAN(this);"
                                                                                            data-placement="right" data-original-title="Enter Pancard No." Style="text-transform: uppercase;"></asp:TextBox>
                                                                                        <span id="span1_pan" data-original-title="please write a valid PAN No">
                                                                                            </span>
                                                                                    </div>
                                                                                </div>
                                                                            </div>
                                                                        
                                                            </div>
                                                                </form>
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
            <div class="row match-height">
                        <div class="row">
                            <div class="col-md-12">
                                <div class="inbox-sec">
                                    <div class="row">
                                        <div class="col-sm-12">
                                            <div class="inbox-lists">
                                                <div class="inbox-action mainheading">
                                                    <h4><i class="icon-money"></i> Bank Details</h4>
                                                        <span class="tools">
                                                            <a href="javascript:;" class="icon-chevron-up"></a>
                                                         </span>
                                                </div>
                                                <div class="mesages-lists">
                                                    <div id="searchDir" class="stepsForm sf-theme-red">
            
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

                                                                                <div class="row ">
                                                                                        <div class="col-sm-6">
                                                                                    <div class="form-group">
                                                                                        <label>Bank Code</label>
                                                                                        <asp:TextBox ID="txtifsccode" CssClass="form-control" runat="server" data-placement="right"
                                                                                            data-original-title="Enter IFSC Code"></asp:TextBox>
                                                                                    </div>
                                     </div>
                                                                                        <div class="col-sm-6">
                                                                                    <div class="form-group">
                                                                                        <label>Bank Address</label>
                                                                                        <asp:TextBox ID="txtbankaddress" CssClass="form-control" runat="server" data-placement="right"
                                                                                            data-original-title="Enter Bank Address"></asp:TextBox>

                                                                                    </div></div></div>
                                                        </div>
                                                    </div>
                                                </div>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                            </div>
                </div>
                                                            


                    <div class="row match-height">
                        <div class="row">
                            <div class="col-md-12">
                                <div class="inbox-sec">
                                    <div class="row">
                                        <div class="col-sm-12">
                                            <div class="inbox-lists">
                                                <div class="inbox-action mainheading">
                                                    <h4 id="login_header"><i class="icon-money"></i> Details</h4>
                                                        <span class="tools">
                                                            <a href="javascript:;" class="icon-chevron-up"></a>
                                                         </span>
                                                </div>
                                                <div class="mesages-lists">
                                                    <div id="searchDir" class="stepsForm sf-theme-red">
                                                        <div class="row">
                                                           
                                                            <div class="col-md-6">
                                                                <form class="form">
                                                                                <div class="form-body">
                                                                                    <div class="row">
                                                                                        <div class="col-md-6" id="div1_username">

                                                                                            <div class="form-group">
                                                                                                <label id="lbl_usernamelogin">Username</label>
                                                                                                <asp:TextBox ID="txtusername" onkeyup="NewCheckusernameaAvailbilty();" CssClass="form-control"
                                                                                                    runat="server" Enabled="false" data-placement="right" data-original-title="Enter username"></asp:TextBox>
                                                                                                <span id="span1_username" data-original-title="please write a valid Username">
                                                                                            </div>
                                                                                            </div>

                                                                                    <div class="col-md-6" style="padding-top:18px;">
                                                                                        <select style="display: none" class="form-control" id="ddlquestion">
                                                                                        </select>         
                                                                                        <a  role="button" data-toggle="modal" href="#myChangeUser" class="btn btn-info">Change Username</a>
                                                                                    </div>                
                                                                                        </div>
                                                                                </div>
                                                                  </form>
                                                            </div>
                                

                                                            <div class="col-md-6">
                                                                 <form class="form">
                                                                                <div class="form-body">
                                                                                    <div class="row">
                                                                                        <div class="col-md-6" id="div4">
                                                                                            <div class="form-group">
                                                                                            <label class="w-100" id="lbl_security">Security Pin</label>
                                                                                                <label class="w-100"><a role="button" data-toggle="modal" href="#myModal3" class="form-control w-100">Change Security Pin</a></label>
                                                                                            </div>

                                                                                        </div>
                                                                                        <div class="col-md-6" id="div1_pass">

                                                                                    
                                                                                    <div class="form-group">
                                                                                        <label class="w-100" id="lbl_password">Password</label>

                                                  
                                                                                        <label class="w-100"><a role="button" data-toggle="modal" href="#myModal2" class="form-control w-100">Change Password</a></label>
                                                                                    </div>
                                                                                
                                                                                        </div>
                                                                                    </div>

                                                                                    



                                                                                    <div class="controls hidden">
                                                                                        <asp:TextBox ID="txtanswer" Visible="false" CssClass="form-control" runat="server" data-placement="right"
                                                                                            data-original-title="Enter Answer"></asp:TextBox>
                                                                                    </div>




                                                                                </div>


                                                                            </form>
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
                                    <h4 id="myModalLabel2">Change Password.</h4>
                                    <button type="button" class="close" data-dismiss="modal" aria-hidden="true">
                                        ×</button>
                                    
                                </div>
                                <div class="modal-body">
                                    <div id="ErrorDiv_Popup1">
                                    </div>
                                    <div class="form-horizontal">
                                        <div id="div1_new" class="control-group">
                                            <!--Border Color-->
                                            <label class="control-label">
                                                New Password</label>&nbsp*
                                            <div class="controls input-icon">
                                                <!--Icon put within Textbox-->
                                                <asp:TextBox ID="txt_p_new" onkeyup="NewPasswordvalid();" CssClass="col-12 form-control tooltips" TextMode="Password"
                                                    runat="server" data-placement="right" data-original-title="Enter New Password"></asp:TextBox>
                                                <span id="span1_new" data-original-title="please write a valid New Password">
                                                    <!--Tooltip-->
                                                    <i id="i1_new"></i>
                                                    <!--Icon-->
                                                </span>
                                            </div>
                                        </div>
                                        <div id="div1_repassword" class="control-group">
                                            <!--Border Color-->
                                            <label class="control-label">
                                                Re-Password</label>&nbsp*
                                            <div class="controls input-icon">
                                                <!--Icon put within Textbox-->
                                                <asp:TextBox ID="txt_p_re" onkeyup="RepasswordPvalidation();" CssClass="col-12 form-control tooltips" TextMode="Password"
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
                                    <button class="btn btn-success" type="button" id="PasswordSubmit" onclick="javascrip:changepassword11();">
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
                                        <div id="div1_new2" class="control-group">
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
                                        <div id="div1_repassword2" class="control-group">
                                            <!--Border Color-->
                                            <label class="control-label">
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
            
                <div id="myChangeUser" class="modal fade bs-example-modal-sm" tabindex="-1" role="dialog" aria-labelledby="myChangeUser" aria-hidden="true" aria-hidden="true" style="display: none;">
                                <div class="modal-dialog">
                                    <div class="modal-content">
                                        <div class="modal-header">
                                            <button type="button" class="close" data-dismiss="modal" aria-hidden="true">
                                                ×</button>
                                            <h4 id="H1">
                                               Change Username</h4>
                                        </div>
                                        <div class="modal-body">
                                            <div id="ErrorDiv_Popup3">
                                            </div>
                                            <div class="form-horizontal">
                                                <div id="div1_user3" class="control-group">
                                                    <!--Border Color-->
                                                    <label class="control-label">
                                                        New Username</label>&nbsp*
                                                    <div class="controls input-icon">
                                                        <!--Icon put within Textbox-->
                                                        <asp:TextBox ID="txtNewUser" onkeyup="validateUsername();" CssClass="form-control" runat="server" data-placement="right" data-original-title="Enter Username"></asp:TextBox>
                                                        <span id="span1_user3" data-original-title="Please write a valid Username">
                                                            <!--Tooltip-->
                                                            <i id="i1_user3"></i>
                                                            <!--Icon-->
                                                        </span>
                                                    </div>
                                                </div>
                                                <div id="div1_user4" >
                                                        <label class="control-label"></label>
                                                </div>
                                            </div>
                                        </div>
                                        <div class="modal-footer">
                                            <button class="btn btn-success" type="button" id="TransactionUser" onclick="javascrip:ChangeUsername();">
                                                <i class="icon-ok icon-white"></i>Change Username</button>
                                            <button class="btn btn-danger" data-dismiss="modal" runat="server" type="button" id="Button1">
                                                <i class="icon-ban-circle icon-white"></i>Cancel</button>
                                        </div>
                                    </div>
                                </div>
                            </div>


            </div>

      </div>    
    
</asp:Content>
