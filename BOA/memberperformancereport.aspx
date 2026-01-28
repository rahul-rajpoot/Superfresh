<%@ Page Title="" Language="C#" MasterPageFile="~/BOA/adminDynamic.master" AutoEventWireup="true" CodeFile="memberperformancereport.aspx.cs" Inherits="BOA_memberperformancereport" %>



<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server">
    <link href="http://ajax.googleapis.com/ajax/libs/jqueryui/1.8.1/themes/base/jquery-ui.css" rel="stylesheet" type="text/css" />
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
    <script src="../js/PDFExport/basic.js" type="text/javascript"></script>
    <!-- <script src="../js/PDFExport/jquery-ui-1.8.17.custom.min.js" type="text/javascript"></script>-->
    <script src="../js/PDFExport/jspdf.debug.js" type="text/javascript"></script>
    <!--- PAGE SPECIFIC SCRIPTS ENDS -->
    <script type="text/javascript">
        var type_value = 0;
        var ADID = '0';
        var type = '0';
        var type_value = "ALL";
        var maxpayid = '0';
        jQuery(document).ready(function () {
            var orderno = getUrlVars()["id"];
            getMonth('0');
            getYearMonth('0');
            getrank('0');
            Searchuser();

        });
        function getPendingdispatch(loginid, type, ID, YearValue, MonthValue, generation, cardno, orderno) {
            $.ajax({
                type: "POST",
                url: "../BOA/getData.asmx/GetPerformanceBusinessReport",
                data: "{regno:'" + ADID + "',type:'" + type + "',ID:'" + ID + "',YearValue:'" + YearValue + "',MonthValue:'" + MonthValue + "',generation:'" + generation + "', cardno:'" + cardno + "',typelist:'" + type_value + "',orderno:'" + orderno + "'}",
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
            $('#example').dataTable().fnDestroy();
            for (var iCount = 0; iCount < jsonData.length; iCount++) {
               
               
                    var row = '<tr >';
                    row += '<td>' + (iCount + 1) + '</td>';
                  
                    row += '<td class="hidden-phone">' + jsonData[iCount].Username + '</td>';
                    row += '<td class="hidden-phone">' + jsonData[iCount].changestatus + '</td>';
                    row += '<td class="hidden-phone">' + jsonData[iCount].gp1 + '</td>';
                    row += '<td> ' + jsonData[iCount].Icon + '</td>';
                    row += '<td> ' + jsonData[iCount].gp2 + '</td>';

                    row += '<td class="hidden-phone">' + jsonData[iCount].states + '</td>';
                    row += '<td class="hidden-phone">' + jsonData[iCount].gp3 + '</td>';
                    row += '<td class="hidden-phone">' + jsonData[iCount].Totavgp5 + '</td>';
                    row += '<td class="hidden-phone">' + jsonData[iCount].CashBack + '</td>';
                     



                    row += '<td class="hidden-phone">' + jsonData[iCount].GBP + '</td>';
                    row += '<td class="hidden-phone">' + jsonData[iCount].ppm5 + '</td>';
                   

                    row += '</tr>';
               
                table += row;
            }


            $('#lblpayoutDate').html(' From Cutoff-Month: ' + $("#ctl00_ContentPlaceHolder1_ddYear option:selected").text() + '   ');
            $('#lblpayoutdateto').html(' To Cutoff-Month: ' + $("#ctl00_ContentPlaceHolder1_ddmonth option:selected").text() + '');
              
            $('#repMsg').html(table);
            $('#progressdiv').html("");
            $('#example').dataTable().val(table);
        }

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
        function Reset() {

        }
        function getYearMonth(yy) {
            $.ajax({
                type: "POST",
                url: "../BOA/getData.asmx/getCutoffMonth",
                //Pass the "Count" parameter, via JSON object.
                data: "{YearMonthType:'Month',YearString:'" + yy + "'}",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: BuildTable,
                error: function (xhr, status, error) {
                    alert(xhr.statusText);
                }
            });
        }
        function BuildTable(msg) {
            var JoinCtr = 0;
            var RechargeCtr = 0;
            var table = '<option  value="0" >--From Cutoff-Month--</option>';
            var jsonData = msg.d;
            for (var iCount = 0; iCount < jsonData.length; iCount++) {
                table += '<option value=' + jsonData[iCount].MonthID + '>' + jsonData[iCount].Year + '</option>';
            }
            maxpayid = parseInt(jsonData.length) + 1
            table += '<option value=' + maxpayid + '>Current Month</option>';
            $("#<%=ddYear.ClientID%>").html(table);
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
            var table = '<option  value="0" >--To Cutoff-Month--</option>';
             
            var jsonData = msg.d;
            for (var iCount = 0; iCount < jsonData.length; iCount++) {
                table += '<option value=' + jsonData[iCount].MonthID + '>' + jsonData[iCount].Year + '</option>';
                
            }
            maxpayid = parseInt(jsonData.length) + 1
            table += '<option value=' + maxpayid + '>Current Month</option>';
          
            $("#<%=ddmonth.ClientID%>").html(table);
             
           // $("#<%=ddmonth.ClientID%>").val(maxpayid);
        }
        
        function FilterListProductOrder() {
            var YearValue = $("#<%=ddYear.ClientID%>").val();
            var MonthValue = $("#<%=ddmonth.ClientID%>").val();
            $('html, body').animate({ scrollTop: 0 }, '0.2');
            $('#errorDiv').show();
            $('#errorDiv').removeClass() ;
            $('#errorDiv').html(" ");
            if ($('#ctl00_ContentPlaceHolder1_txtusername').val() == "" && MonthValue == '0' && YearValue == '0') {
                $('html, body').animate({ scrollTop: 0 }, '0.2');
                $('#errorDiv').show();
                $('#errorDiv').removeClass().addClass('alert alert-error');
                $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Warning , </strong>Please Please Enter User Name Or Select Cutoff-Month !!");
                return;

            }
            if ($('#ctl00_ContentPlaceHolder1_txtusername').val() == "") {
                if (YearValue == '0') {

                    $('html, body').animate({ scrollTop: 0 }, '0.2');
                    $('#errorDiv').show();
                    $('#errorDiv').removeClass().addClass('alert alert-error');
                    $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Error , </strong>Please select From Cutoff-Month !!");
                    return;
                }

                if (MonthValue == '0') {

                    $('html, body').animate({ scrollTop: 0 }, '0.2');
                    $('#errorDiv').show();
                    $('#errorDiv').removeClass().addClass('alert alert-error');
                    $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Error , </strong>Please select To Cutoff-Month !!");
                    return;
                }
                if (parseInt(MonthValue) < parseInt(YearValue)) {
                    $('html, body').animate({ scrollTop: 0 }, '0.2');
                    $('#errorDiv').show();
                    $('#errorDiv').removeClass().addClass('alert alert-error');
                    $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Error , </strong>From Cutoff-Month Will be Less or Equal Than To Cutoff-Month ");
                    return;

                }
                if ((parseInt(MonthValue) - parseInt(YearValue)) >= 6) {
                    $('html, body').animate({ scrollTop: 0 }, '0.2');
                    $('#errorDiv').show();
                    $('#errorDiv').removeClass().addClass('alert alert-error');
                    $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Error , </strong> Cutoff-Month Difference Will Be Less Than 6 !!");
                    return;

                }


                if ($('#ctl00_ContentPlaceHolder1_Select1').val() == '-1') {
                    $('html, body').animate({ scrollTop: 0 }, '0.2');
                    $('#errorDiv').show();
                    $('#errorDiv').removeClass().addClass('alert alert-error');
                    $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Error , </strong> Please Select Rank !!");
                    return;
                
                }
            }
            if (YearValue == '0') {

                if ($('#ctl00_ContentPlaceHolder1_txtusername').val() == "") {
                    $('html, body').animate({ scrollTop: 0 }, '0.2');
                    $('#errorDiv').show();
                    $('#errorDiv').removeClass().addClass('alert alert-error');
                    $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Error , </strong> Enter User name !!");
                    return;
                }
            }

            var username = $('#ctl00_ContentPlaceHolder1_txtusername').val();
            var cardno = '';
            var orderno = $("#<%=txtorderno.ClientID%>").val();
            var ID = 1;
            var type = '1';
            var generation = $("#<%=Select1.ClientID%>").val();
            $('#progressdiv').html('<img src="../img/progress_loadings.GIF" />');
            setTimeout(function FilterListProductOrder() { getPendingdispatch(ADID, type, username, YearValue, MonthValue, generation, cardno, orderno) }, 100);
        }

        function getrank(yy) {
            $.ajax({
                type: "POST",
                url: "../BOM/GetData_member.asmx/getrank",
                //Pass the "Count" parameter, via JSON object.
                data: "{MRegNo:'" + yy + "'}",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: BuildTable8,
                error: function (xhr, status, error) {
                    alert(xhr.statusText);
                }
            });
        }
        function BuildTable8(msg) {
            var JoinCtr = 0;
            var RechargeCtr = 0;
            var table = '<option  value="-1" >--Select Rank--</option>';
            var jsonData = msg.d;
            for (var iCount = 0; iCount < jsonData.length; iCount++) {
                table += '<option value=' + jsonData[iCount].gbp + '>' + jsonData[iCount].randomid + '</option>';
            }
            $("#<%=Select1.ClientID%>").html(table);
        }


        function Searchuser() {
            $(".autosuggest1").autocomplete({
                source: function (request, response) {
                    $.ajax({
                        type: "POST",
                        contentType: "application/json; charset=utf-8",
                        url: "getdata.asmx/GetAutoCompleteuser",
                        data: "{'username':'" + $('#ctl00_ContentPlaceHolder1_txtusername').val() + "'}",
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

        function back() {

            window.location = 'GetDistID.aspx?ID=MPR'
        }

    </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">
    <div id="main-content">
        <!-- BEGIN PAGE CONTAINER-->
        <div class="container-fluid">
            <div class="row-fluid">
                <div class="span12">
                    <h3 class="page-title">
                        Member Performance Report <small></small>
                    </h3>
                    <ul class="breadcrumb">
                        <li><a href="Default.aspx"><i class="icon-home"></i></a><span class="divider">&nbsp;</span></li>
                        <li><a href="javascript:;">Network Manager</a> <span class="divider">&nbsp;</span></li>
                        <li>Member Performance Report<span class="divider-last">&nbsp;</span></li>
                        <li class="pull-right search-wrap">
                            <form class="hidden-phone" action="MemberSearch.aspx" method="get">
                            <div class="search-input-area">
                                <input id="Quick_member_Serch" class="search-query" type="text" placeholder="Quick Member Search">
                                <i class="icon-search" id="btn_QuickMemberSearch"></i>
                            </div>
                            </form>
                        </li>
                    </ul>
                </div>
            </div>
           
            <!-- end:breadcrumb -->
            <div class="row-fluid">
                <div class="col-lg-12">
                    <div class="col-lg-3">
                        <div class="widget">
                            <div class="widget-title">
                                <h4>
                                    <i class="icon-search"></i>Filter
                                </h4>
                                <span class="tools"><a href="javascript:;" class="icon-chevron-down"></a>
                                    <!--<a href="javascript:;" class="icon-remove"></a>-->
                                </span>
                            </div>
                            <div class="widget-body ">
                                <div class="form-group span2">
                                    <input type="text" id="txtusername" class="autosuggest1 span11  classic-search" placeholder="Enter User Name" runat="server" />
                                    <span id="span_id_fname" class="input-warning "><i id="progressicon_text"></i></span>
                                    
                                </div>
                                <div class="form-group span3">
                               
                                    <select data-placeholder="-- From Cutoff Month  --" id="ddYear" class="form-control input-sm m-bot15 span11" runat="server" >
                                    </select>
                                </div>
                                <div class="form-group span3">
                                    <select data-placeholder="--To Cutoff Month --" id="ddmonth" class="form-control input-sm m-bot15 span11" runat="server">
                                    </select>
                                </div>
                                <div class="form-group span2">
                                    <select data-placeholder="-- Select Rank --" id="Select1" class="form-control input-sm m-bot15 span11" runat="server">
                                    </select>
                                </div>
                                 
                                <div class="form-group span2" style="display: none;">
                                    <input class="form-control m-bot15 span10" type="text" id="txtorderno" runat="server" placeholder="Order No." />
                                </div>
                                <div class="form-group span2">
                                    <button type="button" class="btn btn-danger  " data-original-title="" title="" onclick="return FilterListProductOrder();">
                                        Apply Filter</button>
                                  <%--  <button type="button" class="btn btn-info  " data-original-title="" title="" onclick="return back();">
                                        Back</button>--%>
                                    <div class="form-group span1">
                                        <div id="progressdiv" class="span12">
                                        </div>
                                    </div>
                                </div>
                                <div class=" span12" id="uh">
                                    <div class=" span12" id="errorDiv"></div>
                                </div>
                            </div>
                            <div class="col-lg-9" style="font-size: 10px;">
                                <div class="row-fluid">
                                    <div class="span12">
                                        <div class="widget">
                                            <div class="widget-title">
                                                <h4>
                                                    <i class="icon-list-ol"></i>Member Performance Report
                                                </h4>
                                                <span class="tools"><a href="javascript:;" onclick="tableToExcel('example', 'Team Business' , 'TABLE HEADER ALL LIST')" class="icon-download-alt element" data-original-title="Download" data-toggle="tooltip" data-placement="top"></a><a href="javascript:;" class="icon-print element" data-original-title="Print" onclick="callPrint();" data-toggle="tooltip" data-placement="top"></a><a href="javascript:;" class="icon-chevron-down"></a>
                                                    <!--<a href="javascript:;" class="icon-remove"></a>-->
                                                </span>
                                            </div>
                                            <div class="widget-body" id="printT" style="min-height: 300px;">
                                                <table class="table table-bordered table-hover" id="example" style="font-size:11px">
                                                    <thead>
                                                        <tr style="background-color: #F0F0F0;" id="hide"> 
                                                            <td colspan="6" style="font-weight: bold; color: Black" id="lblpayoutDate">
                                                            </td>
                                                            <td colspan="6" style="font-weight: bold; color: Black; text-align: right" id="lblpayoutdateto">
                                                            </td>
                                                        </tr>
                                                        <tr style="background-color: #F0F0F0">
                                                            <th>
                                                                #
                                                            </th>
                                                            <th>
                                                                User Name
                                                            </th>
                                                            <th>
                                                                Rank
                                                            </th>
                                                            <th>
                                                                Name
                                                            </th>
                                                            <th>
                                                              Sp. Name
                                                            </th>
                                                            <th>
                                                                Payut No.
                                                            </th>
                                                           
                                                            
                                                            <th>
                                                               State
                                                            </th>
                                                            <th>
                                                                City
                                                            </th>
                                                            <th>
                                                                PS
                                                            </th>
                                                            <th>
                                                               PGS
                                                            </th>
                                                            <th>
                                                              TGS
                                                            </th>
                                                            <th class="hidden-phone">
                                                             CGS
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

