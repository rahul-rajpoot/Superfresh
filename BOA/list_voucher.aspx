<%@ Page Title="" Language="C#" MasterPageFile="~/BOA/AdminMaster.master" AutoEventWireup="true" CodeFile="List_voucher.aspx.cs" Inherits="BOA_List_voucher" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server">
    <script src="d_newdhr/js/jquery-2.1.3.js"></script>
   <%--  Date pivker csss--%>
  <link rel="stylesheet" href="//code.jquery.com/ui/1.12.1/themes/base/jquery-ui.css"/>
	<link rel="stylesheet" href="/resources/demos/style.css"/>
	<script src="https://code.jquery.com/jquery-1.12.4.js"></script>
	<script src="https://code.jquery.com/ui/1.12.1/jquery-ui.js"></script>
     <%--  Date pivker csss--%>

    <script>

        var type_value = "Unused";
        //________________________________________________Document Ready _________________________________


        jQuery(document).ready(function () {
            var sepinid = GetParameterValues('id');

            $("#ui_date_picker_range_from").datepicker({
                changeMonth: true,
                changeYear: true
            });

            $("#ui_date_picker_range_to").datepicker({
                changeMonth: true,
                changeYear: true
            });
            

            function GetParameterValues(param) {
                var url = window.location.href.slice(window.location.href.indexOf('?') + 1).split('&');
                for (var i = 0; i < url.length; i++) {
                    var urlparam = url[i].split('=');
                    if (urlparam[0] == param) {
                        return urlparam[1];
                    }
                }
            }
            if (sepinid == undefined) {
                GetEVoucher('', '', '', '', 'Unused');
            }
            else {

                GetEVoucherbysepinid(sepinid);

            }

            EvoucherCountDetails();
            getKit('0');
        });



        function Reset() {
            window.location = "list_voucher.aspx";
        }

        //________________________________________________Evoucher Cout Details _________________________________


        function EvoucherCountDetails() {
            $.ajax({
                type: "POST",
                url: "getData.asmx/CountEvoucherDetails",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: BuildLabel,
                error: function (xhr, status, error) {

                }

            });
        }
        function BuildLabel(msg) {
            $('#<%= lbl_totalevoucher.ClientID%>').html(msg.d.Free);
            $('#<%= lbl_freeevoucher.ClientID%>').html(msg.d.TotalGenerated);
            $('#<%= lbl_soldevoucher.ClientID%>').html(msg.d.Sold);
        }


        //______________________________________________Evoucher Type Select______________________________

        function Free() {
            var free_v = $("#<%= Radio_free.ClientID%>").val();
            type_value = free_v;
            $('#progressdiv').html('<img src="../img/progressbar.gif" />');
            setTimeout(function FilterListEvoucher() { GetEVoucher('', '', '', '', 'All') }, 100);
        }
        function SoldBNJ() {
            var solbnj_v = $("#<%= Radio_soldbnj.ClientID%>").val();
         type_value = solbnj_v;
         GetEVoucher('', '', '', '', 'Unused');
         $('#progressdiv').html('<img src="../img/progressbar.gif" />');
         setTimeout(function FilterListEvoucher() { GetEVoucher('', '', '', '', 'Unused') }, 100);
     }
     function Sold() {
         var sold_v = $("#<%= Radio_sold.ClientID%>").val();
            type_value = sold_v;
            GetEVoucher('', '', '', '', 'Used');
            $('#progressdiv').html('<img src="../img/progressbar.gif" />');
            setTimeout(function FilterListEvoucher() { GetEVoucher('', '', '', '', 'Used') }, 100);
        }

        //_______________________________________________Kit Bind _________________________________________

        function getKit(s) {
            $.ajax({
                type: "POST",
                url: "getData.asmx/GetKitsell",
                //Pass the "Count" parameter, via JSON object.
                data: "{kid:'" + s + "', kitType:'-1'}",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: BuildTable,
                error: function (xhr, status, error) {

                }

            });
        }
        function BuildTable(msg) {
            var JoinCtr = 0;
            var RechargeCtr = 0;
            var table = '<option  value="-1" >--Select Package--</option>';
            var jsonData = msg.d;
            for (var iCount = 0; iCount < jsonData.length; iCount++) {
                table += '<option value=' + jsonData[iCount].kID + '>' + jsonData[iCount].kitCode + '</option>';
            }
            $('#sel1').html(table);
        }
        // ______________________________________________get all E-voucher list by sepinid
        //_______________________________________________Get All E- Voucher List _________________________________________


        function GetEVoucherbysepinid(sepinid) {

            $.ajax({
                type: "POST",
                url: "getData.asmx/ListEVouchersbysepinid",
                data: "{sepinid:'" + sepinid + "'}",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: BindListVoucher1,
                error: function (xhr, status, error) {

                }

            });
        }
        function BindListVoucher1(msg) {

            var table = '';
            var jsonData = msg.d;
            for (var iCount = 0; iCount < jsonData.length; iCount++) {
                var row = '<tr>';

                row += '<td>' + (iCount + 1) + '</td>';
                row += '<td>' + jsonData[iCount].epinNumber + '</td>';
                row += '<td>' + jsonData[iCount].kitType + '</td>';                
                row += '<td>' + jsonData[iCount].SName + '</td>';
                row += '<td>' + jsonData[iCount].regdate + '</td>';
                row += '<td>' + jsonData[iCount].LinkTo + '</td>';
                row += '<td>' + jsonData[iCount].epintype + '</td>';
                row += '</tr>';
                table += row;
            }

            $('#repMsg').html(table);

            $('#example').dataTable().val(table);
            $('#progressdiv').html("");
            $('#progressicon_text').html("");
        }
        //_______________________________________________Get All E- Voucher List _________________________________________


        function GetEVoucher(kid, datefrom, dateto, loginid, type) {

            $.ajax({
                type: "POST",
                url: "getData.asmx/ListEVouchers",
                data: "{kid:'" + kid + "', solddate_from:'" + datefrom + "', solddate_to : '" + dateto + "',loginid:'" + loginid + "',type:'" + type + "'}",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: BindListVoucher,
                error: function (xhr, status, error) {

                }

            });
        }
        function BindListVoucher(msg) {
            $('#example').dataTable().fnDestroy();
            var table = '';
            var jsonData = msg.d;
            for (var iCount = 0; iCount < jsonData.length; iCount++) {
                var row = '<tr>';

                row += '<td>' + (iCount + 1) + '</td>';
                row += '<td>' + jsonData[iCount].epinNumber + '</td>';                
                row += '<td>' + jsonData[iCount].kitType + '</td>';                
                row += '<td>' + jsonData[iCount].SName + '</td>';
                row += '<td>' + jsonData[iCount].regdate + '</td>';
                row += '<td>' + jsonData[iCount].LinkTo + '</td>';
                row += '<td>' + jsonData[iCount].epintype + '</td>';
                row += '</tr>';
                table += row;
            }

            $('#repMsg').html(table);

            $('#example').dataTable().val(table);
            $('#progressdiv').html("");
            $('#progressicon_text').html("");
        }

        //_______________________________________________ Username Search on (TextChang) _________________________________________

        function GetMemberWise() {
            if ($("#<%=txtUserName.ClientID%>").val().length >= 0) {

                $('#progressicon_text').html('<img src="../assets/pre-loader/Textpreloader.GIF"   />');
                setTimeout(function GetMemberWise() { GetEVoucher('', '', '', $("#<%=txtUserName.ClientID%>").val(), type_value) }, 100);
            }
        }

        //_______________________________________________ Kit Code Search on (Kit Item Change) _________________________________________

        function GetListEVoucher_ByKitID() {
            var kid = $('#sel1').val();
            if (kid <= 0) {
                GetEVoucher('', '', '', '', type_value);

            }
            else {
                GetEVoucher(kid, '', '', '', type_value);
            }
        }

        //_______________________________________________ Filter Kid, Username and Sale Date on List Evoucher Button _________________________________________

        function FilterListEvoucher() {
            var username = $('#<%=txtUserName.ClientID%>').val();
            //        var calender = $('#ui_date_picker_range_from').text();
            //         var calender2 = $('#ui_date_picker_range_to').text();

            var kid = $('#sel1').val();
            $('#progressdiv').html('<img src="../img/progressbar.gif" />');
            setTimeout(function FilterListEvoucher() { GetEVoucher(kid, $("#ui_date_picker_range_from").val(), $("#ui_date_picker_range_to").val(), username, type_value) }, 100);

        }


        //_______________________________________________ Print _________________________________________


        function callPrint() {
            w = window.open("printwelcome.htm?name=E-Voucher List", "", "location=0,status=1,scrollbars=1,width=1000,height=650");
            w.moveTo(0, 0);
        }
    </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">
    <div class="main-content">
         <div class="breadcrumbs">
    <ul>
      <li><a href="Default.aspx" title="">Dashboard</a></li>
        <li><a href="#" title="">E-Pin Manager</a></li>
      <li><a href="#" title="">View Codes</a></li>
    </ul>
  </div>
        <div class="heading-sec">
            <div class="row">
                <div class="col-md-4 column">
                    <div class="heading-profile">
                        <h2>View E-Pin</h2>
                        <span>List of codes</span>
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
    
            <div class="form-horizontal">
           
                            <div class="widget-d-title">
                                <div class="col-lg-12 col-sm-12">
                                <div class="col-lg-4 col-sm-12">
                                    <h4>
                                        <i class="fa fa-book"></i>Total E-Pin :
                                        <asp:Label ID="lbl_totalevoucher" runat="server" Text=""></asp:Label>
                                    </h4>
                                </div>
                                <div class="col-lg-4 col-sm-12">
                                    <h4>
                                        <i class="fa fa-tint"></i>Used E-Pin :
                                        <asp:Label ID="lbl_soldevoucher" runat="server" Text=""></asp:Label>
                                    </h4>
                                </div>
                                <div class="col-lg-4 col-sm-12">
                                    <h4>
                                        <i class="fa fa-check"></i>Unused E-Pin:
                                        <asp:Label ID="lbl_freeevoucher" runat="server" Text=""></asp:Label>
                                    </h4>
                                </div>
                             </div>
                            </div>
                       
                <!-- EVOUCHER DETAILS -->

                	<div class="row">
		<div class="col-md-12" >
			<div class="inbox-sec">
				<div class="row">
					
					<div class="col-sm-12">
						<div class="inbox-lists">
              
                            <div class="inbox-action mainheading">
                                <h4><i class="fa fa-credit-card"></i> Search Filter</h4>
                            </div>
                            <div id="errorDiv">
                            </div>
                            <div class="mesages-lists">
								<div id="searchDir" class="stepsForm sf-theme-red">
                            <div class="ng-pristine ng-valid">
                                <div class="row">
                                    <div class="col-sm-6">
                                        <label class=" ">
                                           Package Type</label>
                                        <div class="controls">
                                            <select data-placeholder="-- Select Package --" class="span8" tabindex="-1" id="sel1"
                                                onchange="return GetListEVoucher_ByKitID();">
                                            </select>
                                        </div>
                                    </div>
                                    <div class="col-sm-6">
                                        <label class=" ">
                                            From Date</label>
                                        <div class="sf_columns input-icon">
                                            <input class="span8" size="16" type="text" value="" id="ui_date_picker_range_from" />
                                            <span id="span1" class="input-warning "><i id="I1"></i></span>
                                        </div>
                                    </div>
                                    </div>

                                     <div class="row">
                                    <div class="col-sm-6">
                                        <label class=" ">
                                            Username</label>
                                        <div class="sf_columns input-icon">
                                            <input type="text" id="txtUserName" class="span8" onkeyup="return GetMemberWise();"
                                                runat="server" />
                                            <span id="span_id_fname" class="input-warning "><i id="progressicon_text"></i></span>
                                        </div>
                                    </div>
                                    <div class="col-sm-6">
                                        <label class=" ">
                                            To Date</label>
                                        <div class="sf_columns input-icon">
                                            <input class="span8" size="16" type="text" value="" id="ui_date_picker_range_to" />
                                            <span id="span3" class="input-warning "><i id="I2"></i></span>
                                        </div>
                                    </div>
                                </div>
                        
                       <div class="row">
                                    <div class="col-sm-6">
                                        <label class=" ">
                                            Status</label>
                                        <div class="sf-radio-divs">
                                                <div class="sf-radio" id="Div1">
                                                        <label><input onclick="Free();" runat="server" id="Radio_free" type="radio" name="optionsRadios1"
                                                            value="All" /><span></span> All </label></div>
                                                
                                         
                                                <div class="sf-radio" id="Div2">
                                                        <label><input onclick="Sold();" runat="server" id="Radio_sold" type="radio" name="optionsRadios1"
                                                            value="Used" /><span></span> Used </label></div>
                                                
                                           
                                                <div class="sf-radio" id="Div3">
                                                    <label>
                                                        <input runat="server" onclick="SoldBNJ();" id="Radio_soldbnj" type="radio" name="optionsRadios1"
                                                            value="Unused" checked=""  /> <span></span>
                                                    Unused    
                                                    </label>
                                                        </div>
                                                
                                           
                                        </div>
                            </div>
                           </div>
                                <div class="text-center textbuttondiv col-sm-12">
                                        <button type="button" class="btn btn-success" onclick="return FilterListEvoucher();">Search</button>
                                        <button class="btn btn-danger" runat="server" type="reset" style="margin-left: 15px;" id="btn_reset" onclick="Reset();">Reset</button>
                                        <div id="progressdiv" class="sf_columns"></div>
                         
                                </div>
                            </div>
                            <br clear="all">
                        </div>
                    </div> </div>
                    </div>
                </div>
                <!-- END EVOUCHER DETAILS -->
            </div>
            <!-- END FORM-->
                <div class="row">
		<div class="col-md-12">
			<div class="inbox-sec">
				<div class="row">

            <!-- EVOUCHER LIST  -->
                <div class="inbox-action mainheading">
                            <div class="roaw">
                            <div class="col-sm-6">
                            <h4>
                                <i class="fa fa-list"></i>Codes List
                            </h4>
                            </div>
                            <div class="col-sm-6">
                            <span class="tools"><a href="#" onclick="tableToExcel('example', 'List eVocher' , ' ALL LIST of  List eVocher')"
                                class="icon-download-alt element" data-original-title="Download" data-toggle="tooltip"
                                data-placement="top"></a><a href="javascript:;" class="icon-print element" data-original-title="Print"
                                    onclick="callPrint();" data-toggle="tooltip" data-placement="top"></a><a href="javascript:;"
                                        class="icon-chevron-down"></a>
                                <!--<a href="javascript:;" class="icon-remove"></a>-->
                            </span>
                                </div>
                                </div>
                        </div>
   	                    <div class="mesages-lists">
								
								<div class="slimScrollDiv" style="position: relative; overflow: hidden; width: 100%;">
                            
                            <div class="row">
                            <div class="col-sm-12">
                            <div class="table-d">
                        
                        <div class="table-responsive" id="printT"   >
                            <table class="table table-striped table-bordered"  id="example">
                                <thead>
                                    <tr>
                                        <th>
                                            #
                                        </th>
                                        <th>
                                            E-Pin No
                                        </th>
                                        <th>
                                            Package
                                        </th>
                                        <th>
                                            Sold To
                                        </th>
                                        <th >
                                            Sale Date
                                        </th>
                                        <td>
                                            Used By
                                        </td>
                                        <th>
                                            Status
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
            <!-- END EVOUCHER LIST -->
            <!-- END PAGE CONTENT-->
    
        <!-- END PAGE CONTAINER-->
    </div>
</div>
   </div>
</div>
   </div> </div>
</div>
   </div>
</div>
   </div>
  
</asp:Content>

