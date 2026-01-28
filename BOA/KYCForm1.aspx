<%@ Page Title="" Language="C#" MasterPageFile="~/BOA/AdminMaster.master" EnableEventValidation="false" AutoEventWireup="true" CodeFile="KYCform1.aspx.cs" Inherits="BOA_KYCform1" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server">
    <script src="d_newdhr/js/jquery-2.1.3.js"></script>
    <link rel="stylesheet" type="text/css" href="../assets/gritter/css/jquery.gritter.css" />
    <link rel="stylesheet" type="text/css" href="../assets/uniform/css/uniform.default.css" />
    <link rel="stylesheet" type="text/css" href="../assets/chosen-bootstrap/chosen/chosen.css" />
    <link rel="stylesheet" type="text/css" href="../assets/bootstrap-datepicker/css/datepicker.css" />
    <link rel="stylesheet" href="../assets/data-tables/DT_bootstrap.css" />
    <script type="text/javascript" src="../assets/bootstrap-datepicker/js/bootstrap-datepicker.js"></script>
    <script type="text/javascript" src="../assets/bootstrap-daterangepicker/date.js"></script>
    <script type="text/javascript" src="../assets/bootstrap-daterangepicker/daterangepicker.js"></script>
    <script type="text/javascript" src="../assets/bootstrap-timepicker/js/bootstrap-timepicker.js"></script>

    <script>
        $(function () {
            $("#datepicker").datepicker();
        });
    </script>
    <script>
        $(function () {
            $("#datepicker1").datepicker();
        });
    </script>
    <script>
        var type = 0;
        var isChecked = '0';
        var isCheckedConfirmed = '0';
        var loginid = '';
        var condition1 = '0';

        var condition = '0';
        var today = new Date();
        var fromdate = new Date();
        fromdate = fromdate.addDays(-130);
        var fdd = fromdate.getDate();
        var fmm = fromdate.getMonth() + 1; //January is 0!
        var fyyyy = fromdate.getFullYear();
        var dd = today.getDate();
        var mm = today.getMonth() + 1; //January is 0!
        var yyyy = today.getFullYear();

        if (dd < 10) {
            dd = '0' + dd
        }

        if (mm < 10) {
            mm = '0' + mm
        }
        if (fdd < 10) {
            fdd = '0' + fdd
        }

        if (fmm < 10) {
            fmm = '0' + fmm
        }
        fromdate = fdd + '/' + fmm + '/' + fyyyy;
        today = dd + '/' + mm + '/' + yyyy;
        jQuery(document).ready(function () {
            GetKYCpart();
            GetKYCStatus();
            $('#datepicker').val(fromdate);

            $('#datepicker1').val(today);
        });
        function FilterListEvoucher() {
            isChecked = $('#StatusCheckbox:checked').val() ? 1 : 0;
            isCheckedConfirmed = $('#Checkbox1:checked').val() ? 1 : 0;
            //            var parm1 = document.getElementById('<%= ddlkycpart.ClientID %>')
            //            condition1 = parm1.options[parm1.selectedIndex].text;
            condition1 = $("#<%= ddlkycpart.ClientID%>").val();
            condition = $("#<%= ddlstatus.ClientID%>").val();
            loginid = $("#<%= txtusername.ClientID%>").val();

            $('#progressdiv').html('<img src="../img/progress_loadings.GIF" />');
            setTimeout(function FilterListEvoucher() {

                GetProductEvoucher(condition1, condition, loginid, $('#datepicker').val(), $('#datepicker1').val(), isChecked, isCheckedConfirmed)
            }, 300);
            $('#grid').show();
        }
        function ValidBank() {
            if (document.getElementById("ctl00_ContentPlaceHolder1_ddlstatus").value == "0") {
                alert("Please select status !!");
                document.getElementById("ctl00_ContentPlaceHolder1_ddlstatus").focus();
                return false;
            }
            return true;
        }
        function GetProductEvoucher(condition1, condition, loginid, fromdate, todate, isChecked, isCheckedConfirmed) {

            $.ajax({
                type: "POST",
                url: "KYCPartStatus.asmx/ListOfmember",
                data: "{kycpartid:'" + condition1 + "',kycstatusid:'" + condition + "',loginid:'" + loginid + "',fromdate:'" + fromdate + "',todate:'" + todate + "',incentive:'" + isChecked + "',confirmmember:'" + isCheckedConfirmed + "'}",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: BindProductEvoucher,
                error: function (xhr, status, error) {
                }
            });
        }
        function BindProductEvoucher(msg) {
            var table = '';
            var jsonData = msg.d;
            $('#example').dataTable().fnDestroy();
            var DisabledText = ''
            for (var iCount = 0; iCount < jsonData.length; iCount++) {
                DisabledText = parseFloat(jsonData[iCount].ReleaseAmt) <= 0 ? "disabled=disabled " : "";
                var row = '<tr>';
                row += '<td>' + (iCount + 1) + '</td>';
                row += '<td>' + jsonData[iCount].SName + '</td>';
                row += '<td>' + jsonData[iCount].kitType + '</td>';
                row += '<td>' + jsonData[iCount].SoldTo + '</td>';
                row += '<td><a href="updateKYCForm.aspx?id=' + jsonData[iCount].epinNumber + '">' + jsonData[iCount].kitCode + '</a></td>';
                row += '<td><a href="KYCForm2.aspx?id=' + jsonData[iCount].epinNumber + '">Verify</a></td>';
                if (jsonData[iCount].LinkTo == "6") {
                    row += '<td class="hidden-phone">Received</td>';
                }
                else if (jsonData[iCount].LinkTo == "-1") {
                    row += '<td class="hidden-phone">N/A</td>';
                }
                else {
                    row += '<td class="hidden-phone">Not Received</td>';
                }
                row += '</tr>';
                table += row;
            }
            $('#repMsg').html(table);
            $('#progressdiv').html('');
            $('#example').dataTable().val(table);
        }
        function GetKYCpart() {
            $.ajax({
                type: "POST",
                url: "KYCPartStatus.asmx/GetKYCPart",
                data: "",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: BuildCategoryDropDownList,
                error: function (xhr, status, error) {
                    $('html, body').animate({ scrollTop: 0 }, '0.2');
                    $('#errorDiv').show();
                    $('#errorDiv').removeClass().addClass('alert alert-error');
                    $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Error , </strong>There are some technical error. Please Try Again.");
                }

            });
        }
        function BuildCategoryDropDownList(result) {

            var JoinCtr = 0;
            var RechargeCtr = 0;
            var table = '<option value="0">-- Select ---</option>';
            var jsonData = result.d;
            for (var iCount = 0; iCount < jsonData.length; iCount++) {
                table += '<option value=' + jsonData[iCount].payid + '>' + jsonData[iCount].pay + '</option>';
            }
            var extra = parseInt(jsonData.length) + 1;
            table += '<option value=' + extra + '>Payout Release</option>';

            $("#<%=ddlkycpart.ClientID%>").html(table);
        }
        function GetKYCStatus() {
            $.ajax({
                type: "POST",
                url: "KYCPartStatus.asmx/GetKYCStatus",
                data: "",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: BuildCategoryDropDownList1,
                error: function (xhr, status, error) {
                    $('html, body').animate({ scrollTop: 0 }, '0.2');
                    $('#errorDiv').show();
                    $('#errorDiv').removeClass().addClass('alert alert-error');
                    $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Error , </strong>There are some technical error. Please Try Again.");
                }

            });
        }
        function BuildCategoryDropDownList1(result) {
            var JoinCtr = 0;
            var RechargeCtr = 0;
            var table = '<option value="0">-- Select ---</option>';
            var jsonData = result.d;
            for (var iCount = 0; iCount < jsonData.length; iCount++) {
                table += '<option value=' + jsonData[iCount].payid + '>' + jsonData[iCount].pay + '</option>';
            }
            $("#<%=ddlstatus.ClientID%>").html(table);
        }
        function bindstatus() {
            if (parseInt($("#<%=ddlkycpart.ClientID%>").val()) == 6) {
                GetKYCStatus1();
            }
            else {
                GetKYCStatus();
            }
        }
        function GetKYCStatus1() {
            $.ajax({
                type: "POST",
                url: "KYCPartStatus.asmx/GetKYCStatus1",
                data: "",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: BuildCategoryDropDownList1,
                error: function (xhr, status, error) {
                    $('html, body').animate({ scrollTop: 0 }, '0.2');
                    $('#errorDiv').show();
                    $('#errorDiv').removeClass().addClass('alert alert-error');
                    $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Error , </strong>There are some technical error. Please Try Again.");
                }

            });
        }
        function BuildCategoryDropDownList1(result) {
            var JoinCtr = 0;
            var RechargeCtr = 0;
            var table = '<option value="0">-- Select ---</option>';
            var jsonData = result.d;
            for (var iCount = 0; iCount < jsonData.length; iCount++) {
                table += '<option value=' + jsonData[iCount].payid + '>' + jsonData[iCount].pay + '</option>';
            }
            $("#<%=ddlstatus.ClientID%>").html(table);
        }
        function callPrint() {
            w = window.open("printwelcome.htm?name=KYC Documents Details", "", "location=0,status=1,scrollbars=1,width=1000,height=650");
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
                        <h2>Verify KYC Form</h2>
                        <span>Verify KYC Form Of Members</span>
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
                
                    <!-- BEGIN PAGE HEADER-->
                
                <div class="row">
		<div class="col-md-12" >
                
            <div class="inbox-sec">
				<div class="row">
					
					<div class="col-sm-12">
						<div class="inbox-lists">

                
                    
                
                                <div class="inbox-action mainheading">
                                    <h4><i class="fa fa-credit-card"></i>Filter</h4>
                                </div>

                                <div id="errorDiv1" runat="server" visible="false" class="alert alert-error">
                                    <button data-dismiss="alert" class="close">
                                        ×</button>
                                    <asp:Label ID="lblmsg" runat="server"></asp:Label>
                                </div>
                                
                            <div class="mesages-lists">
								<div id="searchDir" class="stepsForm sf-theme-red">
                                
                                <div class="ng-pristine ng-valid">
                                    <div action="#" class="form-horizontal">
                                        <div class="row">
                                            <div class="col-sm-6">
                                               
                                                    <label class=" ">
                                                        KYC Parts
                                                    </label>
                                                    <div class="sf_columns">
                                                        <asp:DropDownList ID="ddlkycpart" CssClass="span8" onchange="return bindstatus();" runat="server">
                                                        </asp:DropDownList>
                                                    </div>
                                                </div>

                                                 <div class="col-sm-6">
                                                <label class=" ">
                                                    From
                                                </label>
                                                <div class="sf_columns">
                                                    <input class="span8" type="text" id="datepicker" />
                                                </div>
                                            </div>
                                            
                                            <div class="col-sm-6">
                                                <label class=" ">
                                                    Distributer ID
                                                </label>
                                                <div class="sf_columns">
                                                    <asp:TextBox ID="txtusername" CssClass="span8" runat="server"></asp:TextBox>
                                                </div>
                                            </div>
                                    
                                            <div class="col-sm-6">
                                                <label class=" ">
                                                    Status
                                                </label>
                                                <div class="sf_columns">
                                                    <asp:DropDownList ID="ddlstatus" CssClass="span8" runat="server">
                                                    </asp:DropDownList>
                                                </div>
                                            </div>
                                            <div class="col-sm-6">
                                                <label class=" ">
                                                    To
                                                </label>
                                                <div class="sf_columns">
                                                    <input class="span8" type="text" id="datepicker1">
                                                </div>
                                            </div>
                                            <div class="col-sm-4">
                                                <label class=" ">
                                                    Incentive Generated<span class="text-error">*</span></label>
                                                <div class="sf-check">
                                                    <label style="margin-bottom: 26px;">
                                                        <input type="checkbox" id="StatusCheckbox" tabindex="12" /><span></span>
                                                    </label>
                                                </div>
                                            </div>
                                            <div class="col-sm-4">
                                                <label class=" ">
                                                    Confirmed Member<span class="text-error">*</span></label>
                                                <div class="sf-check">
                                                    <label  style="margin-bottom: 26px;">
                                                        <input type="checkbox" id="Checkbox1" tabindex="12" /><span></span>
                                                    </label>
                                                </div>
                                            </div>
                                        </div>
                                        <br clear="all">
                                        <div id="progressdiv" class="span12">
                                        </div>
                                        <div class="span12 center" align="center">
                                            <%--   <asp:UpdateProgress runat="server" ID="UpdateProgress" AssociatedUpdatePanelID="upd1">
                                        <ProgressTemplate>
                                            <div id="progress">
                                                <img src="../img/progress_loadings.GIF" /></div>
                                        </ProgressTemplate>
                                    </asp:UpdateProgress>--%>
                                            <button type="button" id="btnlistvoucher" onclick="return FilterListEvoucher();"
                                                class="btn btn-info"> Search</button>
                                            <asp:Button class="btn btn-danger danger-d-w" runat="server" ID="Button1" Text="Reset" OnClick="Button1_Click1" />
                                        </div>
                                    </div>
                                    <div class="clearfix" style="text-align: right">
                                        Download KYC Status List &nbsp<a href="KYCStatuslist.aspx" data-original-title="KYC Status List"
                                            data-toggle="tooltip" data-placement="top">
                                            <i class="fa fa-download"></i></a>
                                    </div>
                                </div>
                              
                          
                    <div id="errorDiv" runat="server" visible="false" class="alert alert-error">
                        <button data-dismiss="alert" class="close">
                            ×</button>
                        <asp:Label ID="lblErrorText" runat="server" EnableViewState="false"></asp:Label>
                    </div>
                    <div id="successDiv" runat="server" visible="false" class="alert alert-success">
                        <button data-dismiss="alert" class="close">
                            ×</button>
                        <asp:Label ID="lblSuccessText" runat="server" EnableViewState="false"></asp:Label>
                    </div>

                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>



            <div class="inbox-sec">
				<div class="row">
					
					<div class="col-sm-12">

                    
                    <div class="inbox-lists" id="grid">
                   
                                <div class="inbox-action mainheading">
                                    <h4>
                                        <i class="fa fa-list"></i>Member List
                                    </h4>
                                    <span class="tools"><a href="javascript:;" onclick="tableToExcel('example', 'List Of Member' , 'TABLE HEADER ALL LIST')"
                                        class="icon-download-alt element" data-original-title="Download" data-toggle="tooltip"
                                        data-placement="top"></a><a href="javascript:;" class="icon-print element" data-original-title="Print"
                                            onclick="callPrint();" data-toggle="tooltip" data-placement="top"></a><a href="javascript:;"
                                                class="icon-chevron-down"></a></span>
                                </div>

                        <div class="mesages-lists">
								
								<div class="slimScrollDiv" style="position: relative; overflow: hidden; width: 100%;">
                              
                            
                            <div class="row">
                            <div class="col-sm-12">
                            <div class="table-d">

                                <div class="table-responsive" id="printT">
                                    <form name="Activate" class="form-horizontal">
                                        <table class="table table-bordered table-hover" id="example">
                                            <thead>
                                                <tr style="background-color: #F0F0F0">
                                                    <th>#
                                                    </th>
                                                    <th>User Name
                                                    </th>
                                                    <th>KYC Part ID
                                                    </th>
                                                    <th>Name
                                                    </th>
                                                    <th>Status
                                                    </th>
                                                    <th width="100px">Verify
                                                    </th>
                                                    <th width="100px">Hard Copy
                                                    </th>
                                                </tr>
                                            </thead>
                                            <tbody id="repMsg">
                                            </tbody>
                                        </table>
                                    </form>
                                </div>
                        
                        
                           
                    </div> </div> </div> </div> </div> </div>





            </div>
                    </div>
</div>





            </div>
                    </div>



                </div>
            </div>

        </div>


  



    <script type="text/javascript" src="../assets/chosen-bootstrap/chosen/chosen.jquery.min.js"></script>
    <script type="text/javascript" src="../assets/uniform/jquery.uniform.min.js"></script>
    <script type="text/javascript" src="../assets/data-tables/jquery.dataTables.js"></script>
    <script type="text/javascript" src="../assets/data-tables/DT_bootstrap.js"></script>
    <script src="../js/scripts.js"></script>
    <!-- END JAVASCRIPTS -->




</asp:Content>

