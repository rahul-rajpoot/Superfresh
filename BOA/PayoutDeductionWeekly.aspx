<%@ Page Title="" Language="C#" MasterPageFile="~/BOA/adminDynamic.master" AutoEventWireup="true"
    CodeFile="PayoutDeductionWeekly.aspx.cs" Inherits="BOA_Payoutdeductionpayoutwise" %>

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
            postfix = document.getElementById("<%=hdfPayoutno.ClientID %>").value;
            //----------------- Get query string
            params = getParams();
            RequestedID = unescape(params["id"]);

            // Hide Query String 
            var uri = window.location.toString();
            if (uri.indexOf("?") > 0) {
                var clean_uri = uri.substring(0, uri.indexOf("?"));
                window.history.replaceState({}, document.title, clean_uri);
            }

            $('#txtgrid').show();
            $('#progressdiv').html('<img src="../img/progress_loadings.GIF" />');
            getPayoutIncome(RequestedID);


        });
        function getParams() {
            var idx = document.URL.indexOf('?');
            var params = new Array();
            if (idx != -1) {
                var pairs = document.URL.substring(idx + 1, document.URL.length).split('&');
                for (var i = 0; i < pairs.length; i++) {
                    nameVal = pairs[i].split('=');
                    params[nameVal[0]] = nameVal[1];
                }
            }
            else {
                window.location.assign("getPayid.aspx?id=PD")
            }

            return params;
        }
        function getPayoutIncome(payid) {
            $.ajax({
                type: "POST",
                url: "Payoutreport.asmx/getPayoutdeductionweekly",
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
                row += '<td >' + (iCount + 1) + '</td>';
                row += '<td>' + jsonData[iCount].Loginid + '</td>';
                row += '<td>' + jsonData[iCount].fullName + '</td>';
                row += '<td style="text-align:right;">' + jsonData[iCount].totalincome + '</td>';
                row += '<td style="text-align:right;">' + jsonData[iCount].tdsrate + '</td>';
                row += '<td style="text-align:right;">' + jsonData[iCount].tdsamount + '</td>';
                row += '<td style="text-align:right;">' + jsonData[iCount].procesingrate + '</td>';
                row += '<td style="text-align:right;">' + jsonData[iCount].procesingamount + '</td>';
                row += '<td style="text-align:right;">' + jsonData[iCount].lockamount + '</td>';
              //  row += '<td style="text-align:right;">' + jsonData[iCount].TF + '</td>';
               // row += '<td style="text-align:right;">' + jsonData[iCount].CF + '</td>';
               // row += '<td style="text-align:right;">' + jsonData[iCount].HF + '</td>';
                //row += '<td style="text-align:right;">' + jsonData[iCount].YEP + '</td>';
                //row += '<td style="text-align:right;">' + jsonData[iCount].CGRC + '</td>';
                row += '<td style="text-align:right;">' + jsonData[iCount].totaldeduction + '</td>';
                row += '<td style="text-align:right;">' + jsonData[iCount].netpayable + '</td>';
                row += '</tr>';
                table += row;
            }
            $('#repMsg').html(table);
            $('#progressdiv').html('');
            $('#example').DataTable().val(table);

        }

        function callPrint() {
            w = window.open("printwelcome.htm?name=Payout Deduction Report", "", "location=0,status=1,scrollbars=1,width=1000,height=650");
            w.moveTo(0, 0);
        }
        function Reset() {
            window.location = "PayoutDeductionWeekly.aspx";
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
                        Payout Deduction <small></small>
                    </h3>
                    <ul class="breadcrumb">
                        <li><a href="Default.aspx"><i class="icon-home"></i></a><span class="divider">&nbsp;</span></li>
                        <li><a href="#">Payout Wise </a><span class="divider">&nbsp;</span></li>
                        <li><a href="Payoutdeductionpayoutwise.aspx">Payout Deduction</a><span class="divider-last">&nbsp;</span></li>
                    </ul>
                    <!-- END PAGE TITLE & BREADCRUMB-->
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
                                    <i class="icon-edit"></i>Filter</h4>
                                <span class="tools"><a href="javascript:;" id="A1" class="icon-chevron-down"></a>
                                </span>
                            </div>
                            <%--<div class="widget-body" id="ManageProductBox">
                                <div class="widget-body  form-horizontal">
                                    <div class="span12">
                                        <div id="div1" class="control-group">
                                            <label class="control-label">
                                                Payout</label>
                                            <div class="controls input-icon">
                                                <asp:Label ID="lblPayout" runat="server"></asp:Label>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                            </div>--%>
                            <div class="widget-body" id="ManageProductBox">
                                <div class="widget-body  form-horizontal">
                                    <div class="span12" style="vertical-align: top">
                                        <div id="div1" class="control-group" style="vertical-align: middle;">
                                            <label class="control-label" style="vertical-align: top;">
                                                Payout</label>
                                            <div class="controls input-icon">
                                                <asp:Label ID="lblPayout" runat="server"></asp:Label>
                                                <asp:HiddenField runat="server" ID="hdfPayoutno" />
                                            </div>
                                            <br />
                                        </div>
                                    </div>
                                    <div id="progressdiv" class="span12">
                                    </div>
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
                </div>
                <div class="row-fluid" id="txtgrid">
                    <div class="span12">
                        <div class="widget">
                            <div class="widget-title">
                                <h4>
                                    <i class="icon-list-ol"></i>Payout Deduction List
                                </h4>
                                <span class="tools"><a href="#" onclick="tableToExcel('example', 'Payout Deduction' , 'TABLE HEADER ALL LIST')"
                                    class="icon-download-alt element" data-original-title="Download" data-toggle="tooltip"
                                    data-placement="top"></a><a href="javascript:;" class="icon-print element" data-original-title="Print"
                                        onclick="callPrint();" data-toggle="tooltip" data-placement="top"></a><a href="javascript:;"
                                            class="icon-chevron-down"></a><a href="javascript:;" class="icon-remove">
                                    </a></span>
                            </div>
                            <div class="widget-body" id="printT" style="overflow:auto">
                                <table class="table table-bordered table-hover" id="example">
                                    <thead>
                                        <tr style="background-color: #F0F0F0">
                                            <th  >
                                                #
                                            </th>
                                            <th  >
                                                Username
                                            </th>
                                            <th   class="hidden-phone">
                                                Name
                                            </th>
                                            <th  class="hidden-phone">
                                                Total Amt. (Rs.)
                                            </th>
                                            <th   class="hidden-phone">
                                                TDS Rate (%)
                                            </th>
                                            <th   class="hidden-phone">
                                                TDS Amt. (Rs.)
                                            </th>
                                            <th  class="hidden-phone">
                                                P Rate (%)
                                            </th>
                                            <th  class="hidden-phone">
                                                P Amt. (Rs.)
                                            </th>
                                            <th  class="hidden-phone">
                                               Adjust. Lock Amt.
                                            </th>
                                         <%--   <th  class="hidden-phone">
                                                TF Lock
                                            </th>
                                            <th  class="hidden-phone">
                                                CF Lock
                                            </th>
                                            <th  class="hidden-phone">
                                                HF Lock
                                            </th>
                                            <th  class="hidden-phone">
                                                YEP Lock
                                            </th>
                                            <th  class="hidden-phone">
                                                CGRC Lock
                                            </th>--%>
                                            <th  class="hidden-phone">
                                                Total Deduction (Rs.)
                                            </th>
                                            <th  class="hidden-phone">
                                                Net Payable (Rs.)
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
