<%@ Page Title="" Language="C#" MasterPageFile="~/BOM/newMaster.master" AutoEventWireup="true" CodeFile="Sponsorlist.aspx.cs" Inherits="BOM_TeambusinessReport" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server">
    <script>


        jQuery(function () {
            $('label').tooltip({
                placement: 'top'
            });

            $('.showtooltip').tooltip({
                placement: 'top'
            });


            var prm = Sys.WebForms.PageRequestManager.getInstance();

            prm.add_endRequest(function () {
                // re-bind your jQuery events here
                $('label').tooltip({
                    placement: 'top'
                });

            });
        });
    </script>

    <script type="text/javascript">
      
        var username = '<%= Session["Mloginid"] %>';
      
        jQuery(document).ready(function () {
            getYearMonth('0');
            getMonth(0);
            Group();
            GetSponsorList(username);
        });
        function Group() {

            var RechargeCtr = 0;
            var table = ' '; 
            table += '<option value=L > Group Left</option>';
            table += '<option value=R > Group Right</option>';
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

            var table = '<option  value="0" >--Cutoff--</option>';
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
              
                $("#<%=ddmonth.ClientID%>").val(maxpayid);
                var payid = $("#<%=ddmonth.ClientID%>").val();


            }
            else {

            }
            $("#<%=ddmonth.ClientID%>").val(maxpayid);
        }
        function GetSponsorList(username) {

            $.ajax({
                type: "POST",
                url: "../BOA/getData.asmx/GetSponsorList",
                data: "{loginid:'" + username + "' }",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: BindSponsorList,
                error: function (xhr, status, error) {

                }

            });
        }
        function BindSponsorList(ResultData) {
            var table = '';
            var jsonData = ResultData.d;
            $('#example').dataTable().fnDestroy();
            for (var iCount = 0; iCount < jsonData.length; iCount++) {
                var row = '<tr>';
                row += '<td class="hidden-xs" >' + (iCount + 1) + '</td>';
                row += '<td>' + jsonData[iCount].Loginid + '</td>';
                row += '<td class="hidden-xs" >' + jsonData[iCount].fullName + '</td>';
                row += '<td class="hidden-xs" >' + jsonData[iCount].regDate + '</td>';
                //row += '<td class="hidden-xs" >' + jsonData[iCount].Mobile + '</td>';// Date of Activation
                row += '<td class="hidden-xs" >' + jsonData[iCount].mobileNo + '</td>';
                row += '<td class="hidden-xs" >' + jsonData[iCount].BoardName + '</td>';
                row += '<td class="hidden-xs" >' + jsonData[iCount].kitcode + '</td>';
                row += '<td>' + jsonData[iCount].SponsorCount + '</td>';
                row += '<td><span class="badge ' + jsonData[iCount].colorclass + '">' + jsonData[iCount].statusconf + '</span></td>';
                row += '</tr>';
                table += row;
            }
            $('#repMsg').html(table);
            $('#example').dataTable().val(table);
            $('#DisableDiv').html("");
            // $('#progressicon_text').html("");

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
            var table = '<option  value="" >--Year--</option>';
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
        function FilterListProductOrder() {
            var YearValue = $("#<%=ddYear.ClientID%>").val();
            MonthValue = $("#<%=ddmonth.ClientID%>").val();
            if (MonthValue == null) {
                MonthValue = "0";
            }
             
            var Side = $('#ctl00_ContentPlaceHolder1_Select2').val();

 
            $('#progressdiv').html('<img src="../img/progress_loadings.GIF" />');
            setTimeout(function FilterListProductOrder() { GetSponsorListWithLeftRight(username, YearValue, MonthValue, Side) }, 100);
        }

        function GetSponsorListWithLeftRight(username, YearValue, MonthValue, Side) {

            $.ajax({
                type: "POST",
                url: "../BOA/getData.asmx/GetSponsorListWithLeftRight",
                data: "{loginid:'" + username + "',YearValue:'"+YearValue+"',PayId:'"+MonthValue+"',Side:'"+Side+"' }",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: BindSponsorListLeftRight,
                error: function (xhr, status, error) {

                }

            });
        }
        function BindSponsorListLeftRight(ResultData) {
            var table = '';
            debugger;
            var jsonData = ResultData.d;
            $('#example').dataTable().fnDestroy();
            for (var iCount = 0; iCount < jsonData.length; iCount++) {
                var row = '<tr>';
                row += '<td class="hidden-xs">' + (iCount + 1) + '</td>';
                row += '<td><a   href="javascript:;"  >' + jsonData[iCount].Loginid + '</a> </td>';
                row += '<td class="hidden-xs">' + jsonData[iCount].fullName + '</td>';
                row += '<td class="hidden-xs">' + jsonData[iCount].regDate + '</td>';
                row += '<td class="hidden-xs">' + jsonData[iCount].mobileNo + '</td>';
                row += '<td class="hidden-xs">' + jsonData[iCount].BoardName + '</td>';
                row += '<td class="hidden-xs">' + jsonData[iCount].kitcode + '</td>';
                row += '<td>' + jsonData[iCount].SponsorCount + '</td>';
                row += '<td><span class="label label-' + jsonData[iCount].colorclass + '">' + jsonData[iCount].statusconf + '</span></td>';
                row += '</tr>';
                table += row;
            }
            $('#repMsg').html(table);
            $('#example').dataTable().val(table);
            $('#DisableDiv').html("");
            $('#progressdiv').html("");

        }

        function Reset() {
            window.location.assign("Default.aspx");
        }
        function callPrint() {
            w = window.open("printwelcome.htm?name=Direct Sponsor", "", "location=0,status=1,scrollbars=1,width=1000,height=650");
            w.moveTo(0, 0);
        }
    </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">
<div class="app-content content">
  <div class="content-wrapper">
    <div class="content-header row">
      <div class="content-header-left col-md-6 col-12 mb-2 breadcrumb-new">
       <h3 class="content-header-title mb-0 d-inline-block">Introducer List</h3>
        <div class="row breadcrumbs-top d-inline-block">
          <div class="breadcrumb-wrapper col-12">
            <ol class="breadcrumb">
			<li class="breadcrumb-item"><a href="default.aspx">Home</a> </li>
              <li class="breadcrumb-item"><a href="#">Network Manager</a> </li>
              <li class="breadcrumb-item active">Introducer List</li>
            </ol>
          </div>
        </div>
      </div>
    </div>
    
    <div class="content-header row"> </div>
        <div class="content-body"><!-- eCommerce statistic --> 
              <!-- Basic Horizontal Timeline -->
            <div class="row match-height">

                      <div class="col-xl-12 col-lg-12 hidden">
                        <div class="card">
           
                                <div class="card-header">
                                  <h4 class="card-title">Filter</h4>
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
                                                                <label>Select Year</label>
                                                                <select data-placeholder="-- Year --" id="ddYear" class="form-control input-sm m-bot15" runat="server" onchange="getMonth(this.value);"></select>
                                                            </div>
                                                        </div>
                                    
                                                        <div class="col-sm-3">
                                                           <div class="form-group mb-2">     
                                                                <label>Select Cut-off</label>
                                                    
                                                                    <select data-placeholder="-- Cut-off --" id="ddmonth" class="form-control input-sm m-bot15" runat="server">
                                                                </select>
                                                            </div>
                                                        </div>
                               
                                                     <div class="col-sm-3">
                                                        <div class="form-group">
                                                            <label>Group</label>
                                                            <select data-placeholder="-- direct --" id="Select2" onclick="checkQDirector();" class="form-control input-sm m-bot15" runat="server"></select>
                                                            <span style="display: none" id="chkspan">
                                                                <input type="checkbox" class="messageCheckbox1" onclick="checkQD();" name="RMQ" id="RMQ" value="2">
                                                            </span>
                                                        </div>
                                                    </div>                                    
                                        
                                
                                                    <div class="col-sm-3">
                                                        <button type="button" class="btn btn-danger" data-original-title="" title="" onclick="return FilterListProductOrder();" style="margin-top: 19px;">Apply Filter</button>
                                                    </div>            
                                                </div>
                                                    </div>
                                                </div>
                                        </form>
                                    </div>
                                </div>
                       </div>
                      </div>

                    <div class="col-xl-12 col-lg-12">
                        <div class="card">
                            <div class="card-head">
                                <div class="card-header">
                                    <h4 class="card-title"><i class="ft-file-text"></i> Introducer List</h4>
                                    <a class="heading-elements-toggle"><i class="la la-ellipsis-v font-medium-3"></i></a>
                                    <div class="heading-elements">
                                        <ul class="list-inline mb-0">
                                            <li><a data-action="collapse"><i class="ft-minus"></i></a></li>
                                            <li><a data-action="reload"><i class="ft-rotate-cw"></i></a></li>
                                            <li><a data-action="expand"><i class="ft-maximize"></i></a></li>
                                            <li><a data-action="download" onclick="tableToExcel('example', 'Introducer List' , 'Introducer List ');"><i class="ft-download-cloud"></i></a></li>
                                            <li><a data-action="printer" onclick="return callPrint();"><i class="ft-printer"></i></a></li>
                                            <li><a data-action="close"><i class="ft-x"></i></a></li>
                                        </ul>
                                    </div>
                                </div>
                            </div>

                            <div class="card-content">
                                <div class="card-body card-bodyother">
                                    <div class="table-responsive">
                                        <div class="widget-body" id="printT" style="min-height: 330px;">
                                             <table class="table table-bordered table-hover" id="example" style="width: 100%;">
                                        <thead>
                                            <tr style="background-color: #F0F0F0">
                                                <th class="hidden-xs">
                                                    #
                                                </th>
                                                <th>
                                                    User Name
                                                </th>
                                                <th class="hidden-phone hidden-xs">
                                                    Name
                                                </th>
                                                <th class="hidden-phone hidden-xs">
                                                    DOJ
                                                </th>
                                                   
                                                <th class="hidden-xs">
                                                    Mobile
                                                </th>
                                                <th class="hidden-xs">
                                                    City
                                                </th>
                                                <th class="hidden-xs">
                                                   Package
                                                </th>
                                                <th>
                                                    <span class="hidden-phone">My Directs</span>
                                                </th>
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

             </div>
        </div>
     </div>
</div>
        <script type="text/javascript">

            $(window).load(function () {
                $('.is-shown14').addClass('active');
                $('.nav-item').removeClass('active');
            });

</script>

</asp:Content>
