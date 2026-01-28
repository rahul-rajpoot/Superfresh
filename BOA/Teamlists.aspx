<%@ Page Title="" Language="C#" MasterPageFile="~/BOA/AdminMaster.master" AutoEventWireup="true" CodeFile="Teamlists.aspx.cs" Inherits="BOA_Teamlists" %>

<%@ Register Src="~/BOM/UserControl/DistributorDetails.ascx" TagPrefix="UserControl" TagName="Distributor" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server">

    <link href="d_newdhr/css/main.css" rel="stylesheet" />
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

            table += '<option value=L >Left</option>';
            table += '<option value=R >Right</option>';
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

            var table = '<option  value="-1" >--Cutoff-Month--</option>';
            var jsonData = msg.d;
            for (var iCount = 0; iCount < jsonData.length; iCount++) {
                table += '<option value=' + jsonData[iCount].MonthID + '>' + jsonData[iCount].Year + '</option>';
            }
            maxpayid = parseInt(jsonData.length) + 1
            table += '<option value=' + maxpayid + '>Current Month</option>';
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
            $('#errorDiv').hide();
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

                    <div class="row">
                        <div class="col-md-12">
                            <h3 class="page-title">Team List <small>View your Team List.</small>
                            </h3>
                            <ul class="breadcrumb">
                                <li><a href="Default.aspx"><i class="icon-home"></i></a><span class="divider">&nbsp;</span><a
                                    href="javascript:;">Network Manager </a><span class="divider">&nbsp;</span><a
                                        href="teamlist.aspx">Team List</a><span class="divider-last">&nbsp;</span></li>
                                <li class="pull-right search-wrap">
                                    <form class="hidden-phone" action="MemberSearch.aspx" method="get">
                                        <div class="search-input-area">
                                            <input id="Quick_member_Serch" class="search-query form-control" type="text" placeholder="Quick Customer Search">
                                            <i class="icon-search" id="btn_QuickMemberSearch"></i>
                                        </div>
                                    </form>
                                </li>
                            </ul>
                            <!-- END PAGE TITLE & BREADCRUMB-->
                        </div>
                    </div></div>
                    <div id="errorDiv">
                    </div>
                    <!-- end:breadcrumb -->
          
			<div class="inbox-sec">
				<div class="row">
                    <div class="col-sm-12">
						<div class="inbox-lists">
                        <div class="inbox-action mainheading">
                            <h4><i class="fa fa-filter"></i> Filter
                                        </h4>
                                        <span class="tools"><a href="javascript:;" class="icon-chevron-down"></a>
                                            <!--<a href="javascript:;" class="icon-remove"></a>-->
                                        </span>
                                    </div>
                                    <div class="mesages-lists">
                                        <div class="col-md-12">
                                            			<div class="row">
                                            <div class="col-md-6">
                                                        <div id="div_border" class="sf_columns">
                                                            <div class="form-group">
                                                            <label>First Name</label>
                                                            <input name="ctl00$ContentPlaceHolder1$txtfname" type="text" id="ctl00_ContentPlaceHolder1_txtfname" class="form-control" onkeyup="fnameValidate();" data-placement="right" data-original-title="Enter First Name">
                                                            <span id="span_id_fname" data-original-title="please write a valid First Name"></span>
                                                        </div></div>
                                                    </div>

                                           <div class="col-md-6">
                                                <div class="form-group">
                                                    <label class="control-label ">
                                                        Select Year
                                                    </label>
                                                    <div class="controls">
                                                        <select data-placeholder="-- Year --" id="ddYear" class="form-control"
                                                            runat="server" onchange="getMonth(this.value);">
                                                        </select>
                                                    </div>
                                                </div>
                                            </div>

                                                            </div>
                                           <div class="row">
                                            <div class="col-md-6">
                                                <label class="control-label ">
                                                    Select Cut-off
                                                </label>
                                                <div class="form-group">
                                                    <select data-placeholder="-- Cut-off --" id="ddmonth" class="form-control "
                                                        runat="server">
                                                    </select>
                                                </div>
                                            </div>
                                     
                                            <div class="col-md-6">
                                                <div class="form-group">
                                                    <label class="control-label col-md-6">
                                                        Group
                                                    </label>
                                                    <select data-placeholder="-- direct --" id="Select2" onclick="checkQDirector();" class="form-control " runat="server">
                                                    </select><span style="display: none" id="chkspan">
                                                        <input type="checkbox" class="messageCheckbox1" onclick="checkQD();" name="RMQ" id="RMQ" value="2">
                                                    </span>

                                                    <span id="spdirector">Qualified Director</span>
                                                </div>
                                            </div>
                                               </div>
                                                        <div class="row">
                                            <div class="col-md-6">
                                                <div class="form-group">
                                              
                                        
                                        


                                        
                                        <div id="progressdiv" class="col-md-12" style="margin-left: 0px; text-align: center">
                                        </div>  </div>
                                            </div></div>
                                        <div class="col-md-12" style="margin-left: 0px; text-align: center">
                                            <button type="button" class="btn btn-danger" data-original-title="" title="" onclick="return FilterListProductOrder();">
                                                Apply Filter</button><br />
                                        </div> <br clear="all" /> <br clear="all" />
                                      </div>
                                    </div> <br clear="all" /> <br clear="all" />
                                </div> 
                    
                            </div></div> </div>    

           
            <div class="col-md-12" style="margin-left: 0px; display: none">
                                            <div class="col-md-12">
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
                                        </div>
                            <UserControl:Distributor ID="Distributor1" runat="server" />
              
			<div class="inbox-sec">
				<div class="row">
                    <div class="col-sm-12">
						<div class="inbox-lists">
                        <div class="inbox-action mainheading">
                            <h4><i class="fa fa-list"></i> Team List
                                                </h4>
                                                <span class="tools"><a href="javascript:;" onclick="tableToExcel('Example', 'Teamlist' , ' Team List')" class="icon-download-alt element" data-original-title="Download" data-toggle="tooltip" data-placement="top"></a><a href="javascript:;" class="icon-print element" data-original-title="Print"
                                                    onclick="callPrint();" data-toggle="tooltip" data-placement="top"></a><a href="javascript:;"
                                                        class="icon-chevron-down"></a>
                                                    <!--<a href="javascript:;" class="icon-remove"></a>-->
                                                </span>
                                            </div>
                                            <div class="mesages-lists" id="printT">
                                                <table class="table table-bordered table-hover" id="Example">
                                                    <thead>
                                                        <tr style="background-color: #F0F0F0">
                                                            <th>#
                                                            </th>

                                                            <th>User Name
                                                            </th>
                                                            <th>Name
                                                            </th>
                                                            <th>City
                                                            </th>
                                                            <th>Rank
                                                            </th>
                                                            <th>Member Ship
                                                            </th>
                                                            <th class="hidden-phone">direct Members
                                                            </th>
                                                            <th class="hidden-phone">Parentid/Side
                                                            </th>
                                                            <th class="hidden-phone">DOJ
                                                            </th>
                                                            <th class="hidden-phone">DOA
                                                            </th>
                                                            <th class="hidden-phone">Activation BV
                                                            </th>
                                                            <th class="hidden-phone">Repurchase BV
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
</asp:Content>