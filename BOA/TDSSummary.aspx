<%@ Page Title="" Language="C#" MasterPageFile="~/BOA/AdminMaster.master" AutoEventWireup="true" CodeFile="TDSSummary.aspx.cs" Inherits="BOA_TDSsummaries" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server">
    <script>
        $(function () {
            $("#fromdate").datepicker();
        });
    </script>
    <script>
        $(function () {
            $("#txtfiledaate").datepicker();
        });
    </script>
    <script>
        $(function () {
            $("#Todate").datepicker();
        });
    </script>
    <script type="text/javascript">
        var type_value = 0;
        var ADID = '<%= Session["MaxReg"] %>';
        var type = '0';
        var type_value = "ALL";
        var maxpayid = '0';
        jQuery(document).ready(function () {

            $('#EditDiv').hide();

            $('#printT').hide();
            $('#errordiv').html('');
            Getfinencialdate('');
            $('#progressdiv').html('<img src="../img/progress_loadings.GIF" />');
            setTimeout(function FilterListProductOrder() {
                //   getTDSreport(ADID, '0', '0', '', '')
            }, 100);
            paylist();
        });

        function Getfinencialdate(loginid) {

            $.ajax({
                type: "POST",
                url: "../BOA/getdatatdsreport.asmx/Getfinencialdate",
                data: "{regno:'" + ADID + "' }",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: Bindfinencialdate,
                error: function (xhr, status, error) {
                }
            });
        }
        function Bindfinencialdate(msg) {
            var table = '';
            var jsonData = msg.d;

            for (var iCount = 0; iCount < jsonData.length; iCount++) {
                $("#fromdate").val(jsonData[iCount].Paydate);
            }

        }

        function getTDSreport(loginid, type, payid, fromdat, todate) {

            $.ajax({
                type: "POST",
                url: "../BOA/getdatatdsreport.asmx/Gettdsreport",
                data: "{regno:'" + ADID + "',type:'" + type + "',payid:'" + payid + "',fromdat:'" + fromdat + "',todate:'" + todate + "'}",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: BindActivetionRequest,
                error: function (xhr, status, error) {
                }
            });
        }
        function BindActivetionRequest(msg) {
            var totamt = 0;
            var tobv = 0;
            var nomem = 0;
            var table = '';
            var jsonData = msg.d;
            if (jsonData.length > 0) {
                $('#Button2').show();
            }
            else {
                $('#Button2').hide();
            }
            $('#paylist').hide();
            $('#example').dataTable().fnDestroy();
            for (var iCount = 0; iCount < jsonData.length; iCount++) {
                var row = '';

                var row = '<tr style="color:green;">';
                row += '<td>' + (iCount + 1) + '</td>';
                row += '<td> ' + jsonData[iCount].Username + '</td>';
                row += '<td> ' + jsonData[iCount].panno + '</td>';
                row += '<td> ' + jsonData[iCount].noofpan + '</td>';
                row += '<td class="hidden-phone">' + parseFloat(jsonData[iCount].totalamount).toFixed(2) + '</td>';
                row += '<td class="hidden-phone">' + jsonData[iCount].tdsrate + '%</td>';
                row += '<td> ' + jsonData[iCount].totaltds + '</td>';

                row += '</tr>';

                table += row;
                nomem = parseInt(nomem) + parseInt(jsonData[iCount].noofpan);
                totamt = parseFloat(totamt) + parseFloat(jsonData[iCount].totalamount)
                tobv = parseFloat(tobv) + parseFloat(jsonData[iCount].totaltds)
            }
            $('#tdnoofmem').html(' No Of Member: ' + nomem + '   ');
            $('#lblpayoutDate').html(' Total Amount: ' + parseFloat(totamt).toFixed(2) + '   ');
            $('#lbltotbv').html('Total TDS Amount: ' + parseFloat(tobv).toFixed(2) + '');
            $('#printT').show();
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

        function saveallrecord() {
            var from = $("#fromdate").val();
            var to = $("#Todate").val();
            $('#Button2').attr('disabled', 'disabled');
            updatetds(0, '0', 0, from, to);
        }

        function updatetds(loginid, type, payid, fromdat, todate) {
            var tdsdid = 0
            $.ajax({
                type: "POST",
                url: "../BOA/getdatatdsreport.asmx/inserttds",
                data: "{tdsdid:'" + tdsdid + "',type:'" + type + "',payid:'" + payid + "',fromdat:'" + fromdat + "',todate:'" + todate + "'}",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: showSuccess,
                error: function (xhr, status, error) {
                }
            });
        }

        function paylist() {
            var from = $("#fromdate").val();
            var to = $("#Todate").val();

            gettdspaylist(0, '0', 0, from, to);
        }

        function gettdspaylist(loginid, type, payid, fromdat, todate) {

            $('#printT').hide();

            $.ajax({
                type: "POST",
                url: "../BOA/getdatatdsreport.asmx/GettdsPayreport",
                data: "{regno:'" + loginid + "',type:'" + type + "',payid:'" + payid + "',fromdat:'" + fromdat + "',todate:'" + todate + "'}",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: tdspaylist,
                error: function (xhr, status, error) {
                }
            });
        }

        function tdspaylist(msg) {
            var totamt = 0;
            var tobv = 0;
            var table = '';
            var jsonData = msg.d;
            if (jsonData.length == 0) {
                $('#paylist').hide();

            }
            else {
                $('#paylist').show();
            }
            $('#example1').dataTable().fnDestroy();
            for (var iCount = 0; iCount < jsonData.length; iCount++) {
                var row = '';

                var row = '<tr style="color:green;">';
                row += '<td>' + (iCount + 1) + '</td>';
                row += '<td> ' + jsonData[iCount].Gendate + '</td>';
                row += '<td> ' + jsonData[iCount].Fromdate + '</td>';
                row += '<td class="hidden-phone">' + jsonData[iCount].Todate + '</td>';
                row += '<td class="hidden-phone"><a href=tdssummary_details.aspx?id=' + jsonData[iCount].panno + '>' + jsonData[iCount].noofpan + '</a></td>';
                row += '<td> ' + jsonData[iCount].totalamount + '</td>';
                row += '<td> ' + jsonData[iCount].totaltds + '</td>';

                row += '<td class="hidden-phone">' + jsonData[iCount].tdsfinerate + '</td>';
                row += '<td class="hidden-phone">' + jsonData[iCount].Paydate + '</td>';
                //row += '<td> ' + jsonData[iCount].totaltds + '</td>';
                row += '<td class="hidden-phone"> <a href="javascript:;"  onclick="return EditS(' + jsonData[iCount].panno + ');" ><i class="icon-pencil"></i><span class="hidden-phone">  Edit </span> </a></td>';

                row += '</tr>';

                $("#fromdate").val(jsonData[iCount].Todate);
                table += row;
                totamt = parseFloat(totamt) + parseFloat(jsonData[iCount].totalamount)
                tobv = parseFloat(tobv) + parseFloat(jsonData[iCount].totaltds)
            }

            $('#lblpayoutDate1').html(' Total Amount: ' + parseFloat(totamt).toFixed(2) + '   ');
            $('#lbltotbv1').html('Total TDS Amount: ' + parseFloat(tobv).toFixed(2) + '');
            // $('#printT1').show();
            $('#repMsg1').html(table);
            $('#progressdiv').html("");
            $('#example1').dataTable().val(table);
        }
        var tdsidval = 0;
        function EditS(tdsid) {
            tdsidval = tdsid;
            $('#EditDiv').show();
            var from = $("#fromdate").val();
            var to = $("#Todate").val();

            editpaylist(tdsid, '0', 0, from, to);
        }

        function editpaylist(loginid, type, payid, fromdat, todate) {

            $('#printT').hide();

            $.ajax({
                type: "POST",
                url: "../BOA/getdatatdsreport.asmx/GettdsPayreport",
                data: "{regno:'" + loginid + "',type:'" + type + "',payid:'" + payid + "',fromdat:'" + fromdat + "',todate:'" + todate + "'}",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: Settdspaylist,
                error: function (xhr, status, error) {
                }
            });
        }

        function Settdspaylist(msg) {
            var totamt = 0;
            var tobv = 0;
            var table = '';
            var jsonData = msg.d;
            if (jsonData.length == 0) {
                $('#paylist').hide();

            }
            else {
                $('#paylist').show();
                $('#TextTotalTDS').val(jsonData[0].totaltds);
                $('#TextAccumulated').val(jsonData[0].totalamount);

                $('#TextNoofm').val(jsonData[0].noofpan);
                $('#TextTo').val(jsonData[0].Todate);
                $('#TextFrom').val(jsonData[0].Fromdate);
                $('#TextCreate').val(jsonData[0].Gendate);
            }

        }

        function UpdatePAylist() {
            var filerefno = $('#txtfilerefno').val();
            var filerefdate = $('#txtfiledaate').val()
            alert(errorDive);
            if (filerefno == '') {
                $('#errorDive').html("Enter File Ref. No.");
                $('#errorDive').removeClass().addClass("<button data-dismiss='alert' class='close'>×</button> alert alert-warning");
                $('#errorDive').show();
                return;
            }
            else if (filerefdate == '') {
                $('#errorDive').html("Enter File Date");
                $('#errorDive').removeClass().addClass("<button data-dismiss='alert' class='close'>×</button> alert alert-warning");
                $('#errorDive').show();
                return;
            }
            else {
                alert("lals");
                $('#errorDive').html('');
                $('#errorDive').removeClass();
                Editupdatetds(tdsidval, '0', '0', filerefno, filerefdate);
            }
        }

        function Editupdatetds(loginid, type, payid, fromdat, todate) {
            var tdsdid = 0
            $.ajax({
                type: "POST",
                url: "../BOA/getdatatdsreport.asmx/Updatetds",
                data: "{tdsdid:'" + loginid + "',type:'" + type + "',payid:'" + payid + "',fromdat:'" + fromdat + "',todate:'" + todate + "'}",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: UPDATEshowSuccess,
                error: function (xhr, status, error) {
                }
            });
        }

        function UPDATEshowSuccess(msg) {

            $('html, body').animate({ scrollTop: 0 }, '0.2');
            if (msg.d == "1") {
                $('#errorDive').html("Record Successfully Updated!!");
                $('#errorDive').removeClass().addClass("<button data-dismiss='alert' class='close'>×</button> alert alert-success");
                $('#errorDive').show();
                paylist();
            }
            if (msg.d == "0") {
                $('#errorDive').html("Process Failed");
                $('#errorDive').removeClass().addClass("<button data-dismiss='alert' class='close'>×</button> alert alert-warning");
                $('#errorDive').show();
            }

        }

        function showSuccess(msg) {

            $('html, body').animate({ scrollTop: 0 }, '0.2');
            if (msg.d == "1") {
                //              $('#errordiv').html("Process Successfully Done!!");
                //              $('#errordiv').removeClass().addClass("<button data-dismiss='alert' class='close'>×</button> alert alert-success");
                //              $('#errordiv').show();
                paylist();
            }
            if (msg.d == "0") {
                $('#errordiv').html("Process Failed");
                $('#errordiv').removeClass().addClass("<button data-dismiss='alert' class='close'>×</button> alert alert-success");
                $('#errordiv').show();
            }

        }
        function FilterListProductOrder() {
            var type = '1';

            $('#progressdiv').html('<img src="../img/progress_loadings.GIF" />');
            setTimeout(function FilterListProductOrder() { getTDSreport(ADID, '0', '0', $('#fromdate').val(), $('#Todate').val()) }, 100);
        }
    </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">

    <div class="main-content">
        <div class="breadcrumbs">
            <ul>
                <li><a href="#/" title="">Home</a></li>
                <li><a href="#/" title="">Dashboard</a></li>
            </ul>
        </div>
        <div class="heading-sec">
            <div class="row">
                <div class="col-md-4 column">
                    <div class="heading-profile">
                        <h2>Manage Brand</h2>
                        <span>Manage your Brand</span>
                    </div>
                </div>
                <div class="col-md-8 column" style="display:none">
                    <div class="top-bar-chart">
                        <div class="quick-report">
                            <div class="quick-report-infos">
                                <p>Total Business</p>
                                <h3>$21,561.21</h3>
                            </div>
                            <span class="bar2">5,7,4,6,9,10,13,6,5,4,7,6,5,3</span>
                        </div>
                        <div class="quick-report">
                            <div class="quick-report-infos">
                                <p>Amount Distributed</p>
                                <h3>17,561</h3>
                            </div>
                            <span class="bar">2,3,7,4,6,9,5,4,3,4,6,4,2</span>
                        </div>
                    </div>
                    <!-- Top Bar Chart -->
                </div>
            </div>
        </div>
        <!-- Top Bar Chart -->

        <!-- Panel Content -->

        <div class="panel-content ng-scope">
          <div id="main-content">
        <!-- BEGIN PAGE CONTAINER-->
        <div class="container-fluid">
            <div class="row-fluid">
                <div class="span12">
                    <h3 class="page-title">
                        TDS Summary <small></small>
                    </h3>
                    <ul class="breadcrumb">
                        <li><a href="Default.aspx"><i class="icon-home"></i></a><span class="divider">&nbsp;</span></li>
                        <li><a href="#">Financial Manager</a> <span class="divider">&nbsp;</span></li>
                        <li>TDS Summary<span class="divider-last">&nbsp;</span></li>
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
            <!-- start:breadcrumb

            <!-- end:breadcrumb -->
            <div class="row-fluid">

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

                                <div class="form-group span3">

                                           <input class="span10" type="text" disabled="disabled" id="fromdate"  placeholder="Enter From Date">
                                </div>
                                <div class="form-group span3">
                                     <input class="span10" type="text" placeholder="Enter To Date" id="Todate">
                                </div>
                                <div class="form-group span4">
                                    <button type="button" class="btn btn-success  " data-original-title="" title="" onclick="return FilterListProductOrder();">
                                        Apply Filter</button>&nbsp;<button  type="button" id="Button1" onclick="return recet();"
                                                class="btn btn-danger">
                                                <i class="icon-list"></i>Reset</button>
                                    <div class="form-group span2">
                                        <div id="progressdiv" class="span12">
                                        </div>
                                    </div>
                                </div>

                                <br clear="all" />
                            </div>
                        </div>
            </div>

             <div class="row-fluid" id="EditDiv">

                        <div class="widget">
                            <div class="widget-title">
                                <h4>
                                    <i class="icon-search"></i>Edit
                                </h4>
                                <span class="tools"><a href="javascript:;" class="icon-chevron-down"></a>
                                    <!--<a href="javascript:;" class="icon-remove"></a>-->
                                </span>
                            </div>
                            <div class="widget-body ">
                           <div class="span12"  ">
                                <div class="form-group span3">

                                           <input class="span10" type="text" disabled="disabled" id="Text1"  placeholder="Create Date">
                                </div>
                                <div class="form-group span3">
                                     <input class="span10" type="text" disabled="disabled" id="TextCreate">
                                </div>
                                 <div class="form-group span3">

                                           <input class="span10" type="text" disabled="disabled" id="Text3"  placeholder="From Date">
                                </div>
                                <div class="form-group span3">
                                     <input class="span10" type="text" disabled="disabled" id="TextFrom">
                                </div>
                                </div>
                                 <div class="span12" style="margin-left:0px">

                                  <div class="form-group span3">

                                           <input class="span10" type="text" disabled="disabled" id="Text5"  placeholder="To Date">
                                </div>
                                <div class="form-group span3">
                                     <input class="span10" type="text" disabled="disabled" id="TextTo">
                                </div>
                                 <div class="form-group span3">

                                           <input class="span10" type="text" disabled="disabled" id="Text7"  placeholder="No Of Member">
                                </div>
                                <div class="form-group span3">
                                     <input class="span10" type="text" disabled="disabled" id="TextNoofm">
                                </div>
                                </div>
                                 <div class="span12" style="margin-left:0px">
                                  <div class="form-group span3">

                                           <input class="span10" type="text" disabled="disabled" id="Text9"  placeholder="Accumulated Amont">
                                </div>
                                <div class="form-group span3">
                                     <input class="span10" type="text" disabled="disabled" id="TextAccumulated">
                                </div>
                                 <div class="form-group span3">

                                           <input class="span10" type="text" disabled="disabled" id="Text11"  placeholder="Total TDS Pay">
                                </div>
                                <div class="form-group span3">
                                     <input class="span10" type="text" disabled="disabled" id="TextTotalTDS">
                                </div>
                                </div>
                                 <div class="span12" style="margin-left:0px">
                                  <div class="form-group span3">

                                           <input class="span10" type="text" disabled="disabled" id="Text13"  placeholder="TDS File Refno">
                                </div>
                                <div class="form-group span3">
                                     <input class="span10" type="text"   id="txtfilerefno">
                                </div>
                                 <div class="form-group span3">

                                           <input class="span10" type="text" disabled="disabled" id="Text15"  placeholder="TDS File Date">
                                </div>
                                <div class="form-group span3">
                                     <input class="span10" type="text"   id="txtfiledaate">
                                </div>
                                </div>
                                <div class="form-group span12" style="margin-left:0px">
                                    <button type="button" class="btn btn-success  " data-original-title="" title="" onclick="return UpdatePAylist();">
                                        Update</button>&nbsp;<button  type="button" id="Button3" onclick="return recet();"
                                                class="btn btn-danger">
                                                <i class="icon-list"></i>Reset</button>
                                    <div class="form-group span4">
                                        <div id="errorDive" class="span12">
                                        </div>
                                    </div>
                                </div>

                                <br clear="all" />
                            </div>
                        </div>
            </div>

                                <div class="row-fluid">
                                    <div class="span12">
                                        <div class="widget">
                                            <div class="widget-title">
                                                <h4>
                                                    <i class="icon-list-ol"></i>TDS Summary
                                                </h4>
                                                <span class="tools"><a href="javascript:;" onclick="tableToExcel('example', 'TDS Summary' , 'TDS Summary')"
                                                    class="icon-download-alt element" data-original-title="Download" data-toggle="tooltip"
                                                    data-placement="top"></a><a href="javascript:;" class="icon-print element" data-original-title="Print"
                                                        onclick="callPrint();" data-toggle="tooltip" data-placement="top"></a><a href="javascript:;"
                                                            class="icon-chevron-down"></a>
                                                    <!--<a href="javascript:;" class="icon-remove"></a>-->
                                                </span>
                                            </div>
                                            <div class="widget-body" id="printT" style="min-height: 300px;">
                                                <table class="table table-bordered table-hover" id="example" width="100%">
                                                    <thead>
                                                     <tr style="background-color: #F0F0F0;  " id="hide">
                                            <td colspan="2" style="font-weight:bold; color:Black; text-align:left" id="tdnoofmem">
                                               </td>
                                                <td colspan="2" style="font-weight:bold; color:Black" id="lblpayoutDate">
                                               </td>
                                               <td colspan="2" style="font-weight:bold; color:Black; text-align:left" id="lbltotbv">
                                               </td>
                                            </tr>

                                                        <tr style="background-color: #F0F0F0">
                                                            <th>
                                                                #
                                                            </th>
                                                              <th>
                                                              Username
                                                            </th>
                                                            <th>
                                                               Pan Card
                                                            </th>
                                                            <th>
                                                              No Of Mem.
                                                            </th>
                                                            <th>
                                                               Total Amount
                                                            </th>
                                                            <th>
                                                               TDS Rate
                                                            </th>
                                                            <th>
                                                                TDS Amount
                                                            </th>
                                                        </tr>
                                                    </thead>
                                                    <tbody id="repMsg">
                                                    </tbody>
                                                </table>
                                                <div class="span12" style="text-align:center">
                                                 <button type="button" id="Button2" onclick="return saveallrecord();"
                                                class="btn btn-success">
                                                <i class="icon-login-btn"></i>Submit</button>
                                                </div>
                                                <br clear="all" />
                                            </div>

                                             <div class="widget-body" id="paylist" style="min-height: 300px;">
                                                <table class="table table-bordered table-hover" id="example1" width="100%">
                                                    <thead>
                                                     <tr style="background-color: #F0F0F0;  " id="fsdfsd">
                                            <td colspan="3" style="font-weight:bold; color:Black" id="lblpayoutDate1">
                                               </td>
                                               <td colspan="8" style="font-weight:bold; color:Black; text-align:left" id="lbltotbv1">
                                               </td>
                                            </tr>

                                                        <tr style="background-color: #F0F0F0">
                                                            <th>
                                                                #
                                                            </th>
                                                            <th>
                                                              Create Date
                                                            </th>
                                                            <th>
                                                              From Date
                                                            </th>
                                                            <th>
                                                              To Date
                                                            </th>
                                                            <th>
                                                               No Of Member
                                                            </th>
                                                            <th>
                                                                Accumulated Amont
                                                            </th>
                                                            <th>
                                                              Total TDS Pay
                                                            </th>
                                                            <th>
                                                             TDS File Refno
                                                            </th>
                                                            <th>
                                                              TDS File Date
                                                            </th>
                                                             <th>
                                                              Edit
                                                            </th>
                                                        </tr>
                                                    </thead>
                                                    <tbody id="repMsg1">
                                                    </tbody>
                                                </table>
                                                <div class="span12" id="errordiv">
                               </div>
                                                <br clear="all" />
                                            </div>
                                        </div>
                                    </div>
                                </div>
        </div>
    </div>
        </div>
    </div>
</asp:Content>