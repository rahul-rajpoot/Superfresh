<%@ Page Title="" Language="C#" MasterPageFile="~/BOA/AdminMaster.master" AutoEventWireup="true" CodeFile="RequestedPatyouts.aspx.cs" Inherits="BOA_RequestedPatyouts" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server">
    <script>

        //________________________________________________Document Ready _________________________________
        var CurrencyCode = '<%= Session["A_CurrencyCode"] %>';
        var CurrencyRate = '<%= Session["A_CurrencyRate"] %>';
        var CurrencySymbol = '<%= Session["A_CurrencySymbol"] %>';

        jQuery(document).ready(function () {
            GetEVoucher('', '', '', '');
            getKit('0');
        });

        //_______________________________________________Get All E- Voucher List _________________________________________

        function GetEVoucher(loginid, fromdate, todate, tr_status) {
            $.ajax({
                type: "POST",
                url: "getData.asmx/PayoutRequested",
                data: "{loginid:'" + loginid + "', solddate_from : '" + fromdate + "',solddate_to : '" + todate + "',status:'" + tr_status + "'}",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: BindListVoucher,
                error: function (xhr, status, error) {
                    alert(xhr.statusText);
                }

            });
        }
        function BindListVoucher(msg) {
            var table = '';
            var jsonData = msg.d;
            for (var iCount = 0; iCount < jsonData.length; iCount++) {
                var row = '<tr>';

                row += '<td>' + (iCount + 1) + '</td>';
                row += '<td class="hidden-phone" ><a href="paymentRequestDetails.aspx?id=' + jsonData[iCount].acid + '">' + jsonData[iCount].Requestedid + '</a></td>';
                row += '<td>' + jsonData[iCount].Requesteddate + '</td>';
                row += '<td >' + jsonData[iCount].username + '</td>';
                row += '<td class="hidden-phone">' + jsonData[iCount].Mobileno + '</td>';
                row += '<td>' + (parseFloat(jsonData[iCount].Amount) * parseFloat(CurrencyRate)).toFixed(2) + '</td>';
                row += '<td >' + jsonData[iCount].Remarks + '</td>';

                if (jsonData[iCount].Status == "Pending") {
                    row += '<td >N/A</td>';
                }
                else {
                    row += '<td >' + jsonData[iCount].appDate + '</td>';
                }
                row += '<td><span class="label label-' + jsonData[iCount].StatusCode + '">' + jsonData[iCount].Status + '</span></td>';

                row += '<td><a href="WDeatil.aspx?data=' + jsonData[iCount].Encrypacid + '"  disabled="' + jsonData[iCount].sCode + '" style="text-decoration:none;"><i class="icon-pencil"></i><span class="hidden-phone"> Approve</span> </a> | <a href="WDeatil.aspx?data=' + jsonData[iCount].Encrypacid + '"  disabled="' + jsonData[iCount].sCode + '" style="text-decoration:none;"><i class="icon-remove"></i><span class="hidden-phone"> Reject</span> </a></td>';
                row += '</tr>';
                table += row;
            }

            $('#repMsg').html(table);
            $('#example').dataTable().val(table);
            $('#DisableDiv').html("");
            $('#progressicon_text').html("");
        }

        //___________ Edit
        function AppWithdraw(requestID) {
            // alert(requestID);
            $.ajax({
                type: "POST",
                url: "getData.asmx/editWithdraw",
                data: "{requestID:'" + requestID + "', qType:'1'}",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: function () {
                    alert("Approved");
                    GetEVoucher('', '', '', '');
                },
                error: function (xhr, status, error) {
                    alert(xhr.statusText);
                }

            });

        }
        //___________ Edit
        function RejWithdraw(requestID) {

            $.ajax({
                type: "POST",
                url: "getData.asmx/editWithdraw",
                data: "{requestID:'" + requestID + "', qType:'2'}",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: function () {
                    alert("Rejected");
                },
                error: function (xhr, status, error) {
                    alert(xhr.statusText);
                }

            });

        }

        //_______________________________________________ Username Search on (TextChang) _________________________________________

        function GetMemberWise() {
            if ($("#<%=txtUserName.ClientID%>").val().length >= 0) {

                $('#progressicon_text').html('<img src="../assets/pre-loader/Textpreloader.GIF"   />');
                setTimeout(function GetMemberWise() { GetEVoucher('', '', ''); }, 100);
            }
        }

        //_______________________________________________ Kit Code Search on (Kit Item Change) _________________________________________

        function GetListEVoucher_ByKitID() {
            var status_values = $('#ddl_status').val();

            $('#DisableDiv').html('<div style="text-align:center"><img src="../img/progress_loading.GIF" /></div>');
            setTimeout(function () { GetEVoucher('', '', '', status_values) }, 3000)

            GetEVoucher('', '', '', status_values);
        }

        //_______________________________________________ Filter Kid, Username and Sale Date on List Evoucher Button _________________________________________

        function FilterListEvoucher() {

            var username = $('#<%=txtUserName.ClientID%>').val();
         var fromDate = $("#<%=ui_date_picker_range_from.ClientID%>").val();
         var toDate = $("#<%=ui_date_picker_range_to.ClientID%>").val();
         var ddl_status = $('#ddl_status').val();

         $('#DisableDiv').html('<div style="text-align:center"><img src="../img/progress_loading.GIF" /></div>');
         setTimeout(function FilterListEvoucher() { GetEVoucher(username, fromDate, toDate, ddl_status) }, 100)
     }

     //_______________________________________________ Print _________________________________________

     function callPrint() {
         w = window.open("printwelcome.htm?name=Requested Payout", "", "location=0,status=1,scrollbars=1,width=1000,height=650");
         w.moveTo(0, 0);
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
                <div class="col-md-8 column">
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
                    <!-- BEGIN PAGE HEADER-->
                    <div class="row-fluid">
                        <div class="span12">
                            <!-- BEGIN THEME CUSTOMIZER
                   <div id="theme-change" class="hidden-phone">
                       <i class="icon-cogs"></i>
                        <span class="settings">
                            <span class="text">Theme:</span>
                            <span class="colors">
                                <span class="color-default" data-style="default"></span>
                                <span class="color-gray" data-style="gray"></span>
                                <span class="color-purple" data-style="purple"></span>
                                <span class="color-navy-blue" data-style="navy-blue"></span>
                            </span>
                        </span>
                   </div>-->
                            <!-- END THEME CUSTOMIZER-->
                            <h3 class="page-title">Payout Requested <small></small>
                            </h3>
                            <ul class="breadcrumb">
                                <li><a href="Default.aspx"><i class="icon-home"></i></a><span class="divider">&nbsp;</span></li>
                                <li><a href="#">Financial Manager</a> <span class="divider">&nbsp;</span></li>
                                <li><a href="Requestedpayout.aspx">Payout Requested</a><span class="divider-last">&nbsp;</span></li>
                                <%--<li class="pull-right search-wrap">
                                <form class="hidden-phone" action="MemberSearch.aspx" method="get">
                                	<div class="search-input-area">
                                        <input  id="Quick_member_Serch" class="search-query" type="text" placeholder="Quick Member Search">
                                        <i class="icon-search"  id="btn_QuickMemberSearch" ></i>
                                    </div>
                                </form>
                            </li>--%>
                            </ul>
                        </div>
                    </div>
                    <!-- END PAGE HEADER-->
                    <!-- BEGIN PAGE CONTENT-->
                    <!-- BEGIN FORM-->
                    <%-- <form action="#"   class="form-horizontal">--%>
                    <div class="form-horizontal">
                        <!-- EVOUCHER DETAILS -->
                        <div class="row-fluid">
                            <div class="span12">
                                <div class="widget">
                                    <div class="widget-title">
                                        <h4>
                                            <i class="icon-credit-card"></i>Requested Payout</h4>
                                        <span class="tools"><a href="javascript:;" class="icon-chevron-down"></a></span>
                                    </div>
                                    <div id="errorDiv">
                                    </div>
                                    <div id="DisableDiv" style="height: 10px;"></div>
                                    <div class="widget-body">
                                        <div class="span6">
                                            <div class="control-group">
                                                <label class="control-label">
                                                    Status</label>
                                                <div class="controls">
                                                    <select data-placeholder="-- Select Status --" class="chosen span8" tabindex="-1" id="ddl_status" onchange="return GetListEVoucher_ByKitID();">
                                                        <option value=""></option>
                                                        <optgroup label="Status">
                                                            <option value="">View All</option>
                                                            <option value="1">Confirmed</option>
                                                            <option value="0">Pending</option>
                                                            <option value="2">Rejected</option>
                                                        </optgroup>
                                                    </select>
                                                </div>
                                            </div>
                                        </div>
                                        <div class="span6">
                                            <div class="control-group">
                                                <label class="control-label">
                                                    Select Requested Date
                                                </label>
                                                <div class="controls">
                                                    <%-- <div id="form-date-range" class="btn">
                                            <i class="icon-calendar"></i>&nbsp;<span></span> <b class="caret"></b>
                                        </div>--%>
                                                    <input class="m-ctrl-medium date-picker span4" type="text" id="ui_date_picker_range_from" runat="server" />-<input class="m-ctrl-medium date-picker span4" type="text" id="ui_date_picker_range_to" runat="server" />
                                                </div>
                                            </div>
                                        </div>
                                        <div class="clearfix">
                                        </div>
                                    </div>
                                    <div class="widget-body">
                                        <div class="span6">
                                            <div class="control-group">
                                                <label class="control-label">
                                                    User Name</label>
                                                <div class="controls controls input-icon">
                                                    <input type="text" id="txtUserName" class="span8" onkeyup="return GetMemberWise();" runat="server" />
                                                    <span id="span_id_fname" class="input-warning ">
                                                        <i id="progressicon_text"></i>
                                                    </span>
                                                </div>
                                            </div>
                                        </div>
                                        <div class="span6">
                                            <div class="control-group">
                                                <div class="controls">
                                                    <button type="button" id="btnlistvoucher" onclick="return FilterListEvoucher();" class="btn btn-success">
                                                        <i class="icon-list"></i>List Requested Payout</button>
                                                </div>
                                            </div>
                                        </div>
                                    </div>
                                    <br clear="all">
                                </div>
                            </div>
                        </div>
                        <!-- END EVOUCHER DETAILS -->
                    </div>
                    <!-- END FORM-->
                    <!-- EVOUCHER LIST  -->
                    <div class="row-fluid">
                        <div class="span12">
                            <div class="widget">
                                <div class="widget-title">
                                    <h4>
                                        <i class="icon-list-ol"></i>Payout Requested
                                    </h4>
                                    <span class="tools"><a href="javascript:;" class="icon-download-alt element" data-original-title="Download" data-toggle="tooltip" data-placement="top"></a><a href="javascript:;" class="icon-print element" data-original-title="Print" onclick="callPrint();" data-toggle="tooltip" data-placement="top"></a><a href="javascript:;" class="icon-chevron-down"></a>
                                        <!--<a href="javascript:;" class="icon-remove"></a>-->
                                    </span>
                                </div>
                                <div class="widget-body" id="printT">
                                    <table class="table table-bordered table-hover" id="example">
                                        <thead>
                                            <tr style="background-color: #F0F0F0">
                                                <th>#
                                                </th>
                                                <th class="hidden-phone">Requested ID
                                                </th>
                                                <th>Requested Date
                                                </th>
                                                <th>Username
                                                </th>
                                                <th class="hidden-phone">Mobile
                                                </th>
                                                <th>Amount(<%= Session["A_CurrencySymbol"]%>)
                                                </th>
                                                <th class="hidden-phone">Remarks
                                                </th>
                                                <th class="hidden-phone">Approve Date
                                                </th>
                                                <th>Status
                                                </th>
                                                <th>Approved/Reject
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
                    <!-- END EVOUCHER LIST -->
                    <!-- END PAGE CONTENT-->
                </div>
                <!-- END PAGE CONTAINER-->
            </div>
        </div>
    </div>
</asp:Content>