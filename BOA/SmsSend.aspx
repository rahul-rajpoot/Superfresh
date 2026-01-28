<%@ Page Title="" Language="C#" MasterPageFile="~/BOA/adminDynamic.master" AutoEventWireup="true" CodeFile="SmsSend.aspx.cs" Inherits="BOA_SmsSend" %>


<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server">
    <!-- PAGE SPECIFIC SCRIPTS -->
    <link rel="stylesheet" type="text/css" href="../assets/gritter/css/jquery.gritter.css" />
    <link rel="stylesheet" type="text/css" href="../assets/uniform/css/uniform.default.css" />
    <link rel="stylesheet" type="text/css" href="../assets/chosen-bootstrap/chosen/chosen.css" />
    <link rel="stylesheet" type="text/css" href="../assets/bootstrap-daterangepicker/daterangepicker.css" />
    <link rel="stylesheet" type="text/css" href="../assets/bootstrap-datepicker/css/datepicker.css" />
    <script type="text/javascript" src="../assets/bootstrap-datepicker/js/bootstrap-datepicker.js"></script>
    <script type="text/javascript" src="../assets/bootstrap-daterangepicker/date.js"></script>
    <script type="text/javascript" src="../assets/bootstrap-daterangepicker/daterangepicker.js"></script>
    <script type="text/javascript" src="../assets/bootstrap-timepicker/js/bootstrap-timepicker.js"></script>
    <script src="../Controler%20JS/voucher_status.js" type="text/javascript"></script>
    <script src="../assets/bootstrap-inputmask/bootstrap-inputmask.min.js" type="text/javascript"></script>
    <link href="http://ajax.googleapis.com/ajax/libs/jqueryui/1.8.1/themes/base/jquery-ui.css"
        rel="stylesheet" type="text/css" />
    <script type="text/javascript" src="http://ajax.googleapis.com/ajax/libs/jqueryui/1.8.1/jquery-ui.min.js"></script>
    <!--- PAGE SPECIFIC SCRIPTS ENDS -->
    <script type="text/javascript">
        var type = 0;
        jQuery(document).ready(function () {
            Searchuser();
            GetProductEvoucher();
           
        });
        function Searchuser() {
            $(".autosuggest1").autocomplete({
                source: function (request, response) {
                    $.ajax({
                        type: "POST",
                        contentType: "application/json; charset=utf-8",
                        url: "PayoutPayment.asmx/GetAutoCompleteuser",
                        data: "{'username':'startid'}",
                        dataType: "json",
                        success: function (data) {
                            response(data.d);
                        },
                        error: function (result) {

                        }
                    });
                }
            });
        }
        function checkrelease(values) {
            var txtbal = $('#txtbal' + values).text();
            var txtamt = $('#txtamt' + values).val();
            if (parseFloat(txtamt) > parseFloat(txtbal)) {
                $('#txtamt' + values).val(txtbal)
            }
        }
        function GetProductEvoucher() {
            $.ajax({
                type: "POST",
                url: "getData.asmx/Allmemberlist",
                data: "{loginid:'All'}",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: BindProductEvoucher,
                error: function (xhr, status, error) {
                }
            });
        }
        function BindProductEvoucher(msg) {
           
            var table = '';
            var jsonData = msg.d;
            var DisabledText = ''
            for (var iCount = 0; iCount < jsonData.length; iCount++) {
               
                var row = '<tr>';
                row += '<td>' + (iCount + 1) + '</td>';
                row += '<td>' + jsonData[iCount].loginid + '</td>';
                row += '<td>' + jsonData[iCount].fname + '</td>';
                row += '<td>' + jsonData[iCount].mobile + '</td>';
                row += '<td>' + jsonData[iCount].emailID + '</td>';
                             
                row += '<td><input type="checkBox" name="check_list"  id="check_list' + jsonData[iCount].regno + '"  onchange="return send(' + jsonData[iCount].regno + ',' + jsonData[iCount].mobile + ');" value=' + jsonData[iCount].regno + '></td>';
                row += '</tr>';
                table += row;
            }
           
            $('#repMsg').html(table);
            $('#progressdiv').html('');
           

           // CheckedAlll(document.Activate.check_list);

        }
        
        function send(regno, mobileno) {
            var dd = parseInt(regno);

            check = document.getElementById("check_list" + dd).checked;
           
            if (check == true) {
               

                $.ajax({
                    type: "POST",
                    url: "getData.asmx/Sendsms",
                    data: "{regno:'" + regno + "',mobile:'" + mobileno + "'}",
                    contentType: "application/json; charset=utf-8",
                    dataType: "json",
                    success: sendsuccess,
                    error: function (xhr, status, error) {
                    }
                });

            }
        }
        function sendsuccess(msg) {

            var table = '';
            var jsonData = msg.d;
            if (jsonData == "true") {
                $('html, body').animate({ scrollTop: 0 }, '0.2');
                $('#msgdiv').show();
                $('#msgdiv').removeClass().addClass('alert alert-success');
                $('#msgdiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Success , </strong>Message has been send successfully.");

            }
            else {
                $('html, body').animate({ scrollTop: 0 }, '0.2');
                $('#msgdiv').show();
                $('#msgdiv').removeClass().addClass('alert alert-error');
                $('#msgdiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Error , </strong>There are some technical error. Please Try Again.");
            }
        }
       
       
        function callPrint() {
            w = window.open("printwelcome.htm?name=Payout Payment List", "", "location=0,status=1,scrollbars=1,width=1000,height=650");
            w.moveTo(0, 0);
        }
        //_______________________________________________ [Deactive]  Check Unchecked CheckBox _____________________________

        function Check(chk) {
            if (document.Activate.Check_ctr.checked == true) {
                for (i = 0; i < chk.length; i++)
                    chk[i].checked = true;
            } else {

                for (i = 0; i < chk.length; i++)
                    chk[i].checked = false;
            }
        }
        function CheckedAlll(chk) {
            for (i = 0; i < chk.length; i++)
                chk[i].checked = true;


        }
        //_______________________________________________ {Active]  Check Unchecked CheckBox _____________________________
        var noofselectedMember2 = 0;
        function GetSelectedMember() {
            $('#div4').html('<img src="../img/progress_loadings.GIF" />');
            var ts;
            var regno = '';
            var amount = '';
            for (i = 0; i < document.Activate.check_list.length; i++) {
                if (document.Activate.check_list[i].checked == true) {
                    regno += document.Activate.check_list[i].value + ",";
                    amount += document.Activate.Amount[i].value + ",";
                    noofselectedMember2 = noofselectedMember2 + 1;
                    $('#div4').html('<img src="../img/progress_loadings.GIF" />');
                }
            }
          

        }
      
       
    </script>
    <script>
        function Reset() {
            window.location = "PayoutPayment.aspx";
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
                    <!-- BEGIN THEME CUSTOMIZER-->
                    <!-- END THEME CUSTOMIZER-->
                    <h3 class="page-title">
                        Send SMS <small>Send sms to member</small>
                    </h3>
                    <ul class="breadcrumb">
                        <li><a href="Default.aspx"><i class="icon-home"></i></a><span class="divider">&nbsp;</span></li>
                        <li><a href="SmsSend.aspx">Send Sms</a> <span class="divider-last">&nbsp;</span></li>
                       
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
            <!-- END PAGE HEADER-->
            <!-- BEGIN PAGE CONTENT-->
            <!-- BEGIN FORM-->
            
            <!-- END FORM-->
            <!-- EVOUCHER LIST  -->
            <div class="row-fluid" id="grid">
                <div class="span12">
                    <div class="widget">
                        <div class="widget-title">
                            <h4>
                                <i class="icon-list-ol"></i>Member List
                            </h4>
                            <span class="tools"><a href="javascript:;" onclick="tableToExcel('example', 'List' , 'Payout Payment List')"
                                class="icon-download-alt element" data-original-title="Download" data-toggle="tooltip"
                                data-placement="top"></a><a href="javascript:;" class="icon-print element" data-original-title="Print"
                                    onclick="callPrint();" data-toggle="tooltip" data-placement="top"></a><a href="javascript:;"
                                        class="icon-chevron-down"></a></span>
                        </div>
                        <div id="msgdiv"></div>
                        <div class="widget-body" style="overflow-x: scroll; overflow-y: hidden" id="printT">
                            <form name="Activate" class="form-horizontal">
                            <table class="table table-bordered table-hover" style="width: 100%" id="example">
                                <thead>
                                    <tr style="background-color: #F0F0F0">
                                        <th style="width: 5%">
                                            #
                                        </th>
                                        <th style="width: 10%">
                                            Username
                                        </th>
                                        <th style="width: 20%">
                                            Name
                                        </th>
                                        <th style="width: 10%">
                                            Mobile No.
                                        </th>
                                        <th style="width: 10%">
                                            Email ID
                                        </th>
                                       
                                        <th class="hidden-phone" style="width: 5%">
                                            Send<%--<input type="checkbox" name="Check_ctr" checked="checked" style="display:none" value="yes" onclick="Check(document.Activate.check_list);"
                                                class="no-margin" />--%>
                                        </th>
                                    </tr>
                                </thead>
                                <tbody id="repMsg">
                                </tbody>
                            </table>
                            </form>
                            <div id="div4">
                            </div>
                           
                        </div>
                         
                    </div>
                </div>
            </div>
            <!-- END EVOUCHER LIST -->
            <!-- END PAGE CONTENT-->
        </div>
        <!-- END PAGE CONTAINER-->
    </div>
    
    <script type="text/javascript" src="../assets/uniform/jquery.uniform.min.js"></script>
    <script type="text/javascript" src="../assets/bootstrap-datepicker/js/bootstrap-datepicker.js"></script>
    <script type="text/javascript" src="../assets/bootstrap-daterangepicker/date.js"></script>
    <script type="text/javascript" src="../assets/bootstrap-daterangepicker/daterangepicker.js"></script>
    <script src="../js/scripts.js"></script>
</asp:Content>
