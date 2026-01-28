<%@ Page Title="" Language="C#" MasterPageFile="~/BOM/newMaster.master" AutoEventWireup="true" CodeFile="SupportTickets.aspx.cs" Inherits="BOM_newSupportTickets" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server">
     <script type="text/javascript">

         $(window).load(function () {
             $('.is-shown24').addClass('active');
             $('.nav-item').removeClass('active');
         });

</script>
    <script>

        // _______________________ Global Variable ______________________

        var PageIndex = 1;
        var PageSize = 10;
        //______________________ Document Ready ____________________

        jQuery(document).ready(function () {
            $('#message_div').html('<img id="ProgressImg" src="img/progress_loadingText.GIF" />');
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
                url: "GetData_Member.asmx/GetMailsSC",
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
                row += '<td onclick="tablerowClick(' + jsonData[iCount].msgID + ',' + jsonData[iCount].Rmsgid + ')" class=" ' + jsonData[iCount].seen + '">' + jsonData[iCount].msgType + '</td>';
                row += '<td onclick="tablerowClick(' + jsonData[iCount].msgID + ',' + jsonData[iCount].Rmsgid + ')" class=" ' + jsonData[iCount].seen + '">' + jsonData[iCount].FullName + '</td>';
                row += '<td onclick="tablerowClick(' + jsonData[iCount].msgID + ',' + jsonData[iCount].Rmsgid + ')" class=" ' + jsonData[iCount].seen + '">' + jsonData[iCount].Contact + '</td>';
                row += '<td onclick="tablerowClick(' + jsonData[iCount].msgID + ',' + jsonData[iCount].Rmsgid + ')" class=" ' + jsonData[iCount].seen + '">' + jsonData[iCount].Email + '</td>';

                row += '<td onclick="tablerowClick(' + jsonData[iCount].msgID + ',' + jsonData[iCount].Rmsgid + ')" class=" ' + jsonData[iCount].seen + '">' + jsonData[iCount].msgDate + '</td>';
                row += '<td  onclick="tablerowClick(' + jsonData[iCount].msgID + ',' + jsonData[iCount].Rmsgid + ')">  <i class="icon ' + jsonData[iCount].Attachments + '"> </i> &nbsp;<strong>' + jsonData[iCount].msgSubject + '</strong> </td>';

                row += '<td onclick="tablerowClick(' + jsonData[iCount].msgID + ',' + jsonData[iCount].Rmsgid + ')" class="hidden-phone ' + jsonData[iCount].seen + '">' + jsonData[iCount].Sendstatus + '</td>';
                row += '<td onclick="tablerowClick(' + jsonData[iCount].msgID + ',' + jsonData[iCount].Rmsgid + ')" class="hidden-phone ' + jsonData[iCount].seen + '">' + jsonData[iCount].activeFlag + '</td>';

                row += '</tr>';

                table += row;
            }
            if (jsonData.length <= 0) {
                $('#message_table').hide();
                $('html, body').animate({ scrollTop: 0 }, '0.2');
                $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button><strong> </strong> No Record Found. !!");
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
        //__________________________ Next _______________________________

        function Next() {
            PageIndex = PageIndex + 1;
            $('#message_div').html('<img id="ProgressImg" src="img/progress_loadingText.GIF" />');
            setTimeout(function Next() { GetAllMessage(PageIndex, PageSize); }, 200);


        }
        //__________________________ Previous _______________________________

        function Previous() {
            PageIndex = PageIndex - 1;
            if (PageIndex <= 0) {

                $('#message_div').html('<img id="ProgressImg" src="img/progress_loadingText.GIF" />');
                setTimeout(function Previous() { GetAllMessage(1, PageSize); }, 200);
            }
            $('#message_div').html('<img id="ProgressImg" src="img/progress_loadingText.GIF" />');
            setTimeout(function Previous() { GetAllMessage(PageIndex, PageSize); }, 200);

        }
        function tablerowClick(msgid, rmgid) {

            $(location).attr('href', 'TicketDetail.aspx?msgid=' + msgid + '&rmsgid=' + rmgid);

        }
    </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">
    <div class="app-content content">
        <div class="content-wrapper">

            <div class="content-header row">
                <div class="content-header-left col-md-6 col-12 mb-2 breadcrumb-new">
                    <h3 class="content-header-title mb-0 d-inline-block">Support Center</h3>
                    <div class="row breadcrumbs-top d-inline-block">
                        <div class="breadcrumb-wrapper col-12">
                            <ol class="breadcrumb">
                                <li class="breadcrumb-item"><a href="#">Home</a></li>
                                <li class="breadcrumb-item active">Support Center</li>
                            </ol>
                        </div>
                    </div>
                </div>
            </div>
            <div class="content-header row"></div>
            <div class="content-body">
                <!-- eCommerce statistic -->
                <!-- Basic Horizontal Timeline -->
                <div class="row match-height">
                    <div class="col-xl-12 col-lg-12">
                        <div class="card">
                            <div class="card-header">
                                <h4 class="card-title"><i class="ft-file-minus "></i> Support Center</h4>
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

                                    <div id="main-content">
                                        <!-- BEGIN PAGE CONTAINER-->
                                        <div class="container-fluid p-0">
                                            <div class="row-fluid" style="display:none;">
                                                <div class="span12">
                                          
                                                    <ul class="breadcrumb" style="display:none;">
                                                        <li><a href="Default.aspx"><i class="icon-home"></i></a><span class="divider">&nbsp;</span></li>
                                                        <li><a href="#">Home</a> <span class="divider">&nbsp;</span></li>
                                                        <li><a href="#">Support Center</a><span class="divider-last">&nbsp;</span></li>
                                                        <li class="pull-right search-wrap">
                                                            <form class="hidden-phone" action="MemberSearch.aspx" method="get">
                                                                <div class="search-input-area">
                                                                    <input id="Quick_member_Serch" class="search-query" type="text" placeholder="Quick Member Search">
                                                                    <i class="icon-search" id="btn_QuickMemberSearch"></i>
                                                                </div>
                                                            </form>
                                                        </li>
                                                    </ul>
                                                </div>
                                            </div>


                                            <!-- MAILBOX CONTENT -->
                                            <div class="row-fluid">
                                                <div class="span12">
                                                    <div class="widget">
                                                        <div class="widget-title" >
                                                          
                                                            <div class="tools mb-1 ">

                                                                <a class="btn btn-success " title="Compose" data-original-title="Compose" href="SubmitTicket.aspx" data-toggle="tooltip" data-placement="top">
                                                                    <i class="icon icon-plus" style="color: white;"></i> Compose
                                                                </a>


                                                            </div>
                                                        </div>
                                                        <div id="errorDiv">
                                                        </div>

                                                        <div id="message_div2" class="widget-body">
                                                            <form name="Activate">
                                                                <table id="message_table" class="table table-condensed table-striped table-hover no-margin" style="cursor: pointer">
                                                                    <thead>
                                                                        <tr>
                                                                            <th style="width: 10%">Ticket No
                                                                            </th>
                                                                            <th style="width: 10%">Username
                                                                            </th>
                                                                            <th style="width: 10%">Contact No
                                                                            </th>
                                                                            <th style="width: 10%">EmailID
                                                                            </th>

                                                                            <th style="width: 10%">Date
                                                                            </th>
                                                                            <th class="hidden-phone" style="width: 33%">Subject
                                                                            </th>
                                                                            <th class="hidden-phone" style="width: 33%">Action
                                                                            </th>
                                                                            <th class="right-align-text" style="width: 17%">Status
                                                                            </th>
                                                                        </tr>
                                                                    </thead>
                                                                    <tbody id="repMsg">
                                                                    </tbody>

                                                                </table>
                                                            </form>
                                                            <div id="message_div" align="center" class="center">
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
        </div>
    </div>







    <!-- END MAILBOX CONTENT -->
</asp:Content>
<asp:Content ID="Content3" ContentPlaceHolderID="ContentPlaceHolder2" runat="Server">
</asp:Content>

