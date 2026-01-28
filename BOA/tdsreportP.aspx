<%@ Page Title="" Language="C#" MasterPageFile="~/BOA/adminDynamic.master" AutoEventWireup="true" CodeFile="tdsreportP.aspx.cs" Inherits="BOA_tdsreportP" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server">
    <!-- PAGE SPECIFIC SCRIPTS -->
    <link rel="stylesheet" type="text/css" href="../assets/gritter/css/jquery.gritter.css" />
    <link rel="stylesheet" type="text/css" href="../assets/uniform/css/uniform.default.css" />
    <link rel="stylesheet" type="text/css" href="../assets/chosen-bootstrap/chosen/chosen.css" />
    <link rel="stylesheet" type="text/css" href="../assets/bootstrap-daterangepicker/daterangepicker.css" />
    <link rel="stylesheet" href="../assets/data-tables/DT_bootstrap.css" />
    <!--- PAGE SPECIFIC SCRIPTS ENDS -->
    <script type="text/javascript">
        jQuery(document).ready(function () {
            GetPayout();
            var id = $("#<%=Sel1.ClientID%>").val();
            if (id == undefined) {
                $('#txtgrid').hide();
            }
            else {
                $('#txtgrid').show();
            }
        });
        //_______________________Bind Payout Dropdown____________________
        function GetPayout() {

            $.ajax({
                type: "POST",
                url: "getData.asmx/GetPayout",
                data: "",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: BuildCategoryDropDownList,
                error: function (xhr, status, error) {
                    $('html, body').animate({ scrollTop: 0 }, '0.2');
                    $('#errorDiv').show();
                    $('#errorDiv').removeClass().addClass('alert alert-error');
                    $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Error , </strong>There are some technical error. Please Try Again.");
                }

            });
        }
        function BuildCategoryDropDownList(result) {
            var JoinCtr = 0;
            var RechargeCtr = 0;
            var table = '<option value="0">-- Select Payout ---</option>';
            var jsonData = result.d;
            for (var iCount = 0; iCount < jsonData.length; iCount++) {
                table += '<option value=' + jsonData[iCount].payid + '>' + jsonData[iCount].pay + '</option>';
            }
            $("#<%=Sel1.ClientID%>").html(table);
        }
        //_________________________Bind Grid On Change_____________
        function chan() {
            var payid = $("#<%=Sel1.ClientID%>").val();
            if (payid == "") {
                $('#txtgrid').hide();
            }
            else {
                $('#progressdiv').html('<img src="../img/progress_loading.GIF" />');
                setTimeout(function () {
                $('#txtgrid').show();
                gettdsReport(payid);
                }, 200);

            }
        }       
        //_________________________Bind table_________________________
        function gettdsReport(payid) {
            $.ajax({
                type: "POST",
                url: "Getdata.asmx/Get_tdsReport_PayoutWise",
                data: "{payid:'" + payid + "'}",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: BindActivetionRequest1,
                error: function (xhr, status, error) {

                }

            });
        }
        function BindActivetionRequest1(msg) {
           
            var table = '';
            var jsonData = msg.d;
            for (var iCount = 0; iCount < jsonData.length; iCount++) {
                var row = '<tr>';
                row += '<td>' + (iCount + 1) + '</td>';
                row += '<td>' + jsonData[iCount].PayNo + '</td>';
                row += '<td>' + jsonData[iCount].loginid + '</td>';
                row += '<td>' + jsonData[iCount].total + '</td>';
                row += '<td>' + jsonData[iCount].tdsRate + '</td>';
                row += '<td>' + jsonData[iCount].tds + '</td>';
                row += '</tr>';
                table += row;

            }
            $('#example').dataTable().fnDestroy();   
            $('#repMsg').html(table);
            $('#example').dataTable().val(table);
            $('#progressdiv').html('');

        }

        function callPrint() {
            w = window.open("printwelcome.htm?name=E-Voucher List", "", "location=0,status=1,scrollbars=1,width=1000,height=650");
            w.moveTo(0, 0);
        }
        function Reset() {
            window.location = "tdsreportP.aspx";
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
                        TDS Report <small></small>
                    </h3>
                </div>
            </div>
            <!-- END PAGE HEADER-->
            <!-- BEGIN PAGE CONTENT-->
            <!-- BEGIN FORM-->
            <div class="form-horizontal">
                <!-- EVOUCHER DETAILS -->
                <div class="row-fluid">
                    <div class="span12">
                        <div class="widget">
                            <div class="widget-title">
                                <h4>
                                    <i class="icon-edit"></i>TDS Report</h4>
                                <span class="tools"><a href="javascript:;" id="A1" class="icon-chevron-down"></a>
                                </span>
                            </div>
                            <div class="widget-body" id="ManageProductBox">
                                <div class="widget-body  form-horizontal">
                                    <div class="span6">
                                        <div id="div1" class="control-group">
                                            <label class="control-label">
                                                Payout</label>
                                            <div class="controls input-icon">
                                                <select data-placeholder="-- Select Payout --" class="span10" tabindex="-1" id="Sel1"
                                                    runat="server" onchange="chan();">
                                                </select>
                                            </div>
                                        </div>
                                    </div>
                                    <div class="span6">
                                        <div id="div_border_bcode" class="control-group">
                                            <button class="btn btn-inverse" runat="server" type="reset" id="btn_reset" onclick="Reset();">
                                                <i class="icon-remove icon-white"></i>Reset</button>
                                        </div>
                                    </div>
                                    <div class="span12 center" align="center">
                                    </div>
                                    <p align="center" id="progressbar">
                                    </p>
                                </div>
                            </div>
                        </div>
                    </div>
                    <!-- END Enter Evoucher -->
                    <br clear="all">
                    <div id="error_Div2" runat="server">
                    </div>
                    <div id="error_bal">
                    </div>
                    <div id="progressdiv" align="center">
            </div>
                </div>
                <div class="row-fluid" id="txtgrid">
                    <div class="span12">
                        <div class="widget">
                            <div class="widget-title">
                                <h4>
                                    <i class="icon-list-ol"></i>TDS Report
                                </h4>
                                <span class="tools"><a href="#" onclick="tableToExcel('example', 'TDSReport' , 'TDS REPORT ALL LIST')" class="icon-download-alt element" data-original-title="Download"
                                    data-toggle="tooltip" data-placement="top"></a><a href="javascript:;" class="icon-print element"
                                        data-original-title="Print" onclick="callPrint();" data-toggle="tooltip" data-placement="top">
                                    </a><a href="javascript:;" class="icon-chevron-down"></a>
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
                                               Payout No.
                                            </th>
                                             <th>
                                               User Name
                                            </th>
                                            <th class="hidden-phone">
                                              Total Income
                                            </th>
                                            <th class="hidden-phone">
                                              TDS Rate(%)
                                            </th>
                                            <th class="hidden-phone">
                                              TDS Amount
                                            </th>
                                           <%-- <th class="hidden-phone">
                                              Net Payble
                                            </th>--%>
                                           
                                           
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
            <!-- END PAGE CONTAINER-->
        </div>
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

