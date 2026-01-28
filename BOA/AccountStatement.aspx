<%@ Page Title="" Language="C#" MasterPageFile="~/BOA/adminDynamic.master" AutoEventWireup="true"
    CodeFile="AccountStatement.aspx.cs" Inherits="BOA_ViewProductdetails" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server">
    <!-- PAGE SPECIFIC SCRIPTS -->
    <link rel="stylesheet" type="text/css" href="../assets/gritter/css/jquery.gritter.css" />
    <link rel="stylesheet" type="text/css" href="../assets/uniform/css/uniform.default.css" />
    <link rel="stylesheet" type="text/css" href="../assets/chosen-bootstrap/chosen/chosen.css" />
    <link rel="stylesheet" type="text/css" href="../assets/bootstrap-daterangepicker/daterangepicker.css" />
    <link rel="stylesheet" href="../assets/data-tables/DT_bootstrap.css" />
    <!--- PAGE SPECIFIC SCRIPTS ENDS -->
    <script type="text/javascript">

        var mloginid = '<%= Session["MloginiD"] %>';

        jQuery(document).ready(function () {

            if (mloginid == "") {
                $('#txtgrid').hide();
            }
            else {
                $('#txtgrid').show();
            }

            var ewid = getUrlVars()["id"];

            if (mloginid!="" && ewid != "") {

             
                getPayoutIncome(mloginid, ewid);
            }
            else {

               
            }

        });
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

        //_________________________Bind Grid_________________________
        function getPayoutIncome(mloginid,ewid) {
         
            
            $.ajax({
                type: "POST",
                url: "getData.asmx/Get_Income",
                data: "{username:'" + mloginid + "',income:'" + ewid + "'}",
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
                row += '<td>' + jsonData[iCount].payid + '</td>';
                row += '<td>' + jsonData[iCount].Date + '</td>';
                row += '<td>' + jsonData[iCount].Loginid + '</td>';
                row += '<td>' + jsonData[iCount].Name + '</td>';
                row += '<td>' + jsonData[iCount].Remark + '</td>';           
                row += '<td>' + jsonData[iCount].Income1 + '</td>';
                row += '<td>' + jsonData[iCount].Deduction + '</td>';           
              
       
                row += '</tr>';
                table += row;
            }
            $('#repMsg').html(table);
            $('#example').dataTable().val(table);

        }

        function callPrint() {
            w = window.open("printwelcome.htm?name=AccountStatement List", "", "location=0,status=1,scrollbars=1,width=1000,height=650");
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
                        Account Statement <small></small>
                    </h3>
                </div>
            </div>
            <!-- END PAGE HEADER-->
            <!-- BEGIN PAGE CONTENT-->
            <!-- BEGIN FORM-->
            <div class="form-horizontal">
                <!-- EVOUCHER DETAILS -->
                <div class="row-fluid" id="txtgrid">
                    <div class="span12">
                        <div class="widget">
                            <div class="widget-title">
                                <h4>
                                    <i class="icon-list-ol"></i>Payout Report
                                </h4>
                                <span class="tools"><a href="javascript:;" class="icon-download-alt element" data-original-title="Download"
                                    data-toggle="tooltip" data-placement="top"></a><a href="javascript:;" class="icon-print element"
                                        data-original-title="Print" onclick="callPrint();" data-toggle="tooltip" data-placement="top">
                                    </a><a href="javascript:;" class="icon-chevron-down"></a>
                                    <!--<a href="javascript:;" class="icon-remove"></a>-->
                                </span>
                            </div>
                            <div class="widget-body" id="BI">
                                <table class="table table-bordered table-hover" id="example">
                                    <thead>
                                        <tr style="background-color: #F0F0F0">
                                            <th>
                                                #
                                            </th>
                                              <th class="hidden-phone">
                                                Payout No.
                                            </th>
                                             <th class="hidden-phone">
                                                Date
                                            </th>
                                            <th>
                                                Username
                                            </th>
                                            <th class="hidden-phone">
                                                Name
                                            </th>
                                           <th class="hidden-phone">
                                                Particulars
                                            </th>

                                            <th class="hidden-phone">
                                                Credit
                                            </th>
                                            <th class="hidden-phone">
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
