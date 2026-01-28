<%@ Page Title="" Language="C#" MasterPageFile="~/BOA/AdminMaster.master" AutoEventWireup="true" CodeFile="TeamList.aspx.cs" Inherits="BOA_Teamlist" %>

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
        var type_value = "ALLC";
        var ADID = '<%= Session["MaxReg"] %>';
        var MonthValue = "0";
        var maxpayid = '0';
        var orderno = '';
        var ddline = '';
        var checkqd = 0;
        var side = '';
        var type = 'T';
        var side = '';
        var check = '';
        var pay = '';
        var dt = new Date();
        var dd = dt.getDate();
        var mm = dt.getMonth() + 1;
        var yyyy = dt.getFullYear();
        var dated = dd + "/" + mm + "/" + yyyy

        var reg = '<%= Session["MaxReg"] %>';
        jQuery(document).ready(function () {
            $('#spdirector').hide();
            $('#chkspan').hide();
            side = getUrlVars()["Side"];
            check = getUrlVars()["Side"];
            reg = getUrlVars()["ID"];
            type = getUrlVars()["Type"];
            pay = getUrlVars()["Pay"];

            getYearMonth('0');

            $("#<%=ddmonth.ClientID%>").html('<option  value="-1" >--Cutoff-Month--</option>');
            // getMonth('0');
            Group();
            if (reg == undefined) {
                reg = '<%= Session["MaxReg"] %>';
            }
            if (side == undefined) {
                side = '';
            }
            if (type == undefined) {
                type = 'T';
            }



            var uri = window.location.toString();
            if (uri.indexOf("?") > 0) {
                var clean_uri = uri.substring(0, uri.indexOf("?"));
                window.history.replaceState({}, document.title, clean_uri);
            }
        });

        function Group() {

            var RechargeCtr = 0;
            var table = ' ';

            //table += '<option value=L > Group A</option>';
            //table += '<option value=R > Group B</option>';
            table += '<option value=L > Leg Left</option>';
            table += '<option value=R > Leg Right</option>';
            $("#<%=Select2.ClientID%>").html(table);
        }
        function getPendingdispatch(regno, dateYear, dateMonth, desig, qd) {
            $.ajax({
                type: "POST",
                url: "../BOA/getData.asmx/GetTeamListGeneration",
                data: "{regno:'" + regno + "',DateYear:'" + dateYear + "',Payid:'" + dateMonth + "' , side:'" + side + "', desig:'" + desig + "', qd:'" + qd + "', type:'" + type + "'}",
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


            $('#Example').dataTable().fnDestroy();
            for (var iCount = 0; iCount < jsonData.length; iCount++) {

                var row = '<tr>';
                row += '<td>' + (iCount + 1) + '</td>';
                row += '<td class="hidden-phone">' + jsonData[iCount].Username + '</td>';
                row += '<td class="hidden-phone">' + jsonData[iCount].name + '</td>';
                row += '<td> ' + jsonData[iCount].ocity + '</td>';
                row += '<td> ' + jsonData[iCount].changestatus + '</td>';
                row += '<td> ' + jsonData[iCount].kitcode + '</td>';
                row += '<td> ' + jsonData[iCount].Directmem + '</td>';
                row += '<td>' + jsonData[iCount].parentid + '</td>';
                row += '<td>' + jsonData[iCount].DOA + '</td>';
                row += '<td  >' + jsonData[iCount].DOC + '</td>';
                row += '<td> ' + parseFloat(jsonData[iCount].ActBv).toFixed(2) + '</td>';
                row += '<td> ' + parseFloat(jsonData[iCount].Repbv).toFixed(2) + '</td>';

                row += '</tr>';
                table += row;

            }
            $('#repMsg').html(table);
            $('#progressdiv').html("");
            $('#Example').dataTable().val(table);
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
            if (check != undefined) {
                $("#<%=ddYear.ClientID%>").val(yyyy);

                getMonth(yyyy);

            }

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
            var table = '<option  value="-1" >--Designation--</option>';
            var jsonData = msg.d;
            for (var iCount = 0; iCount < jsonData.length; iCount++) {
                table += '<option value=' + jsonData[iCount].gbp + '>' + jsonData[iCount].randomid + '</option>';
            }
            $("#<%=Select2.ClientID%>").html(table);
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

            var table = '<option  value="-1" >--Cutoff--</option>';
            var jsonData = msg.d;
            for (var iCount = 0; iCount < jsonData.length; iCount++) {
                table += '<option value=' + jsonData[iCount].MonthID + '>' + jsonData[iCount].Year + '</option>';
            }
            maxpayid = parseInt(jsonData.length) + 1
            table += '<option value=' + maxpayid + '>Current Payout</option>';
            $("#<%=ddmonth.ClientID%>").html(table);

            if (check != undefined && type == 'A') {
                if (pay != 'current') {
                    maxpayid = '-1';

                }
                type_value = 'ALL';
                $("#<%=ddmonth.ClientID%>").val(maxpayid);
                var payid = $("#<%=ddmonth.ClientID%>").val();

                var year = $('ctl00_ContentPlaceHolder1_ddYear').val();
                $('#progressdiv').html('<img src="../img/progress_loadings.GIF" />');
                setTimeout(function FilterListProductOrder() {
                    getPendingdispatch(reg, year, payid, '0', '0')
                }, 100);
            }
            else {

            }
        }


        function ONEBILL() {
            var free_v = $("#<%= radioAtleast.ClientID%>").val();
            type_value = free_v;

        }
        function NOBILL() {
            var linkto = $("#<%= radioWithout.ClientID%>").val();
            type_value = linkto;
        }
        function ALL() {
            var linkto1 = $("#<%= radioAll.ClientID%>").val();
            type_value = linkto1;
        }

        function ALLM() {
            var linkto1 = $("#<%= Rdall.ClientID%>").val();
            type_value = linkto1;

        }


        function FilterListProductOrder() {
            var YearValue = $("#<%=ddYear.ClientID%>").val();
            MonthValue = $("#<%=ddmonth.ClientID%>").val();
            if (MonthValue == null) {
                MonthValue = "0";
            }
            //            if (YearValue == "-1" || YearValue == "0") {
            //                $('html, body').animate({ scrollTop: 0 }, '0.2');
            //                $('#errorDiv').show();
            //                $('#errorDiv').removeClass().addClass('alert alert-error');
            //                $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Error , </strong>Please select Year !!");
            //                return;
            //            }
            //            else {
            //                $('#errorDiv').hide();
            //            }
            if (YearValue != "-1") {
                if (MonthValue == "-1" || MonthValue == "0") {
                    $('html, body').animate({ scrollTop: 0 }, '0.2');
                    $('#errorDiv').show();
                    $('#errorDiv').removeClass().addClass('alert alert-error');
                    $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Error , </strong>Please select Cutoff-Month !!");
                    return;
                }
                else {
                    $('#errorDiv').hide();
                }
            }
            var generation = 0;
            var desig = $('#ctl00_ContentPlaceHolder1_Select2').val();


            //            if (type_value == 'ALL') {
            //                if ( (desig == "-1" || desig == "0") && (YearValue == "-1" || YearValue == "0")) {
            //                    $('html, body').animate({ scrollTop: 0 }, '0.2');
            //                    $('#errorDiv').show();
            //                    $('#errorDiv').removeClass().addClass('alert alert-error');
            //                    $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Error , </strong>Please select Direct Line or  Level Depth or Designation !!");
            //                    return;
            //                }

            //            }

            $('#progressdiv').html('<img src="../img/progress_loadings.GIF" />');
            setTimeout(function FilterListProductOrder() { getPendingdispatch(ADID, YearValue, MonthValue, desig, checkqd) }, 100);
        }
        function callPrint() {
            w = window.open("printwelcome.htm?name=Team List", "", "location=0,status=1,scrollbars=1,width=1000,height=650");
            w.moveTo(0, 0);
        }

        function checkQD() {
            checkqd = $("input[type='checkbox'].messageCheckbox1:checked").val() ? 1 : 0;




        }

        function checkQDirector() {
            var desig = $('#ctl00_ContentPlaceHolder1_Select2').val();
            if (desig >= 7) {
                $('#spdirector').show();
                $('#chkspan').show();
                checkqd = 0;


            }
            else {
                checkqd = 0;

                $('#spdirector').hide();
                $('#chkspan').hide();
                $('#uniform-Checkbox1').removeClass("focus");
                $("#Checkbox1").parent("span").removeClass();
                $("#Checkbox1").removeAttr('checked')
                $('#uniform-ctl00_ContentPlaceHolder1_radio1').removeClass("focus");
                $("#ctl00_ContentPlaceHolder1_radio1").parent("span").removeClass();
                $("#ctl00_ContentPlaceHolder1_radio1").removeAttr('checked')
            }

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
        <div class="content-wrapper">
            <div class="content-header row">
                <div class="content-header-left col-md-6 col-12 mb-2 breadcrumb-new">
                   <h3 class="content-header-title mb-0 d-inline-block">Team List </h3>
                    <div class="row breadcrumbs-top d-inline-block">
                        <div class="breadcrumb-wrapper col-12">
                            <ol class="breadcrumb">
                                <li class="breadcrumb-item"><a href="#"> Network Manager</a> </li>
                                <li class="breadcrumb-item active">Team List </li>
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
                                            <div class="col-sm-12">
                                            <div class="row">
                                                

                                                    <div class="col-sm-3">
                                                    <div class="form-group mb-2">
                                                    <label>Year</label>
                                                    <select data-placeholder="-- Year --" id="ddYear" class="form-control" runat="server" onchange="getMonth(this.value);">
                                                    </select>
                                                      </div>
                                                        </div>

                                                    <div class="col-sm-3">
                                                    <div class="form-group mb-2">
                                                    <label>Cutt Off Month</label>
                                                        <select data-placeholder="-- Cut-off --" id="ddmonth" class="form-control" runat="server"></select>
                                                    </div>
                                                        </div>


                                                    <div class="col-sm-3">
                                                    <div class="form-group mb-2">
                                                                <label>Group</label>
                                                                <select data-placeholder="-- direct --" id="Select2" onclick="checkQDirector();" class="form-control" runat="server">
                                                                </select>
                                                        <span style="display: none" id="chkspan">
                                                                    <input type="checkbox" class="messageCheckbox1" onclick="checkQD();" name="RMQ" id="RMQ" value="2">
                                                                </span>

                                                                <span id="spdirector">Qualified Director</span>


                                                            </div>
    </div>



                                                    <div class="span12" style="margin-left: 0px; display: none">
                                                            <div class="form-group">
                                                                <label class="control-label span2">
                                                                    Status
                                                                </label>
                                                                <div class="controls">
                                                                    <label class="radio">
                                                                        <div class="radio" id="Div1">
                                                                            <span class="checked">
                                                                                <input runat="server" id="radioAtleast" type="radio" name="optionsRadios1" onclick="ONEBILL();"
                                                                                    value="ONEBILL" style="opacity: 0;" />
                                                                            </span>
                                                                        </div>
                                                                        Atleast one purchase
                                                                    </label>
                                                                    <label class="radio">
                                                                        <div class="radio" id="Div2">
                                                                            <span class="checked">
                                                                                <input runat="server" id="radioWithout" type="radio" name="optionsRadios1" onclick="NOBILL();"
                                                                                    value="NOBILL" style="opacity: 0;" />
                                                                            </span>
                                                                        </div>
                                                                        No purchases
                                                                    </label>
                                                                    <label class="radio">
                                                                        <div class="radio" id="Div3">
                                                                            <span class="checked">
                                                                                <input runat="server" checked id="radioAll" type="radio" name="optionsRadios1" onclick="ALL();"
                                                                                    value="ALLC" style="opacity: 0;" />
                                                                            </span>
                                                                        </div>
                                                                        Selected Month Joining
                                                                    </label>
                                                                    <label class="radio">
                                                                        <div class="radio" id="Div4">
                                                                            <span class="checked">
                                                                                <input runat="server" id="Rdall" type="radio" name="optionsRadios1" onclick="ALLM();" value="ALL" style="opacity: 0;" />
                                                                            </span>
                                                                        </div>
                                                                        All
                                                                    </label>
                                                                </div>
                                                            </div>
                                                        </div>
                                                    


                                                    <div style="text-align: center" id="progressdiv" class="span6"></div>
                                                        <div class="col-sm-3 p-0">
                                                            <label class="w-100"> &nbsp; &nbsp; &nbsp; &nbsp; </label>
                                                        <button type="button" class="btn btn-success box-shadow-2 mr-1 mb-1" data-original-title="" title="" onclick="return FilterListProductOrder();">
                                                            <i class="la la-check"></i> Apply Filter</button>
                                                        <button type="button" class="btn btn-danger box-shadow-2 mr-1 mb-1" data-original-title="" title="" onclick="return Reset();">
                                                            <i class="icon-refresh"></i>Reset</button>
                                                    </div>



                                                    </div>
                                                    
                                                </div>
                                            </div>


                                        </div>
                        </div>
                    </div>
                </div>
                <div class="col-md-12 order-md-1">
                    <div class="card">
                        <div class="card-head">
                            <div class="card-header">
                                <h4 class="card-title"><i class="ft-file-text"></i> Team List</h4>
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
                                                    <th>
                                                        #
                                                    </th>
                                                     
                                                   
                                                    <th>
                                                        User Name
                                                    </th>
                                                    <th>
                                                        Name
                                                    </th>
                                                    <th>
                                                        City
                                                    </th>
                                                    <th>
                                                        Rank
                                                    </th>
                                                     <th>
                                                      Member Ship
                                                    </th>
                                                     <th class="hidden-phone">
                                                         Direct Members
                                                    </th>
                                                    <th class="hidden-phone">
                                                       Parentid/Side
                                                    </th>
                                                    <th class="hidden-phone">
                                                      DOJ
                                                    </th>
                                                    <th class="hidden-phone">
                                                       DOA
                                                    </th>
                                                    <th class="hidden-phone">
                                                       Activation PV
                                                    </th>
                                                    <th class="hidden-phone">
                                                       Repurchase PV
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
    </div></div></div>
    <!-- ////////////////////////////////////////////////////////////////////////////-->
</asp:Content>
<%--<asp:Content ID="Content3" ContentPlaceHolderID="ContentPlaceHolder2" runat="Server">
</asp:Content>--%>

