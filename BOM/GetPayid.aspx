<%@ Page Title="" Language="C#" MasterPageFile="~/BOM/DynamicMember.master" AutoEventWireup="true" CodeFile="GetPayid.aspx.cs" Inherits="BOM_GetPayid" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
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
                url: "Getdata_member.asmx/SGetPayid",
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


        function checkGetPayout(payid, loginids) {

            $.ajax({
                type: "POST",
                url: "Getdata_member.asmx/SCGetPayid",
                data: "{Loginid:'" + loginids + "',payid:'" + payid + "'}",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: BindListPayoutstatement,
                error: function (xhr, status, error) {
                    $('html, body').animate({ scrollTop: 0 }, '0.2');
                    $('#errorDiv').show();
                    $('#errorDiv').removeClass().addClass('alert alert-error');
                    $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Error , </strong>There are some technical error. Please Try Again.");
                }

            });
        }
        function BindListPayoutstatement(msg) {

            var table = '';
            var jsonData = msg.d;





            if (jsonData[0].pvIncome > 0) {

                window.location = 'SPayoutStatement.aspx?id=' + payid;

            }
            else {
                $('html, body').animate({ scrollTop: 0 }, '0.2');
                $('#error_bal').show();
                $('#error_bal').removeClass().addClass('alert alert-error');
                $('#error_bal').html("<button data-dismiss='alert' class='close'>×</button> <strong>WARNING, </strong>PAYOUT STATEMEENT NOT GENERATED FOR THIS PAYOUT.");

            }
        }
        //_________________________Bind Grid On Change_____________
        var payid = 0;
      
        function chan() {
            payid = $("#<%=Sel1.ClientID%>").val();
            var regno = '<%=Session["MaxReg"] %>'
            if (regno != "") {
                checkGetPayout(payid, regno);
            }
            else {
                window.location.assign("login.aspx")
            }
            //            if (payid == "") {
            //                $('#txtgrid').hide();
            //            }
            //            else {
            //                //$('#txtgrid').show();
            //                // getPayoutIncome(payid)
            //                window.location = 'SPayoutStatement.aspx?id=' + payid;
            //            }
        }
        
        //_________________________Bind Grid_________________________
        function getPayoutIncome(payid) {
            $.ajax({
                type: "POST",
                url: "Getdata_member.asmx/getPayoutIncomePayidWise",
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
                row += '<td>' + jsonData[iCount].Loginid + '</td>';
                row += '<td>' + jsonData[iCount].fullName + '</td>';
                row += '<td>' + jsonData[iCount].lpv + '</td>';
                row += '<td>' + jsonData[iCount].rpv + '</td>';
                row += '<td>' + jsonData[iCount].paidpv + '</td>';
                row += '<td>' + jsonData[iCount].PVIncome + '</td>';
                row += '<td>' + jsonData[iCount].singleLegIncome + '</td>';
                row += '<td>' + jsonData[iCount].totalincome + '</td>';
                row += '</tr>';
                table += row;
            }
            $('#repMsg').html(table);
            $('#example').dataTable().val(table);

        }

        function callPrint() {
            w = window.open("printwelcome.htm?name=E-Voucher List", "", "location=0,status=1,scrollbars=1,width=1000,height=650");
            w.moveTo(0, 0);
        }
        function Reset() {
            window.location = "GetPayid.aspx";
        }
 
    </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
 <div id="main-content">
        <!-- BEGIN PAGE CONTAINER-->
        <div class="container-fluid">
            <!-- BEGIN PAGE HEADER-->
            <div class="row-fluid">

                <div class="span12">
                    <h3 class="page-title">
                        Payout Statement <small></small>
                    </h3>
                       <ul class="breadcrumb">
                        <li><a href="Default.aspx"><i class="icon-home"></i></a><span class="divider">&nbsp;</span>
                        </li>
                        <li><a href="#">Financial Manager</a><span class="divider">&nbsp;</span></li>
                        <li><a href="DispatchForm.aspx">Payout Statement</a><span class="divider-last">&nbsp;</span></li>
                        <li class="pull-right search-wrap">
                            <div class="search-input-area">
                                <input id="Quick_member_Serch" class="search-query" placeholder="Quick Member Search"
                                    type="text">
                                <i class="icon-search" id="btn_QuickMemberSearch"></i>
                            </div>
                        </li>
                    </ul>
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
                                    <i class="icon-edit"></i>Payout Statement</h4>
                                <span class="tools"><a href="javascript:;" id="A1" class="icon-chevron-down"></a>
                                </span>
                            </div>
                            <div class="widget-body" id="ManageProductBox" >
                                <div class="widget-body  form-horizontal" style="min-height:40px">
                                   <div class="span8">
                                        <div id="div1" class="control-group">
                                            <label class=" span6 control-label" style="text-align:right" >
                                              Select Payout No</label>
                                            <div class="controls input-icon" style="text-align:right">
                                                <select data-placeholder="-- Select Payout --" class="span6" tabindex="-1" id="Sel1"
                                                    runat="server" >
                                                </select>
                                            </div>
                                        </div>
                                    </div>
                                    <div class="span4">
                                        <div id="div_border_bcode" class="control-group">
                                            <button class="btn btn-success" runat="server" type="reset" id="btn_reset" onclick="chan();">
                                        Submit</button>
                                        </div>
                                    </div>
                                    <div class="span12 center" align="center">
                                    </div>
                                   
                                    <p align="center" id="progressbar">
                                    </p>
                                   
                                </div>
                            </div>
                        </div>
                        <div id="error_bal">
                    </div>
                    </div>
                    <!-- END Enter Evoucher -->
                    <br clear="all">
                    <div id="error_Div2" runat="server">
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

