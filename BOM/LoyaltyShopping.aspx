<%@ Page Title="" Language="C#" MasterPageFile="~/BOM/CustomerMaster.master" AutoEventWireup="true"
    CodeFile="LoyaltyShopping.aspx.cs" Inherits="BOM_LoyaltyShopping" %>

<%@ Register Src="~/BOM/UserControl/DistributorDetails.ascx" TagPrefix="UserControl"
    TagName="Distributor" %>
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
    <!-- <script src="../js/PDFExport/jquery-ui-1.8.17.custom.min.js" type="text/javascript"></script>-->
    <script src="../js/PDFExport/jspdf.debug.js" type="text/javascript"></script>
    <style type="text/css">
        .widget-body
        {
            padding: 5px 15px !important;
            height: 348px !important;
        }
        #example_wrapper
        {
            height: 333px !important;
            overflow-y: scroll;
            padding-right: 2px;
            margin-top: 8px;
        }
    </style>
    <!--- PAGE SPECIFIC SCRIPTS ENDS -->
    <script type="text/javascript">
        var type_value = 0;
        var ADID = '<%= Session["MaxReg"] %>';
        jQuery(document).ready(function () {

            var orderno = getUrlVars()["id"];
            if (orderno == undefined) {

                getPendingdispatch(ADID, '', '', '', '0')
                getYearMonth('0')
                getMonth('0')
            }

        });
        function getPendingdispatch(loginid, dateYear, dateMonth, Invoice, ostatus) {
            $.ajax({
                type: "POST",
                url: "../BOA/getData.asmx/getProductOrderToday",
                data: "{loginid:'" + ADID + "',DateYear:'" + dateYear + "',DateMonth:'" + dateMonth + "',orderno:'',status:'" + ostatus + "',Invoice:'" + Invoice + "'}",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: BindActivetionRequest,
                error: function (xhr, status, error) {

                }
            });
        }
        function BindActivetionRequest(msg) {

            var table = '';
            var jsonData = msg.d;
            $('#example').dataTable().fnDestroy();
            for (var iCount = 0; iCount < jsonData.length; iCount++) {
                var row = '<tr>';
                row += '<td>' + (iCount + 1) + '</td>';
                row += '<td class="hidden-phone">' + jsonData[iCount].Username + '</td>';
                row += '<td>' + jsonData[iCount].Invoice + '</td>';
                row += '<td>' + jsonData[iCount].orderdate + '</td>';

                row += '<td class="hidden-phone">' + jsonData[iCount].GBP + '</td>';
                row += '<td class="hidden-phone">' + jsonData[iCount].CashBack + '</td>';
                row += '<td class="hidden-phone">' + jsonData[iCount].LRP + '</td>';

                row += '</tr>';
                table += row;
            }
            $('#repMsg').html(table);
            $('#progressdiv').html("");
            $('#example').dataTable().val(table);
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
        function Reset() {

        }


        function getYearMonth(yy) {

            $.ajax({
                type: "POST",
                url: "../BOA/getData.asmx/getYearAndMonth",
                //Pass the "Count" parameter, via JSON object.
                data: "{YearMonthType:'Year',YearString:'" + yy + "'}",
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
            var table = '<option  value="-1" >--Year--</option>';
            var jsonData = msg.d;
            for (var iCount = 0; iCount < jsonData.length; iCount++) {
                table += '<option value=' + jsonData[iCount].MonthID + '>' + jsonData[iCount].Year + '</option>';
            }
            $("#<%=ddYear.ClientID%>").html(table);
        }

        function getMonth(year) {

            $.ajax({
                type: "POST",
                url: "../BOA/getData.asmx/getCutoffMonth",
                //Pass the "Count" parameter, via JSON object.
                data: "{YearMonthType:'Month',YearString:'" + year + "'}",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: BuildTableMonth,
                error: function (xhr, status, error) {
                    alert(xhr.statusText);
                }
            });
        }
        function BuildTableMonth(msg) {
            var JoinCtr = 0;
            var RechargeCtr = 0;
            var table = '<option  value="-1" >--Cutoff-Month--</option>';
            var jsonData = msg.d;
            for (var iCount = 0; iCount < jsonData.length; iCount++) {
                table += '<option value=' + jsonData[iCount].MonthID + '>' + jsonData[iCount].Year + '</option>';
            }
            $("#<%=ddmonth.ClientID%>").html(table);
        }


        function FilterListProductOrder() {
            var YearValue = $("#<%=ddYear.ClientID%>").val();
            var MonthValue = $("#<%=ddmonth.ClientID%>").val();
            var Invoice = $("#<%=txtorderno.ClientID%>").val();


            $('#progressdiv').html('<img src="../img/progress_loadings.GIF" />');
            setTimeout(function FilterListProductOrder() { getPendingdispatch(ADID, YearValue, MonthValue, Invoice, '0') }, 100);
        }

    </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">
    <!-- start:breadcrumb -->
    <ol class="breadcrumb">
        <li><a href="#">My Spendings</a></li>
        <li class="active">Loyalty Shoppings</li>
    </ol>
    <UserControl:Distributor ID="Distributroid1" runat="server" />
    <!-- end:breadcrumb -->
    <div class="row">
        <div class="col-lg-12">
            <div class="col-lg-3">
                <div class="widget">
                    <div class="widget-title">
                        <h4>
                            <i class="icon-search"></i>Filter
                        </h4>
                    </div>
                    <div class="widget-body">
                        <div class="form-group">
                            <select data-placeholder="-- Year --" id="ddYear" class="form-control input-sm m-bot15"
                                runat="server" onchange="getMonth(this.value);" style="height: 27px; padding: 2px 10px;
                                margin-top: 10px; font-size: 12px;">
                            </select>
                        </div>
                        <div class="form-group">
                            <select data-placeholder="-- Month --" id="ddmonth" class="form-control input-sm m-bot15"
                                style="height: 27px; padding: 2px 10px; font-size: 12px;" runat="server">
                            </select>
                        </div>
                        <div class="form-group" style="margin-bottom: 5px;">
                            <input class="form-control m-bot15" type="text" placeholder="Loyalty Merchants" style="height: 27px;
                                font-size: 12px;">
                        </div>
                        <div class="form-group">
                            <input class="form-control m-bot15" type="text" id="txtorderno" runat="server" placeholder="Invoice No."
                                style="height: 27px; font-size: 12px;" />
                        </div>
                        <hr>
                        <div id="progressdiv" class="span6">
                        </div>
                        <button type="button" class="btn btn-danger" data-original-title="" title="" onclick="return FilterListProductOrder();"
                            style="font-size: 12px; padding: 5px 10px; text-indent: 4px; font-stretch: extra-expanded;
                            line-height: 13px;">
                            Apply Filter</button>
                    </div>
                </div>
            </div>
            <div class="col-lg-9" style="font-size: 10px;">
                <div class="row-fluid">
                    <div class="span12">
                        <div class="widget">
                            <div class="widget-title">
                                <h4>
                                    <i class="icon-list-ol"></i>Loyalty Shoppings
                                </h4>
                                <span class="tools"><a href="#" onclick="tableToExcel('example', 'Munna' , 'TABLE HEADER ALL LIST')"
                                    class="icon-download-alt element" data-original-title="Download" data-toggle="tooltip"
                                    data-placement="top"></a><a href="javascript:;" class="icon-print element" data-original-title="Print"
                                        onclick="callPrint();" data-toggle="tooltip" data-placement="top"></a>
                                    <!--<a href="javascript:;"
                                            class="icon-chevron-down"></a>-->
                                    <!--<a href="javascript:;" class="icon-remove"></a>-->
                                </span>
                            </div>
                            <div class="widget-body" id="printT">
                                <table class="table table-bordered table-hover" id="example">
                                    <thead>
                                        <tr style="background-color: #F0F0F0">
                                            <th>
                                                #
                                            </th>
                                            <th>
                                                Loyalty Merchant
                                            </th>
                                            <th>
                                                INV No.
                                            </th>
                                            <th>
                                                INV Date
                                            </th>
                                            <th>
                                                GBP
                                            </th>
                                            <th class="hidden-phone">
                                                Cashback
                                            </th>
                                            <th class="hidden-phone">
                                                LRP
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
