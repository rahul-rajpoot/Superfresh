<%@ Page Title="" Language="C#" MasterPageFile="~/BOM/CustomerMaster.master" AutoEventWireup="true"
    CodeFile="Sentmailbox.aspx.cs" Inherits="BOA_mailbox" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server">
    <link href="../assets/fancybox/source/jquery.fancybox.css" rel="stylesheet" />
    <link rel="stylesheet" type="text/css" href="../assets/gritter/css/jquery.gritter.css" />
    <link rel="stylesheet" type="text/css" href="../assets/uniform/css/uniform.default.css" />
    <link rel="stylesheet" type="text/css" href="../assets/chosen-bootstrap/chosen/chosen.css" />
    <link rel="stylesheet" type="text/css" href="../assets/bootstrap-datepicker/css/datepicker.css" />
    <link rel="stylesheet" href="../assets/data-tables/DT_bootstrap.css" />
    <script type="text/javascript" src="../assets/bootstrap-datepicker/js/bootstrap-datepicker.js"></script>
    <script type="text/javascript" src="../assets/bootstrap-daterangepicker/date.js"></script>
    <script type="text/javascript" src="../assets/bootstrap-daterangepicker/daterangepicker.js"></script>
    <script type="text/javascript" src="../assets/bootstrap-timepicker/js/bootstrap-timepicker.js"></script>
    <script>

        // _______________________ Global Variable ______________________

        var PageIndex = 1;
        var PageSize = 10;
        //______________________ Document Ready ____________________

        jQuery(document).ready(function () {
            $('#message_div').html('<img id="ProgressImg" src="../img/progress_loadingText.GIF" />');
            setTimeout(function () { GetAllMessage(1, PageSize); }, 200);

        });

        //_______________________ Message Box Bind ______________________

        function GetAllMessage(PageIndex_new, PageSize_new) {
            var _Message = {};
            _Message.PageIndex = PageIndex_new;
            _Message.PageSize = PageSize_new;
            _Message.Regno = '<%= Session["MaxReg"] %>';
            _Message.Loginid = $('#txtSearc_msg').val();
            $.ajax({
                type: "POST",
                url: "Getdata_member.asmx/GetSentMails_Member",
                data: "{message:" + JSON.stringify(_Message) + " }",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: BuildTable,
                error: function (xhr, status, error) {
                    alert(xhr.statusText);
                }
            });
        }

        function BuildTable(msg) {
            var table = '';
            var jsonData = msg.d;
            for (var iCount = 0; iCount < jsonData.length; iCount++) {
                var row = '<tr>';
                row += '<td><input type="checkBox" name="check_list2"  value=' + jsonData[iCount].msgID + '></td>';
                row += '<td onclick="tablerowClick(' + jsonData[iCount].msgID + ')"  >' + jsonData[iCount].fromRegNo + '</td>';
                row += '<td  onclick="tablerowClick(' + jsonData[iCount].msgID + ')">  <i class="icon ' + jsonData[iCount].Attachments + '"> </i> &nbsp;<strong>' + jsonData[iCount].msgSubject + '</strong>  <small class="info-fade hidden-phone">' + jsonData[iCount].smalltext + '</small></td>';
                row += '<td onclick="tablerowClick(' + jsonData[iCount].msgID + ')" class="hidden-phone ">' + jsonData[iCount].msgDate + '</td>';

                row += '</tr>';

                table += row;
            }
            if (jsonData.length <= 0) {
                $('#message_table').hide();
                $('html, body').animate({ scrollTop: 0 }, '0.2');
                $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button><strong> Warning</strong>, No Record Found. !!");
                $('#errorDiv').removeClass().addClass("alert alert-info");
            }
            else {

                $('#message_table').show();
                $('#errorDiv').html('');
                $('#errorDiv').removeClass();
            }
            $('#repMsg').html(table);
            $('#message_div').html('');
        }


        function tablerowClick(msgid) {

            $(location).attr('href', 'MessageDetail.aspx?msgid=' + msgid * 875473534674 + '&redirect=NH&GA&SDGS&GV#@GNDI(DSB');

        }

        //__________________________ Next _______________________________

        function Next() {
            PageIndex = PageIndex + 1;
            $('#message_div').html('<img id="ProgressImg" src="../img/progress_loadingText.GIF" />');
            setTimeout(function Next() { GetAllMessage(PageIndex, PageSize); }, 200);


        }
        //__________________________ Previous _______________________________

        function Previous() {
            PageIndex = PageIndex - 1;
            if (PageIndex <= 0) {

                $('#message_div').html('<img id="ProgressImg" src="../img/progress_loadingText.GIF" />');
                setTimeout(function Previous() { GetAllMessage(1, PageSize); }, 200);
            }
            $('#message_div').html('<img id="ProgressImg" src="../img/progress_loadingText.GIF" />');
            setTimeout(function Previous() { GetAllMessage(PageIndex, PageSize); }, 200);

        }
        //______________________Delete ______________________________


        var noofselectedMember2 = 0
        function Delete() {
            var regno = '';
            for (i = 0; i < document.Activate.check_list2.length; i++) {
                if (document.Activate.check_list2[i].checked == true) {
                    regno += document.Activate.check_list2[i].value + ",";
                    noofselectedMember2 = noofselectedMember2 + 1;
                }
            }
            if (noofselectedMember2 > 0) {
                ActivateMember2(regno);
            }
            else {
                $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> You have select  <strong>" + noofselectedMember2 + "</strong> Members please select at least one member. !!");
                $('#errorDiv').removeClass().addClass("alert alert-info");
                $('#errorDiv').show();
            }

        }
        function ActivateMember2(strregno) {
            $.ajax({
                type: "POST",
                url: "Getdata_member.asmx/RemoveSentMessage",
                data: "{ regnostr:'" + strregno + "',type:'Remove' }",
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
                    $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> Failed, Message Not Deleted Successfully. !!");
                    $('#errorDiv').removeClass().addClass("alert alert-error");
                    $('#errorDiv').show();
                    break;
                case "true":
                    $('#message_div').html('<img id="ProgressImg" src="../img/progress_loadingText.GIF" />');
                    setTimeout(function MemberDeactiveSuccess(updatestatus) { GetAllMessage(1, PageSize); }, 200);
                    $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> Success, <strong>" + noofselectedMember2 + "</strong> Message Deleted Successfully. !!");
                    $('#errorDiv').removeClass().addClass("alert alert-success");
                    $('#errorDiv').show();
                    break;
            }
        }
        //___________________ Checked Unchecked CheckBox _________________________

        function Check2(chk) {
            if (document.Activate.Check_ctr2.checked == true) {

                for (i = 0; i < chk.length; i++)
                    chk[i].checked = true;
            } else {

                for (i = 0; i < chk.length; i++)
                    chk[i].checked = false;
            }
        }
        //_______________________________Search ____________________________________

        function Search() {
            $('#message_div').html('<img id="ProgressImg" src="../img/progress_loadingText.GIF" />');
            setTimeout(function Search() { GetAllMessage(PageIndex, PageSize) }, 200);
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
                    <!-- BEGIN THEME CUSTOMIZER
                   
                   <!-- END THEME CUSTOMIZER-->
                    <!-- BEGIN PAGE TITLE & BREADCRUMB-->
                    <ul class="breadcrumb">
                        <li><a href="default.aspx"><i class="icon-home"></i></a><span class="divider">&nbsp;</span>
                        </li>
                        <li><a href="#" id="A1">Message Center</a><span class="divider">&nbsp;</span></li>
                        <li><a href="Sentmailbox.aspx" id="mBox">Sent Mail</a><span class="divider-last">&nbsp;</span></li>
                    </ul>
                    <!-- END PAGE TITLE & BREADCRUMB-->
                </div>
            </div>
            <!-- END PAGE HEADER-->
            <!-- MAILBOX CONTENT -->
            <div class="row-fluid">
                <div class="span12">
                    <div class="widget">
                        <div class="widget-title">
                            <h4>
                                <i class="icon-envelope"></i>Message Center</h4>
                            <div class="tools pull-right mtop7 mail-btn">
                                <div class="btn-group">
                                    <a class="btn btn-small element" data-original-title="Delete" href="#" onclick="Delete();"
                                        data-toggle="tooltip" data-placement="top"><i class="icon-trash"></i></a>
                                </div>
                                <div class="btn-group">
                                    <a class="btn btn-small element" data-original-title="Compose" href="Composemail.aspx"
                                        data-toggle="tooltip" data-placement="top"><i class="icon-plus"></i></a>
                                </div>
                                <div class="btn-group">
                                    <a class="btn btn-small element" data-original-title="Prev" href="#" onclick="Previous();"
                                        data-toggle="tooltip" data-placement="top"><i class="icon-chevron-left"></i>
                                    </a><a class="btn btn-small element" data-original-title="Next" onclick="Next();"
                                        data-toggle="tooltip" data-placement="top"><i class="icon-chevron-right"></i>
                                    </a>
                                </div>
                            </div>
                        </div>
                        <div id="message_div2" class="widget-body">
                            <form name="Activate">
                            <table id="message_table" class="table table-condensed table-striped table-hover no-margin"
                                style="cursor: pointer">
                                <thead>
                                    <tr>
                                        <th style="width: 5%">
                                            <input type="checkbox" name="Check_ctr2" value="yes" onclick="Check2(document.Activate.check_list2)"
                                                class="no-margin">
                                        </th>
                                        <th style="width: 19%">
                                            Sent To
                                        </th>
                                        <th style="width: 46%">
                                            Subject
                                        </th>
                                        <th class="right-align-text hidden-phone" style="width: 17%">
                                            Date
                                        </th>
                                    </tr>
                                </thead>
                                <tbody id="repMsg">
                                </tbody>
                            </table>
                            </form>
                            <div id="message_div" align="center" class="center">
                            </div>
                            <div id="errorDiv">
                            </div>
                        </div>
                    </div>
                </div>
            </div>
            <!-- END MAILBOX CONTENT -->
        </div>
        <!-- END PAGE CONTAINER-->
    </div>
    <!-- END PAGE -->
    <!-- END PAGE -->
    <!-- BEGIN JAVASCRIPTS -->
    <!-- Load javascripts at bottom, this will reduce page load time -->
    <!-- ie8 fixes -->
    <!--[if lt IE 9]>
   <script src="js/excanvas.js"></script>
   <script src="js/respond.js"></script>
   <![endif]-->
    <!-- END JAVASCRIPTS -->
</asp:Content>
