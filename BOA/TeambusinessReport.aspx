<%@ Page Title="" Language="C#" MasterPageFile="~/BOA/AdminMaster.master" AutoEventWireup="true" CodeFile="TeambusinessReport.aspx.cs" Inherits="BOA_TeambusinessReport" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server">

     <link href="https://fonts.googleapis.com/css?family=Open+Sans:300,300i,400,400i,600,600i,700,700i%7CQuicksand:300,400,500,700" rel="stylesheet" />
    <!-- BEGIN VENDOR CSS-->
    <link rel="stylesheet" type="text/css" href="../BOM/d_newcss/css/vendors.css" />
    <link rel="stylesheet" type="text/css" href="../BOM/d_newcss/vendors/css/weather-icons/climacons.min.css" />
    <link rel="stylesheet" type="text/css" href="../BOM/d_newcss/fonts/meteocons/style.css" />
    <link rel="stylesheet" type="text/css" href="../BOM/d_newcss/fonts/font/css/all.css" />
    <link rel="stylesheet" type="text/css" href="../BOM/d_newcss/vendors/css/charts/morris.css" />
    <link rel="stylesheet" type="text/css" href="../BOM/d_newcss/vendors/css/charts/chartist.css" />
    <link rel="stylesheet" type="text/css" href="../BOM/d_newcss/vendors/css/charts/chartist-plugin-tooltip.css" />
    <!-- END VENDOR CSS-->
    <!-- BEGIN MODERN CSS-->
    <link rel="stylesheet" type="text/css" href="../BOM/d_newcss/css/app.css" />
    <!-- END MODERN CSS-->
    <!-- BEGIN Page Level CSS-->
    <link rel="stylesheet" type="text/css" href="../BOM/d_newcss/css/core/menu/menu-types/vertical-menu-modern.css" />
    <link rel="stylesheet" type="text/css" href="../BOM/d_newcss/css/core/colors/palette-gradient.css" />
    <link rel="stylesheet" type="text/css" href="../BOM/d_newcss/fonts/simple-line-icons/style.css" />
    <link rel="stylesheet" type="text/css" href="../BOM/d_newcss/fonts/line-awesome/css/line-awesome.css" />
    <link rel="stylesheet" type="text/css" href="../BOM/d_newcss/css/core/colors/palette-gradient.css" />
    <link rel="stylesheet" type="text/css" href="../BOM/d_newcss/css/pages/timeline.css" />
    <link rel="stylesheet" type="text/css" href="../BOM/d_newcss/css/pages/dashboard-ecommerce.css" />
    <!-- END Page Level CSS-->
    <!-- BEGIN Custom CSS-->
    <link rel="stylesheet" type="text/css" href="../BOM/d_newcss/css/style.css" />
    <!-- END Custom CSS-->
    <!----JQUERY------->
    <script src="../js/jquery-1.8.2.min.js"></script>
    <script src="https://cdn.jsdelivr.net/clipboard.js/1.5.3/clipboard.min.js"></script>

    <script type="text/javascript">
        var type_value = 0;
        var ADID = '<%= Session["MaxReg"] %>';
        var type = '0';
        var type_value = "ALL";
        var maxpayid = '0';
        jQuery(document).ready(function () {
            var orderno = getUrlVars()["id"];
            if (orderno == undefined) {
                getYearMonth('0');
                getBind('0');
                getMonth('0');
                getGenerationLine('0');
                getPendingdispatch(ADID, '1', '0', '', maxpayid, '0', '', 'ALL', '');

            }
        });
        function getPendingdispatch(loginid, type, ID, YearValue, MonthValue, generation, cardno, type_value, order) {
            $.ajax({
                type: "POST",
                url: "../BOA/getData.asmx/GetteamBusiness",
                data: "{regno:'" + ADID + "',type:'" + type + "',ID:'" + ID + "',YearValue:'" + YearValue + "',MonthValue:'" + MonthValue + "',generation:'" + generation + "', cardno:'" + cardno + "', typelist:'" + type_value + "', orderno:'" + order + "'}",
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
                    row = '<tr style="color:green;">';
                    row += '<td>' + (iCount + 1) + '</td>';
                    row += '<td> ' + jsonData[iCount].Icon + '</td>';
                    row += '<td class="hidden-phone">' + jsonData[iCount].Username + '</td>';
                    row += '<td> ' + jsonData[iCount].gp3 + '</td>';
                    row += '<td><a target="_blank" href="PrintProductInvoice.aspx?id=' + jsonData[iCount].changestatus + '&n=I">' + jsonData[iCount].Invoice + '</a></td>';
                    row += '<td class="hidden-phone">' + jsonData[iCount].orderdate + '</td>';
                    row += '<td class="hidden-phone">' + jsonData[iCount].GBP + '</td>';
                    row += '<td class="hidden-phone">' + jsonData[iCount].CashBack + '</td>';
                    row += '</tr>';
                }
                else {
                    row = '<tr>';
                    row += '<td>' + (iCount + 1) + '</td>';
                    row += '<td> ' + jsonData[iCount].Icon + '</td>';
                    row += '<td class="hidden-phone">' + jsonData[iCount].Username + '</td>';

                    row += '<td> ' + jsonData[iCount].gp3 + '</td>';
                    row += '<td><a target="_blank" href="PrintProductInvoice.aspx?id=' + jsonData[iCount].changestatus + '&n=I">' + jsonData[iCount].Invoice + '</a></td>';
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
            maxpayid = parseInt(jsonData.length) + 1
            table += '<option value=' + maxpayid + '>Current Month</option>';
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
            var cardno = $("#<%=txtorderno.ClientID%>").val();
            var ID = $("#<%=Select3.ClientID%>").val();

            var order = $('#ctl00_ContentPlaceHolder1_Text1').val();

            var type = '1';
            var typeval = '1';
            var generation = $("#<%=Select1.ClientID%>").val();
            $('#progressdiv').html('<img src="../img/progress_loadings.GIF" />');
            setTimeout(function FilterListProductOrder() { getPendingdispatch(ADID, type, ID, YearValue, MonthValue, generation, cardno, type_value, order) }, 100);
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


        function ONEBILL() {
            var free_v = $("#<%= radioAtleast.ClientID%>").val();
            type_value = free_v;

        }
        function NOBILL() {
            var linkto = $("#<%= radioWithout.ClientID%>").val();
            type_value = linkto;
        }
        function Reset() {
            window.location.assign("TeambusinessReport.aspx");
        }
        function callPrint() {
            w = window.open("printwelcome.htm?name=Team Business", "", "location=0,status=1,scrollbars=1,width=1000,height=650");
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

    <div class="main-content">
    <div class="app-content content">
        <div class="content-wrapper" style="padding: 0rem;">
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
                                <h4 class="card-title" id="hidden-label-square-controls"><i class="ft-filter"></i> Filter</h4>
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

                                                <div class="col-sm-6">
                                                    <div class="form-group mb-2">

                                                        <div class="form-group">
                                                            <label>Name</label>
                                                            <select data-placeholder="" id="Select3" class="form-control" runat="server">
                                                            </select>
                                                        </div>
                                                    </div>
                                                </div>



                                                <div class="col-sm-6">
                                                    <div class="form-group mb-2">



                                                        <label>Year</label>
                                                        <select data-placeholder="-- Year --" id="ddYear" class="form-control" runat="server" onchange="getMonth(this.value);">
                                                        </select>

                                                    </div>
                                                </div>
                                                <div class="col-sm-6">
                                                    <div class="form-group mb-2">

                                                        <label for="donationinput1">Month</label>
                                                        <select data-placeholder="--Cutoff Month --" id="ddmonth" class="form-control" runat="server">
                                                        </select>


                                                    </div>
                                                </div>
                                                <div class="col-sm-6" style="display: none;">


                                                    <div class="form-group col-2 mb-2">
                                                        <div class="form-group">
                                                            <label>Year</label>
                                                            <select data-placeholder="-- direct --" id="Select1" class="form-control" runat="server">
                                                            </select>
                                                        </div>
                                                    </div>

                                                </div>
                                                <div class="col-sm-6">
                                                    <div class="form-group mb-2">
                                                        <label>Order No</label>
                                                        <input class="form-control" type="text" id="Text1" runat="server" placeholder="Order No" />



                                                    </div>
                                                </div>
                                                <div class="col-sm-6">
                                                    <div class="form-group mb-2">
                                                        <label>User Name</label>
                                                        <input class="form-control" type="text" id="txtorderno" runat="server" placeholder="User Name" />
                                                    </div>
                                                </div>

                                           

                                           
                                            <div class="col-sm-4">

                                                <div class="form-group mb-2" style="margin-top: 23px;">
                                                    
                                                    <div class="d-inline-block custom-control custom-radio mr-1 mt-1">
                                                        <input runat="server" checked id="radioAtleast" type="radio" class="custom-control-input" name="optionsRadios1" onclick="ONEBILL();" value="ONEBILL" />
                                                        <label class="custom-control-label" for="ctl00_ContentPlaceHolder1_radioAtleast">Atleast one purchase</label>
                                                    </div>
                                                    <div class="d-inline-block custom-control custom-radio mr-1  mt-1">
                                                        <input runat="server" id="radioWithout" class="custom-control-input" type="radio" name="optionsRadios1" onclick="NOBILL();" value="All" />
                                                        <label class="custom-control-label" for="ctl00_ContentPlaceHolder1_radioWithout">All purchases</label>
                                                    </div>
                                                </div>
                                            </div>

                                             <div class="col-sm-4" style="margin-left: 29rem;">
                                                <button type="button" class="btn btn-success btn-min-width box-shadow-2 mr-1 mb-1" data-original-title="" title="" onclick="return FilterListProductOrder();">
                                                    <i class="icon-magnifier"></i> Apply Filter</button>
                                                <button type="button" class="btn btn-danger btn-min-width box-shadow-2 mr-1 mb-1" data-original-title="" title="" onclick="return Reset();">
                                                    <i class="icon-refresh"></i> Reset</button>
                                            </div>
                                             </div>

                                            <div style="text-align: center" id="progressdiv">
                                            </div>
                                           
                                        </div>
                                </div>

                                </form>
                            </div>
                        </div>
                    </div>
                </div>


                <div class="row match-height">
                <div class="col-md-12 order-md-1">
                    <div class="card">
                        <div class="card-head">
                            <div class="card-header">
                                <h4 class="card-title"><i class="ft-file-text"></i> Team Business</h4>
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
                                    <table class="table table-bordered table-hover" id="example">
                                        <thead>
                                            <tr style="background-color: #F0F0F0">
                                                <th>#
                                                </th>
                                                <th>Name
                                                </th>
                                                <th>User Name
                                                </th>
                                                <th>Order No.
                                                </th>
                                                <th>INV No.
                                                </th>
                                                <th>INV Date
                                                </th>
                                                <th>Amount
                                                </th>
                                                <th class="hidden-phone">PV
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
                    </div>
                <!--/ Basic Horizontal Timeline -->

            </div>
        </div>
    </div>
    </div>
    <!-- ////////////////////////////////////////////////////////////////////////////-->

</asp:Content>
<%--<asp:Content ID="Content3" ContentPlaceHolderID="ContentPlaceHolder2" runat="Server">
</asp:Content>--%>

