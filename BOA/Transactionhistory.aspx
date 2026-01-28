<%@ Page Title="" Language="C#" MasterPageFile="~/BOA/adminDynamic.master" AutoEventWireup="true"
    CodeFile="Transactionhistory.aspx.cs" Inherits="BOA_deduct_accnt" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server">
    <link href="http://ajax.googleapis.com/ajax/libs/jqueryui/1.8.1/themes/base/jquery-ui.css"
        rel="stylesheet" type="text/css" />
    <script type="text/javascript" src="http://ajax.googleapis.com/ajax/libs/jqueryui/1.8.1/jquery-ui.min.js"></script>
    <!-- PAGE SPECIFIC SCRIPTS -->
    <link rel="stylesheet" type="text/css" href="../assets/gritter/css/jquery.gritter.css" />
    <link rel="stylesheet" type="text/css" href="../assets/uniform/css/uniform.default.css" />
    <link rel="stylesheet" type="text/css" href="../assets/chosen-bootstrap/chosen/chosen.css" />
    <link rel="stylesheet" type="text/css" href="../assets/bootstrap-daterangepicker/daterangepicker.css" />
    <link rel="stylesheet" href="../assets/data-tables/DT_bootstrap.css" />
    <!--- PAGE SPECIFIC SCRIPTS ENDS -->
    <!-- page specific -->
    <link rel="stylesheet" type="text/css" href="assets/gritter/css/jquery.gritter.css" />
    <link rel="stylesheet" type="text/css" href="assets/uniform/css/uniform.default.css" />
    <link href="assets/fancybox/source/jquery.fancybox.css" rel="stylesheet" />
    <!-- jquery slider -->
    <link rel="stylesheet" href="../assets/jslider/css/jslider.css" type="text/css">
    <link rel="stylesheet" href="../assets/jslider/css/jslider.blue.css" type="text/css">
    <link rel="stylesheet" href="../assets/jslider/css/jslider.plastic.css" type="text/css">
    <link rel="stylesheet" href="../assets/jslider/css/jslider.round.css" type="text/css">
    <link rel="stylesheet" href="../assets/jslider/css/jslider.round.plastic.css" type="text/css">
    <!-- end -->
    <!-- page specific -->
    <style>
        .DisplayNone
        {
            display: none;
        }
    </style>
    <script>
        var CurrencyCode = '<%= Session["A_CurrencyCode"] %>';
        var CurrencyRate = '<%= Session["A_CurrencyRate"] %>';
        var CurrencySymbol = '<%= Session["A_CurrencySymbol"] %>';
        var totalcredit = '0';
        var totaldebit = '0';
        //________________________________________________ Document ready _________________________________

        $(document).ready(function () {

            SearchText();
        });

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

                        }
                    });
                }
            });
        }

        function call() {

            if ($("#dlcommodity").val() == '0') {

                $('html, body').animate({ scrollTop: 0 }, '0.2');
                $('#errorDiv').html("Please Select Account !!");
                $('#errorDiv').removeClass("alert alert-error").addClass("alert alert-info");
                $('#errorDiv').show();
                return;
            }

            if ($("#Select1").val() == '0') {

                $('html, body').animate({ scrollTop: 0 }, '0.2');
                $('#errorDiv').html("Select Party Name !!");
                $('#errorDiv').removeClass("alert alert-error").addClass("alert alert-info");
                $('#errorDiv').show();
                return;
            }

            TransactionHistoryBind($('#Select1').val());
        }



        //_______________________________________________ Get All Requested Evouhcher  _________________________________________

        function TransactionHistoryBind(regnumber) {

            $.ajax({
                type: "POST",
                url: "getData.asmx/TransactionAllHistory",
                data: "{ partyid:'" + regnumber + "'}",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: BindTransactionHistory,
                error: function (xhr, status, error) {
                    $('html, body').animate({ scrollTop: 0 }, '0.2');
                    $('#errorDiv').html("There are some technical error please try again." + xhr.statusText);
                    $('#errorDiv').removeClass("alert alert-info").addClass("alert alert-error");
                    $('#errorDiv').show();

                }

            });
        }
        function BindTransactionHistory(msg) {

            var table = '';
            var jsonData = msg.d;
            $('#example').dataTable().fnDestroy();
            for (var iCount = 0; iCount < jsonData.length; iCount++) {

                var row = '<tr>';
                row += '<td>' + (iCount + 1) + '</td>';
             
              //  row += '<td>  <a title=' + jsonData[iCount].Short_remark + '> ' + jsonData[iCount].PayoutNo + ' </a></td>';
                //row += '<td><a title=' + jsonData[iCount].regno + '> ' + jsonData[iCount].Remark + '</a> </td>';
                row += '<td>' + jsonData[iCount].Date + ' </td>';
               
                row += '<td>' + jsonData[iCount].Amount + '</td>';
                row += '<td>' + jsonData[iCount].Particulars + '</td>';
                totalcredit = parseFloat(totalcredit)  + parseFloat(jsonData[iCount].Credit) ;
                totaldebit = parseFloat(totaldebit) + parseFloat(jsonData[iCount].Debit);
                row += '<td>' + (parseFloat(jsonData[iCount].Credit) * parseFloat(CurrencyRate)).toFixed(2) + '</td>';
                row += '<td>' + (parseFloat(jsonData[iCount].Debit) * parseFloat(CurrencyRate)).toFixed(2) + '</td>';
              
                row += '</tr>';
                table += row;

                $('#thAccountName').html('' + jsonData[iCount].Remark +',</br> Address:'+ jsonData[iCount].Short_remark + '');
               
            }
            if (jsonData.length <= 0) {
                $('html, body').animate({ scrollTop: 0 }, '0.2');
                $('#errorDiv').html("No Record Found !!");
                $('#errorDiv').removeClass("alert alert-error").addClass("alert alert-info");
                $('#errorDiv').show();
                return;
            }
            else {
                $('#thshow').html('Total Balance: ' + parseFloat(parseFloat(totalcredit) - parseFloat(totaldebit)).toFixed(2)   + '   ');
                $('#errorDiv').hide();
                parm = document.getElementById("Select1");

               
                showDate();
                
            }
            $('#repMsg').html(table);
            $('#example').dataTable().val(table);


        }
        function showDate() {

            var dt = new Date();
            var dd = dt.getDate();
            var mm = dt.getMonth() + 1;
            var yyyy = dt.getFullYear();
            var dated = dd + "/" + mm + "/" + yyyy
            $('#thDated').html('Dated: ' + dated + '  ');


        }
        function changecommodity() {
            if ($("#dlcommodity").val() == '0') {

                $('html, body').animate({ scrollTop: 0 }, '0.2');
                $('#errorDiv').html("Please Select Account !!");
                $('#errorDiv').removeClass("alert alert-error").addClass("alert alert-info");
                $('#errorDiv').show();
            }
            else {

                GetPartyType($("#dlcommodity").val());
            }
        }
        function GetPartyType(ComoID) {

            $.ajax({
                type: "POST",
                url: "getData.asmx/GetPartyType",
                //Pass the "Count" parameter, via JSON object.
                data: "{id:'" + ComoID + "'}",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: BuildTaxHeadDropDownList,
                error: function (xhr, status, error) {
                }
            });
        }
        function BuildTaxHeadDropDownList(result) {
            var JoinCtr = 0;
            var RechargeCtr = 0;
            var table = '<option  value="0" >--Select Party Name--</option>';
            var jsonData = result.d;
            for (var iCount = 0; iCount < jsonData.length; iCount++) {
                table += '<option value=' + jsonData[iCount].categoryid + '>' + jsonData[iCount].categoryname + '</option>';
            }
            $('#Select1').html(table);
        }


        //_______________________________________________ Print _________________________________________


        function callPrint() {
            w = window.open("printwelcome.htm?name=Transaction History", "", "location=0,status=1,scrollbars=1,width=1000,height=650");
            w.moveTo(0, 0);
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
                        Transaction history <small>Transaction History Of MSS/DSP/Company</small>
                    </h3>
                    <ul class="breadcrumb">
                        <li><a href="Default.aspx"><i class="icon-home"></i></a><span class="divider">&nbsp;</span>
                        </li>
                        <li><a href="#">Account Manager</a> <span class="divider">&nbsp;</span></li>
                        <li><a href="deduct_accnt.aspx">Transaction History</a><span class="divider-last">&nbsp;</span></li>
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
                </div>
            </div>
            <!-- END PAGE HEADER-->
            <!--Enter Evoucher -->
            <div class="row-fluid">
                <div class="span12">
                    <div class="widget">
                        <div class="widget-title">
                            <h4>
                                <i class="icon-filter"></i>Filter</h4>
                            <span class="tools"><a href="javascript:;" class="icon-chevron-up"></a></span>
                        </div>
                        <div id="errorDiv">
                        </div>
                        <div id="errorT" runat="server">
                        </div>
                        <div class="widget-body">
                            <div class="span12">
                                <div class="span5">
                                    <div id="div30" class="control-group">
                                        <label class="span4 control-label">
                                            Account<span style="color: Red;">*</span></label>
                                        <div class="controls input-icon">
                                            <select class="span6" id="dlcommodity" tabindex="1" onchange="changecommodity()">
                                                <option value="0">--Account--</option>
                                                <option value="2">Company</option>
                                                <option value="3">MSS</option>
                                                <option value="1">DSP</option>
                                                    <option value="4">MSP</option>
                                            </select>
                                            <span id="span23" data-original-title="Enter Valid Product Code" class="tooltips"><i
                                                id="i29"></i></span>
                                        </div>
                                    </div>
                                </div>
                                <div class="span5">
                                    <div id="div1" class="control-group">
                                        <label class="span4 control-label">
                                            Party Name<span style="color: Red;">*</span></label>
                                        <div class="controls input-icon">
                                            <select class="span6" id="Select1" tabindex="1">
                                            </select>
                                            <span id="span1" data-original-title="Enter Valid Product Code" class="tooltips"><i
                                                id="i1"></i></span>
                                        </div>
                                    </div>
                                </div>
                                <div class="span2">
                                    <div class="control-group">
                                        <div class="controls center">
                                            <button type="button" id="btnlistvoucher" onclick="return call();" class="btn btn-success">
                                                <i class="icon-list"></i>Search</button>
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
            <!-- END Member Details Status CONTENT -->
            <!-- TRANSACTION HISTORY  -->
            <div class="row-fluid">
                <div class="span12">
                    <div class="widget">
                        <div class="widget-title">
                            <h4>
                                <i class="icon-list-ol"></i>Transaction history
                            </h4>
                            <span class="tools"> <a href="Javascript:;" onclick="tableToExcel('example', 'Transaction History' , 'Transaction History')"
                                    class="icon-download-alt element" data-original-title="Download" data-toggle="tooltip"
                                    data-placement="top"></a><a href="javascript:;" class="icon-print element"
                                    data-original-title="Print" onclick="callPrint();" data-toggle="tooltip" data-placement="top"></a><a href="javascript:;" class="icon-chevron-down"></a>
                               
                            </span>
                        </div>
                        <div class="widget-body" id="printT">
                            <table class="table table-bordered table-hover" id="example">
                                <thead>
                                    <tr style="background-color: #F0F0F0; font-weight:bold;">
                                           <th id="thshow" colspan="2" style="text-align:left; font-weight:bold;">
                                           
                                        </th>
                                         <th   colspan="2" style="text-align:center; font-weight:bold;">
                                          <label style="font-weight:bold;" id="thAccountName">
                                            </label>
                                        </th>
                                         <th id="thDated" colspan="2" style="text-align:center; font-weight:bold;">
                                           
                                        </th>
                                    </tr>
                                    <tr style="background-color: #F0F0F0">
                                        <th width="2%">
                                            #
                                        </th>
                                         <%--<th width="16%">
                                             From 
                                        </th>--%>
                                       <%-- <th width="16%">
                                             Account
                                        </th>--%>
                                        <th width="16%">
                                             Transaction Date
                                        </th>
                                        <th width="16%">
                                             Transaction Head
                                        </th>
                                        <th width="19%">
                                            Particulars
                                        </th>
                                       
                                        <th width="9%">
                                            Credit(<%= Session["A_CurrencySymbol"]%>)
                                        </th>
                                         <th width="9%">
                                            Debit(<%= Session["A_CurrencySymbol"]%>)
                                        </th>
                                    </tr>
                                </thead>
                                <tbody id="repMsg">
                                </tbody>
                            </table>
                        </div>
                    </div>
                </div>
            </div>
            <!-- END TRANSACTION HISTORY -->
        </div>
        <!-- END PAGE CONTAINER-->
    </div>
    <!-- END PAGE -->
    <!-- END FOOTER -->
    <!-- BEGIN JAVASCRIPTS -->
    <!-- Load javascripts at bottom, this will reduce page load time -->
    <!-- ie8 fixes -->
    <!--[if lt IE 9]>
   <script src="js/excanvas.js"></script>
   <script src="js/respond.js"></script>
   <![endif]-->
    <!-- BEGIN JAVASCRIPTS -->
    <!-- Load javascripts at bottom, this will reduce page load time -->
    <!-- ie8 fixes -->
    <!--[if lt IE 9]>
   <script src="js/excanvas.js"></script>
   <script src="js/respond.js"></script>
   <![endif]-->
   <script type="text/javascript" src="../assets/chosen-bootstrap/chosen/chosen.jquery.min.js"></script>
    <script type="text/javascript" src="../assets/uniform/jquery.uniform.min.js"></script>
    <script type="text/javascript" src="../assets/data-tables/jquery.dataTables.js"></script>
    <script type="text/javascript" src="../assets/data-tables/DT_bootstrap.js"></script>
    <script type="text/javascript" src="../assets/bootstrap-datepicker/js/bootstrap-datepicker.js"></script>
    <script type="text/javascript" src="../assets/bootstrap-daterangepicker/date.js"></script>
    <script type="text/javascript" src="../assets/bootstrap-daterangepicker/daterangepicker.js"></script>
    <script src="../js/scripts.js"></script>
    <script type="text/javascript" src="../assets/chosen-bootstrap/chosen/chosen.jquery.min.js"></script>
    <script type="text/javascript" src="../assets/uniform/jquery.uniform.min.js"></script>
    <script type="text/javascript" src="../assets/data-tables/jquery.dataTables.js"></script>
    <script src="../js/scripts.js"></script>
    <!-- END JAVASCRIPTS -->
    <!-- END JAVASCRIPTS -->
</asp:Content>
