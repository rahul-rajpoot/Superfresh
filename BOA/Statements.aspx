<%@ Page Title="" Language="C#" MasterPageFile="~/BOA/adminDynamic.master" AutoEventWireup="true"
    CodeFile="Statements.aspx.cs" Inherits="BOA_Statements" %>

<%@ Register Src="~/BOM/UserControl/DistributorDetails.ascx" TagPrefix="UserControl"
    TagName="Distributor" %>
<%@ Register Src="~/BOM/UserControl/TransactionDetail.ascx" TagPrefix="UserControl"
    TagName="Transaction" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server">
    <link rel="stylesheet" type="text/css" href="../assets/gritter/css/jquery.gritter.css" />
    <link rel="stylesheet" type="text/css" href="../assets/uniform/css/uniform.default.css" />
    <link rel="stylesheet" type="text/css" href="../assets/chosen-bootstrap/chosen/chosen.css" />
    <link rel="stylesheet" type="text/css" href="../assets/bootstrap-daterangepicker/daterangepicker.css" />
    <link rel="stylesheet" type="text/css" href="../assets/bootstrap-datepicker/css/datepicker.css" />
    <link rel="stylesheet" href="../assets/data-tables/DT_bootstrap.css" />
    <script type="text/javascript" src="../assets/bootstrap-datepicker/js/bootstrap-datepicker.js"></script>
    <script type="text/javascript" src="../assets/bootstrap-daterangepicker/date.js"></script>
    <script type="text/javascript" src="../assets/bootstrap-daterangepicker/daterangepicker.js"></script>
    <script type="text/javascript" src="../assets/bootstrap-timepicker/js/bootstrap-timepicker.js"></script>
    <script src="../Controler%20JS/voucher_status.js" type="text/javascript"></script>
    <script src="../assets/bootstrap-inputmask/bootstrap-inputmask.min.js" type="text/javascript"></script>
    <link rel="stylesheet" href="//code.jquery.com/ui/1.11.4/themes/smoothness/jquery-ui.css">
    <script src="../js/PDFExport/basic.js" type="text/javascript"></script>
    <script src="../js/PDFExport/jspdf.debug.js" type="text/javascript"></script>
    <script src="../Controler JS/transactionvalue.aspx.js" type="text/javascript"></script>
    <script>
        $(function () {
            $("#datepicker").datepicker();
        });
    </script>
    <script>
        $(function () {
            $("#datepicker1").datepicker();
        });
    </script>
    <script type="text/javascript">
        var transtype;
        var type_value = 0;
        var ADID = '<%= Session["MaxReg"] %>';

        jQuery(document).ready(function () {
            transtype = getUrlVars()["id"];

            defaulta();
            if (transtype == undefined) {

                getAccountStatement(ADID, '', '', transtype, '-1', 'RP');
            } else {

                getAccountStatement(ADID, '', '', transtype, '-1', 'RP');
            }
            Gertransaction('0');
        });

        //_________Get Account Statement of member Method _________//
        function getAccountStatement(regno, fromdate, todate, transtype, transactions, rpwallet) {

            $.ajax({
                type: "POST",
                url: "../BOM/Getdata_member.asmx/getStatements",
                data: "{regno:'" + regno + "' ,fromdate:'" + fromdate + "',todate:'" + todate + "',transtype:'" + transtype + "' ,transaction:'" + transactions + "'  ,wallettype:'" + rpwallet + "'}",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: BindActivetionRequest,
                error: function (xhr, status, error) {

                }
            });
        }


        function getUrlVars() {
            var vars = [], hash;
            var hashes = window.location.href.slice(window.location.href.indexOf('?') + 1).split('&');
            for (var i = 0; i < hashes.length; i++) {
                hash = hashes[i].split('=');
                vars.push(hash[0]);
                vars[hash[0]] = hash[1];
            }
            return vars;
        }



        function BindActivetionRequest(msg) {
            var table = '';
            var jsonData = msg.d;
            $('#example').dataTable().fnDestroy();
            for (var iCount = 0; iCount < jsonData.length; iCount++) {
                var row = '<tr>';
                row += '<td>' + (iCount + 1) + '</td>';
                row += '<td class="hidden-phone">' + jsonData[iCount].batchconfdate + '</td>';
                row += '<td> ' + jsonData[iCount].name + '</td>';
                row += '<td class="hidden-phone">' + jsonData[iCount].totalamont + '</td>';
                row += '<td class="hidden-phone">' + jsonData[iCount].netpayable + '</td>';
                row += '</tr>';
                table += row;
            }
            $('#repMsg').html(table);
            $('#progressdiv').html("");
            $('#example').dataTable().val(table);
        }



        function getwallettype(wallet) {
            if (wallet == 'RP') {
                Gertransaction('0');
            }
            if (wallet == 'PP') {

                BuildTransactionacwallet();

            }
            if (wallet == 'MBP') {
                BuildTransactionacwallet();

            }


        }

        function BuildTransactionacwallet() {
            var JoinCtr = 0;
            var RechargeCtr = 0;
            $("#ddltransaction").html('');
            $("#ddltransaction").html('Loading......');
            var table = '<option  value="-1" >Transaction Type</option>';


            table += '<option value="both">Both</option>';
            table += '<option value="c">Cr.</option>';
            table += '<option value="d">Db.</option>';

            $("#ddltransaction").html(table);
        }


        function defaulta() {

            var table = '<option  value="-1" >Transaction Type</option>';




            $("#ddltransaction").html(table);
        }


        function Gertransaction(s) {
            var s = 1;

            $.ajax({
                type: "POST",
                url: "../BOM/Getdata_member.asmx/Gettransactions",
                //Pass the "Count" parameter, via JSON object.
                data: "{did:1}",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: BuildTable,
                error: function (xhr, status, error) {
                    alert(xhr.statusText);
                }
            });
        }
        function BuildTable(msg) {
            var JoinCtr = 0;
            var RechargeCtr = 0;
            $("#ddltransaction").html('');
            $("#ddltransaction").html('Loading......');
            var table = '<option  value="-1" >Transaction Type</option>';
            var jsonData = msg.d;
            for (var iCount = 0; iCount < jsonData.length; iCount++) {
                table += '<option value=' + jsonData[iCount].dActive + '>' + jsonData[iCount].dmode + '</option>';
            }
            $("#ddltransaction").html(table);
        }

        function Reset() {

        }

        //_________Filter Method _________//
        function FilterListProductOrder() {
            var from = $('#txtdatefrom').val();
            var Dateto = $('#txtdateto').val();
            searchacddae();
            $('#progressdiv').html('<img src="../img/progress_loadings.GIF" />');
            setTimeout(function FilterListProductOrder() { getAccountStatement(ADID, $("#datepicker").val(), $("#datepicker1").val(), '', $("#ddltransaction").val(), $("#ddlwallet").val()) }, 100);
        }

        function callPrint() {
            w = window.open("printwelcome.htm?name=Account Satement", "", "location=0,status=1,scrollbars=1,width=1000,height=650");
            w.moveTo(0, 0);
        }
    </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">
    <div id="main-content">
        <!-- BEGIN PAGE CONTAINER-->
        <div class="container-fluid">
            <!-- end:breadcrumb -->
            <div class="row-fluid">
                <div class="span12">
                    <h3 class="page-title">
                        C-Wallet <small>View C-Wallet Statements</small>
                    </h3>
                    <ul class="breadcrumb">
                        <li><a href="Default.aspx"><i class="icon-home"></i></a><span class="divider">&nbsp;</span>
                        </li>
                        <li><a href="#">C-Wallet</a> <span class="divider">&nbsp;</span> </li>
                        <li><a href="#">Statement</a><span class="divider-last">&nbsp;</span></li>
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
            <div class="col-lg-12">
                <div class="col-lg-3" style="font-size: 11px;">
                    <div class="widget">
                        <div class="widget-title">
                            <h4>
                                <i class="icon-search"></i>Filter
                            </h4>
                            <span class="tools"><a href="javascript:;" class="icon-chevron-down"></a>
                                <!--<a href="javascript:;" class="icon-remove"></a>-->
                            </span>
                        </div>
                        <div class="widget-body">
                            <div class="span12" style="text-align: center">
                                <div class="span3 form-group">
                                    <select data-placeholder="Wallet" id="ddlwallet" class="span11 form-control input-sm m-bot15"
                                        onchange="getwallettype(this.value);" style="padding: 2px 10px; font-size: 12px;">
                                        <option selected="selected" value="RP">C-Wallet</option>
                                        <%-- <option value="PP">PP-Wallet</option>
                                        <option value="MBP">MBP-Wallet</option>--%>
                                    </select>
                                </div>
                                <div class=" span3 form-group" style="padding-right: 10px">
                                    <select data-placeholder="Transaction" id="ddltransaction" class="span11 form-control input-sm m-bot15"
                                        style="padding: 2px 10px; font-size: 12px;">
                                    </select>
                                </div>
                                <div class=" span2 form-group" style="padding-right: 10px">
                                    <input class=" span11 form-control m-bot15" type="text" id="datepicker" placeholder="From Date"
                                        style="font-size: 12px;">
                                </div>
                                <div class=" span2 form-group" style="padding-right: 10px">
                                    <input class=" span11 form-control m-bot15" type="text" id="datepicker1" placeholder="Till Date"
                                        style="font-size: 12px;" />
                                </div>
                                <div class="span2" style="text-align: center">
                                    <button type="button" class="btn btn-danger" data-original-title="" title="" onclick="return FilterListProductOrder();"
                                        style="font-size: 12px; padding: 5px 10px; text-indent: 4px; font-stretch: extra-expanded;
                                        line-height: 13px;">
                                        Apply Filter</button>
                                </div>
                            </div>
                            <hr>
                            <div class="span12" style="text-align: center">
                                <div id="progressdiv" class="span12">
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
                <%--  <UserControl:Distributor ID="Distributroid1" runat="server" />--%>
                <UserControl:Transaction ID="Distributor1" runat="server" />
                <div class="col-lg-9" style="font-size: 11px;">
                    <div class="row-fluid">
                        <div class="span12">
                            <div class="widget">
                                <div class="widget-title">
                                    <h4>
                                        <i class="icon-list-ol"></i>Statement
                                    </h4>
                                    <span class="tools"><a href="#" onclick="tableToExcel('example', 'Account Statement' , 'TABLE HEADER ALL LIST')"
                                        class="icon-download-alt element" data-original-title="Download" data-toggle="tooltip"
                                        data-placement="top"></a><a href="javascript:;" class="icon-print element" data-original-title="Print"
                                            onclick="callPrint();" data-toggle="tooltip" data-placement="top"></a><a href="javascript:;"
                                                class="icon-chevron-down"></a>
                                        <!--<a href="javascript:;" class="icon-remove"></a>-->
                                    </span>
                                </div>
                                <div class="widget-body" id="printT" style="min-height: 340px;">
                                    <table class="table table-bordered table-hover" id="example">
                                        <thead>
                                            <tr style="background-color: #F0F0F0">
                                                <th>
                                                    #
                                                </th>
                                                <th>
                                                    Date
                                                </th>
                                                <th>
                                                    Particular
                                                </th>
                                                <th>
                                                    Credit
                                                </th>
                                                <th>
                                                    Debit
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
                </div>
            </div>
        </div>
    </div>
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
</asp:Content>
