<%@ Page Title="" Language="C#" MasterPageFile="~/BOA/AdminMaster.master" AutoEventWireup="true" CodeFile="Transferepinreport.aspx.cs" Inherits="BOA_Transferepinreport" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
     <script src="d_newdhr/js/jquery-2.1.3.js"></script>
     <link rel="stylesheet" href="//code.jquery.com/ui/1.12.1/themes/base/jquery-ui.css"/>
	<link rel="stylesheet" href="/resources/demos/style.css"/>
	<script src="https://code.jquery.com/jquery-1.12.4.js"></script>
	<script src="https://code.jquery.com/ui/1.12.1/jquery-ui.js"></script>
     <%--  Date pivker csss--%>
    <script>
        //________________________________________________Document Ready _________________________________
        var CurrencyCode = '<%= Session["A_CurrencyCode"] %>';
        var CurrencyRate = '<%= Session["A_CurrencyRate"] %>';
        var CurrencySymbol = '<%= Session["A_CurrencySymbol"] %>';

        jQuery(document).ready(function () {
            SearchText();
            SearchText1();
            GetEVoucher('', '', '', '','');
            getKit('0');

            $("#ctl00_ContentPlaceHolder1_txtDate").datepicker({
                changeMonth: true,
                changeYear: true
            });
            $("#ctl00_ContentPlaceHolder1_txttodate").datepicker({
                changeMonth: true,
                changeYear: true
            });
        });



        //_______________________________________________Kit Bind _________________________________________

        function getKit(s) {
            $.ajax({
                type: "POST",
                url: "getData.asmx/GetKit",
                //Pass the "Count" parameter, via JSON object.
                data: "{kid:'" + s + "', kitType:'1'}",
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
            var table = '<option  value="0" >----Select Package----</option>';
            var jsonData = msg.d;
            for (var iCount = 0; iCount < jsonData.length; iCount++) {
                table += '<option value=' + jsonData[iCount].kID + '>' + jsonData[iCount].kitCode + '</option>';
            }
            $('#sel1').html(table);
        }

        //_______________________________________________Get All E- Voucher List _________________________________________


        function GetEVoucher(kid, datefrom,todate, fromuser, touser) {

            $.ajax({
                type: "POST",
                url: "getData.asmx/transfer_epin",
                data: "{kid:'" + kid + "', date_from:'" + datefrom + "',tto_date:'" + todate + "', fromuser : '" + fromuser + "',touser:'" + touser + "'}",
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
                //row += '<td>' + jsonData[iCount].Id + '</td>';
                row += '<td class="hidden-phone">' + jsonData[iCount].Date + '</td>';
              
                row += '<td>' + jsonData[iCount].Quantity + '</td>';
                row += '<td>' + jsonData[iCount].loginid + '</td>';
               
                row += '<td class="hidden-phone" >' + jsonData[iCount].Name + '</td>';
                row += '<td class="hidden-phone" >' + jsonData[iCount].kittype + '</td>';
               
                row += '</tr>';
                table += row;
            }

            $('#repMsg').html(table);
            $('#example').dataTable().val(table);
            $('#progressdiv').html("");
            $('#progressicon_text').html("");

        }

        function SearchText() {
            $(".autosuggest").autocomplete({
                source: function (request, response) {
                    $.ajax({
                        type: "POST",
                        contentType: "application/json; charset=utf-8",
                        url: "getdata.asmx/GetAutoCompleteData",
                        data: "{'username':'" + $('#<%=txtUserName.ClientID %>').val() + "'}",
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
        function SearchText1() {
            $(".autosuggest1").autocomplete({
                source: function (request, response) {
                    $.ajax({
                        type: "POST",
                        contentType: "application/json; charset=utf-8",
                        url: "getdata.asmx/GetAutoCompleteData",
                        data: "{'username':'" + $('#<%=txttouser.ClientID %>').val() + "'}",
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

        //_______________________________________________ Username Search on (TextChang) _________________________________________

        function GetMemberWise() {
            if ($("#<%=txtUserName.ClientID%>").val().length > 0) {

                setTimeout(function GetMemberWise() { GetEVoucher('', '', '', $("#<%=txtUserName.ClientID%>").val(), $("#<%=txttouser.ClientID%>").val()) }, 100);
            }
            else {
                GetEVoucher('', '', '', '', '');
            }
        }

        //_______________________________________________ Kit E-Pin Search on (Kit Item Change) _________________________________________

        function GetListEVoucher_ByKitID() {
            var kid = $('#sel1').val();
            if (kid <= 0) {

                $('#progressdiv').html('<img src="../img/progress_loading.GIF" alt="Please Wait.." />');
                setTimeout(function GetListEVoucher_ByKitID() { GetEVoucher('', '', '', '','') }, 100);
            }
            else {

                $('#progressdiv').html('<img src="../img/progress_loading.GIF" alt="Please Wait.." />');
                setTimeout(function GetListEVoucher_ByKitID() { GetEVoucher(kid, '', '', '',''); }, 100);
            }
        }

        //_______________________________________________ Filter Kid, Username and Sale Date on List Evoucher Button _________________________________________

        function FilterListEvoucher() {
            var username = $("#<%=txtUserName.ClientID%>").val();
            var tousername = $("#<%=txttouser.ClientID%>").val();
            var calender = $("#<%=txtDate.ClientID%>").val();
            var tocalender = $("#<%=txttodate.ClientID%>").val();
            var kid = $('#sel1').val();
            if (kid <= 0) {
                $('#progressdiv').html('<img src="../img/progress_loading.GIF" alt="Please Wait.." />');
                setTimeout(function GetListEVoucher_ByKitID() { GetEVoucher('', calender, tocalender, username, tousername) }, 100);
            }
            else {
                $('#progressdiv').html('<img src="../img/progress_loading.GIF" alt="Please Wait.." />');
                setTimeout(function FilterListEvoucher() { GetEVoucher(kid, calender, tocalender, username, tousername); }, 100);
            }
       }

       //_______________________________________________ Print _________________________________________

       function callPrint() {
           w = window.open("printwelcome.htm?name=E-Voucher Transaction", "", "location=0,status=1,scrollbars=1,width=1300,height=650");
           w.moveTo(0, 0);
       }

       //________________________________________________Cancel   _________________________________

       function Cancel() {
           window.location.assign("requested_voucher.aspx")
       }

    </script>

</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
      <div class="main-content">
         <div class="breadcrumbs">
            <ul>
              <li><a href="Default.aspx" title="">Dashboard</a></li>
                <li><a href="#" title="">E-Pin Manager</a></li>
              <li><a href="#" title="">E-Pin Transfer Report</a></li>
            </ul>
        </div>
        <div class="heading-sec">
            <div class="row">
                <div class="col-md-4 column">
                    <div class="heading-profile">
                        <h2>E-Pin Transfer Report </h2>
                        <span>E-Pin Transfer Report </span>
                    </div>
                </div>
                <div class="col-md-8 column hidden">
                    <div class="top-bar-chart">
                        <div class="quick-report">
                            <div class="quick-report-infos">
                                <p>Total Business</p>
                                <h3><%= Session["A_CurrencySymbol"]%>
                                    <asp:Label ID="lblTotalAmount" runat="server" Text="XXXXX"></asp:Label></h3>
                            </div>
                            <span class="bar2">5,7,4,6,9,10,13,6,5,4,7,6,5,3</span>
                        </div>
                        <div class="quick-report">
                            <div class="quick-report-infos">
                                <p>Amount Distributed</p>
                                <h3><%= Session["A_CurrencySymbol"]%>
                                    <asp:Label ID="lblAmountDistributed" runat="server" Text="XXXXX"></asp:Label></h3>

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
                    <!-- BEGIN PAGE HEADER-->
                    
       <div class="row">
		<div class="col-md-12" >
			<div class="inbox-sec">
				<div class="row">
					
					<div class="col-sm-12">
						<div class="inbox-lists form-horizontal">
                                    <div class="inbox-action mainheading">
                                        <h4><i class="fa fa-credit-card"></i> Filter</h4>
                                    </div>

                            	<div class="mesages-lists">
								<div id="searchDir" class="stepsForm sf-theme-red">

                                    <div class="ng-pristine ng-valid">
                                        <div class="row">
                                            <div class="col-sm-6">
                                                <label class="">Package</label>
                                                <div class="sf_columns">
                                                    <%--
                                 <select data-placeholder="-- Select Kit Package--" class="span8 chosen" tabindex="2" onchange="return GetListEVoucher_ByKitID();"  id="sel1"> --%>
                                                    <select data-placeholder="-- Select Package--" class="span8" tabindex="-1" id="sel1" >
                                                    </select>
                                                </div>
                                            </div>
                             
                                            <div class="col-sm-3">
                                                <label class="">From Date </label>
                                                <div class="sf_columns">
                                                    <%--<div id="form-date-range" class="btn">
                                                        <i class="fa fa-calendar"></i>&nbsp;<span></span>
                                                        <b class="caret"></b>
                                                    </div>--%>
                                                    <input class="m-ctrl-medium date-picker span10" size="16" type="text" id="txtDate" runat="server" />
                                                </div>
                                            </div>
                                             <div class="col-sm-3">
                                                <label class=""> To Date </label>
                                                <div class="sf_columns">
                                                    <%--<div id="form-date-range" class="btn">
                                                        <i class="fa fa-calendar"></i>&nbsp;<span></span>
                                                        <b class="caret"></b>
                                                    </div>--%>
                                                    <input class="m-ctrl-medium date-picker span10" size="16" type="text" id="txttodate" runat="server" />
                                                </div>
                                            </div>
                                        
                                    
                                    
                                            <div class="col-sm-6">
                                                <label class=""> From User Name</label>
                                                <div class="sf_columns input-icon">

                                                    <input type="text" id="txtUserName" runat="server"   placeholder=" From User Name" class="autosuggest mobile-phone12" />
                                                    <span id="span_id_fname" class="input-warning tooltips">
                                                        <!--Tooltip-->
                                                        <i id="progressicon_text"></i>
                                                    </span>



                                                </div>
                                            </div>
                                            <div class="col-sm-6">
                                                <label class=""> To User Name</label>
                                                <div class="sf_columns input-icon">

                                                    <input type="text" id="txttouser" runat="server"   placeholder=" To User Name" class="autosuggest1 mobile-phone12" />
                                                    <span id="span_id_fname1" class="input-warning tooltips">
                                                        <!--Tooltip-->
                                                        <i id="progressicon_text1"></i>
                                                    </span>



                                                </div>
                                            </div>
                                        
                                            <div class="text-center textbuttondiv text-center">
                                                    <button type="button" onclick=" return FilterListEvoucher();" class="btn btn-success"> Search</button>
                                                
                                                <div id="progressdiv" class="span2">
                                                </div>
                                            </div>
                                     </div>
                                   </div>
                                    </div>
                                    </div>


                                </div>
                            </div>
                        </div>
                        <!-- END EVOUCHER DETAILS -->

                    </div>
                    <!-- END FORM-->






            <div class="row">
            <div class="col-sm-12">
						<div class="inbox-lists">


                    <!-- EVOUCHER LIST  -->
                    
                            <div class="widget">
                                <div class="inbox-action mainheading">
                                    <h4><i class="fa fa-list"></i> E-Pin Transfer Report(s) </h4>

                                    <span class="tools">
                                        <a href="javascript:;" class="icon-download-alt element" data-original-title="Download" data-toggle="tooltip" data-placement="top"></a>
                                        <a href="javascript:;" class="icon-print element" data-original-title="Print" onclick=" callPrint();" data-toggle="tooltip" data-placement="top"></a>
                                        <a href="javascript:;" class="icon-chevron-down"></a>
                                        <!--<a href="javascript:;" class="icon-remove"></a>-->
                                    </span>
                                </div>


                                <div class="mesages-lists">
								
								<div class="slimScrollDiv" style="position: relative; overflow: hidden; width: 100%;">


                                
                                           <div class="row">
                            <div class="col-sm-12">
                            <div class="table-d">
                                    
                                    <div class="table-responsive" id="printT">
                                    <table class="table table-bordered table-hover" id="example">
                                        <thead>
                                            <tr style="background-color: #F0F0F0">
                                                <th width="10%">#</th>
                                               
                                                <th width="20%" class="hidden-phone">Date</th>
                                                 <th width="20%">From User Name</th>
                                                <th width="20%">To User Name</th>
                                                <th width="10%">No. Of Epin </th>
                                               
                                                <th width="20%" class="hidden-phone">Package Type</th>
                                                
                                            </tr>
                                        </thead>
                                        <tbody id="repMsg">
                                        </tbody>
                                    </table>
                                </div>
                            
                                
                                </div>
                        </div>
                    </div></div></div>
                    </div></div>
                        </div>
                    </div>
                    <!-- END EVOUCHER LIST -->

                    <!-- END PAGE CONTENT-->
              
                <!-- END PAGE CONTAINER-->
            </div>


        </div> 

            </div>


        </div>


    </div>
    <script type="text/javascript" src="../assets/bootstrap-daterangepicker/date.js"></script>
    <script type="text/javascript" src="../assets/bootstrap-daterangepicker/daterangepicker.js"></script>
</asp:Content>

