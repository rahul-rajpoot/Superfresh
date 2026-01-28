<%@ Page Title="" Language="C#" MasterPageFile="~/BOA/adminDynamic.master" AutoEventWireup="true" CodeFile="lbdetailincome.aspx.cs" Inherits="BOA_lbdetailincome" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
    <link href="http://ajax.googleapis.com/ajax/libs/jqueryui/1.8.1/themes/base/jquery-ui.css" rel="stylesheet" type="text/css"/>
    <script type="text/javascript" src="http://ajax.googleapis.com/ajax/libs/jqueryui/1.8.1/jquery-ui.min.js"></script>  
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
    <link rel="stylesheet" href="//code.jquery.com/ui/1.11.4/themes/smoothness/jquery-ui.css">
    <script type="text/javascript">
        var transtype;
        var type_value = 0;
        var maxpayid = '0';
        var ADID = '';
        jQuery(document).ready(function () {
            Searchuser();
            transtype = getUrlVars()["id"];
            getMonth('0');
            // getLeadershiplevelwise(26, 1, '');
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
        //_________Get Account Statement of member Method _________//

        function Searchuser() {
            $(".autosuggest1").autocomplete({
                source: function (request, response) {
                    $.ajax({
                        type: "POST",
                        contentType: "application/json; charset=utf-8",
                        url: "getdata.asmx/GetAutoCompleteuser",
                        data: "{'username':'" + $('#Text1').val() + "'}",
                        dataType: "json",
                        success: function (data) {
                            response(data.d);
                        },
                        error: function (result) {

                        }
                    });
                }
            });
        }


        function getLeadershiplevelwise(loginid, payid, level) {

            $.ajax({
                type: "POST",
                url: "../BOA/Payoutreport.asmx/LBINCOMEgetStatement",
                data: "{loginid:'" + loginid + "' ,payid:'" + payid + "'}",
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
           
          
            for (var iCount = 0; iCount < jsonData.length; iCount++) {
                var row = '';
                
              
                row += '<tr><td class="hidden-phone">' + jsonData[iCount].SLB + '</td>';
                row += '<td> ' + jsonData[iCount].SLBusername + '</td>';
                row += '<td class="hidden-phone">' + jsonData[iCount].slbamount + '</td>';
                row += '<td class="hidden-phone">5%</td>';
                row += '<td class="hidden-phone">' + jsonData[iCount].slbincome + '</td></tr>';



                row += '<tr><td class="hidden-phone">' + jsonData[iCount].RLB + '</td>';
                row += '<td> ' + jsonData[iCount].RLBusername + '</td>';
                row += '<td class="hidden-phone">' + jsonData[iCount].rlbamount + '</td>';
                row += '<td class="hidden-phone">5%</td>';
                row += '<td class="hidden-phone">' + jsonData[iCount].rlbincome + '</td></tr>';



                row += '<tr><td class="hidden-phone">' + jsonData[iCount].ELB + '</td>';
                row += '<td> ' + jsonData[iCount].ELBusername + '</td>';
                row += '<td class="hidden-phone">' + jsonData[iCount].elbamount + '</td>';
                row += '<td class="hidden-phone">5%</td>';
                row += '<td class="hidden-phone">' + jsonData[iCount].elbincome + '</td></tr>';



                row += '<tr><td class="hidden-phone">' + jsonData[iCount].DLB + '</td>';
                row += '<td> ' + jsonData[iCount].DLBusername + '</td>';
                row += '<td class="hidden-phone">' + jsonData[iCount].dlbamount + '</td>';
                row += '<td class="hidden-phone">4%</td>';
                row += '<td class="hidden-phone">' + jsonData[iCount].dlbincome + '</td></tr>';



                row += '<tr><td class="hidden-phone">' + jsonData[iCount].CLB + '</td>';
                row += '<td> ' + jsonData[iCount].CLBusername + '</td>';
                row += '<td class="hidden-phone">' + jsonData[iCount].clbamount + '</td>';
                row += '<td class="hidden-phone">3%</td>';
                row += '<td class="hidden-phone">' + jsonData[iCount].clbincome + '</td></tr>';



                row += '<tr><td class="hidden-phone">' + jsonData[iCount].CALB + '</td>';
                row += '<td> ' + jsonData[iCount].CALBusername + '</td>';
                row += '<td class="hidden-phone">' + jsonData[iCount].calbamount + '</td>';
                row += '<td class="hidden-phone">2%</td>';
                row += '<td class="hidden-phone">' + jsonData[iCount].calbincome + '</td></tr>';



                row += '<tr><td class="hidden-phone">' + jsonData[iCount].PCLB + '</td>';
                row += '<td> ' + jsonData[iCount].PCLBusername + '</td>';
                row += '<td class="hidden-phone">' + jsonData[iCount].pclbamount + '</td>';
                row += '<td class="hidden-phone">1%</td>';
                row += '<td class="hidden-phone">' + jsonData[iCount].pclbincome + '</td></tr>';
               
                
               //      


               
                table += row;
            }
           
            $('#repMsg').html(table);
            $('#progressdiv').html("");
            $('#example').dataTable().val(table);
        }

        function Reset() {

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
        }

        //_________Filter Method _________//
        function FilterListProductOrder() {
            if ($('#Text1').val() == '') {
                $('html, body').animate({ scrollTop: 0 }, '0.2');
                $('#errorDiv').html("Please enter username !!");
                $('#errorDiv').addClass("alert alert-error");
                $('#errorDiv').show();
                return false;
            }
            if ($("#<%=ddmonth.ClientID%>").val() == '-1') {
                $('html, body').animate({ scrollTop: 0 }, '0.2');
                $('#errorDiv').html("Please select cut-Off Month !!");
                $('#errorDiv').addClass("alert alert-error");
                $('#errorDiv').show();
                return false;
            }
//            if ($('#ddlwallet').val() == '0') {
//                $('html, body').animate({ scrollTop: 0 }, '0.2');
//                $('#errorDiv').html("Please select level !!");
//                $('#errorDiv').addClass("alert alert-error");
//                $('#errorDiv').show();
//                return false;
            //            }
            $('#errorDiv').hide();
            var loginid = $('#Text1').val();
            var payid = $("#<%=ddmonth.ClientID%>").val();
            var level = $('#ddlwallet').val();
            $('#progressdiv').html('<img src="../img/progress_loadings.GIF" />');
            setTimeout(function FilterListProductOrder() { getLeadershiplevelwise(loginid, payid, level) }, 100);
        }

        function excel() {
         
         // var payid = $("#<%=ddmonth.ClientID%>").val();
           // var loginid = payid+' Username: '+ $('#Text1').val();
            tableToExcel('example', ' Payout Report','ABCD');

        }
        function callPrint() {
            w = window.open("printwelcome.htm?name=Leadership Bonus", "", "location=0,status=1,scrollbars=1,width=1000,height=650");
            w.moveTo(0, 0);
        }
    </script>

</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">
    <!-- start:breadcrumb -->
    <div id="main-content">
        <!-- BEGIN PAGE CONTAINER-->
        <div class="container-fluid">
            <!-- end:breadcrumb -->
            <div class="row-fluid">
                <div class="span12">
                    <h3 class="page-title">
                       Leadership Bonus <small>View Leadership Statements</small>
                    </h3>
                    <ul class="breadcrumb">
                        <li><a href="Default.aspx"><i class="icon-home"></i></a><span class="divider">&nbsp;</span>
                        </li>
                        <li><a href="#"></a> Payout Report<span class="divider">&nbsp;</span> </li>
                        <li><a href="#">Leadership Bonus</a><span class="divider-last">&nbsp;</span></li>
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
            <div class="col-lg-12">
                <div class="col-lg-3" style="font-size: 11px;">
                    <div class="widget">
                        <div class="widget-title">
                            <h4>
                                <i class="icon-search"></i>Filter
                            </h4>
                            <span class="tools"><a href="javascript:;" class="icon-chevron-down"></a>
                                <!--<a href="javascript:;" class="icon-remove"></a>-->
                            </span>
                        </div>
                        <div class="widget-body">
                            <div class="span12" style="text-align: center">
                                <div class="span3 form-group" style="padding-right: 10px">
                                    <select data-placeholder="-- Cut-off --" id="ddmonth" class="form-control input-sm m-bot15"
                                        runat="server">
                                    </select>
                                </div>
                                <div class="span4 form-group" style="padding-right: 10px">
                                    <input   type="text" id="Text1" class="autosuggest1 span11  classic-search" placeholder="Enter User Name"   
                                        style="font-size: 12px;">
                                </div>
                                <div style="display:none" class="span3 form-group">
                                    <select data-placeholder="Wallet" id="ddlwallet" class="span11 form-control input-sm m-bot15"
                                         style="padding: 2px 10px; font-size: 12px;">
                                        <option selected="selected" value="0">--Level--</option>
                                        <option value="SLB">SLB</option>
                                        <option value="RLB">RLB</option>
                                        <option value="RLB">ELB</option>
                                        <option value="RLB">DLB</option>
                                        <option value="RLB">CLB</option>
                                        <option value="RLB">CALB</option>
                                        <option value="RLB">PCLB</option>
                                    </select>
                                </div>
                                <div class="span2" style="text-align: center">
                                    <button type="button" class="btn btn-danger" data-original-title="" title="" onclick="return FilterListProductOrder();"
                                        style="font-size: 12px; padding: 5px 10px; text-indent: 4px; font-stretch: extra-expanded;
                                        line-height: 13px;">
                                        Apply Filter</button>
                                </div>
                                 <div style="margin-left:0px" class="span3" class="widget-body" id="errorDiv">
                               </div>
                               <div class="span1" style="text-align: center">
                                <div id="progressdiv" class="span12">
                                </div>
                            </div>
                            </div>
                            
                            
                            
                            <br clear="all" />
                        </div>
                    </div>
                </div>
                <%--<UserControl:Distributor ID="Distributroid1" runat="server" />--%>
                <div class="col-lg-9" style="font-size: 11px;">
                    <div class="row-fluid">
                        <div class="span12">
                            <div class="widget">
                                <div class="widget-title">
                                    <h4>
                                        <i class="icon-list-ol"></i>Leadership Bonus List
                                    </h4>
                                    <span class="tools"><a href="javascript:;" onclick="excel();"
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
                                                    LB Level
                                                </th>
                                                <th>
                                                    Username/ Unique ID
                                                </th>
                                                <th>
                                                    Volume
                                                </th>
                                                <th>
                                                    %
                                                </th>
                                                <th>
                                                    Income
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
           
           </div></div>
           </div>
      </asp:Content>
         
            
        