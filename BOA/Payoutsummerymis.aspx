<%@ Page Title="" Language="C#" MasterPageFile="~/BOA/adminDynamic.master" AutoEventWireup="true"
    CodeFile="Payoutsummerymis.aspx.cs" Inherits="BOA_Payoutsummerymis" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server">
    <!-- PAGE SPECIFIC SCRIPTS -->
    <link rel="stylesheet" type="text/css" href="../assets/gritter/css/jquery.gritter.css" />
    <link rel="stylesheet" type="text/css" href="../assets/uniform/css/uniform.default.css" />
    <link rel="stylesheet" type="text/css" href="../assets/chosen-bootstrap/chosen/chosen.css" />
    <link rel="stylesheet" type="text/css" href="../assets/bootstrap-daterangepicker/daterangepicker.css" />
    <link rel="stylesheet" href="../assets/data-tables/DT_bootstrap.css" />
    <style type="text/css">
        label
        {
            cursor: default;
        }
    </style>
    <script language="javascript" type="text/javascript">
       
        //_____________________________________Print__________________


        function PrintPanel() {
            var panel = document.getElementById("<%=pnlContents.ClientID %>");
            var printWindow = window.open('', '', 'height=400,width=800');
            printWindow.document.write('<html><head><title>Payout MIS Summery</title>');
            printWindow.document.write('</head><body >');
            printWindow.document.write(panel.innerHTML);
            printWindow.document.write('</body></html>');
            printWindow.document.close();
            setTimeout(function () {
                printWindow.print();
            }, 500);
            return false;
        }




    </script>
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
                url: "getData.asmx/SGetPayid",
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
                //$('#txtgrid').show();
                // getPayoutIncome(payid)
                $('#progressdiv').html('<img src="../img/progress_loading.GIF" />');
                setTimeout(function () {
                    getPayoutSummaryMIS(payid);
                }, 200);

            }
        }
        //_________________________Bind Grid_________________________
        function getPayoutSummaryMIS(payid) {
            $.ajax({
                type: "POST",
                url: "getData.asmx/getPayoutSummaryMIS",
                data: "{payid:'" + payid + "'}",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: BindListPayoutSummaryMIS,
                error: function (xhr, status, error) {
                }
            });
        }
        function BindListPayoutSummaryMIS(msg) {
            var table = '';
            var jsonData = msg.d;
            if (jsonData.length > 0) {
                var a = jsonData[0].PayoutNo;
                document.getElementById("lblpayno").innerHTML = jsonData[0].PayoutNo;
                document.getElementById("lblpayfrom").innerHTML = jsonData[0].PayoutFrom;
                document.getElementById("lblpayto").innerHTML = jsonData[0].PayoutTo;
                document.getElementById("lbl_paydate").innerHTML = jsonData[0].PayoutDate;
                document.getElementById("lblKYCGrahak").innerHTML = jsonData[0].TotalKycGrahak;
                document.getElementById("lblActiveGrahak").innerHTML = jsonData[0].ActiveGrahak;
                //-------------New Pink			
                document.getElementById("lblNewPink").innerHTML = jsonData[0].NewPink;
                document.getElementById("lblTotalPink").innerHTML = jsonData[0].TotalPink;
                document.getElementById("lblRAmtPink").innerHTML = jsonData[0].RetailAmountPink; 
                document.getElementById("lblRItvPink").innerHTML = jsonData[0].RetailITVPink;
                document.getElementById("Label1").innerHTML = jsonData[0].paidpvg;

                //-------------New Orange          			
//                document.getElementById("lblNewOrange").innerHTML = jsonData[0].NewOrange;
//                document.getElementById("lblTotalOrange").innerHTML = jsonData[0].TotalOrange;
//                document.getElementById("lblRAmtOrange").innerHTML = jsonData[0].RetailAmountOrange;
//                document.getElementById("lblRItvOrange").innerHTML = jsonData[0].RetailITVOrange;
//                //-------------New Green  
//                document.getElementById("lblNewGreen").innerHTML = jsonData[0].NewGreen;
//                document.getElementById("lblTotalGreen").innerHTML = jsonData[0].TotalGreen;
//                document.getElementById("lblRAmtGreen").innerHTML = jsonData[0].RetailAmountGreen;
//                document.getElementById("lblRItvGreen").innerHTML = jsonData[0].RetailITVGreen;

//                //-------------New Blue 
//                document.getElementById("lblNewBlue").innerHTML = jsonData[0].NewBlue;
//                document.getElementById("lblTotalBlue").innerHTML = jsonData[0].TotalBlue;
//                document.getElementById("lblRAmtBlue").innerHTML = jsonData[0].RetailAmountBlue;
//                document.getElementById("lblRItvBlue").innerHTML = jsonData[0].RetailITVBlue;
//                //-------------Total
                document.getElementById("lblTotal").innerHTML = jsonData[0].Total;
                document.getElementById("lblTotalITV").innerHTML = jsonData[0].TotalITV;
//                //--------------TMI Orange			
//                document.getElementById("lblBFO").innerHTML = jsonData[0].BFTMIO;
//                document.getElementById("lblItvCurrentO").innerHTML = jsonData[0].ITVTMIO;
//                document.getElementById("lblItvPCurrentO").innerHTML = jsonData[0].ITVPTMIO;
//                document.getElementById("lblTotalO").innerHTML = jsonData[0].TotalTMIO;
//                document.getElementById("lblMatchO").innerHTML = jsonData[0].MatchedTMIO;
//                document.getElementById("lblRateO").innerHTML = jsonData[0].RateTMIO;
//                document.getElementById("lblTrimWOO").innerHTML = jsonData[0].WOTrimTMIO;
//                document.getElementById("lblTrimWO").innerHTML = jsonData[0].WTrimTMIO;
//                document.getElementById("lblCFO").innerHTML = jsonData[0].CFTMIO;
//                document.getElementById("lblQUlO").innerHTML = jsonData[0].QualifierTMIO;
//                //--------------TMI Green	
//                document.getElementById("lblBFG").innerHTML = jsonData[0].BFTMIG;
//                document.getElementById("lblItvCurrentG").innerHTML = jsonData[0].ITVTMIG;
//                document.getElementById("lblItvPCurrentG").innerHTML = jsonData[0].ITVPTMIG;
//                document.getElementById("lblTotalG").innerHTML = jsonData[0].TotalTMIG;
//                document.getElementById("lblMatchG").innerHTML = jsonData[0].MatchedTMIG;
//                document.getElementById("lblRateG").innerHTML = jsonData[0].RateTMIG;
//                document.getElementById("lblTrimWOG").innerHTML = jsonData[0].WOTrimTMIG;
//                document.getElementById("lblTrimWG").innerHTML = jsonData[0].WTrimTMIG;
//                document.getElementById("lblCFG").innerHTML = jsonData[0].CFTMIG;
//                document.getElementById("lblQUlG").innerHTML = jsonData[0].QualifierTMIG;
//                //--------------TMI Noni   
//                document.getElementById("lblBFB").innerHTML = jsonData[0].BFTMIB;
//                document.getElementById("lblItvCurrentB").innerHTML = jsonData[0].ITVTMIB;
//                document.getElementById("lblItvPCurrentB").innerHTML = jsonData[0].ITVPTMIB;
//                document.getElementById("lblTotalB").innerHTML = jsonData[0].TotalTMIB;
//                document.getElementById("lblMatchB").innerHTML = jsonData[0].MatchedTMIB;
//                document.getElementById("lblRateB").innerHTML = jsonData[0].RateTMIB;
//                document.getElementById("lblTrimWOB").innerHTML = jsonData[0].WOTrimTMIB;
//                document.getElementById("lblTrimWB").innerHTML = jsonData[0].WTrimTMIB;
//                document.getElementById("lblCFB").innerHTML = jsonData[0].CFTMIB;
//                document.getElementById("lblQUlB").innerHTML = jsonData[0].QualifierTMIB;
//                //--------------LB	
//                //                document.getElementById("lblMLB").innerHTML = jsonData[0].LBmonth;
//                document.getElementById("lblBFLP").innerHTML = jsonData[0].LBBF;
//                document.getElementById("lblCItv").innerHTML = jsonData[0].LBITV;
//                document.getElementById("lblCPitv").innerHTML = jsonData[0].LBITVP;
//                document.getElementById("lblLBtotal").innerHTML = jsonData[0].LBTotal;
//                document.getElementById("lblLBQ").innerHTML = jsonData[0].LBQualifier;
//                document.getElementById("lblLBDis").innerHTML = jsonData[0].LBDistributed;
//                document.getElementById("lblLBCF").innerHTML = jsonData[0].LBCF;
//                //--------------SPI	
//                // document.getElementById("lblSPIM").innerHTML = jsonData[0].SPImonth;
//                document.getElementById("lblSPIBFLP").innerHTML = jsonData[0].SPIBF;
//                document.getElementById("lblSpiItv").innerHTML = jsonData[0].SPIITV;
//                document.getElementById("lblSPICITVP").innerHTML = jsonData[0].SPIITVP;
//                document.getElementById("lblSpiTotal").innerHTML = jsonData[0].SPITotal;
//                document.getElementById("lblSPIQual").innerHTML = jsonData[0].SPIQualifier;
//                document.getElementById("lblSpiDis").innerHTML = jsonData[0].SPIDistributed;
//                document.getElementById("lblSpiCF").innerHTML = jsonData[0].SPICF;
//                //--------------Reward	
//                //   document.getElementById("lblRM").innerHTML = jsonData[0].RWDmonth;
//                document.getElementById("lblRewardBFLP").innerHTML = jsonData[0].RWDBF;
//                document.getElementById("lblRCITv").innerHTML = jsonData[0].RWDITV;
//                document.getElementById("lblRCITVP").innerHTML = jsonData[0].RWDITVP;
//                document.getElementById("lblRTotal").innerHTML = jsonData[0].RWDTotal;
//                document.getElementById("lblRQTotal").innerHTML = jsonData[0].RWDQualifier;
//                document.getElementById("lblRD").innerHTML = jsonData[0].RWDDistributed;
                document.getElementById("totalincome").innerHTML = jsonData[0].RWDCF;
//                //--------------Account Summary
                document.getElementById("lblTMI").innerHTML = jsonData[0].AccSummTMI;
//                // document.getElementById("lblRB").innerHTML = jsonData[0].AccSummRB;
                document.getElementById("lblLB").innerHTML = jsonData[0].AccSummLB;
                document.getElementById("lblspi").innerHTML = jsonData[0].AccSummSPI;
                document.getElementById("lblHC").innerHTML = jsonData[0].AccSummHC;
                document.getElementById("lblLRWorth").innerHTML = jsonData[0].AccSummLRWorth;
                document.getElementById("lblTDSRecieve").innerHTML = jsonData[0].AccSummTDSRece;
                document.getElementById("lblLTDSAmt").innerHTML = jsonData[0].AccSummLockTdsAmt;
//                //--------------Account Summary Total
//                document.getElementById("lblcollectedAMT").innerHTML = jsonData[0].CollectedAMT;
//                document.getElementById("lblME").innerHTML = jsonData[0].totalme;
//                document.getElementById("lblcollectedBFR").innerHTML = jsonData[0].CollectedBuffer;
//                document.getElementById("lbldistributionAMT").innerHTML = jsonData[0].DistributionAmt;
//                document.getElementById("lblsaedBFR").innerHTML = jsonData[0].SavedBuffer;
//                document.getElementById("lblMarginBFR").innerHTML = jsonData[0].MarginBuffer;

//                document.getElementById("lblpaidpvo").innerHTML = jsonData[0].paidpvo;
//                document.getElementById("lblflushpvo").innerHTML = jsonData[0].flushpvo;
//                document.getElementById("lblpaidpvg").innerHTML = jsonData[0].paidpvg;
//                document.getElementById("lblflushpvg").innerHTML = jsonData[0].flushpvg;
//                document.getElementById("lblpaidpvb").innerHTML = jsonData[0].paidpvb;
//                document.getElementById("lblflushpvb").innerHTML = jsonData[0].flushpvb;


            }

            $('#progressdiv').html('');
            $('#txtgrid').show();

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
                        Payout Summery MIS <small>Check payout summery </small>
                    </h3>
                    <ul class="breadcrumb">
                        <li><a href="Default.aspx"><i class="icon-home"></i></a><span class="divider">&nbsp;</span>
                        </li>
                        <li><a href="#">Payout Wise</a> <span class="divider">&nbsp;</span></li>
                        <li><a href="">Incentive MIS</a><span class="divider-last">&nbsp;</span></li>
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
            <div class="row-fluid">
                <div class="span12">
                    <div class="widget">
                        <div class="widget-title">
                            <h4>
                                <i class="icon-edit"></i>PAYOUT MIS REPORT</h4>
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
                                <p align="center" id="p1">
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
            <!-- END PAGE HEADER-->
            <!--Enter Evoucher -->
            <div class="row-fluid" id="txtgrid">
                <div class="span12">
                    <div class="widget">
                        <div class="widget-title">
                            <h4>
                                PAYOUT MIS REPORT</h4>
                            <span class="tools"><a href="javascript:;" class="icon-chevron-up"></a></span>
                        </div>
                        <div id="errorDiv">
                        </div>
                        <div id="errorT" runat="server">
                        </div>
                        <div class="widget-body">
                            <%--<div id="Div2" class="form-horizontal">--%>
                            <div id="printT" class="form-horizontal">
                                <asp:Panel ID="pnlContents" runat="server">
                                    <div class="control-group">
                                        <table width="100%" cellpadding="0" cellspacing="0">
                                            <tr>
                                                <td width="50%">
                                                    <strong>Payout No. :
                                                        <label id="lblpayno" style="display: inline;">
                                                            02</label>&nbsp; (&nbsp;<label id="lblpayfrom" style="display: inline;">01/03/2015</label>&nbsp;To&nbsp;
                                                        <label id="lblpayto" style="display: inline;">
                                                            10/03/2015</label>&nbsp;) </strong>
                                                </td>
                                                <td width="50%" align="right" style="padding-right: 15px;">
                                                    <strong>Payout Date :
                                                        <label id="lbl_paydate" style="display: inline;">
                                                            04/03.2015</label></strong>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td colspan="2" align="center" height="35px" style="font-weight: bold;">
                                                    Member Details
                                                </td>
                                            </tr>
                                        </table>
                                    </div>
                                    <br />
                                    <div class="control-group">
                                        <table width="100%" cellpadding="0" cellspacing="0" style="background-color: #F8F6F6;
                                            font-weight: bold; border: 1px solid #D9D8D8;">
                                            <tr>
                                                <td colspan="3" style="padding: 5px 0 0 10px; border-bottom: 1px solid #D9D8D8;">
                                                    Total =&gt; KYC Grahak :
                                                    <label id="lblKYCGrahak" style="display: inline;">
                                                        30</label>
                                                </td>
                                                <td colspan="2" style="border-bottom: 1px solid #D9D8D8; padding: 5px 0 0 0px; padding-right: 10px;"
                                                    align="right">
                                                    Active Grahak :
                                                    <label id="lblActiveGrahak" style="display: inline;">
                                                        100</label>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td align="center" width="30%" style="padding-left: 10px;">
                                                    Member
                                                </td>
                                                <td width="20%" align="center" style="border-left: 1px solid #D9D8D8;">
                                                    New/Upgraded
                                                </td>
                                                <td align="center" style="border-left: 1px solid #D9D8D8;">
                                                    Total
                                                </td>
                                                <td colspan="2" width="30%" style="border-left: 1px solid #D9D8D8;">
                                                    <table width="100%">
                                                        <tr>
                                                            <td colspan="2" style="border-bottom: 1px solid #D9D8D8;" align="center">
                                                                Retail/Purchase
                                                            </td>
                                                        </tr>
                                                        <tr>
                                                            <td width="50%" align="center">
                                                                Amount
                                                            </td>
                                                            <td width="50%" style="border-left: 1px solid #D9D8D8;" align="center">
                                                                BV
                                                            </td>
                                                        </tr>
                                                    </table>
                                                </td>
                                            </tr>
                                        </table>
                                        <table width="100%" cellpadding="0" cellspacing="0" style="border-bottom: 1px solid #D9D8D8;
                                            border-left: 1px solid #D9D8D8; border-right: 1px solid #D9D8D8;">
                                            <tr>
                                                <td width="30%" height="25px" style="padding-left: 10px; border-bottom: 1px solid #D9D8D8;">
                                                    Active</td>
                                                <td width="20%" style="border-left: 1px solid #D9D8D8; border-bottom: 1px solid #D9D8D8;
                                                    padding-right: 15px;" align="right">
                                                    <label id="lblNewPink">
                                                        30</label>
                                                </td>
                                                <td width="20%" style="padding: 0 15px 0 0; border-left: 1px solid #D9D8D8; border-bottom: 1px solid #D9D8D8;"
                                                    align="right">
                                                    <label id="lblTotalPink">
                                                        0</label>
                                                </td>
                                                <td width="15%" style="padding: 0 15px 0 0; border-left: 1px solid #D9D8D8; border-bottom: 1px solid #D9D8D8;"
                                                    align="right">
                                                    <label id="lblRAmtPink">
                                                        0</label>
                                                </td>
                                                <td width="15%" style="padding: 0 15px 0 0; border-left: 1px solid #D9D8D8; border-bottom: 1px solid #D9D8D8;"
                                                    align="right">
                                                    <label id="lblRItvPink">
                                                        0</label>
                                                </td>
                                            </tr>
                                            
                                          
                                            <tr>
                                                <td width="30%" height="25px" style="padding-left: 10px;">
                                                    &nbsp;
                                                </td>
                                                <td width="20%">
                                                    &nbsp;
                                                </td>
                                                <td width="20%" align="right">
                                                    <strong>Total : &nbsp;</strong>
                                                </td>
                                                <td width="15%" align="right" style="padding: 0 15px 0 0; border-left: 1px solid #D9D8D8;">
                                                    <strong>
                                                        <label id="lblTotal">
                                                        </label>
                                                    </strong>
                                                </td>
                                                <td width="15%" align="right" style="padding: 0 15px 0 0; border-left: 1px solid #D9D8D8;">
                                                    <strong>
                                                        <label id="lblTotalITV">
                                                        </label>
                                                    </strong>
                                                </td>
                                            </tr>
                                        </table>
                                    </div>
                                    <br />
                                  <%--  <div class="control-group">
                                        <center>
                                            <strong>Buffer Amount Analysis</strong>
                                        </center>
                                    </div>
                                    <div class="control-group">
                                        <table width="100%" cellpadding="0" cellspacing="0" style="font-weight: bold; border: 1px solid #D9D8D8;">
                                            <tr>
                                                <td width="8%" style="padding: 5px 0 5px 0px; border-bottom: 1px solid #D9D8D8;"
                                                    rowspan="4" align="center">
                                                    TMI
                                                </td>
                                               
                                                <td width="8%" style="border-left: 1px solid #D9D8D8; border-bottom: 1px solid #D9D8D8;
                                                    padding: 5px 0 5px 0; background-color: #F8F6F6;" align="center">
                                                    B/F
                                                </td>
                                                <td width="10%" colspan="2" style="width: 16%; border-bottom: 1px solid #D9D8D8;
                                                    background-color: #F8F6F6; border-left: 1px solid #D9D8D8;">
                                                    <table width="100%" cellpadding="0" cellspacing="0">
                                                        <tr>
                                                            <td colspan="2" align="center" style="border-bottom: 1px solid #D9D8D8;">
                                                                Current Payout
                                                            </td>
                                                        </tr>
                                                        <tr>
                                                            <td width="50%" align="center">
                                                                BV
                                                            </td>
                                                            <td width="50%" align="center" style="border-left: 1px solid #D9D8D8;">
                                                                35%
                                                            </td>
                                                        </tr>
                                                    </table>
                                                </td>
                                                <td width="8%" style="border-left: 1px solid #D9D8D8; border-bottom: 1px solid #D9D8D8;
                                                    padding: 5px 0 5px 0; background-color: #F8F6F6;" align="center">
                                                    Total Buffer(TB)
                                                </td>
                                                <td width="6%" style="border-left: 1px solid #D9D8D8; border-bottom: 1px solid #D9D8D8;
                                                    padding: 5px 0 5px 0; background-color: #F8F6F6;" align="center">
                                                    Matched PV
                                                </td>
                                                <td width="7%" style="border-left: 1px solid #D9D8D8; border-bottom: 1px solid #D9D8D8;
                                                    padding: 5px 0 5px 0; background-color: #F8F6F6;" align="center">
                                                    Paid PV
                                                    <br />
                                                    (PPV)</td>
                                                <td width="7%" style="border-left: 1px solid #D9D8D8; border-bottom: 1px solid #D9D8D8;
                                                    padding: 5px 0 5px 0; background-color: #F8F6F6;" align="center">
                                                    Flush PV
                                                </td>
                                                <td width="6%" style="border-left: 1px solid #D9D8D8; border-bottom: 1px solid #D9D8D8;
                                                    padding: 5px 0 5px 0; background-color: #F8F6F6;" align="center">
                                                    Rate(TB/PPV)
                                                </td>
                                                <td colspan="2" width="10%" style="border-bottom: 1px solid #D9D8D8; background-color: #F8F6F6;
                                                    border-left: 1px solid #D9D8D8;">
                                                    <table width="100%" cellpadding="0" cellspacing="0">
                                                        <tr>
                                                            <td align="center" colspan="2" style="border-bottom: 1px solid #D9D8D8;">
                                                                Trimming
                                                            </td>
                                                        </tr>
                                                        <tr>
                                                            <td align="center" width="50%">
                                                                Without
                                                            </td>
                                                            <td align="center" width="50%" style="border-left: 1px solid #D9D8D8;">
                                                                With
                                                            </td>
                                                        </tr>
                                                    </table>
                                                </td>
                                                <td width="8%" style="border-left: 1px solid #D9D8D8; border-bottom: 1px solid #D9D8D8;
                                                    padding: 5px 0 5px 0; background-color: #F8F6F6;" align="center">
                                                    C/F
                                                </td>
                                                <td width="8%" style="border-left: 1px solid #D9D8D8; border-bottom: 1px solid #D9D8D8;
                                                    padding: 5px 0 5px 0; background-color: #F8F6F6;" align="center">
                                                    Qualifier
                                                </td>
                                            </tr>
                                            <tr>
                                                
                                                <td width="8%" style="padding: 0 15px 0 0; border-left: 1px solid #D9D8D8; border-bottom: 1px solid #D9D8D8;"
                                                    align="right">
                                                    <label id="lblBFO">
                                                        0</label>
                                                </td>
                                                <td width="10%" style="padding: 0 15px 0 0; border-left: 1px solid #D9D8D8; border-bottom: 1px solid #D9D8D8;"
                                                    align="right">
                                                    <label id="lblItvCurrentO">
                                                        0</label>
                                                </td>
                                                <td width="10%" style="padding: 0 15px 0 0; border-left: 1px solid #D9D8D8; border-bottom: 1px solid #D9D8D8;"
                                                    align="right">
                                                    <label id="lblItvPCurrentO">
                                                        0</label>
                                                </td>
                                                <td width="10%" style="padding: 0 15px 0 0; border-left: 1px solid #D9D8D8; border-bottom: 1px solid #D9D8D8;"
                                                    align="right">
                                                    <label id="lblTotalO">
                                                        0</label>
                                                </td>
                                                <td width="10%" style="padding: 0 15px 0 0; border-left: 1px solid #D9D8D8; border-bottom: 1px solid #D9D8D8;"
                                                    align="right">
                                                    <label id="lblMatchO">
                                                        0</label>
                                                </td>
                                                <td width="10%" style="padding: 0 15px 0 0; border-left: 1px solid #D9D8D8; border-bottom: 1px solid #D9D8D8;"
                                                    align="right">
                                                    <label id="lblpaidpvo">
                                                        0</label>
                                                </td>
                                                <td width="10%" style="padding: 0 15px 0 0; border-left: 1px solid #D9D8D8; border-bottom: 1px solid #D9D8D8;"
                                                    align="right">
                                                    <label id="lblflushpvo">
                                                        0</label>
                                                </td>
                                                <td width="10%" style="padding: 0 15px 0 0; border-left: 1px solid #D9D8D8; border-bottom: 1px solid #D9D8D8;"
                                                    align="right">
                                                    <label id="lblRateO">
                                                        0</label>
                                                </td>
                                                <td width="5%" style="padding: 0 15px 0 0; border-left: 1px solid #D9D8D8; border-bottom: 1px solid #D9D8D8;"
                                                    align="right">
                                                    <label id="lblTrimWOO">
                                                        0</label>
                                                </td>
                                                <td width="5%" style="padding: 0 15px 0 0; border-left: 1px solid #D9D8D8; border-bottom: 1px solid #D9D8D8;"
                                                    align="right">
                                                    <label id="lblTrimWO">
                                                        0</label>
                                                </td>
                                                <td width="5%" style="padding: 0 15px 0 0; border-left: 1px solid #D9D8D8; border-bottom: 1px solid #D9D8D8;"
                                                    align="right">
                                                    <label id="lblCFO">
                                                        0</label>
                                                </td>
                                                <td width="5%" style="padding: 0 15px 0 0; border-left: 1px solid #D9D8D8; border-bottom: 1px solid #D9D8D8;"
                                                    align="right">
                                                    <label id="lblQUlO">
                                                        0</label>
                                                </td>
                                            </tr>
                                          
                                            
                                        </table>
                                    </div>--%>
                                    <br />
                                    <div class="control-group">
                                        <table width="100%" cellpadding="0" cellspacing="0" style="border: 1px solid #D9D8D8;">
                                            <tr>
                                                <td colspan="9" align="center" style="border-bottom: 1px solid #D9D8D8; padding: 5px 0 2px 0px;
                                                    background-color: #F8F6F6; text-transform: capitalize;">
                                                    <strong>amount summary</strong>
                                                </td>
                                            </tr>
                                            <tr style="border-bottom: 1px solid #D9D8D8;">
                                            <td width="10%" align="center" height="25px">
                                                    &nbsp; Total Income
                                                </td>
                                                <td width="10%" align="center" height="25px">
                                                    &nbsp; Group Matching Bonus
                                                </td>
                                               
                                                <td width="10%" align="center" style="border-left: 1px solid #D9D8D8;">
                                                    &nbsp; Start Up Bonus
                                                </td>
                                                <td width="10%" align="center" style="border-left: 1px solid #D9D8D8;">
                                                    &nbsp; Leadership Bonus
                                                </td>
                                                <td width="10%" align="center" style="border-left: 1px solid #D9D8D8;">
                                                    &nbsp; Repurchase Bonus
                                                </td>
                                                <td width="10%" align="center" style="border-left: 1px solid #D9D8D8;">
                                                    &nbsp; Start Up Deduction
                                                </td>
                                                <td width="10%" align="center" style="border-left: 1px solid #D9D8D8;">
                                                    Processing Charge
                                                </td>
                                                <td width="10%" align="center" style="border-left: 1px solid #D9D8D8;">
                                                    &nbsp; TDS Recieve
                                                </td>
                                                <td width="10%" align="center" style="border-left: 1px solid #D9D8D8;">
                                                    &nbsp; Lock TDS Amount
                                                </td>
                                            </tr>
                                            <tr>
                                            <td align="right" style="width: 10%; padding: 0 15px 0 0; border-bottom: 1px solid #D9D8D8;
                                                    border-left: 1px solid #D9D8D8;">
                                                    &nbsp;
                                                    <label id="totalincome">
                                                        0</label>
                                                </td>
                                                <td align="right" style="width: 10%; padding: 0 15px 0 0; border-bottom: 1px solid #D9D8D8;
                                                    border-left: 1px solid #D9D8D8;">
                                                    &nbsp;
                                                    <label id="lblTMI">
                                                        0</label>
                                                </td>
                                                <%-- <td align="right" style="width: 10%; padding: 0 15px 0 0; border-bottom: 1px solid #D9D8D8;
                                                    border-left: 1px solid #D9D8D8;">
                                                    &nbsp;
                                                    <label id="lblRB">
                                                        0</label>
                                                </td>--%>
                                                <td align="right" style="width: 10%; padding: 0 15px 0 0; border-bottom: 1px solid #D9D8D8;
                                                    border-left: 1px solid #D9D8D8;">
                                                    &nbsp;
                                                    <label id="lblspi">
                                                        0</label>
                                                </td>
                                                <td align="right" style="width: 10%; padding: 0 15px 0 0; border-bottom: 1px solid #D9D8D8;
                                                    border-left: 1px solid #D9D8D8;">
                                                    &nbsp;
                                                    <label id="lblLB">
                                                        0</label>
                                                </td>
                                                <td align="right" style="width: 10%; padding: 0 15px 0 0; border-bottom: 1px solid #D9D8D8;
                                                    border-left: 1px solid #D9D8D8;">
                                                    &nbsp;
                                                    <label id="lblLRWorth">
                                                        0</label>
                                                </td>
                                                <td align="right" style="width: 10%; padding: 0 15px 0 0; border-bottom: 1px solid #D9D8D8;
                                                    border-left: 1px solid #D9D8D8;">
                                                    &nbsp;
                                                    <label id="Label1">
                                                        0</label>
                                                </td>
                                                <td align="right" style="width: 10%; padding: 0 15px 0 0; border-bottom: 1px solid #D9D8D8;
                                                    border-left: 1px solid #D9D8D8;">
                                                    &nbsp;
                                                    <label id="lblHC">
                                                        0</label>
                                                </td>
                                                <td align="right" style="width: 10%; padding: 0 15px 0 0; border-bottom: 1px solid #D9D8D8;
                                                    border-left: 1px solid #D9D8D8;">
                                                    &nbsp;
                                                    <label id="lblTDSRecieve">
                                                        0</label>
                                                </td>
                                                <td align="right" style="width: 10%; padding: 0 15px 0 0; border-bottom: 1px solid #D9D8D8;
                                                    border-left: 1px solid #D9D8D8;">
                                                    &nbsp;
                                                    <label id="lblLTDSAmt">
                                                        0</label>
                                                </td>
                                            </tr>
                                        </table>
                                    </div>
                                    <br />
                                    <%--<div class="control-group">
                                        <table width="100%" cellpadding="0" cellspacing="0" style="border: 1px solid #D9D8D8;">
                                            <tr>
                                                <td rowspan="2" width="14.67%" align="center">
                                                    Total
                                                </td>
                                                <td align="center" style="border-left: 1px solid #D9D8D8; border-bottom: 1px solid #D9D8D8;
                                                    font-weight: bold; padding: 5px 0 5px 0; background-color: #F8F6F6;" width="15.67%">
                                                    Bill Amount
                                                </td>
                                                 <td align="center" style="border-left: 1px solid #D9D8D8; border-bottom: 1px solid #D9D8D8;
                                                    font-weight: bold; padding: 5px 0 5px 0; background-color: #F8F6F6;" width="15.67%">
                                                    ME
                                                </td>
                                                <td align="center" style="border-left: 1px solid #D9D8D8; border-bottom: 1px solid #D9D8D8;
                                                    font-weight: bold; padding: 5px 0 5px 0; background-color: #F8F6F6;" width="15.67%">
                                                    Collected Buffer
                                                </td>
                                                <td align="center" style="border-left: 1px solid #D9D8D8; border-bottom: 1px solid #D9D8D8;
                                                    font-weight: bold; padding: 5px 0 5px 0; background-color: #F8F6F6;" width="15.67%">
                                                    Distribution Amount
                                                </td>
                                                <td align="center" style="border-left: 1px solid #D9D8D8; border-bottom: 1px solid #D9D8D8;
                                                    font-weight: bold; padding: 5px 0 5px 0; background-color: #F8F6F6;" width="15.67%">
                                                    Saved Buffer
                                                </td>
                                                <td align="center" style="border-left: 1px solid #D9D8D8; border-bottom: 1px solid #D9D8D8;
                                                    font-weight: bold; padding: 5px 0 5px 0; background-color: #F8F6F6;" width="15.67%">
                                                    Margin Buffer
                                                </td>
                                            </tr>
                                            <tr>
                                                <td height="25px" align="right" style="padding: 0 15px 0 0; border-left: 1px solid #D9D8D8;">
                                                    <label id="lblcollectedAMT">
                                                        0</label>
                                                </td>
                                                   <td align="right" style="padding: 0 15px 0 0; border-left: 1px solid #D9D8D8;">
                                                    <label id="lblME">
                                                        0</label>
                                                </td>
                                                <td align="right" style="padding: 0 15px 0 0; border-left: 1px solid #D9D8D8;">
                                                    <label id="lblcollectedBFR">
                                                        0</label>
                                                </td>
                                             
                                                <td align="right" style="padding: 0 15px 0 0; border-left: 1px solid #D9D8D8;">
                                                    <label id="lbldistributionAMT">
                                                        0</label>
                                                </td>
                                                <td align="right" style="padding: 0 15px 0 0; border-left: 1px solid #D9D8D8;">
                                                    <label id="lblsaedBFR">
                                                        0</label>
                                                </td>
                                                <td align="right" style="padding: 0 15px 0 0; border-left: 1px solid #D9D8D8;">
                                                    <label id="lblMarginBFR">
                                                        0</label>
                                                </td>
                                            </tr>
                                        </table>
                                    </div>--%>
                                </asp:Panel>
                                <div class="control-group">
                                    <center>
                                        <asp:Button ID="btnPrint" runat="server" CssClass="btn btn-inverse" Text="Print"
                                            OnClientClick="return PrintPanel();" />
                                        <%-- <input id="p" type="button" class="btn btn-inverse" value="Print" onclick="return callPrint()"  />--%>
                                    </center>
                                </div>
                                <div class="control-group">
                                </div>
                            </div>
                            <p align="center" id="progressbar">
                            </p>
                            <p align="center">
                            </p>
                        </div>
                    </div>
                </div>
            </div>
            <!-- END Enter Evoucher -->
        </div>
    </div>
</asp:Content>
