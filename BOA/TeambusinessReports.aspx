<%@ Page Title="" Language="C#" MasterPageFile="~/BOA/AdminMaster.master" AutoEventWireup="true" CodeFile="TeambusinessReports.aspx.cs" Inherits="BOA_TeambusinessReports" %>

<%@ Register Src="~/BOM/UserControl/DistributorDetails.ascx" TagPrefix="UserControl"
    TagName="Distributor" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server">

       <link href="d_newdhr/css/main.css" rel="stylesheet" />
    <script type="text/javascript">
        var type_value = 0;
        var ADID = '<%= Session["MaxReg"] %>';
        var type = '0';
        var type_value = "ALL";
        var maxpayid = '0';
        var yyyy = '';
        jQuery(document).ready(function () {
            var orderno = getUrlVars()["id"];
            getYearMonth('0');
            getBind('0');
            getMonth('0');
            showDate();
            getGenerationLine('0');
            if (orderno == undefined) {
                $('#progressdiv').html('<img src="../img/progress_loadings.GIF" />');
                setTimeout(function FilterListProductOrder() {
                    getPendingdispatch(ADID, '1', '0', '', maxpayid, '0', '', '')
                }, 100);

            }
        });

        function showDate() {

            var dt = new Date();
            var dd = dt.getDate();
            var mm = dt.getMonth() + 1;
            yyyy = dt.getFullYear();
            var dated = dd + "/" + mm + "/" + yyyy

        }
        function getPendingdispatch(loginid, type, ID, YearValue, MonthValue, generation, cardno, orderno) {
            $.ajax({
                type: "POST",
                url: "../BOA/getData.asmx/GetteamBusiness",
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
                var row = '';
                if (jsonData[iCount].gp2 == 1) {
                    var row = '<tr style="color:green;">';
                    row += '<td>' + (iCount + 1) + '</td>';
                    row += '<td> ' + jsonData[iCount].Icon + '</td>';
                    row += '<td class="hidden-phone">' + jsonData[iCount].Username + '</td>';
                    row += '<td class="hidden-phone">' + jsonData[iCount].gp5 + '</td>';
                    row += '<td class="hidden-phone">' + jsonData[iCount].gp4 + '</td>';
                    row += '<td> ' + jsonData[iCount].gp3 + '</td>';
                    row += '<td><a target="_blank" href="MemberInvoice.aspx?id=' + jsonData[iCount].changestatus + '">' + jsonData[iCount].Invoice + '</a></td>';
                    row += '<td class="hidden-phone">' + jsonData[iCount].orderdate + '</td>';
                    row += '<td class="hidden-phone">' + jsonData[iCount].GBP + '</td>';
                    row += '<td class="hidden-phone">' + jsonData[iCount].CashBack + '</td>';
                    row += '</tr>';
                }
                else {
                    var row = '<tr>';
                    row += '<td>' + (iCount + 1) + '</td>';
                    row += '<td> ' + jsonData[iCount].Icon + '</td>';
                    row += '<td class="hidden-phone">' + jsonData[iCount].Username + '</td>';
                    row += '<td class="hidden-phone">' + jsonData[iCount].gp5 + '</td>';
                    row += '<td class="hidden-phone">' + jsonData[iCount].gp4 + '</td>';
                    row += '<td> ' + jsonData[iCount].gp3 + '</td>';
                    row += '<td><a target="_blank" href="MemberInvoice.aspx?id=' + jsonData[iCount].changestatus + '">' + jsonData[iCount].Invoice + '</a></td>';
                    row += '<td class="hidden-phone">' + jsonData[iCount].orderdate + '</td>';
                    row += '<td class="hidden-phone">' + jsonData[iCount].GBP + '</td>';
                    row += '<td class="hidden-phone">' + jsonData[iCount].CashBack + '</td>';

                    row += '</tr>';
                }
                table += row;
            }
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
        function BuildTable(msg) {
            var JoinCtr = 0;
            var RechargeCtr = 0;
            var table = '<option  value="-1" >--Year--</option>';
            var jsonData = msg.d;
            for (var iCount = 0; iCount < jsonData.length; iCount++) {
                table += '<option value=' + jsonData[iCount].MonthID + '>' + jsonData[iCount].Year + '</option>';
            }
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
            var table = '<option  value="-1" >--Cutoff-Month--</option>';

            var jsonData = msg.d;
            for (var iCount = 0; iCount < jsonData.length; iCount++) {
                table += '<option value=' + jsonData[iCount].MonthID + '>' + jsonData[iCount].Year + '</option>';
            }
            if (yyyy == $("#<%=ddYear.ClientID%>").val()) {
                maxpayid = parseInt(jsonData.length) + 1
                table += '<option value=' + maxpayid + '>Current Month</option>';
            }
            $("#<%=ddmonth.ClientID%>").html(table);
            $("#<%=ddmonth.ClientID%>").val(maxpayid);
        }
        function getBind(year) {
            type = year;
            $.ajax({
                type: "POST",
                url: "../BOA/getData.asmx/Getlist",
                //Pass the "Count" parameter, via JSON object.
                data: "{type:'" + year + "'}",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: BuildTableMonth1,
                error: function (xhr, status, error) {
                    alert(xhr.statusText);
                }
            });
        }
        function BuildTableMonth1(msg) {
            var JoinCtr = 0;
            var RechargeCtr = 0;
            var jsonData = msg.d;
            var table = '<option  value="-1" >--Select--</option>';

            for (var iCount = 0; iCount < jsonData.length; iCount++) {
                table += '<option value=' + jsonData[iCount].Year + '>' + jsonData[iCount].MonthID + '</option>';
            }
            $("#<%=Select3.ClientID%>").html(table);
        }
        function FilterListProductOrder() {
            var YearValue = $("#<%=ddYear.ClientID%>").val();
        var MonthValue = $("#<%=ddmonth.ClientID%>").val();
        var cardno = $("#<%=Text1.ClientID%>").val();
        var orderno = $("#<%=txtorderno.ClientID%>").val();
        var ID = $("#<%=Select3.ClientID%>").val();
        var type = '1';
        var generation = $("#<%=Select1.ClientID%>").val();
            $('#progressdiv').html('<img src="../img/progress_loadings.GIF" />');
            setTimeout(function FilterListProductOrder() { getPendingdispatch(ADID, type, ID, YearValue, MonthValue, generation, cardno, orderno) }, 100);
        }
        function getGenerationLine(yy) {
            $.ajax({
                type: "POST",
                url: "../BOM/GetData_member.asmx/getGenerationLinememberwise",
                //Pass the "Count" parameter, via JSON object.
                data: "{YearString:'" + ADID + "'}",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: BuildTable5,
                error: function (xhr, status, error) {
                    alert(xhr.statusText);
                }
            });
        }
        function BuildTable5(msg) {
            var JoinCtr = 0;
            var RechargeCtr = 0;
            var table = '<option  value="-1" >--Level Depth--</option>';
            var jsonData = msg.d;
            for (var iCount = 0; iCount < jsonData.length; iCount++) {
                table += '<option value=' + jsonData[iCount].MonthID + '>' + jsonData[iCount].Year + '</option>';
            }
            $("#<%=Select1.ClientID%>").html(table);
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

       
            <div id="main-content">
                <!-- BEGIN PAGE CONTAINER-->
              
                    <div class="row">
                        <div class="col-md-12">
                            <h3 class="page-title">Team Business <small></small>
                            </h3>
                            <ul class="breadcrumb">
                                <li><a href="Default.aspx"><i class="icon-home"></i></a><span class="divider">&nbsp;</span></li>
                                <li><a href="javascript:;">Network Manager</a> <span class="divider">&nbsp;</span></li>
                                <li>Team Business<span class="divider-last">&nbsp;</span></li>
                                <li class="pull-right search-wrap">
                                    <form class="hidden-phone" action="MemberSearch.aspx" method="get">
                                        <div class="search-input-area">
                                            <input id="Quick_member_Serch" class="form-control search-query" type="text" placeholder="Quick Member Search">
                                            <i class="icon-search" id="btn_QuickMemberSearch"></i>
                                        </div>
                                    </form>
                                </li>
                            </ul>
                        </div>
                    </div>
                </div>
           
            <!-- start:breadcrumb

    <UserControl:Distributor ID="Distributroid1" runat="server" /> -->
            <!-- end:breadcrumb -->

            <div class="inbox-sec">
                <div class="row">
                    <div class="col-sm-12" >
                        <div class="inbox-lists">
                            <div class="inbox-action mainheading">
                                <h4>
                                    <i class="fa fa-filter"></i>
                                 Filter
                                </h4>
                                <span class="tools"><a href="javascript:;" class="icon-chevron-down"></a></span>
                            </div>
                            <div class="mesages-lists">
                                <br />
                                <div class="col-md-12">
                                    <div class="row">
                                        <div class="col-sm-6">

                                            <!--<a href="javascript:;" class="icon-remove"></a>-->


                                            <div class="form-group">
                                                <select data-placeholder="" id="Select3" class="form-control "
                                                    runat="server">
                                                </select>
                                            </div>
                                        </div>

                                        <div class="col-sm-6">

                                            <div class="form-group ">
                                                <select data-placeholder="-- Year --" id="ddYear" class="form-control "
                                                    runat="server" onchange="getMonth(this.value);">
                                                </select>
                                            </div>
                                            </div></div>

                                    <div class="row">
                                        <div class="col-sm-6">
                                            <div class="form-group">
                                                <select data-placeholder="--Cutoff Month --" id="ddmonth" class="form-control "
                                                    runat="server">
                                                </select>
                                            </div></div>
                                             <div class="col-sm-6">
                                            <div class="form-group">
                                                <select data-placeholder="-- Generation --" id="Select1" class="form-control "
                                                    runat="server">
                                                </select>
                                            </div></div></div>
                                      <div class="row">
                                        <div class="col-sm-6">
                                            <div class="form-group">
                                                <input class="form-control m-bot15 span10" type="text" id="Text1" runat="server"
                                                    placeholder="User Name" />
                                            </div></div></div>
                                            <div class="form-group" style="display: none;">
                                                <input class="form-control m-bot15 span10" type="text" id="txtorderno" runat="server"
                                                    placeholder="Order No." />
                                            </div>
                                                  <div class="col-sm-6">
                                            <div class="form-group">
                                                <button type="button" class="btn btn-danger text-center  " data-original-title="" title="" onclick="return FilterListProductOrder();">
                                                    Apply Filter</button>
                                                <div class="form-group">
                                                    <div id="progressdiv" class="span12">
                                                    </div>
                                                </div>
                                            </div>
                                        </div>



                                    </div></div>
                                  </div></div>      </div></div>

            <%--filter----end--%>




            <div class="inbox-sec">
                <div class="row">
                    <div class="col-sm-12" >
                        <div class="inbox-lists">
                            <div class="inbox-action mainheading">
                                <h4>
                                    <i class="fa fa-filter"></i> Team Business
                                                            </h4>
                                                            <span class="tools"><a href="javascript:;" onclick="tableToExcel('example', 'Team Business' , 'TABLE HEADER ALL LIST')"
                                                                class="icon-download-alt element" data-original-title="Download" data-toggle="tooltip"
                                                                data-placement="top"></a><a href="javascript:;" class="icon-print element" data-original-title="Print"
                                                                    onclick="callPrint();" data-toggle="tooltip" data-placement="top"></a><a href="javascript:;"
                                                                        class="icon-chevron-down"></a>
                                                                <!--<a href="javascript:;" class="icon-remove"></a>-->
                                                            </span>
                                                        </div>   <div class="mesages-lists" id="printT"> 
                                                            <table class="table table-bordered table-hover" id="example">
                                                                <thead>
                                                                    <tr style="background-color: #F0F0F0">
                                                                        <th>#
                                                                        </th>
                                                                        <th>User Name
                                                                        </th>
                                                                        <th>Name
                                                                        </th>
                                                                        <th>Mobile No.
                                                                        </th>
                                                                        <th>City
                                                                        </th>
                                                                        <th>Order No.
                                                                        </th>
                                                                        <th>INV No.
                                                                        </th>
                                                                        <th>INV Date
                                                                        </th>
                                                                        <th>Amount
                                                                        </th>
                                                                        <th class="hidden-phone">BV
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
            
</asp:Content>
