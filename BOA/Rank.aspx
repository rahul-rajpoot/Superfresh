<%@ Page Title="" Language="C#" MasterPageFile="~/BOA/AdminMaster.master" AutoEventWireup="true" CodeFile="Rank.aspx.cs" Inherits="BOA_Rank" %>
<%@ Register Src="~/BOA/UserControl/DistributorDetails.ascx" TagPrefix="uc1" TagName="DistributorDetails" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server">
    <script type="text/javascript" src="http://ajax.googleapis.com/ajax/libs/jqueryui/1.8.1/jquery-ui.min.js"></script>
    <link rel="stylesheet" type="text/css" href="../assets/bootstrap-daterangepicker/daterangepicker.css" />
    <link rel="stylesheet" type="text/css" href="../assets/bootstrap-datepicker/css/datepicker.css" />
    <script>

        //________________________ Document Ready
        $(document).ready(function () {
            GetPayout();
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
            var table = '<option value="0">-- Select Payout ---</option>';
            var jsonData = result.d;
			var i = 1;
            for (var iCount = 0; iCount < jsonData.length; iCount++) {
                table += '<option value=' + jsonData[iCount].payid + '>' + jsonData[iCount].pay + '</option>';
				i++;
            }
			table += '<option value=' + i + '>Current Payout</option>';
            $("#<%=Sel1.ClientID%>").html(table);
        }
        //_________________________Bind Grid On Change_____________
        function chan() {
            var payid = $("#<%=Sel1.ClientID%>").val();
            if (payid == "") {
            }
            else {

               GetValue(payid);
            }
        }
        function GetValue(pay) {
		
            var r = '<%=Session["MaxReg"].ToString()%>';
            $.ajax({
                type: "POST",
                url: "getData.asmx/GetRankBV",
                data: "{regno:'" + r + "',pay:'" + pay + "'}",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: BuildRank,
                error: function (xhr, status, error) {
                    $('html, body').animate({ scrollTop: 0 }, '0.2');
                    $('#errorDiv').show();
                    $('#errorDiv').removeClass().addClass('alert alert-error');
                    $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Error, </strong>There are some technical error. Please Try Again.");
                }
            });
        }
        function BuildRank(msg) {
            var table = '';
            var jsonData = msg.d;
            $('#example').dataTable().fnDestroy();
            for (var iCount = 0; iCount < jsonData.length; iCount++) {
                var row = '<tr>';
                row += '<td>' + (iCount + 1) + '</td>';
                row += '<td><a href="Rank.aspx?id=' + jsonData[iCount].regno+'">' + jsonData[iCount].Loginid + '</a></td>';
                row += '<td  class="hidden-phone">' + jsonData[iCount].fullName + '</td>';
                row += '<td>' + jsonData[iCount].userid + '</td>';
                row += '<td align="right">' + jsonData[iCount].PBV + '/' + jsonData[iCount].lpv +'</td>';
                row += '<td  align="right">' + jsonData[iCount].GBV + '/' + jsonData[iCount].rpv + '</td>';
                row += '<td  align="right">' + jsonData[iCount].netpayble + '/' + jsonData[iCount].totalincome + '</td>';
                row += '</tr>';
                table += row;
                $("#<%=lblPSBV.ClientID%>").text(jsonData[iCount].TBV);
                $("#<%=lblGSBV.ClientID%>").text(jsonData[iCount].tds);

            }
            $('#RepMsg').html(table);
            //$('#progressdiv').html("");
        }
        
    </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">
    <div class="main-content">
        <div class="breadcrumbs">
            <ul>
                <li><a href="Default.aspx" title="">Home</a></li>
                <li><a href="#" title="">Report</a></li>
                <li><a href="#" title="">Ranking Report</a></li>
            </ul>
        </div>
        <div class="heading-sec">
            <div class="row">
                <div class="col-md-4 column">
                    <div class="heading-profile">
                        <h2>Ranking</h2>
                        <span>Ranking Report</span>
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

        <div id="errorT" runat="server"></div>

        <div class="panel-content ng-scope">
            <div class="row">
                <div class="col-md-12">
                    <div class="inbox-sec">
                        <div class="row">

                            <div class="col-sm-12">
                                <div id="errorDiv">
                                </div>
                                <div class="inbox-lists">
                                    <div class="inbox-action mainheading">
                                        <h4><i class="fa fa-filter"></i>Filter</h4>
                                    </div>
                                    <div class="mesages-lists">
                                        <div id="searchDir" class="stepsForm sf-theme-red">
                                            <form class=" ng-pristine ng-valid" action="#">
                                                <div class="row">
                                                    <div id="TbBoard" runat="server">
                <div class="row-fluid">
                    <div class="span12">
                        <div class="widget">
                            <div class="widget-title">
                                <h4>
                                    <i class="icon-user"></i>Distributor Details</h4>
                                <span class="tools"><a href="javascript:;" class="icon-chevron-down"></a></span>
                            </div>
                            <div class="widget-body">
                                <div class="row-fluid">
                                    <span class="span12">
                                        <table class="table table-striped table-bordered table-advance table-hover">
                                            <tbody>
                                                <tr>
                                                    <td width="15%">
                                                        <strong>User ID</strong>
                                                    </td>
                                                    <td width="35%">
                                                        <asp:Label ID="lbl_userid" runat="server" Text="Label"></asp:Label>
                                                    </td>
                                                    <td width="15%">
                                                        <strong>User Name</strong>
                                                    </td>
                                                    <td width="35%">
                                                        <asp:Label ID="lbl_usrename" runat="server" Text="Label"></asp:Label>
                                                    </td>
                                                </tr>
                                                <tr>
                                                    <td>
                                                        <strong>Date of Joining </strong>
                                                    </td>
                                                    <td>
                                                      <asp:Label ID="lbl_doj" runat="server" Text="Label"></asp:Label>
                                                    </td>
                                                    <td>
                                                        <strong> Designation </strong>
                                                    </td>
                                                    <td>
                                                     <asp:Label ID="lbl_designation" runat="server" Text="No Designation" ></asp:Label>
                                                    
                                                    </td>
                                                </tr>
                                                <tr>
                                                    <td>
                                                        <strong>Introducer UserID</strong>
                                                    </td>
                                                    <td>
                                                        <asp:Label ID="lbl_suserid" runat="server" Text="Label"></asp:Label>
                                                    </td>
                                                    <td>
                                                    <strong>Introducer Name</strong>
                                                    </td>
                                                    <td>
                                                    <asp:Label ID="lbl_susername" runat="server" Text="Label"></asp:Label>
                                                    </td>
                                                </tr>
                                                <tr>
                                                    <td>
                                                        <strong>PSBV/Points</strong>
                                                    </td>
                                                    <td>
                                                        <asp:Label ID="lblPSBV" runat="server" Text="0"></asp:Label>
                                                    </td>
                                                    <td>
                                                    <strong>Team SBV/Points</strong>
                                                    </td>
                                                    <td>
                                                    <asp:Label ID="lblGSBV" runat="server" Text="0"></asp:Label>
                                                    </td>
                                                </tr>
                                                   
                                            </tbody>
                                        </table>
                                    </span>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
             
            </div>

                                                </div>
                                                <div class="row">
                                                    <div class=" col-sm-6">
                                                        <label class="control-label">
                                                            Select Month
                                                        </label>
                                                        <div class="form-group span6" style="margin-bottom: 5px;">
                                                            <select data-placeholder="-- Select Payout --" class="span10" tabindex="-1" id="Sel1"
                                                            runat="server" onchange="chan();">
                                                        </select>
                                                        </div>
                                                    </div>
                                                </div>
                                            </form>
                                        </div>
                                    </div>
                                </div>
                                <!-- Inbox lists -->
                            </div>
                        </div>
                    </div>
                </div>
            </div>
            <div class="row">
                <div class="col-md-12">
                    <div class="inbox-sec">
                        <div class="row">

                            <div class="col-sm-12">
                                <div class="inbox-lists">
                                    <div class="inbox-action mainheading">
                                        <div class="row">
                                            <div class="col-sm-6">

                                                <h4><i class="fa fa-list"></i>Ranking Report</h4>
                                            </div>
                                        </div>
                                    </div>

                                    <div class="mesages-lists">

                                                <div class="row">
                                                    <div class="col-sm-12">
                                                        <div class="table-d">
                                                            <div class="table-responsive">
                                                                <table id="example" class="table table-striped table-bordered" style="width: 100%">
                                                                    <thead>
                                                                        <tr role="row">
                                                                            <th># </th>
                                                                            <th style="text-align: center;">User Name  </th>
                                                                            <th style="">Full Name</th>
                                                                            <th style="">Designation</th>
                                                                            <th style="">Current Month <br />Personal Points/PSBV</th>
                                                                            <th style="">Current Month <br />Team Points/GSBV</th>
                                                                            <th style="">Last 3 Consecutive  <br />Month Team Sales Point</th>
                                                                        </tr>
                                                                    </thead>
                                                                    <tbody id="RepMsg">
                                                                    </tbody>

                                                                   
                                                                </table>
                                                            </div>
                                                        </div>
                                                    </div>
                                                </div>
                                    </div>
                                </div>
                                <!-- Inbox lists -->
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
    <script type="text/javascript" src="../assets/bootstrap-datepicker/js/bootstrap-datepicker.js"></script>
    <script type="text/javascript" src="../assets/bootstrap-daterangepicker/date.js"></script>
    <script type="text/javascript" src="../assets/bootstrap-daterangepicker/daterangepicker.js"></script>
</asp:Content>
