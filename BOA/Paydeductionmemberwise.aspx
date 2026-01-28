<%@ Page Title="" Language="C#" MasterPageFile="~/BOA/adminDynamic.master" AutoEventWireup="true"
    CodeFile="Paydeductionmemberwise.aspx.cs" Inherits="BOA_Paydeductionmemberwise" %>

<%@ Register Src="~/BOM/UserControl/DistributorDetails.ascx" TagPrefix="UserControl"
    TagName="Distributor" %>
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
        var regno = '<%= Session["MaxReg"] %>';

        jQuery(document).ready(function () {
            GetSponsorList();
            var payid = '0';
            if (payid == '0' && regno == 0) {
                $('#txtgrid').hide();

            }
            else {
                $('#txtgrid').show();

                getPayoutdeduct(payid, regno);
            }

        });


        //_______________________________________________Get All Sponsor List _________________________________________


        function GetSponsorList() {
            var username = '<%=  Session["Mloginid"] %>';

            $.ajax({
                type: "POST",
                url: "getData.asmx/GetSponsorList",
                data: "{loginid:'" + username + "' }",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: BindSponsorList,
                error: function (xhr, status, error) {

                }

            });
        }
        function BindSponsorList(ResultData) {
            var table = '';
            var jsonData = ResultData.d;
            for (var iCount = 0; iCount < jsonData.length; iCount++) {
                var row = '<tr>';
                row += '<td>' + (iCount + 1) + '</td>';
                row += '<td><a onclick="GetAnchorValue(this);"  href="#"  >' + jsonData[iCount].Loginid + '</a>  <span class="hidden-desktop hidden-tablet">on ' + jsonData[iCount].regDate + '</span></td>';
                row += '<td class="hidden-phone">' + jsonData[iCount].fullName + '</td>';
                row += '<td class="hidden-phone">' + jsonData[iCount].regDate + '</td>';
                row += '<td>' + jsonData[iCount].mobileNo + '</td>';
                //                row += '<td>' + jsonData[iCount].BoardName + '</td>';
                row += '<td>' + jsonData[iCount].kitcode + ' - ' + (parseFloat(jsonData[iCount].kitpv) * (parseFloat(CurrencyRate))).toFixed(2) + '</td>';
                row += '<td>' + jsonData[iCount].SponsorCount + '</td>';
                row += '<td><span class="label label-' + jsonData[iCount].colorclass + '">' + jsonData[iCount].statusconf + '</span></td>';
                row += '</tr>';
                table += row;
            }
            $('#repMsg').html(table);
            $('#example').dataTable().val(table);
            $('#DisableDiv').html("");
            // $('#progressicon_text').html("");

        }


        //_________________________Bind Grid_________________________
        function getPayoutdeduct(payid, regno) {

            $.ajax({
                type: "POST",
                url: "Payoutreport.asmx/getPayoutdeductionPayidWise",
                data: "{payid:'" + payid + "',regno:" + regno + "}",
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
               // row += '<td style="text-align:right;">' + jsonData[iCount].TF + '</td>';
              //  row += '<td style="text-align:right;">' + jsonData[iCount].CF + '</td>';
              //  row += '<td style="text-align:right;">' + jsonData[iCount].HF + '</td>';
              //  row += '<td style="text-align:right;">' + jsonData[iCount].YEP + '</td>';
             //   row += '<td style="text-align:right;">' + jsonData[iCount].CGRC + '</td>';
                row += '<td style="text-align:right;">' + jsonData[iCount].totaldeduction + '</td>';
                row += '<td style="text-align:right;">' + jsonData[iCount].netpayable + '</td>';
                row += '</tr>';
                table += row;
            }
            $('#repMsg').html(table);
            $('#example').dataTable().val(table);

        }

        function callPrint() {
            w = window.open("printwelcome.htm?name=Payout Deduction", "", "location=0,status=1,scrollbars=1,width=1000,height=650");
            w.moveTo(0, 0);
        }
        function Reset() {
            window.location = "Payoutdeductiomemberwise.aspx";
        }
 
    </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">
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
                        <li><a href="#">Payout Member Wise </a><span class="divider">&nbsp;</span></li>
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
                <div class="row-fluid" id="notpayid">
                    <div class="span12">
                        <div class="widget">
                            <%--       <div class="widget-title">
                               <h4>
                                    <i class="icon-edit"></i>Filter</h4>
                                <span class="tools"><a href="javascript:;" id="A1" class="icon-chevron-down"></a>
                                </span>
                            </div>--%>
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
                            <!-- Member Details Status CONTENT -->
                            <UserControl:distributor ID="Distributroid1" runat="server" />
                            <!-- END Member Details Status CONTENT
                             <div class="widget-body" id="ManageProductBox">
                                <div class="widget-body  form-horizontal">
                                    <div class="span6">
                                        <div id="div3" class="control-group">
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
                                    <div class="widget-body" style="overflow: auto" id="printT">
                                        <table class="table table-bordered table-hover" id="example">
                                            <thead>
                                                <tr style="background-color: #F0F0F0">
                                                    <th>
                                                        #
                                                    </th>
                                                    <th>
                                                        Username
                                                    </th>
                                                    <th class="hidden-phone">
                                                        Name
                                                    </th>
                                                    <th class="hidden-phone">
                                                        Total Amt. (Rs.)
                                                    </th>
                                                    <th class="hidden-phone">
                                                        TDS Rate (%)
                                                    </th>
                                                    <th class="hidden-phone">
                                                        TDS Amt. (Rs.)
                                                    </th>
                                                    <th class="hidden-phone">
                                                        P Rate (%)
                                                    </th>
                                                    <th class="hidden-phone">
                                                        P Amt. (Rs.)
                                                    </th>
                                                    <th class="hidden-phone">
                                                        Adjust. Lock Amt.
                                                    </th>
                                                   <%-- <th class="hidden-phone">
                                                        TF Lock
                                                    </th>
                                                    <th class="hidden-phone">
                                                        CF Lock
                                                    </th>
                                                    <th class="hidden-phone">
                                                        HF Lock
                                                    </th>
                                                    <th class="hidden-phone">
                                                        YEP Lock
                                                    </th>
                                                    <th class="hidden-phone">
                                                        CGRC Lock
                                                    </th>--%>
                                                    <th class="hidden-phone">
                                                        Total Deduction (Rs.)
                                                    </th>
                                                    <th class="hidden-phone">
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
        </div>
    </div>
</asp:Content>
