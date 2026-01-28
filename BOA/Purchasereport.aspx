<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Purchasereport.aspx.cs" Inherits="BOA_Purchasereport"
    MasterPageFile="~/BOA/adminDynamic.master" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server">
    <!-- PAGE SPECIFIC SCRIPTS -->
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
    <!--- PAGE SPECIFIC SCRIPTS ENDS -->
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
    <style>
        .BoxClose
        {
            display: none;
        }
    </style>
    <script type="text/javascript">
        var type_value = 0;
        jQuery(document).ready(function () {
            getpurchaselist('', '', '', '', '')
        });

        //_________________________Bind Grid_________________________
        function getpurchaselist(orderno, orderfromdate, ordertodate, customer, merchant) {
            $.ajax({
                type: "POST",
                url: "getData.asmx/getpurchaselist",
                data: "{orderno:'" + orderno + "',orderfromdate:'" + orderfromdate + "',ordertodate:'" + ordertodate + "',merchant:'" + merchant + "',customer:'" + customer + "'}",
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
            $('#example1').dataTable().fnDestroy();
            for (var iCount = 0; iCount < jsonData.length; iCount++) {
                var row = '<tr>';
                row += '<td>' + (iCount + 1) + '</td>';
                row += '<td class="hidden-phone">' + jsonData[iCount].OrderNo + '</td>';
                row += '<td>' + jsonData[iCount].OrderDate + '</td>';
                row += '<td class="hidden-phone">' + jsonData[iCount].merchant + '</td>';
                row += '<td class="hidden-phone">' + jsonData[iCount].customer + '</td>';
                row += '<td class="hidden-phone">' + jsonData[iCount].gbp + '</td>';
                row += '<td class="hidden-phone">' + jsonData[iCount].cashback + '</td>';
                row += '<td class="hidden-phone">' + jsonData[iCount].lrp + '</td>';
                row += '</tr>';
                table += row;
            }

            $('#repMsg').html(table);
            $('#progressdiv').html("");
            $('#example1').dataTable().val(table);
        }

        //_______________________________________________ Filter Kid, Username and Sale Date on List Evoucher Button _________________________________________


        //_______________________________________________ Filter by orderno _________________________________________
        function getordernowise() {
            var orderno = $("#<%=txtorderno.ClientID%>").val();
            $('#progressicon_text').html('<img src="../img/progress_loadings.GIF" />');
            setTimeout(function getordernowise() { getpurchaselist(orderno, '', '', '', '') }, 100);
        }

        //_______________________________________________ Filter by merchant _________________________________________
        function getmerchantwise() {
            var merchant = $("#<%=txtmerchant.ClientID%>").val();
            $('#progressicon_text1').html('<img src="../img/progress_loadings.GIF" />');
            setTimeout(function getmerchantwise() { getpurchaselist('', '', '', '', merchant) }, 100);
        }

        //_______________________________________________ Filter by merchant _________________________________________
        function getcustomerwise() {
            var customer = $("#<%=txtcustomer.ClientID%>").val();
            $('#progressicon_text2').html('<img src="../img/progress_loadings.GIF" />');
            setTimeout(function getcustomerwise() { getpurchaselist('', '', '', customer, '') }, 100);
        }
        //---------------------------------------for printing-------------------------
        function callPrint() {
            w = window.open("printwelcome.htm?name=Purchase List", "", "location=0,status=1,scrollbars=1,width=1000,height=650");
            w.moveTo(0, 0);
        }

        function FilterListEvoucher() {
            // var calender = $('#datepicker').text();
            var merchant1 = $("#<%=txtmerchant.ClientID%>").val();
            var customer1 = $("#<%=txtcustomer.ClientID%>").val();
            var orderno = $("#<%=txtorderno.ClientID%>").val();
            $('#progressdiv').html('<img src="../img/progress_loadings.GIF" />');
            setTimeout(function FilterListEvoucher() { getpurchaselist(orderno, $('#datepicker').val(), $('#datepicker1').val(), customer1, merchant1) }, 100);
        }
        //_____________________ Reset Button _______

        function Reset() {
            window.location = "Purchaselist.aspx";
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
                        Loyalty Purchase <small></small>
                    </h3>
                </div>
            </div>
            <!-- END PAGE HEADER-->
            <!-- BEGIN PAGE CONTENT-->
            <!-- BEGIN FORM-->
            <div class="form-horizontal">
                <!-- EVOUCHER DETAILS -->
                <div class="row-fluid" id="txtsearch">
                    <div class="span12">
                        <div class="widget">
                            <div class="widget-title">
                                <h4>
                                    <i class="icon-filter"></i>&nbsp;Filter</h4>
                                <span class="tools"><a href="javascript:;" class="icon-chevron-down"></a></span>
                            </div>
                            <div>
                            </div>
                            <div class="widget-body">
                                <div class="span6">
                                    <div class="control-group">
                                        <label class="control-label">
                                            Invoice No.</label>
                                        <div class="controls input-icon">
                                            <input type="text" id="txtorderno" class="span8" runat="server" onkeyup="getordernowise();" />
                                            <span id="span_txtorderno" class="input-warning "></span>
                                        </div>
                                    </div>
                                </div>
                                <div class="span6">
                                    <div class="control-group">
                                        <label class="control-label">
                                            Select Invoice Date
                                        </label>
                                        <div class="controls">
                                            <%-- <div id="form-date-range" class="btn">
                                                <i class="icon-calendar"></i>&nbsp;<span></span> <b class="caret"></b>
                                            </div>--%>
                                            <input class="span4" type="text" id="datepicker"><b> - </b>
                                            <input class="span4" type="text" id="datepicker1">
                                        </div>
                                    </div>
                                </div>
                                <div class="clearfix">
                                </div>
                            </div>
                            <div class="widget-body">
                                <div class="span6">
                                    <div class="control-group">
                                        <label class="control-label">
                                            Merchant</label>
                                        <div class="controls input-icon">
                                            <input type="text" id="txtmerchant" class="span8" runat="server" onkeyup="getmerchantwise();" />
                                            <span id="span_merchant" class="input-warning "></span>
                                        </div>
                                    </div>
                                </div>
                                <div class="span6">
                                    <div class="control-group">
                                        <label class="control-label">
                                            Customer</label>
                                        <div class="controls input-icon">
                                            <input type="text" id="txtcustomer" class="span8" runat="server" onkeyup="getcustomerwise();" />
                                            <span id="span_txtcustomer" class="input-warning "></i> </span>
                                        </div>
                                    </div>
                                </div>
                            </div>
                            <div class="widget-body">
                                <div id="progressdiv" class="span12" align="center">
                                </div>
                                <div class="span12" align="center" style="padding-right: 250px;">
                                    <div class="control-group">
                                        <div class="controls right">
                                            <button type="button" id="btnlistvoucher" onclick="return FilterListEvoucher();"
                                                class="btn btn-success">
                                                <i class="icon-search"></i>&nbsp;Apply Filter</button>
                                        </div>
                                    </div>
                                </div>
                                <br clear="all">
                            </div>
                        </div>
                    </div>
                    <!-- END EVOUCHER DETAILS -->
                </div>
                <!-- END FORM-->
                <!-- Member Details Status CONTENT -->
                <%--    <UserControl:Distributor ID="Distributroid1" runat="server" />--%>
                <!-- END Member Details Status CONTENT -->
                <div class="row-fluid" id="txtgrid">
                    <div class="span12">
                        <div class="widget">
                            <div class="widget-title">
                                <h4>
                                    <i class="icon-list-ol"></i>Loyalty Purchase List
                                </h4>
                                <span class="tools"><a href="#" onclick="tableToExcel('example', 'Loyalty Purchase' , 'List Of Purchase')"
                                    class="icon-download-alt element" data-original-title="Download" data-toggle="tooltip"
                                    data-placement="top"></a><a href="javascript:;" class="icon-print element" data-original-title="Print"
                                        onclick="callPrint();" data-toggle="tooltip" data-placement="top"></a><a href="javascript:;"
                                            class="icon-chevron-down"></a>
                                    <!--<a href="javascript:;" class="icon-remove"></a>-->
                                </span>
                            </div>
                            <div class="widget-body" id="printT">
                                <table class="table table-bordered table-hover" id="example1">
                                    <thead>
                                        <tr style="background-color: #F0F0F0">
                                            <th>
                                                #
                                            </th>
                                            <th>
                                                Invoice No.
                                            </th>
                                            <th>
                                                Invoice Date
                                            </th>
                                            <th>
                                                Merchant
                                            </th>
                                            <th>
                                                Customer
                                            </th>
                                            <th class="hidden-phone">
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
                <!-- END EVOUCHER LIST -->
                <!-- END PAGE CONTENT-->
            </div>
            <div id="myModal2" class="modal hide fade" tabindex="-1" role="dialog" aria-labelledby="myModalLabel2"
                aria-hidden="true">
                <div class="modal-header">
                    <button type="button" class="close" data-dismiss="modal" aria-hidden="true">
                        ×</button>
                    <h3 id="myModalLabel2">
                        Details Of Voucher</h3>
                </div>
                <div class="modal-body">
                    <p>
                        This voucher is Allot/lock for this order.</p>
                    <p>
                        <div class="controls">
                            <table class="table table-bordered table-hover" id="Table2">
                                <thead>
                                    <tr style="background-color: #F0F0F0">
                                        <th>
                                            #
                                        </th>
                                        <th>
                                            Company
                                        </th>
                                        <th class="hidden-phone">
                                            Category
                                        </th>
                                        <th class="hidden-phone">
                                            Dinomation
                                        </th>
                                        <th class="hidden-phone">
                                            Voucher Code
                                        </th>
                                    </tr>
                                </thead>
                                <tbody id="Tbody2">
                                </tbody>
                            </table>
                        </div>
                    </p>
                </div>
                <div class="modal-footer">
                    <button data-dismiss="modal" class="btn btn-primary">
                        Close</button>
                </div>
            </div>
            <!-- END PAGE CONTAINER-->
        </div>
        <!-- END PAGE -->
        <!-- BEGIN JAVASCRIPTS -->
        <!-- Load javascripts at bottom, this will reduce page load time -->
        <!-- ie8 fixes -->
        <!--[if lt IE 9]>
 
   <![endif]-->
        <script type="text/javascript" src="../assets/chosen-bootstrap/chosen/chosen.jquery.min.js"></script>
        <script type="text/javascript" src="../assets/uniform/jquery.uniform.min.js"></script>
        <script type="text/javascript" src="../assets/data-tables/jquery.dataTables.js"></script>
        <script type="text/javascript" src="../assets/data-tables/DT_bootstrap.js"></script>
        <script type="text/javascript" src="../assets/bootstrap-datepicker/js/bootstrap-datepicker.js"></script>
        <script type="text/javascript" src="../assets/bootstrap-daterangepicker/date.js"></script>
        <script type="text/javascript" src="../assets/bootstrap-daterangepicker/daterangepicker.js"></script>
        <script src="../js/scripts.js"></script>
        <!-- END JAVASCRIPTS -->
    </div>
</asp:Content>
