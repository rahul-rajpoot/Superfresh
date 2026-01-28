<%@ Page Title="" Language="C#" MasterPageFile="~/BOM/CustomerMaster.master" AutoEventWireup="true" CodeFile="ReceiptsTransaction.aspx.cs" Inherits="BOM_ReceiptsTransaction" %>

<%@ Register Src="~/BOM/UserControl/DistributorDetails.ascx" TagPrefix="UserControl"
    TagName="Distributor" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server">
    <link rel="stylesheet" type="text/css" href="../assets/gritter/css/jquery.gritter.css" />
    <link rel="stylesheet" type="text/css" href="../assets/uniform/css/uniform.default.css" />
    <link rel="stylesheet" type="text/css" href="../assets/chosen-bootstrap/chosen/chosen.css" />
    <link rel="stylesheet" type="text/css" href="../assets/bootstrap-daterangepicker/daterangepicker.css" />
    <link rel="stylesheet" type="text/css" href="../assets/bootstrap-datepicker/css/datepicker.css" />
    <link rel="stylesheet" href="../assets/data-tables/DT_bootstrap.css" />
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
    <style type="text/css">
        .widget-body {
            padding: 5px 15px !important;
        }

        #example_wrapper {
            height: 333px !important;
            overflow-y: scroll;
            padding-right: 2px;
            margin-top: 8px;
        }
    </style>
    <script>
        var type = '1';
        var regno = '<%= Session["MaxReg"] %>';
        var datefrom = '';
        var dateto = '';
        var refno = '';
        jQuery(document).ready(function () {
            $('#progressdiv').html('<img src="../img/progress_loading.GIF" />');
            FilterListEvoucher1();
        });

        function FilterListEvoucher() {
            refno = $('#txttransaction').val();
            datefrom = $('#datepicker').val();
            dateto = $('#datepicker1').val();
            if (datefrom > dateto) {
                $('html, body').animate({ scrollTop: 0 }, '0.2');
                $('#errorDiv').show();
                $('#errorDiv').removeClass().addClass('alert alert-error');
                $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Error ,</strong> From Date should be less then or equal to To date..!! <br/>");
                return false;
            }
            $('#errorDiv').hide();

            $('#progressdiv').html('<img src="../img/progress_loading.GIF" />');
            FilterListEvoucher1();
        }

        function FilterListEvoucher1() {



            $.ajax({
                type: "POST",
                url: "../BOA/PayoutPayment.asmx/BindstPayoutReceived",
                data: "{ regno:" + regno + ", refno:'" + refno + "', solddate_from:'" + datefrom + "', solddate_to : '" + dateto + "',type:'" + type + "'}",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: BindListVoucher,
                error: function (xhr, status, error) {

                }

            });
        }
        function BindListVoucher(msg) {

            var table = '';
            var jsonData = msg.d;
            $('#example').dataTable().fnDestroy();
            for (var iCount = 0; iCount < jsonData.length; iCount++) {
                var row = '<tr>';

                row += '<td>' + (iCount + 1) + '</td>';
                row += '<td>Admin</td>';
                row += '<td>' + jsonData[iCount].payFrom + '</td>';
                row += '<td>' + jsonData[iCount].lockhouse + '</td>';

                row += '<td>' + jsonData[iCount].paidPV + '</td>';

                row += '<td>' + jsonData[iCount].Name + '</td>';
                row += '<td>' + jsonData[iCount].pvIncome + '</td>';
                row += '<td>' + jsonData[iCount].totalLeft + '</td>';
                row += '</tr>';
                table += row;
            }

            $('#repMsg').html(table);

            $('#example').dataTable().val(table);
            $('#progressdiv').html("");

        }
        function Free() {
            var free_v = $("#<%= Radio_free.ClientID%>").val();
            type = free_v;

        }
        function SoldBNJ() {
            var solbnj_v = $("#<%= Radio_soldbnj.ClientID%>").val();
            type = solbnj_v;



        }
        function Sold() {
            var sold_v = $("#<%= Radio_sold.ClientID%>").val();
             type = sold_v;



         }
         //_______________________________________________ Print _________________________________________

         function callPrint() {
             w = window.open("printwelcome.htm?name=Payout Received", "", "location=0,status=1,scrollbars=1,width=1300,height=650");
             w.moveTo(0, 0);
         }


    </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">
    <ol class="breadcrumb">
        <li><a href="Default.aspx"><i class="icon-home"></i></a><span class="divider">&nbsp;</span>
        </li>
        <li><a href="Javascript:;">Financial Report</a><span class="divider">&nbsp;</span> </li>
        <li><a href="ReceiptsTransaction.aspx">Payout Received</a><span class="divider-last">&nbsp;</span></li>
    </ol>
    <UserControl:Distributor ID="Distributroid1" runat="server" />
    <!-- end:breadcrumb -->
    <div class="row">
        <div class="col-lg-12">
            <div id="errorDiv">
            </div>
            <div class="col-lg-3">
                <div class="widget">

                    <div class="widget-title">
                        <h4>
                            <i class="icon-filter"></i>Filter
                        </h4>
                    </div>

                    <div class="widget-body" style="height: 348px !important;">

                        <br />
                        <div>
                            <input type="text" class="form-control m-bot15" placeholder="Transaction No." id="txttransaction"
                                style="height: 27px; font-size: 12px;" />
                        </div>
                        <div class="form-group" style="margin-bottom: 5px;">
                            <input type="text" class="form-control m-bot15" placeholder="Pay Date From" id="datepicker"
                                style="height: 27px; font-size: 12px;" />
                        </div>
                        <div class="form-group" style="margin-bottom: 5px;">
                            <input type="text" class="form-control m-bot15" placeholder="Pay Date To" id="datepicker1"
                                style="height: 27px; font-size: 12px;" />
                        </div>


                        <div class="form-group">
                        </div>
                        <div class="form-group">
                            <div class="controls">
                                <label class="radio">
                                    <div class="radio" id="Div1">
                                        <span class="checked">
                                            <input onclick="Free();" runat="server" id="Radio_free" type="radio" name="optionsRadios1"
                                                checked="" value="1" style="opacity: 0;"></span>
                                    </div>
                                    Paid
                                </label>
                            </div>
                        </div>
                        <div class="form-group">
                            <div class="controls">
                                <label class="radio">
                                    <div class="radio" id="Div4">
                                        <span class="checked">
                                            <input runat="server" onclick="Sold();" id="Radio_sold" type="radio" name="optionsRadios1"
                                                value="0" style="opacity: 0;"></span>
                                    </div>
                                    InProcess
                                </label>
                            </div>
                        </div>
                        <div class="form-group">
                            <div class="controls">
                                <label class="radio">
                                    <div class="radio" id="Div2">
                                        <span class="checked">
                                            <input onclick="SoldBNJ();" runat="server" id="Radio_soldbnj" type="radio" name="optionsRadios1"
                                                value="2" style="opacity: 0;"></span>
                                    </div>
                                    Reject
                                </label>
                            </div>
                        </div>
                        <div id="progressdiv" style="text-align: center"></div>
                        <div style="text-align: center">

                            <hr style="margin: 0px 5px;" />
                            <button type="button" class="btn btn-success" data-original-title="" title="" onclick="return FilterListEvoucher();"
                                id="btnlistvoucher" style="font-size: 12px; padding: 5px 10px; text-indent: 4px; font-stretch: extra-expanded; line-height: 13px;">
                                <i class="icon-search"></i>Apply Filter</button>
                            <button type="reset" class="btn btn-danger" style="font-size: 12px; padding: 5px 10px; text-indent: 4px; font-stretch: extra-expanded; line-height: 13px;">
                                <i class="icon-refresh"></i>Reset</button>
                        </div>
                    </div>
                </div>
            </div>
            <div class="col-lg-9" style="font-size: 11px;">
                <div class="row-fluid">
                    <div class="span12">
                        <div class="widget">
                            <div class="widget-title">
                                <h4>Payout Received 
                                </h4>
                                <span class="tools"><a href="Javascript:;" class="icon-download-alt element" data-original-title="Download"
                                    onclick="tableToExcel('example', ' Payout Received ' , ' Payout Received ')" data-toggle="tooltip"
                                    data-placement="top"></a><a href="javascript:;" class="icon-print element" data-original-title="Print"
                                        onclick="callPrint();" data-toggle="tooltip" data-placement="top"></a><a href="javascript:;"
                                            class="icon-chevron-down"></a>
                                    <!--<a href="javascript:;" class="icon-remove"></a>-->
                                </span>
                            </div>
                            <div class="widget-body" style="height: 348px !important;" id="printT">
                                <table class="table table-bordered table-hover" id="example">
                                    <thead>
                                        <tr style="background-color: #F0F0F0">
                                            <th>#
                                            </th>
                                            <th>Pay By 
                                            </th>
                                            <th>Pay Date
                                            </th>
                                            <th>Payment Mode
                                            </th>
                                            <th>Pay Bank
                                            </th>
                                            <th>Transcation No.
                                            </th>
                                            <th>Amount (Rs.)
                                            </th>
                                            <th>Status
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

