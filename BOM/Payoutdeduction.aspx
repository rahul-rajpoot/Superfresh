<%@ Page Title="" Language="C#" MasterPageFile="~/BOM/CustomerMaster.master" AutoEventWireup="true" CodeFile="Payoutdeduction.aspx.cs" Inherits="BOM_Payoutdeduction" %>
<%@ Register Src="~/BOM/UserControl/DistributorDetails.ascx" TagPrefix="UserControl"
    TagName="Distributor" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
  <style type="text/css">
        #printT
        {
            padding: 5px 15px !important;
            height: 340px !important;
        }
        #printT
        {
            height: 333px !important;
            overflow-y: scroll;
            padding-right: 2px;
            margin-top: 8px;
        }
    </style>






<script type="text/javascript">
 var regno = '';
        var loginid = '<%=  Session["Mloginid"] %>';
        if (loginid == null) {
            window.location = "login.aspx";
        }
        regno = '<%= Session["MaxReg"] %>';

        jQuery(document).ready(function () {
            getYearMonth('0');
            getMonth('0');
        });

               //___________________ get query string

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
        var year = 0;
        function BuildTable(msg) {
            var JoinCtr = 0;
            var RechargeCtr = 0;
            var table = '<option  value="-1" >--Year--</option>';
            var jsonData = msg.d;
            for (var iCount = 0; iCount < jsonData.length; iCount++) {
                table += '<option value=' + jsonData[iCount].MonthID + '>' + jsonData[iCount].Year + '</option>';
                year = jsonData[iCount].Year;
            }
            $("#<%=ddYear.ClientID%>").html(table);
            $("#<%=ddYear.ClientID%>").val(year);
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
            maxpayid = parseInt(jsonData.length) + 1
            table += '<option value=' + maxpayid + '>Current Month</option>';
            $("#<%=ddmonth.ClientID%>").html(table);
            $("#<%=ddmonth.ClientID%>").val(maxpayid);

            getPayoutdeduct( maxpayid, regno);
        }

        function FilterListProductOrder() {
            var YearValue = $("#<%=ddYear.ClientID%>").val();
            var payid = $("#<%=ddmonth.ClientID%>").val();



            getPayoutdeduct(payid, regno);
        }
    function getPayoutdeduct(payid, regno) {
        
        $.ajax({
            type: "POST",
            url: "../BOA/Payoutreport.asmx/getPayoutdeductionPayidWise",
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
            row += '<td style="text-align:right;">' + jsonData[iCount].TF + '</td>';
            row += '<td style="text-align:right;">' + jsonData[iCount].CF + '</td>';
            row += '<td style="text-align:right;">' + jsonData[iCount].HF + '</td>';
            row += '<td style="text-align:right;">' + jsonData[iCount].YEP + '</td>';
            row += '<td style="text-align:right;">' + jsonData[iCount].CGRC + '</td>';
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
        var concat = 'payout Deduction';
        function excel() {

            tableToExcel('example', ' Payout Deduction', concat);

        }
        </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
<ol class="breadcrumb">
        <li><a href="#">Financial Report</a></li>
        <li class="active">Payout Deduction</li>
    </ol>
    <UserControl:Distributor ID="Distributroid1" runat="server" />
              <div class="row">
        <div class="col-lg-12">
                 <div class="col-lg-3">
                <div class="widget">
                    <div class="widget-title">
                        <h4>
                            <i class="icon-filter"></i>Filter
                        </h4>
                        <span class="tools"><a href="javascript:;" class="icon-chevron-down"></a>
                            <!--<a href="javascript:;" class="icon-remove"></a>-->
                        </span>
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
                        <div class="span12" style="text-align: center;">
                            <div id="progressdiv" class="span6">
                            </div>
                        </div>
                        <hr>
                        <button type="button" class="btn btn-danger" data-original-title="" title="" onclick="return FilterListProductOrder();"
                            style="font-size: 12px; padding: 5px 10px; text-indent: 4px; font-stretch: extra-expanded;
                            line-height: 13px;">
                            <i class="icon-search"></i>&nbsp; Apply Filter</button>
                    </div>
                </div>
            </div>
              <div class="col-lg-8">
                <div class="row" id="txtgrid">
                    <div class="span12">
                        <div class="widget">
                            <div class="widget-title">
                                <h4>
                                    <i class="icon-list-ol"></i>Payout Deduction
                                </h4>
                                <span class="tools"><a href="javascript:;" class="icon-download-alt element" data-original-title="Download" onclick="excel()"
                                    data-toggle="tooltip" data-placement="top"></a><a href="#"  class="icon-print element"
                                        data-original-title="Print" onclick="callPrint();" data-toggle="tooltip" data-placement="top">
                                    </a><a href="javascript:;" class="icon-chevron-down"></a>
                                    <!--<a href="javascript:;" class="icon-remove"></a>-->
                                </span>
                            </div>
                            <div class="widget-body" id="printT">
                                <table class="table table-bordered table-hover" id="example">
                                    
                                    <thead>
                                    <tr style="background-color: #F0F0F0;  " id="hide"  >
                                            <td colspan="31" id="lblpayoutDate">
                                                
                                               </td>
                                                                                          
                                            </tr>
                                        <tr style="background-color: #F0F0F0">
                                           <th >
                                                #
                                            </th>
                                            <th ">
                                                Username
                                            </th>
                                            <th  class="hidden-phone">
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
                                                Processing Rate (%)
                                            </th>
                                            <th class="hidden-phone">
                                                Processing Amt. (Rs.)
                                            </th>
                                            <th class="hidden-phone">
                                                TDS Lock Amt.
                                            </th>
                                            <th class="hidden-phone">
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
                                            </th>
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
            </div>
            <!-- END PAGE CONTAINER-->
        </div>
</asp:Content>

