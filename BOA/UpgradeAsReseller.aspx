<%@ Page Language="C#" AutoEventWireup="true" CodeFile="UpgradeAsReseller.aspx.cs"
    Inherits="BOA_blockUnblockmerchant" MasterPageFile="~/BOA/adminDynamic.master" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server">
    <link href="https://ajax.googleapis.com/ajax/libs/jqueryui/1.8.1/themes/base/jquery-ui.css"
        rel="stylesheet" type="text/css" />
    <script type="text/javascript" src="https://ajax.googleapis.com/ajax/libs/jqueryui/1.8.1/jquery-ui.min.js"></script>
    <link href="../assets/fancybox/source/jquery.fancybox.css" rel="stylesheet" />
    <link rel="stylesheet" type="text/css" href="../assets/uniform/css/uniform.default.css" />
    <style>
        .DisplayNone
        {
            display: none;
        }
    </style>
    <script>
        //_______________________________________________ Print _________________________________________


        function callPrint() {
            w = window.open("printwelcome.htm?Reseller Active Status", "", "location=0,status=1,scrollbars=1,width=1000,height=650");
            w.moveTo(0, 0);
        }
 
    </script>
    <script>
        //________________________________________________ Document ready _________________________________

        $(document).ready(function () {
            $('#Promoterdetails').addClass('DisplayNone');
            SearchText();
            $("#Div_memberDetails").addClass("DisplayNone");
            $('#anccheck').hide();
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
                //row += '<td> <input type="checkbox"   name="check_list" class="no-margin" value=' + jsonData[iCount].regNo + ' > </td>';
                row += '<td>' + jsonData[iCount].Loginid + '</td>';
                row += '<td class="hidden-phone">' + jsonData[iCount].fullName + '</td>';
                row += '<td class="hidden-phone">' + jsonData[iCount].mobileNo + '</td>';
                row += '<td class="hidden-phone">' + jsonData[iCount].regDate + '</td>';
                row += '<td class="hidden-phone hidden">' + jsonData[iCount].password + '</td>';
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
                            $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> * Sorry , Wrong  User Name . !!! ");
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
                errorText = " * Sorry , Enter the User ID. !!! <br>";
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
            $('#Promoterdetails').removeClass('DisplayNone');
            $('#Blockmerchant').removeClass('DisplayNone');
            $.ajax({
                type: "POST",
                url: "getData.asmx/GetReseller",
                data: "{ LoginID:'" + username + "' }",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: BindEvoucherStatus,
                error: function (xhr, status, error) {
                    // Empty Text BoX Start
                    var username = document.getElementById("lblmerchantid");
                    var name = document.getElementById("lblname");
                    var mobile = document.getElementById("lblmobile");
                    var requestdate = document.getElementById("lblrequesteddate");
                    var activationdate = document.getElementById("lblactivationdate");
                    var zipcode = document.getElementById("lblzip");
                    username = "";
                    name = "";
                    mobile = "";
                    requestdate = "";
                    activationdate = "";
                    zipcode = "";
                    alert(xhr.responseText);
                    // End
                    $('html, body').animate({ scrollTop: 0 }, '0.2');
                    $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button>Sorry, Wrong  User Name !!");
                    $('#errorDiv').addClass("alert alert-error");
                    $('#errorDiv').show();

                }

            });
        }

        function BindEvoucherStatus(Result) {

            FillData(Result);
        }



        //________________________________________________Bind Label  _________________________________
        var Regno = 0;
        var fullname = "";
        function FillData(Result) {
            var jsonData = Result.d;
            var username = document.getElementById("lblmerchantid");
            var name = document.getElementById("lblname");
            var mobile = document.getElementById("lblmobile");
            var requestdate = document.getElementById("lblrequesteddate");
            var activationdate = document.getElementById("lblactivationdate");
            var zipcode = document.getElementById("lblzip");
            var status = document.getElementById("lblstatus");

            if (jsonData.length > 0) {
                $("#Div_memberDetails").removeClass("DisplayNone");
                $('#errorDiv').hide();
                $('#Promoterdetails').removeClass('DisplayNone');
                for (var iCount = 0; iCount < jsonData.length; iCount++) {
                    username.innerHTML = (jsonData[0].emailid);
                    name.innerHTML = (jsonData[0].name);
                    mobile.innerHTML = (jsonData[0].mobile);
                    if (jsonData[0].Requested_date == '01/01/1900') {
                        requestdate.innerHTML = "N/A";
                    }
                    else {
                        requestdate.innerHTML = (jsonData[0].Requested_date);
                    }
                    
                    activationdate.innerHTML = (jsonData[0].Activation_date);
                    zipcode.innerHTML = (jsonData[0].ZipCode);

                    if (jsonData[0].Isblocked == "0") {
                        status.innerHTML = 'Member';
                        $('#btSubmit2').show();
                        $('#btSubmit').hide();
                        $('#Button2').show();
                    }
                    if (jsonData[0].Isblocked >= "1") {
                        status.innerHTML = 'Already activate as Consultant';
                        status.style.color = 'Green';
                        $('#btSubmit').hide();
                        $('#btSubmit2').hide();
                        $('#Button2').hide();
                        $('#anccheck').hide();
                        $('#chklinked').attr('checked', 'checked');
                        $('#chklinked').attr('disabled', 'disabled');

                    }

                }
                $('#errorDiv').hide();
            }
            else {
                var username = document.getElementById("lblmerchantid");
                var name = document.getElementById("lblname");
                var mobile = document.getElementById("lblmobile");
                var requestdate = document.getElementById("lblrequesteddate");
                var activationdate = document.getElementById("lblactivationdate");
                var zipcode = document.getElementById("lblzip");
                username = ""; ;
                name = "";
                mobile = "";
                requestdate = "";
                activationdate = "";
                zipcode = "";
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
        //__________________________________________________  Blocked Merchant List ________________________

        function BlockedMerchantList(loginid) {
            $.ajax({
                type: "POST",
                url: "getData.asmx/ActiveReseller",
                data: "{loginid:'" + loginid + "'}",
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
            var table = '';
            for (var iCount = 0; iCount < jsonData.length; iCount++) {
                var row = '<tr>';
                row += '<td>' + (iCount + 1) + '</td>';
                //row += '<td> <input type="checkbox"   name="check_list" class="no-margin" value=' + jsonData[iCount].regNo + ' > </td>';
                row += '<td>' + jsonData[iCount].Loginid + '</td>';
                row += '<td class="hidden-phone">' + jsonData[iCount].fullName + '</td>';
                row += '<td class="hidden-phone">' + jsonData[iCount].mobileNo + '</td>';
                row += '<td class="hidden-phone">' + jsonData[iCount].regDate + '</td>';
                row += '<td class="hidden-phone">' + jsonData[iCount].password + '</td>';
                row += '</tr>';
                table += row;
            }
            $('#repMsg').html(table);

        }

        //__________________________________________________  Block Merchant ________________________


        //__________________________________________________  UnBlock Merchant ________________________
        function UnBlockMerchant() {
            var marchantid1 = $('#lblmerchantid').text();
            $.ajax({
                type: "POST",
                url: "getData.asmx/UpdateResellerStatus",
                data: "{merchantid:'" + marchantid1 + "',block:'1'}",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: MemberDeactiveSuccesss,
                error: function (xhr, status, error) {
                    $('html, body').animate({ scrollTop: 0 }, '0.2');
                    $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button>Sorry, There are techinical error please try again. !!");
                    $('#errorDiv').addClass("alert alert-error");
                    $('#errorDiv').show();
                }
            });
        }
        function MemberDeactiveSuccesss(updatestatus) {
            var jsonData = updatestatus.d;
            if (jsonData[0] == "1") {
                $('#errorDiv1').html("<button data-dismiss='alert' class='close'>×</button> Failed, Customer upgrade as consultant unsuccessfully try again !!");
                $('#errorDiv1').removeClass().addClass("alert alert-error");
                $('#errorDiv1').show();
                $('#btSubmit').addClass('DisplayNone');
                $('#btSubmit2').removeAttr('disabled');

            }
            else {
                $('#errorDiv1').html("<button data-dismiss='alert' class='close'>×</button> Congratulations, customer upgrade as consultant successfully. !!");
                $('#errorDiv1').removeClass().addClass("alert alert-success");
                $('#errorDiv1').show();
                $('#btSubmit1').addClass('DisplayNone');
                $('#btSubmit2').attr('disabled', 'disabled');
                $('#anccheck').hide();

            }
        }
        function show2() {
            if ($("#chklinked").prop('checked') == true) {
                $('#anccheck').show();
            }
            else {
                $('#anccheck').hide();
            }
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
                        Activate Membership <small>Promote to any member as Consultant</small>
                    </h3>
                    <ul class="breadcrumb">
                        <li><a href="Default.aspx"><i class="icon-home"></i></a><span class="divider">&nbsp;</span>
                        </li>
                        <li><a href="#">Profile Manager</a><span class="divider">&nbsp;</span></li>
                        <li><a href="UpgradeAsReseller.aspx">Activate Membership</a><span class="divider-last">
                            &nbsp;</span></li>
                        <li class="pull-right search-wrap"></li>
                    </ul>
                    <!-- END PAGE TITLE & BREADCRUMB-->
                </div>
            </div>
            <!-- END PAGE HEADER-->
            <!--Enter Evoucher -->
            <div class="row-fluid">
                <div class="span12">
                    <div class="widget">
                        <div class="widget-title">
                            <h4>
                                <i class="icon-money"></i>Activate Membership</h4>
                            <span class="tools"><a href="javascript:;" id="ds" class="icon-chevron-up"></a></span>
                        </div>
                        <div id="errorDiv">
                        </div>
                        <div id="errorT" runat="server">
                        </div>
                        <div class="widget-body">
                            <%--              <form action="transfer_Evoucher.js">--%>
                            <div class="form-horizontal">
                                <div class="control-group">
                                    <label class="control-label">
                                        User Name</label>
                                    <div class="controls">
                                        <div class="input-append">
                                            <input type="text" id="txtSearch" class="autosuggest span10  classic-search" />
                                            <button class="btn" type="button" id="SchButton" onclick="GetMember_Details();" runat="server">
                                                <i class="icon-search"></i>
                                            </button>
                                        </div>
                                    </div>
                                </div>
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
            <!-- Member Details Status CONTENT -->
            <div class="row-fluid">
                <div class="span12">
                    <div class="widget" id="Promoterdetails">
                        <div class="widget-title">
                            <h4>
                                <i class="icon-pushpin"></i>Member Details:</h4>
                            <span class="tools"><a href="javascript:;" id="A1" class="icon-chevron-down"></a>
                            </span>
                        </div>
                        <div id="Div_memberDetails" class="widget-body">
                            <div id="errorDiv1">
                            </div>
                            <table class="table table-striped table-bordered table-advance  ">
                                <thead>
                                    <tr>
                                        <th colspan="4">
                                            <i class="icon-question-sign"></i>Status
                                        </th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <tr>
                                        <td width="15%">
                                            <strong>User Name</strong>
                                        </td>
                                        <td width="35%">
                                            <label class="control-label" id="lblmerchantid">
                                            </label>
                                        </td>
                                        <td width="15%">
                                            <strong> Name</strong>
                                        </td>
                                        <td width="35%">
                                            <label class="control-label" id="lblname">
                                            </label>
                                        </td>
                                    </tr>
                                    <tr>
                                        <td width="15%">
                                            <strong>Mobile No.</strong>
                                        </td>
                                        <td width="35%">
                                            <label class="control-label" id="lblmobile">
                                            </label>
                                        </td>
                                        <td width="15%">
                                            <strong>D.O.J</strong>
                                        </td>
                                        <td width="35%">
                                            <label class="control-label" id="lblrequesteddate">
                                            </label>
                                        </td>
                                    </tr>
                                    <tr>
                                        <td width="15%">
                                            <strong>D.O.A</strong>
                                        </td>
                                        <td width="35%">
                                            <label class="control-label" id="lblactivationdate">
                                            </label>
                                        </td>
                                        <td width="15%">
                                            <strong>Post Code</strong>
                                        </td>
                                        <td width="35%">
                                            <label class="control-label" id="lblzip">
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
                                        <td width="15%">
                                        </td>
                                        <td width="35%">
                                        </td>
                                    </tr>
                                    <tr>
                                        <td width="100%" colspan="4">
                                            <input type="checkbox" id="chklinked" onchange="show2();" />
                                            Activate As Consultant
                                        </td>
                                    </tr>
                                    <tr>
                                        <td colspan="4" align="center">
                                            <a role="button" data-toggle="modal" id="anccheck" style="text-decoration: none;"
                                                href="#myModal2">
                                                <button type="button" class="btn btn-success">
                                                    <i class="icon-ok icon-white"></i>Activate As Consultant
                                                </button>
                                            </a>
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
            <div id="myModal2" class="modal hide fade" tabindex="-1" role="dialog" aria-labelledby="myModalLabel2"
                aria-hidden="true">
                <div class="modal-header">
                    <button type="button" class="close" data-dismiss="modal" aria-hidden="true">
                        ×</button>
                    <h4 id="myModalLabel2">
                        Confirm!</h4>
                </div>
                <div class="modal-body">
                    <h5>
                        <p align="center">
                            Are you sure you want to activate as Consultant...?</p>
                    </h5>
                </div>
                <div class="modal-footer">
                    <button data-dismiss="modal" id="btnok" runat="server" onclick="javascrip:UnBlockMerchant();"
                        class="btn btn-primary">
                        OK</button>
                    <button class="btn btn-danger" data-dismiss="modal" runat="server" type="button"
                        id="Button6">
                        <i class="icon-ban-circle icon-white"></i>Cancel</button>
                </div>
            </div>
            <!-- END Member Details Status CONTENT -->
            <!-- Deposit In Account CONTENT -->
            <div class="row-fluid" style="display:none;">
                <div class="span12">
                    <div class="widget" id="Blockmerchant">
                        <div class="widget-title">
                            <h4>
                                <i class="icon-remove-circle"></i>Reseller List :</h4>
                            <span class="tools"><a href="javascript:;" class="icon-download-alt element" data-original-title="Download"
                                data-toggle="tooltip" data-placement="top"></a><a href="javascript:;" class="icon-print element"
                                    data-original-title="Print" onclick="callPrint();" data-toggle="tooltip" data-placement="top">
                                </a><a href="javascript:;" id="A3" class="icon-chevron-down"></a>
                        </div>
                        <div id="printT" class="widget-body">
                            <form name="Deactive" class="form-horizontal">
                            <table class="table table-condensed table-striped table-hover no-margin" id="example">
                                <thead>
                                    <tr>
                                        <th style="width: 3%">
                                            #
                                        </th>
                                        <th style="width: 15%">
                                            Reseller Id
                                        </th>
                                        <th class="hidden-phone" style="width: 20%">
                                            Reseller Name
                                        </th>
                                        <th class="right-align-text hidden-phone" style="width: 12%">
                                            Mobile No.
                                        </th>
                                        <th class="right-align-text hidden-phone" style="width: 15%">
                                            DOJ
                                        </th>
                                        <th class="right-align-text hidden-phone" style="width: 12%">
                                            DOA
                                        </th>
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
        <!-- END PAGE CONTAINER-->
    </div>
    <!-- END PAGE -->
    <!-- END FOOTER -->
    <!-- BEGIN JAVASCRIPTS -->
    <!-- Load javascripts at bottom, this will reduce page load time -->
    <%-- <script src="../js/jquery-1.8.3.min.js"></script>
   <script src="../assets/bootstrap/js/bootstrap.min.js"></script>
   <script src="../js/jquery.blockui.js"></script>--%>
    <!-- ie8 fixes -->
    <!--[if lt IE 9]>
   <script src="js/excanvas.js"></script>
   <script src="js/respond.js"></script>
   <![endif]-->
    <%-- <script src="../js/scripts.js"></script>--%>
    <!-- END JAVASCRIPTS -->
    </span>
</asp:Content>
