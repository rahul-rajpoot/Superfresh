<%@ Page Title="" Language="C#" MasterPageFile="~/BOM/newMaster.master" AutoEventWireup="true" CodeFile="TeamIncomeDetails.aspx.cs" Inherits="BOM_newTeamIncomeDetails" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server">
    <script type="text/javascript">
        var type_value = "noincome";
        var ADID = '<%= Session["MaxReg"] %>';
        jQuery(document).ready(function () {
            getYearMonth('0');
            getMonth('0');
            var orderno = getUrlVars()["id"];
            if (orderno == undefined) {
                GetTeamStatus(ADID, type_value, 'ALL', '0');
                getDirectLine(ADID);
                getGenerationLine(ADID);
            }

        });
        function GetTeamStatus(regno, value, gen, month) {
            $.ajax({
                type: "POST",
                url: "../BOM/GetData_member.asmx/GetteamIncome",
                data: "{regno:'" + regno + "',type:'" + value + "',generation:'" + gen + "',month:'" + month + "'}",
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
                var row = '<tr>';
                row += '<td>' + (iCount + 1) + '</td>';
                row += '<td>' + jsonData[iCount].gp1 + '</td>';
                row += '<td>' + jsonData[iCount].Icon + '</td>';
                row += '<td>' + jsonData[iCount].Username + '</td>';
                row += '<td> ' + jsonData[iCount].Invoice + '</a></td>';
                row += '<td><a href="teamlist.aspx?id=3&regno=' + jsonData[iCount].Username + '">' + jsonData[iCount].LRP + '</a></td>';

                row += '</tr>';
                table += row;
            }
            $('#repMsg').html(table);
            $('#progressdiv').html("");
            $('#example').dataTable().val(table);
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
            var table = '<option  value="-1" >--Cutoff Month--</option>';
            var jsonData = msg.d;
            for (var iCount = 0; iCount < jsonData.length; iCount++) {
                table += '<option value=' + jsonData[iCount].MonthID + '>' + jsonData[iCount].Year + '</option>';
            }
            $("#<%=ddmonth.ClientID%>").html(table);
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
        function getDirectLine(yy) {
            $.ajax({
                type: "POST",
                url: "../BOM/GetData_member.asmx/getDirectLine",
                //Pass the "Count" parameter, via JSON object.
                data: "{YearString:'" + yy + "'}",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: BuildTable4,
                error: function (xhr, status, error) {
                    alert(xhr.statusText);
                }
            });
        }
        function BuildTable4(msg) {
            var JoinCtr = 0;
            var RechargeCtr = 0;
            var table = '<option  value="-1" >--Direct Line--</option>';
            var jsonData = msg.d;
            for (var iCount = 0; iCount < jsonData.length; iCount++) {
                table += '<option value=' + jsonData[iCount].MonthID + '>' + jsonData[iCount].Year + '</option>';
            }
            $("#<%=Select1.ClientID%>").html(table);
        }
        function getGenerationLine(yy) {
            $.ajax({
                type: "POST",
                url: "../BOM/GetData_member.asmx/getGenerationLine",
                //Pass the "Count" parameter, via JSON object.
                data: "{YearString:'" + yy + "'}",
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
            $("#<%=ddgeneration.ClientID%>").html(table);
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
        function ONEBILL() {
            var free_v = $("#<%= radioAtleast.ClientID%>").val();
            type_value = free_v;

        }
        function NOBILL() {
            var linkto = $("#<%= radioWithout.ClientID%>").val();
            type_value = linkto;
        }




        function getMonth(month) {

            $.ajax({
                type: "POST",
                url: "../BOA/getData.asmx/getCutoffMonth",
                //Pass the "Count" parameter, via JSON object.
                data: "{YearString:'" + month + "'}",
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
            $("#<%=ddmonth.ClientID%>").html(table);
        }

        function FilterListProductOrder() {
            var YearValue = $("#<%=ddYear.ClientID%>").val();
            var MonthValue = $("#<%=ddmonth.ClientID%>").val();
            var generation = $("#<%=ddgeneration.ClientID%>").val();
            $('#progressdiv').html('<img src="../img/progress_loadings.GIF" />');
            setTimeout(function FilterListProductOrder() { GetTeamStatus(ADID, type_value, generation, MonthValue) }, 100);
        }
        function Reset() {
            window.location.assign("TeamIncomeDetails.aspx");
        }
        function callPrint() {
            w = window.open("printwelcome.htm?name=Team Status", "", "location=0,status=1,scrollbars=1,width=1000,height=650");
            w.moveTo(0, 0);
        }



        //_______________________________________________ Print _________________________________________

        function callPrint() {
            w = window.open("printwelcome.htm?name=E-pin List", "", "location=0,status=1,scrollbars=1,width=1300,height=650");
            w.moveTo(0, 0);
        }

        //________________________________________________Cancel   _________________________________
    </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">
        <div class="app-content content">
            <div class="content-wrapper">
                <div class="content-header row">
                    <div class="content-header-left col-md-6 col-12 mb-2 breadcrumb-new">
                        <div class="row breadcrumbs-top d-inline-block">
                            <div class="breadcrumb-wrapper col-12">
                                <ol class="breadcrumb">
                                    <li class="breadcrumb-item"><a href="#">KYC Manager</a> </li>
                                    <li class="breadcrumb-item active">List kycvoucher </li>
                                </ol>
                            </div>
                        </div>
                    </div>
                </div>
                <div class="content-header row"></div>
                <div class="content-body">
                    <!-- eCommerce statistic -->
                    <!-- Basic Horizontal Timeline -->
                    <div class="row match-height">
                        <div class="col-xl-12 col-lg-12">
                            <div class="card">
                                <div class="card-header">
                                    <h4 class="card-title"><i class="ft-filter"></i> Filter</h4>
                                    <a class="heading-elements-toggle"><i class="la la-ellipsis-v font-medium-3"></i></a>
                                    <div class="heading-elements">
                                        <ul class="list-inline mb-0">
                                            <li><a data-action="collapse"><i class="ft-minus"></i></a></li>
                                            <li><a data-action="reload"><i class="ft-rotate-cw"></i></a></li>
                                            <li><a data-action="expand"><i class="ft-maximize"></i></a></li>
                                            <li><a data-action="close"><i class="ft-x"></i></a></li>
                                        </ul>
                                    </div>
                                </div>
                                <div class="card-content collpase show">
                                    <div class="card-body card-bodyother">
                                        <form class="form">
                                            <div class="form-body">
                                                <div class="row">
                                                    <div class="col-sm-2">
                                                        <div class="form-group mb-2">
                                                            <label>Year</label>
                                                            <select data-placeholder="-- Year --" id="ddYear" class="form-control"
                                                                runat="server" onchange="getMonth(this.value);">
                                                            </select>

                                                        </div>
                                                    </div>
                                                    <div class="col-sm-3">

                                                        <div class="form-group mb-2">
                                                            <label for="donationinput1">Month</label>
                                                            <select data-placeholder="-- Month --" id="ddmonth" class="form-control"
                                                                runat="server">
                                                            </select>
                                                        </div>
                                                    </div>
                                                    <div class="col-sm-3"  style="display: none;">
                                                    <div class="form-group mb-2">
                                                        <div class="form-group">
                                                            <select data-placeholder="-- direct --" id="Select1" class="form-control"
                                                                runat="server">
                                                            </select>
                                                        </div>
                                                        </div>
                                                    </div>
                                                     <div class="col-sm-3">
                                                    <div class="form-group mb-2">
                                                        <label>Level Depth</label>
                                                        <div class="form-group">
                                                            <select id="ddgeneration" class="form-control" runat="server">
                                                            </select>
                                                        </div>
                                                    </div>
                                                         </div>
                                                    <div class="col-sm-4">

                                                <div class="form-group mb-2">
                                                    <div class="input-group">
                                                    <label class="w-100 mb-0">&nbsp; &nbsp; <br/> &nbsp; &nbsp; </label>
                                                        <div class="d-inline-block custom-control custom-radio mr-1">
                                                           <input runat="server" class="custom-control-input" checked id="radioWithout" type="radio" name="optionsRadios1" onclick="NOBILL();" value="noincome"/>
                                                            <label class="custom-control-label" for="ctl00_ContentPlaceHolder1_radioWithout">  Without Incentive </label>
                                                        </div>
                                                        <div class="d-inline-block custom-control custom-radio mr-1">
                                                            <input runat="server" class="custom-control-input" id="radioAtleast" type="radio" name="optionsRadios1" onclick="ONEBILL();" value="income" />
                                                                 
                                                               <label class="custom-control-label" for="ctl00_ContentPlaceHolder1_radioAtleast"> With Incentive</label>
                                                        </div>

                                                    </div>
                                                    


                                                </div>
                                            </div>
                                                </div>
                                            </div>
                                            

                                            <div id="progressdiv" style="text-align: center"></div>
                                            <div class="form-actions center">
                                                <button type="button" class="btn btn-success btn-min-width box-shadow-2 mr-1 mb-1" data-original-title="" title="" onclick="return FilterListProductOrder();">
                                                    <i class="la la-check"></i>&nbsp; Apply Filter</button>
                                                <button type="button" class="btn btn-danger btn-min-width box-shadow-2 mr-1 mb-1" data-original-title="" title="" onclick="return Reset();">
                                                    <i class="la la-refresh"></i>&nbsp; Reset</button>
                                            </div>
                                        </form>
                                    </div>
                                </div>
                            </div>
                        </div>
                        <div class="col-md-12 order-md-1">
                            <div class="card">
                                <div class="card-head">
                                    <div class="card-header">
                                        <h4 class="card-title"><i class="ft-file-text"></i> Team Status</h4>
                                        <a class="heading-elements-toggle"><i class="la la-ellipsis-v font-medium-3"></i></a>
                                        <div class="heading-elements">
                                            <ul class="list-inline mb-0">
                                                <li><a data-action="collapse"><i class="ft-minus"></i></a></li>
                                                <li><a data-action="reload"><i class="ft-rotate-cw"></i></a></li>
                                                <li><a data-action="expand"><i class="ft-maximize"></i></a></li>
                                                <li><a data-action="download" onclick="tableToExcel('example', 'KYC-PIN List' , 'ALL LIST of KYC-PIN List ');"><i class="ft-download-cloud"></i></a></li>
                            <li><a data-action="printer" onclick="return callPrint();"><i class="ft-printer"></i></a></li>
                                                <li><a data-action="close"><i class="ft-x"></i></a></li>
                                            </ul>
                                        </div>
                                    </div>
                                </div>
                                <div class="card-content">
                                    <div class="card-body card-bodyother">
                                        <!-- Invoices List table -->
                                        <div class="table-responsive">
                                            <div class="widget-body" id="printT">
                                            <table class="table table-bordered table-hover" id="example" style="overflow-y: scroll;">
                                                <thead>
                                                    <tr style="background-color: #F0F0F0">
                                                        <th>#
                                                        </th>
                                                        <th>Line
                                                        </th>
                                                        <th>User ID
                                                        </th>
                                                        <th>Name
                                                        </th>
                                                        <th>Sponsor Name
                                                        </th>
                                                        <th>Income
                                                        </th>
                                                    </tr>
                                                </thead>
                                                <tbody id="repMsg">
                                                </tbody>
                                            </table>
                                            </div>
                                        </div>
                                        <!--/ Invoices table -->
                                    </div>
                                </div>

                            </div>
                        </div>
                        <!--/ Basic Horizontal Timeline -->

                    </div>
                </div>
            </div>
        </div>
        <!-- ////////////////////////////////////////////////////////////////////////////-->
    </asp:Content>
