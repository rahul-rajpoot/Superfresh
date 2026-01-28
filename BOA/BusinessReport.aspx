<%@ Page Title="" Language="C#" MasterPageFile="~/BOA/AdminMaster.master" AutoEventWireup="true" CodeFile="BusinessReport.aspx.cs" Inherits="BOA_BusinessReports" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server">
    <script type="text/javascript">
        var maxpayid = '0';
        jQuery(document).ready(function () {
            GetPayout();
            getrank('0');
            var id = $("#<%=ddlpayout.ClientID%>").val();
        });
        //_______________________Bind Payout Dropdown____________________
        function GetPayout() {
            $.ajax({
                type: "POST",
                url: "getData.asmx/GetPayout",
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
            var payid = 0;
            var table = '<option value="0">-- Select ---</option>';
            var jsonData = result.d;
            maxpayid = parseInt(jsonData.length) + 1
            table += '<option value=' + maxpayid + '>    Current Month   </option>';
            for (var iCount = 0; iCount < jsonData.length; iCount++) {
                table += '<option value=' + jsonData[iCount].payid + '>' + jsonData[iCount].pay + '</option>';
            }

            $("#<%=ddlpayout.ClientID%>").html(table);
        }
        // validation
        function FilterListEvoucher() {
            var pbusniess = $("#<%= ddlbusiness.ClientID%>").val();
            var payid = $("#<%= ddlpayout.ClientID%>").val();
            if (payid == 0) {
                $('html, body').animate({ scrollTop: 0 }, '0.2');
                $('#errorDiv').show();
                $('#errorDiv').removeClass().addClass('alert alert-error');
                $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Requried , </strong>Please select the Cutoff-Month !!");
            }
            else if (pbusniess == 0) {
                $('html, body').animate({ scrollTop: 0 }, '0.2');
                $('#errorDiv').show();
                $('#errorDiv').removeClass().addClass('alert alert-error');
                $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Requried , </strong>Please select the Business. !!");

            }
            else {
                $('#errorDiv').hide();
                var desig = $("#<%=designation.ClientID%>").val();
                var cond = $("#<%=ddlcond.ClientID%>").val();
                var pgs = $("#<%=txtpgs.ClientID%>").val();
                if (pgs == '') {
                    $('html, body').animate({ scrollTop: 0 }, '0.2');
                    $('#errorDiv').show();
                    $('#errorDiv').removeClass().addClass('alert alert-error');
                    $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Requried , </strong>Please Enter PGS Amount");
                    return;
                }
                getPayoutIncome(payid, pbusniess, pgs, cond, desig);
            }
    }

    //_________________________Bind Grid_________________________(int payid, int pbusniess, string pgs, string pgscond, string desig)
    function getPayoutIncome(payid, pbusniess, pgs, pgscond, desig) {
        $('#progressdiv').html('<img src="../img/progress_loading.GIF" />');
        $.ajax({
            type: "POST",
            url: "PayoutReport.asmx/getpayoutbusiness",
            data: "{payid:'" + payid + "',pbusniess:'" + pbusniess + "',pgs:'" + pgs + "',pgscond:'" + pgscond + "',desig:'" + desig + "'}",
            contentType: "application/json; charset=utf-8",
            dataType: "json",
            success: BindActivetionRequest1,
            error: function (xhr, status, error) {

            }

        });
    }
    function BindActivetionRequest1(msg) {

        var table = '';
        var jsonData = msg.d;
        for (var iCount = 0; iCount < jsonData.length; iCount++) {
            var row = '<tr>';
            row += '<td>' + (iCount + 1) + '</td>';
            row += '<td>' + jsonData[iCount].Loginid + '</td>';
            row += '<td>' + jsonData[iCount].fullName + '</td>';
            row += '<td>' + jsonData[iCount].ELB + '</td>';
            row += '<td>' + jsonData[iCount].qualifiedSTATUS + '</td>';
            row += '<td>' + jsonData[iCount].qualifiedDLeg + '</td>';
            row += '<td>' + jsonData[iCount].chairmanGFPoint + '</td>';
            row += '<td>' + jsonData[iCount].Yepbrate + '</td>';
            row += '<td>' + jsonData[iCount].Mobile + '</td>';
            row += '<td>' + jsonData[iCount].singleLegIncome + '</td>';
            row += '<td>' + jsonData[iCount].llpv + '</td>';
            row += '<td>' + jsonData[iCount].PVIncome + '</td>';
            row += '<td>' + jsonData[iCount].lpv + '</td>';
            row += '<td>' + jsonData[iCount].CALB + '</td>';
            row += '<td>' + jsonData[iCount].netpayble + '</td>';
            row += '<td>' + jsonData[iCount].travelBonus + '</td>';
            row += '<td>' + jsonData[iCount].totalincome + '</td>';
            row += '</tr>';
            table += row;
        }
        $('#tdpayoutno').html(' Payout No: ' + $("#ctl00_ContentPlaceHolder1_ddlpayout option:selected").text() + '   ');
        $('#repMsg').html(table);
        $('#example').dataTable().val(table);
        $('#progressdiv').html("");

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
        var table = '<option  value="-1" >--Select--</option>';
        var jsonData = msg.d;
        for (var iCount = 0; iCount < jsonData.length; iCount++) {
            table += '<option value=' + jsonData[iCount].gbp + '>' + jsonData[iCount].randomid + '</option>';
        }
        $("#<%=designation.ClientID%>").html(table);
    }

    function callPrint() {
        w = window.open("printwelcome.htm?name=Business Payout", "", "location=0,status=1,scrollbars=1,width=1000,height=650");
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
                        <h2>Business Report</h2>
                        <span>Business Report List</span>
                    </div>
                </div>
                <div class="col-md-8 column" style="display:none">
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

                <div class="row">
                    <div class="col-md-12">
                        <div class="inbox-sec">
                            <div class="row">

                                <div class="col-sm-12">
                                    <div class="inbox-lists">
                                        <div class="inbox-action mainheading">
                                            <h4><i class="fa fa-credit-card"></i>Filter</h4>
                                        </div>
                                        <div id="errorDiv">
                                            <button data-dismiss="alert" class="close">
                                                </button>
                                            <asp:Label ID="lblmsg" runat="server"></asp:Label>
                                        </div>

                                        <div class="mesages-lists">
                                            <div id="searchDir" class="stepsForm sf-theme-red">
                                                <div class="ng-pristine ng-valid">
                                                    <div id="payout" class="row">
                                                        <div id="business" class="col-sm-12">

                                                            <div class="col-sm-6">
                                                                <label>
                                                                    Cut-Off Month<span style="color: Red;">*</span></label>
                                                                <div class="sf_columns">
                                                                    <select data-placeholder="-- Select Company --" class="span8" runat="server" id="ddlpayout"
                                                                        tabindex="1">
                                                                    </select>
                                                                </div>
                                                            </div>

                                                            <div class="col-sm-6  ">
                                                                <label>
                                                                    Current Designation</label>
                                                                <div class="sf_columns">
                                                                    <select data-placeholder="-- Select Business --" class="span8" runat="server" id="designation"
                                                                        tabindex="2">
                                                                    </select>
                                                                </div>
                                                            </div>

                                                        </div>
                                                    </div>
                                                    <div class="row">
                                                        <div id="Div1" class="col-sm-12">
                                                            <div class="col-sm-6 ">
                                                                <label>
                                                                    Personal Business<span style="color: Red;">*</span></label>
                                                                <div class="sf_columns">
                                                                    <select data-placeholder="-- Select Business --" class="span8" runat="server" id="ddlbusiness"
                                                                        tabindex="2">
                                                                        <option value="0">-- Select --</option>
                                                                        <option value="1">ALL (PS>=0)</option>
                                                                        <option value="2">With PS (PS>0)</option>
                                                                        <option value="3">Without PS (PS=0)</option>
                                                                    </select>
                                                                </div>
                                                            </div>

                                                            <div class="col-sm-6">
                                                                <label>
                                                                    Enter PGS ( PV )<span style="color: Red;">*</span>
                                                                </label>
                                                                <div class="sf_columns">
                                                                    <input data-placeholder="Enter PGS Amount" class="mobile-phone10" type="text" runat="server"
                                                                        id="txtpgs" tabindex="1" />
                                                                    <select data-placeholder="-- Select Condation --" class="mobile-phone91" runat="server" id="ddlcond"
                                                                        tabindex="1">
                                                                        <option value="=>">>=</option>
                                                                        <option value="=">=</option>
                                                                        <option value=">">></option>
                                                                        <option value="=<"><=</option>
                                                                        <option value="<"><</option>
                                                                    </select>
                                                                </div>
                                                            </div>

                                                        </div>
                                                    </div>
                                                    <div class="col-sm-12">
                                                        <div class="col-sm-12 text-center">
                                                            <button type="button" id="btnlistvoucher" onclick="return FilterListEvoucher();"
                                                                class="btn btn-warning">
                                                                Search</button>
                                                        </div>
                                                        <div>
                                                            <div id="progressdiv" class="span12 center" style="text-align: center;">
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
                    </div>
                    <!-- END EVOUCHER DETAILS -->
                </div>
                <!-- END FORM-->



















                		<div class="inbox-sec">
					<div class="row">
						
						<div class="col-sm-12">

                <!-- EVOUCHER LIST  -->
                <div class="inbox-lists" id="grid">
            
                            <div class="inbox-action mainheading">
                                <div class="row">
                            <div class="col-sm-6">
                                <h4>
                                    <i class="fa fa-list"></i>Member Report </h4>
                                		</div>
                            <div class="col-sm-6">
                                <span class="tools"><a href="#" onclick="tableToExcel('example', 'Business Report' , 'Business Report')" class="icon-download-alt element" data-original-title="Download" data-toggle="tooltip" data-placement="top"></a><a href="javascript:;" class="icon-print element" data-original-title="Print"
                                    onclick="callPrint();" data-toggle="tooltip" data-placement="top"></a><a href="javascript:;"
                                        class="icon-chevron-down"></a></span>
                                </div>
                            </div>
                                    </div>  

                                <div class="mesages-lists">
									
									<div class="slimScrollDiv" style="position: relative; overflow: hidden; width: 100%;">
								  
								
								<div class="row">


                            <div class="col-sm-12" id="printT">
                                <div  class="table-d">
                                <form name="Activate">
                                    <div class="table-responsive">
                                    <table class="table table-striped table-bordered" style="width: 100%; overflow: auto;"
                                        id="example">
                                        <thead>
                                            <tr style="background-color: #F0F0F0">
                                                <th colspan="17" id="tdpayoutno"></th>
                                            </tr>
                                            <tr style="background-color: #F0F0F0">
                                                <th style="width: 5%">#
                                                </th>
                                                <th style="width: 10%">Username
                                                </th>
                                                <th style="width: 20%">Name
                                                </th>
                                                <th style="width: 20%">Designation
                                                </th>
                                                <th style="width: 10%">SP. Username
                                                </th>
                                                <th style="width: 20%">SP. Name
                                                </th>
                                                <th style="width: 10%">State
                                                </th>
                                                <th style="width: 10%">City
                                                </th>
                                                <th style="width: 10%">Mobile No.
                                                </th>
                                                <th style="width: 10%">Amount
                                                </th>
                                                <th style="width: 10%">PS
                                                </th>
                                                <th style="width: 10%">PGS
                                                </th>
                                                <th style="width: 10%">TGS
                                                </th>
                                                <th style="width: 10%">CGS
                                                </th>
                                                <th class="hidden-phone" style="width: auto">QD
                                                </th>
                                                <th class="hidden-phone" style="width: 5%">QD LIne
                                                </th>
                                                <th class="hidden-phone" style="width: 10%">Total Income
                                                </th>
                                            </tr>
                                        </thead>
                                        <tbody id="repMsg">
                                        </tbody>
                                    </table>
                                        </div>
                                </form>
                                    </div>
                            </div></div></div></div>
                      
            

                <!-- END EVOUCHER LIST -->
                <!-- END PAGE CONTENT-->
            </div>
            <!-- END PAGE CONTAINER-->
       
    </div>
     </div>
    </div>
             </div>
    </div>
  
</asp:Content>
