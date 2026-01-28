<%@ Page Title="" Language="C#" MasterPageFile="~/BOM/CustomerMaster.master" AutoEventWireup="true" CodeFile="WithdrawList.aspx.cs" Inherits="BOM_WithdrawList" %>
 <%@ Register Src="~/BOM/UserControl/DistributorDetails.ascx" TagPrefix="UserControl"
    TagName="Distributor" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
         <!-- PAGE SPECIFIC SCRIPTS -->
   <link rel="stylesheet" type="text/css" href="../assets/gritter/css/jquery.gritter.css" />
   <link rel="stylesheet" type="text/css" href="../assets/uniform/css/uniform.default.css" />
   <link rel="stylesheet" type="text/css" href="../assets/chosen-bootstrap/chosen/chosen.css" />
   <link rel="stylesheet" type="text/css" href="../assets/bootstrap-daterangepicker/daterangepicker.css" />
   <link rel="stylesheet" href="../assets/data-tables/DT_bootstrap.css" />
   <!--- PAGE SPECIFIC SCRIPTS ENDS -->
      <script type="text/javascript" src="../assets/chosen-bootstrap/chosen/chosen.jquery.min.js"></script>
   <script type="text/javascript" src="../assets/uniform/jquery.uniform.min.js"></script>
   <script type="text/javascript" src="../assets/data-tables/jquery.dataTables.js"></script>
   <script type="text/javascript" src="../assets/data-tables/DT_bootstrap.js"></script>
   <script type="text/javascript" src="../assets/bootstrap-datepicker/js/bootstrap-datepicker.js"></script>   
   <script type="text/javascript" src="../assets/bootstrap-daterangepicker/date.js"></script>
   <script type="text/javascript" src="../assets/bootstrap-daterangepicker/daterangepicker.js"></script> 
   
    <style>
        .DisplayNone
        {
            display: none;
        }
    </style>
    <script>
        var CurrencyCode = '<%= Session["CurrencyCode"] %>';
        var CurrencyRate = '<%= Session["CurrencyRate"] %>';
        var CurrencySymbol = '<%= Session["CurrencySymbol"] %>';
        //________________________________________________ Document ready _________________________________

        $(document).ready(function () {
            GetPayoutReport();
            $('#RepProgressBar').html('<img src="../img/progress_loadingText.GIF"  />');

        });

        //_______________________________________________Get Payout Report Payout Wise _________________________________________


        function GetPayoutReport() {
            var login = '<%= Session["MloginiD"] %>';
            var payid = '<%= Session["MaxPayid"] %>';
            $.ajax({
                type: "POST",
                url: "Getdata_member.asmx/withdrawList",
                data: "{login:'" + login + "', payid:'" + payid + "' }",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: BindReport,
                error: function (xhr, status, error) {
                    alert(error);
                    //  alert(error);
                }


            });

        }

        function BindReport(msg) {

            var table = '';
            var jsonData = msg.d;
            for (var iCount = 0; iCount < jsonData.length; iCount++) {

                var row = '<tr>';
                row += '<td>' + (iCount + 1) + '</td>';
                row += '<td>' + jsonData[iCount].transCode + '</td>';
                row += '<td>' + jsonData[iCount].reqDate + '</td>';
                row += '<td>' + jsonData[iCount].reqAmt + '</td>';
                row += '<td>' + jsonData[iCount].Remark + '</td>';
                row += '<td><span class="label label-' + jsonData[iCount].StatusCode + '">' + jsonData[iCount].Status + '</span></td>';
                row += '<td>' + jsonData[iCount].appDate + ' </td>';
                row += '</tr>';
                table += row;
            }
            $('#repMsg').html(table);
            $('#example').dataTable().val(table);
            $('#DisableDiv').html("");
            $('#RepProgressBar').html('');
        }

        //_______________________________________________ Print _________________________________________

        function callPrint() {
            w = window.open("printwelcome.htm?name=Withdrawal List", "", "location=0,status=1,scrollbars=1,width=1300,height=650");
            w.moveTo(0, 0);
        }

        //________________________________________________Cancel   _________________________________

        function Cancel() {
            window.location.assign("requested_voucher.aspx")
        }

    </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
     <!-- BEGIN PAGE -->
    <div id="main-content">
        <!-- BEGIN PAGE CONTAINER-->
        <div class="container-fluid">
            <!-- BEGIN PAGE HEADER-->
            <div class="row-fluid">
                <div class="span12">
                    <h3 class="page-title">
                        Payout Received <small>View received payout list</small>
                    </h3>
                    <ul class="breadcrumb">
                        <li><a href="Default.aspx"><i class="icon-home"></i></a><span class="divider">&nbsp;</span>
                        </li>
                        <li><a href="#">Financial Manager</a><span class="divider">&nbsp;</span></li>
                        <li><a href="withdrawList.aspx">Payout Received</a><span class="divider-last">&nbsp;</span></li>                        
                    </ul>
                    <!-- END PAGE TITLE & BREADCRUMB-->
                </div>
            </div>
            <!-- END PAGE HEADER-->
            <div id="errorDiv">
            </div>
            <!-- Member Details Status CONTENT -->
           <UserControl:Distributor ID="Distributroid1" runat="server" />
            <!-- END Member Details Status CONTENT -->
            <!-- Sponosor LIST  -->
            <div class="row-fluid">
                <div class="span12">
                    <div class="widget">
                        <div class="widget-title">
                            <h4>
                                <i class="icon-list-ol"></i>Payout Received
                            </h4>
                             <span class="tools">
                           	<a href="#"  onclick="tableToExcel('example', 'Payout Received' , 'ALL PAYOUT RECEIVED REPORT')" class="icon-download-alt element" data-original-title="Download" data-toggle="tooltip" data-placement="top"></a>
                            <a href="javascript:;" class="icon-print element" data-original-title="Print" onclick=" callPrint();" data-toggle="tooltip" data-placement="top"></a>
                            <a href="javascript:;" class="icon-chevron-down"></a>
                           	<!--<a href="javascript:;" class="icon-remove"></a>-->
                           	</span>
                        </div>
                        <div class="widget-body" id="printT">
                        <div class="space15 text-center" id="RepProgressBar" style="padding-bottom: 10px;">
                            </div>
                            <table class="table table-bordered table-hover" id="example">
                                <thead>
                                    <tr style="background-color: #F0F0F0">
                                    <th>
                                        #
                                        </th>
                                        <th>
                                        Transaction No.
                                        </th>
                                       <th>
                                           Request Date
                                        </th>
                                        <th>
                                            Amount
                                        </th>
                                        <th>
                                            Remark
                                        </th>
                                        <th>
                                            Status
                                        </th>
                                        <th>
                                            Release Date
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
            <!-- END Sponsor LIST -->
            <div id="DisableDiv">
            </div>
            <%--Success Div Begin--%>
            <%--  Success Div End--%>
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

</asp:Content>

