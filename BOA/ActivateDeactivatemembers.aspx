<%@ Page Title="" Language="C#" MasterPageFile="~/BOA/AdminMaster.master" AutoEventWireup="true" CodeFile="ActivateDeactivatemembers.aspx.cs" Inherits="BOA_ActivateDeactivatemembers" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server">
    <script src="d_newdhr/js/jquery-2.1.3.js"></script>
    <link href="http://ajax.googleapis.com/ajax/libs/jqueryui/1.8.1/themes/base/jquery-ui.css" rel="stylesheet" type="text/css" />
    <script type="text/javascript" src="http://ajax.googleapis.com/ajax/libs/jqueryui/1.8.1/jquery-ui.min.js"></script>
    <link href="../assets/fancybox/source/jquery.fancybox.css" rel="stylesheet" />

    <script>
        //_______________________________________________ Print _________________________________________


        function callPrint() {
            w = window.open("printwelcome.htm?Member Active Status", "", "location=0,status=1,scrollbars=1,width=1000,height=650");
            w.moveTo(0, 0);
        }

    </script>
    <script>
        //________________________________________________ Document ready _________________________________

        $(document).ready(function () {
            SearchText();
            GetDeactivatedMember('');
            //GetActivatedMember('');
            $("#Div_memberDetails").addClass("DisplayNone");
        });


        //_______________________________________________Checked All Check Box _________________________________________


        $(document).ready(function () {
            $('#uncheck-all').addClass("DisplayNone");
            $('#check-all').click(function () {
                $("input:checkbox").attr('checked', true);
                $('#uncheck-all').removeClass("DisplayNone");
                $('#check-all').addClass("DisplayNone");
            });
            $('#uncheck-all').click(function () {
                $("input:checkbox").attr('checked', false);
                $('#check-all').removeClass("DisplayNone");
                $('#uncheck-all').addClass("DisplayNone");
            });
        });

        //_______________________________________________Get All Deactivate Member List _________________________________________


        function GetDeactivatedMember(loginid) {

            $.ajax({
                type: "POST",
                url: "getData.asmx/DeactiveMember",
                data: "{loginid:'" + loginid + "' }",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: BindDeactiveMember,
                error: function (xhr, status, error) {

                }

            });
        }
        function BindDeactiveMember(result) {
            var table = '';
            var jsonData = result.d;
            for (var iCount = 0; iCount < jsonData.length; iCount++) {
                var row = '<tr>';
                row += '<td> <input type="checkbox"   name="check_list" class="no-margin" value=' + jsonData[iCount].regNo + ' > </td>';
                row += '<td>' + jsonData[iCount].regDate + '</td>';
                row += '<td class="hidden-phone"> <strong>' + jsonData[iCount].Loginid + '</strong> [<small class="info-fade">' + jsonData[iCount].fullName + '</small>]</td>';
                row += '<td class="hidden-phone">' + jsonData[iCount].password + '</td>';
                row += '<td class="hidden-phone">' + jsonData[iCount].mobileNo + '</td>';
                row += '<td class="hidden-phone hidden"> <button class="btn btn-mini btn-primary" onclick="DeactiveButton(this.value);" value=' + jsonData[iCount].regNo + '  type="button">Activate</button></td>';
                row += '</tr>';
                table += row;

            }
            $('#repMsg').html(table);
        }
        function DeactiveButton(btid) {
            ActivateMember(btid);
        }
        //_______________________________________________Get All Activated Member List _________________________________________

        /*
        function GetActivatedMember(loginid) {

        $.ajax({
        type: "POST",
        url: "getData.asmx/ActiveMember",
        data: "{loginid:'" + loginid + "' }",
        contentType: "application/json; charset=utf-8",
        dataType: "json",
        success: BindactiveMember,
        error: function (xhr, status, error) {

        }

        });
        }
        function BindactiveMember(result) {
        var table = '';
        var jsonData = result.d;
        for (var iCount = 0; iCount < jsonData.length; iCount++) {
        var row = '<tr>';
        row += '<td> <input type="checkbox"   name="check_list2" class="no-margin" value=' + jsonData[iCount].regNo + ' > </td>';
        row += '<td>' + jsonData[iCount].regDate + '</td>';
        row += '<td class="hidden-phone"> <strong>' + jsonData[iCount].Loginid + '</strong> [<small class="info-fade">' + jsonData[iCount].fullName + '</small>]</td>';
        row += '<td class="hidden-phone">' + jsonData[iCount].password + '</td>';
        row += '<td class="hidden-phone">' + jsonData[iCount].mobileNo + '</td>';
        row += '<td class="hidden-phone">  <button class="btn btn-mini btn-primary" name="activebut"   onclick="ActiveButton(this.value);" value=' + jsonData[iCount].regNo + '  type="button" >Deactivate</button></td>';
        row += '</tr>';
        table += row;

        }
        $('#repMsg2').html(table);


        }
        */
        function ActiveButton(btid) {
            ActivateMember2(btid);
        }

        //________________________________________________ AutoComplete ready _________________________________

        function SearchText() {
            $(".autosuggest").autocomplete({
                source: function (request, response) {
                    $.ajax({
                        type: "POST",
                        contentType: "application/json; charset=utf-8",
                        url: "getdata.asmx/GetAutoCompleteData",
                        data: "{'username':'" + document.getElementById('txtSearch').value + "'}",
                        dataType: "json",
                        success: function (data) {
                            response(data.d);
                        },
                        error: function (result) {
                            $('html, body').animate({ scrollTop: 0 }, '-10.2');
                            $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> * Sorry , Wrong  /Unique ID!!! ");
                            $('#errorDiv').addClass("alert alert-error");
                            $('#errorDiv').show();
                            $("#Div_memberDetails").addClass("DisplayNone");
                        }
                    });
                }
            });
        }
        //________________________________________________ Button Click [Get  UserID  AutoComplete]  _________________________________

        function GetMember_Details() {
            var errorText = '';
            username = document.getElementById('txtSearch').value;

            if (username == "") {
                errorText = " * Sorry , Enter the User ID/Unique ID. !!! <br>";
            }
            if (errorText != '') {
                $('html, body').animate({ scrollTop: 0 }, '-10.2');
                $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> " + errorText);
                $('#errorDiv').addClass("alert alert-error");
                $('#errorDiv').show();
                $("#Div_memberDetails").addClass("DisplayNone");

                return false;
            }
            else {
                $('#errorDiv').hide();
                GetEvoucherDetails(username);
            }
        }
        //________________________________________________Get Member Details   _________________________________


        function GetEvoucherDetails(username) {
            $.ajax({
                type: "POST",
                url: "getData.asmx/GetMember_Details",
                data: "{ username:'" + username + "' }",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: BindEvoucherStatus,
                error: function (xhr, status, error) {
                    // Empty Text BoX Start
                    var username = document.getElementById("lbl_username");
                    var name = document.getElementById("lbl_name");
                    var doj = document.getElementById("lbl_doj");
                    var designation = document.getElementById("lbl_designation");
                    var sponame = document.getElementById("lbl_sponame");
                    var spousername = document.getElementById("lbl_spousername");
                    var Currentbalance = document.getElementById("txt_currentbal");
                    var status = document.getElementById("lblstatus");

                    username.innerHTML = "";
                    name.innerHTML = "";
                    doj.innerHTML = "";
                    designation.innerHTML = "";
                    sponame.innerHTML = "";
                    spousername.innerHTML = "";
                    Currentbalance.value = "00";
                    status.innerHTML = "";
                    // End


                    $('html, body').animate({ scrollTop: 0 }, '0.2');
                    $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button>Sorry, Wrong  Enter the User ID/Unique ID. !!");
                    $('#errorDiv').addClass("alert alert-error");
                    $('#errorDiv').show();

                }

            });
        }

        function BindEvoucherStatus(Result) {
            //  $('#progressbar').html("");
            FillData(Result);
        }



        //________________________________________________Bind Label  _________________________________
        var Regno = 0;
        var fullname = "";
        function FillData(Result) {
            var jsonData = Result.d;
            var username = document.getElementById("lbl_username");
            var name = document.getElementById("lbl_name");
            var doj = document.getElementById("lbl_doj");
            var designation = document.getElementById("lbl_designation");
            var sponame = document.getElementById("lbl_sponame");
            var spousername = document.getElementById("lbl_spousername");
            var Currentbalance = document.getElementById("txt_currentbal");
            var TregNo = document.getElementById("lbl_regNo");
            var status = document.getElementById("lblstatus");


            if (jsonData.length > 0) {
                $("#Div_memberDetails").removeClass("DisplayNone");
                $('#errorDiv').hide();

                for (var iCount = 0; iCount < jsonData.length; iCount++) {
                    username.innerHTML = (jsonData[0].Username);
                    name.innerHTML = (jsonData[0].Name);
                    fullname = (jsonData[0].Name);

                    doj.innerHTML = (jsonData[0].Doj);

                    designation.innerHTML = (jsonData[0].Designation);
                    sponame.innerHTML = (jsonData[0].Sponame);
                    spousername.innerHTML = (jsonData[0].Spousername);
                    status.innerHTML = (jsonData[0].active);

                    stt = status.innerHTML;

                    if (stt == 'Deactive') {
                        $("#btSubmit2").show();
                        $("#btSubmit").hide();
                    }
                    else {
                        $("#btSubmit2").hide();
                        $("#btSubmit").show();


                    }
                    Currentbalance.value = jsonData[0].CurrentBalance;

                    Regno = jsonData[0].regno;
                    TregNo.innerHTML = (Regno);



                }


            }
            else {
                var username = document.getElementById("lbl_username");
                var name = document.getElementById("lbl_name");
                var doj = document.getElementById("lbl_doj");
                var designation = document.getElementById("lbl_designation");
                var sponame = document.getElementById("lbl_sponame");
                var spousername = document.getElementById("lbl_spousername");
                var Currentbalance = document.getElementById("txt_currentbal");
                var TregNo = document.getElementById("lbl_regNo");
                var status = document.getElementById("lblstatus");
                username.innerHTML = "";
                name.innerHTML = "";
                doj.innerHTML = "";
                designation.innerHTML = "";
                sponame.innerHTML = "";
                spousername.innerHTML = "";
                Currentbalance.value = "00";
                TregNo.innerHTML = "";
                status.innerHTML = "";
                $('html, body').animate({ scrollTop: 0 }, '0.2');
                $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> No Record Found.");
                $('#errorDiv').addClass("alert alert-error");
                $('#errorDiv').show();
                return false;
            }

        }





        //__________________________________________________ Save Funcation Call _______________________

        function SavdetailsSuccess(result) {
            var jsonData = result.d;
            if (jsonData.length > 0) {
                $('#errorDiv').hide();
                for (var iCount = 0; iCount < jsonData.length; iCount++) {
                    var status = (jsonData[0].status);
                    var after_payamt = (jsonData[0].after_payamt);
                    var transfer_amt = (jsonData[0].transfer_amt);
                    if (status == "1") {
                        $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> Congratulations,you have been deposted successfully in selected member.");
                        $('#errorDiv').removeClass("alert alert-error").addClass("alert alert-success");
                        $('#balnaceinfo').html("<button data-dismiss='alert' class='close'>×</button> Welcome <Strong>" + fullname + "</strong> you have deposited <strong> " + transfer_amt + " </strong> in your account and now available balance is <strong>" + after_payamt + "</strong>.");
                        $('#balnaceinfo').addClass("alert alert-info");
                        $('#errorDiv').show();
                        $('#balanceinfo').show();

                    }
                    else {
                        $('html, body').animate({ scrollTop: 0 }, '0.2');
                        $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button>" + status);
                        $('#errorDiv').addClass("alert alert-error");
                        $('#errorDiv').show();
                        $('#balanceinfo').hide();

                    }
                }
            }
        }

        //_______________________________________________ Cancel Button _____________________________

        function Cancel() {
            window.location.assign("Default.aspx");
        }




        //_______________________________________________ [Deactive]  Check Unchecked CheckBox _____________________________ 


        function Check(chk) {
            if (document.Deactive.Check_ctr.checked == true) {
                for (i = 0; i < chk.length; i++)
                    chk[i].checked = true;
            } else {

                for (i = 0; i < chk.length; i++)
                    chk[i].checked = false;
            }
        }


        //_______________________________________________ {Active]  Check Unchecked CheckBox _____________________________ 


        function Check2(chk) {
            if (document.Activate.Check_ctr2.checked == true) {

                for (i = 0; i < chk.length; i++)
                    chk[i].checked = true;
            } else {

                for (i = 0; i < chk.length; i++)
                    chk[i].checked = false;
            }
        }


        //__________________________________________________  Deactive Member Get________________________
        var noofselectedMember = 1
        function GetSelectedMember() {
            username = document.getElementById('txtSearch').value;
            var regno = '';
            if (username != '') {
                ActivateMember(username);
            }
            else {
                $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> You have select  <strong>" + noofselectedMember + "</strong> Members please select at least one member. !!");
                $('#errorDiv').removeClass().addClass("alert alert-info");
                $('#errorDiv').show();
            }
        }

        //__________________________________________________  Deactive Member Status ________________________

        function ActivateMember(strregno) {
            $.ajax({
                type: "POST",
                url: "getData.asmx/UpdateMemberStatus",
                data: "{ regnostr:'" + strregno + "',type:'Deactivate' }",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: MemberActiveSuccess,
                error: function (xhr, status, error) {
                    document.getElementById("btSubmit").disabled = false;
                    $('html, body').animate({ scrollTop: 0 }, '0.2');
                    $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button>Sorry, There are techinical error please try again. !!");
                    $('#errorDiv').addClass("alert alert-error");
                    $('#errorDiv').show();
                }

            });
        }

        function MemberActiveSuccess(updatestatus) {
            var jsonData = updatestatus.d;
            switch (updatestatus.d) {
                case "false":

                    $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> Failed, Member Status not Change. !!");
                    $('#errorDiv').removeClass().addClass("alert alert-error");
                    $('#errorDiv').show();
                    break;
                case "true":
                    GetDeactivatedMember('');
                    $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> Congratulations, Member Status Successfully Changed. !!");
                    $('#errorDiv').removeClass().addClass("alert alert-success");
                    $('#errorDiv').show();
                    break;
            }


        }
        //__________________________________________________  Activate Member Get________________________
        var noofselectedMember2 = 1
        function GetSelectedMember2() {
            username = document.getElementById('txtSearch').value;

            var regno = '';
            if (username != '') {
                ActivateMember2(username);
            }
            else {
                $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> You have select  <strong>" + noofselectedMember2 + "</strong> Promoter please select at least one member. !!");
                $('#errorDiv').removeClass().addClass("alert alert-info");
                $('#errorDiv').show();
            }

        }

        //__________________________________________________  Activate Member Status ________________________

        function ActivateMember2(strregno) {
            $.ajax({
                type: "POST",
                url: "getData.asmx/UpdateMemberStatus",
                data: "{ regnostr:'" + strregno + "',type:'Activate' }",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: MemberDeactiveSuccess,
                error: function (xhr, status, error) {

                    $('html, body').animate({ scrollTop: 0 }, '0.2');
                    $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button>Sorry, There are techinical error please try again. !!");
                    $('#errorDiv').addClass("alert alert-error");
                    $('#errorDiv').show();
                }

            });
        }

        function MemberDeactiveSuccess(updatestatus) {
            var jsonData = updatestatus.d;
            switch (updatestatus.d) {
                case "false":

                    $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> Failed, Member Status not Change. !!");
                    $('#errorDiv').removeClass().addClass("alert alert-error");
                    $('#errorDiv').show();
                    break;
                case "true":
                    GetDeactivatedMember('');
                    $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> Congratulations, Member Status Successfully Changed. !!");
                    $('#errorDiv').removeClass().addClass("alert alert-success");
                    $('#errorDiv').show();
                    break;
            }
        }
    </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">
    <div class="main-content">
        <div class="breadcrumbs">
            <ul>
                <li><a href="#/" title="">Home</a></li>
                <li><a href="#/" title="">Dashboard</a></li>
            </ul>
        </div>
        <div class="heading-sec">
            <div class="row">
                <div class="col-md-4 column">
                    <div class="heading-profile">
                        <h2>Block/Unblock</h2>
                        <span>Member Block or Unblock</span>
                    </div>
                </div>
                <div class="col-md-8 column">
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
              <div class="row">
		<div class="col-md-12" >
                    <!-- BEGIN PAGE HEADER-->
                   
                    <!-- END PAGE HEADER-->
                    <!--Enter Evoucher -->
                   <div class="inbox-sec">
				<div class="row">
					
					<div class="col-sm-12">
						<div class="inbox-lists">
                                
                                <div class="inbox-action mainheading">
                                    <h4>
                                        <i class="fa fa-money"></i> Block/Unblock Member</h4>
                                </div>
                                
                                
                                <div id="errorDiv">
                                </div>
                                <div id="errorT" runat="server">
                                </div>

                            <div class="mesages-lists">
								<div id="searchDir" class="stepsForm sf-theme-red">
                                <div class="widget-body">
                                    <%--              <form action="transfer_Evoucher.js">--%>
                                    <div class="form-horizontal">
                                        <div class="control-group">
                                            <div class="col-sm-2">
                                            <label class="label-d-height">
                                                User Id/Unique Id</label>
                                                </div>
                                            <div class="col-sm-4">
                                                <div class="sf_columns">
                                                    <input type="text" id="txtSearch" class="autosuggest span10  classic-search" />
                                                   </div>
                                                </div>
                                            <div class="col-sm-2">
                                                    
                                                     <button class="btn sky-skin btn-9" type="button" id="SchButton" onclick="GetMember_Details();" runat="server">
                                                        Search
                                                    </button>
                                                </div>
                                          </div>
                                    </div>
                                    <p align="center" id="progressbar">
                                    </p>
                                    <p align="center">
                                    </p>
                                    <%--		</form>--%>
                                </div>

                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                    </div>
                    <!-- END Enter Evoucher -->
                    <!-- Member Details Status CONTENT -->
                   <div class="inbox-sec">
				<div class="row">
					
					<div class="col-sm-12">
						<div class="inbox-lists">

                                <div class="inbox-action mainheading">
                                    <h4>
                                        <i class="fa fa-pushed"></i> Member Details:</h4>
                                </div>
                                
                                <div class="mesages-lists">
								<div id="searchDir" class="stepsForm sf-theme-red">
                                <div id="Div_memberDetails" class="widget-body">
                                    <table class="table table-striped table-bordered table-advance  ">
                                        <thead>
                                            <tr>
                                                <th colspan="4">
                                                    <i class="icon-question-sign"></i>Member Status
                                                </th>
                                            </tr>
                                        </thead>
                                        <tbody>
                                            <tr>
                                                <td width="15%">
                                                    <strong>User Id/Unique Id</strong>
                                                </td>
                                                <td width="35%">
                                                    <label class="control-label" id="lbl_username">
                                                    </label>
                                                    <label class="control-label" id="lbl_regNo">
                                                    </label>
                                                </td>
                                                <td width="15%">
                                                    <strong>Name</strong>
                                                </td>
                                                <td width="35%">
                                                    <label class="control-label" id="lbl_name">
                                                    </label>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td width="15%">
                                                    <strong>DOJ</strong>
                                                </td>
                                                <td width="35%">
                                                    <label class="control-label" id="lbl_doj">
                                                    </label>
                                                </td>
                                                <td width="15%">
                                                    <strong>DOA</strong>
                                                </td>
                                                <td width="35%">
                                                    <label class="control-label" id="lbl_designation">
                                                    </label>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td width="15%">
                                                    <strong>Sponsor Card No.</strong>
                                                </td>
                                                <td width="35%">
                                                    <label class="control-label" id="lbl_spousername">
                                                    </label>
                                                </td>
                                                <td width="15%">
                                                    <strong>Sponsor Name</strong>
                                                </td>
                                                <td width="35%">
                                                    <label class="control-label" id="lbl_sponame">
                                                    </label>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td width="15%">
                                                    <strong>Status</strong>
                                                </td>
                                                <td width="35%">
                                                    <label class="control-label" id="lblstatus">
                                                    </label>
                                                </td>
                                                <td width="15%"></td>
                                                <td width="35%"></td>
                                            </tr>
                                            <tr>
                                                <td colspan="4" align="center">
                                                    <button class="btn btn-danger" type="button" id="btSubmit" onclick="javascrip:GetSelectedMember();">
                                                        <i class="icon-ok icon-white"></i>Block</button>
                                                    <button class="btn btn-success" type="button" id="btSubmit2" onclick="javascrip:GetSelectedMember2();">
                                                        <i class="icon-ok icon-white"></i>Unblock</button>
                                                    <button class="btn btn-danger" runat="server" type="button" onclick="Cancel();" id="Button2">
                                                        <i class="icon-ban-circle icon-white"></i>Cancel</button>
                                                </td>
                                            </tr>
                                        </tbody>
                                    </table>
                                </div>
                            </div>
                                    </div>
                            
                            </div>
                        </div>
                    </div>
                    </div>
                    <!-- END Member Details Status CONTENT -->
                   
                    
                    
                     <!-- Deposit In Account CONTENT -->
                   <div class="inbox-sec">
				<div class="row">
					
					<div class="col-sm-12">
						<div class="inbox-lists">


                                <div class="inbox-action mainheading">
                                    <h4>
                                        <i class="fa fa-remove"></i> Block Member :</h4></div>
                                
                                <div class="mesages-lists">
								
								<div class="slimScrollDiv" style="position: relative; overflow: hidden; width: 100%;">
                                     <div class="row">
                            <div class="col-sm-12">
                            <div class="table-d">
                                <div id="printT" class="table-responsive">
                                    <form name="Deactive" class="form-horizontal">
                                        <table class="table table-condensed table-striped table-hover no-margin" id="example">
                                            <thead>
                                                <tr>
                                                    <th>#
                                                    </th>
                                                    <th>Join Date
                                                    </th>
                                                    <th class="hidden-phone">User Id/Unique Id
                                                    </th>
                                                    <th class="hidden-phone">Password
                                                    </th>
                                                    <th>Mobile
                                                    </th>
                                                    <th></th>
                                                </tr>
                                            </thead>
                                            <tbody id="repMsg">
                                            </tbody>
                                        </table>
                                        <br />
                                        <div class="control-group">
                                            <label class="control-label">
                                            </label>
                                            <div class="controls hidden">
                                                <button class="btn btn-success" type="button" id="Button1" onclick="javascrip:GetSelectedMember();">
                                                    <i class="icon-ok icon-white"></i>Activate</button>
                                                <button class="btn btn-danger" runat="server" type="button" onclick="Cancel();" id="btCancel">
                                                    <i class="icon-ban-circle icon-white"></i>Cancel</button>
                                            </div>
                                        </div>
                                        <div id="error_div">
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
                <!-- END PAGE CONTAINER-->
            </div>


        </div>


    </div></div>








</asp:Content>

