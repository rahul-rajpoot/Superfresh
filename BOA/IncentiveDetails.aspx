<%@ Page Title="" Language="C#" MasterPageFile="~/BOA/AdminMaster.master" AutoEventWireup="true" CodeFile="IncentiveDetails.aspx.cs" Inherits="BOA_IncentiveDetail" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server">
    <script type="text/javascript">
        var type = 0;
        jQuery(document).ready(function () {

            $('#user').show();
            $('#amount').hide();
            $('#totalbal').hide();
            $('#payout').hide();
            // GetProductEvoucher('', '0', '0', '0', '3');
        });

        function GetProductEvoucher(condition, amount) {
            $.ajax({
                type: "POST",
                url: "PayoutPayment.asmx/GrahakBalance",
                data: "{condition:'" + condition + "',amount:'" + amount + "'}",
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
                row += '<td>' + jsonData[iCount].Username + '</td>';
                row += '<td>' + jsonData[iCount].Name + '</td>';
                row += '<td>' + jsonData[iCount].Spousername + '</td>';
                row += '<td>' + jsonData[iCount].mempan + '</td>';
                row += '<td class="hidden-phone">' + jsonData[iCount].Sponame + '</td>';
                row += '<td class="hidden-phone">' + jsonData[iCount].CurrentBalance + '</td>';
                row += '<td class="hidden-phone">' + jsonData[iCount].ReleaseAmt + '</td>';
                row += '</tr>';
                table += row;
            }
            $('#repMsg').html(table);
            $('#progressdiv').html('');
            $('#example').dataTable().val(table);
        }

        function FilterListEvoucher() {
            var parm = document.getElementById('<%= Select1.ClientID %>')
            var condition = parm.options[parm.selectedIndex].text;
            var amount = $("#<%= Text1.ClientID%>").val();
            if (amount == '') {
                amount = 0;
            }
            $('#progressdiv').html('<img src="../img/progress_loadings.GIF" />');
            setTimeout(function FilterListEvoucher() {
                GetProductEvoucher(condition, amount)
            }, 100);
            $('#grid').show();
        }
        function callPrint() {
            w = window.open("printwelcome.htm?name=Distributor Balance", "", "location=0,status=1,scrollbars=1,width=1000,height=650");
            w.moveTo(0, 0);
        }
        //_______________________________________________ [Deactive]  Check Unchecked CheckBox _____________________________

        //_______________________________________________ {Active]  Check Unchecked CheckBox _____________________________
        var noofselectedMember2 = 0;
        function GetSelectedMember() {
            var ts;
            var regno = '';
            var amount = '';
            for (i = 0; i < document.Activate.check_list.length; i++) {
                if (document.Activate.check_list[i].checked == true) {
                    regno += document.Activate.check_list[i].value + ",";
                    amount += document.Activate.Amount[i].value + ",";
                    noofselectedMember2 = noofselectedMember2 + 1;
                }
            }
            if (noofselectedMember2 > 0) {
                '<%Session["totalregnoP"] = "' + regno + '"; %>';
                '<%Session["totalamountP"] = "' + amount + '"; %>';
                SetSession(regno, amount);
            }
            else {
                $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> You have select  <strong>" + noofselectedMember2 + "</strong> Members please select at least one member. !!");
                $('#errorDiv').removeClass().addClass("alert alert-info");
                $('#errorDiv').show();
            }
        }
        function SetSession(regno, amt) {
            $.ajax({
                type: "POST",
                url: "getData.asmx/setRegnoAmt",
                data: "{regno:'" + regno + "',amt:'" + amt + "' }",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: BindProductEvoucher2,
                error: function (xhr, status, error) {
                }
            });
        }
        function BindProductEvoucher2(msg11) {

        }
    </script>
    <script>
        function Reset() {
            window.location = "IncentiveDetail.aspx";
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
                <div class="col-md-8 column" style="display:none">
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

        <div class="panel-content ng-scope">
            <div id="main-content">
                <!-- BEGIN PAGE CONTAINER-->
                <div class="container-fluid">
                    <!-- BEGIN PAGE HEADER-->
                    <div class="row-fluid">
                        <div class="span12">
                            <!-- BEGIN THEME CUSTOMIZER-->
                            <!-- END THEME CUSTOMIZER-->
                            <h3 class="page-title">Distributor Balance <small>Total Balance Of Distributor</small>
                            </h3>
                            <ul class="breadcrumb">
                                <li><a href="Default.aspx"><i class="icon-home"></i></a><span class="divider">&nbsp;</span></li>
                                <li><a href="#">Financial Manager</a> <span class="divider">&nbsp;</span></li>
                                <li><a href="list_voucher.aspx">Distributor Balance</a><span class="divider-last">&nbsp;</span></li>
                                <li class="pull-right search-wrap">
                                    <form class="hidden-phone" action="MemberSearch.aspx" method="get">
                                        <div class="search-input-area">
                                            <input id="Quick_member_Serch" class="search-query" type="text" placeholder="Quick Member Search">
                                            <i class="icon-search" id="btn_QuickMemberSearch"></i>
                                        </div>
                                    </form>
                                </li>
                            </ul>
                        </div>
                    </div>
                    <!-- END PAGE HEADER-->
                    <!-- BEGIN PAGE CONTENT-->
                    <!-- BEGIN FORM-->
                    <div class="form-horizontal">
                        <div class="row-fluid">
                            <div class="span12">
                                <div class="widget">
                                    <div class="widget-title">
                                        <h4>
                                            <i class="icon-credit-card"></i>Filter</h4>
                                        <span class="tools"><a href="javascript:;" class="icon-chevron-down"></a></span>
                                    </div>
                                    <div id="errorDiv" runat="server" visible="false" class="alert alert-error">
                                        <button data-dismiss="alert" class="close">
                                            ×</button>
                                        <asp:Label ID="lblmsg" runat="server"></asp:Label>
                                    </div>
                                    <div class="widget-body">
                                        <div class="span6">
                                            <div class="control-group">
                                                <label class="control-label">
                                                    Balance</label>
                                                <div class="controls">
                                                    <select data-placeholder="-- Select Company --" class="span3" runat="server" id="Select1"
                                                        tabindex="-1">
                                                        <option value="0">Select</option>
                                                        <option value="1">=</option>
                                                        <option value="2">></option>
                                                        <option value="3"><</option>
                                                        <option value="4">>=</option>
                                                        <option value="5"><=</option>
                                                    </select><input type="text" class="span5" runat="server" id="Text1" tabindex="1" />
                                                </div>
                                            </div>
                                        </div>
                                        <div class="span6">
                                            <div class="control-group">
                                                <label class="control-label">
                                                </label>
                                                <div class="controls">
                                                    <input type="checkBox" name="check_list" value="1" onclick="Check(document.Activate.check_list);">Current
                                            Balance
                                                </div>
                                            </div>
                                        </div>
                                        <div class="clearfix">
                                        </div>
                                    </div>
                                    <div class="widget-body">
                                        <div class="span6">
                                            <div class="controls right">
                                                <div class="controls right">
                                                    <div id="progressdiv" class="span6">
                                                    </div>
                                                    <button type="button" id="btnlistvoucher" onclick="return FilterListEvoucher();"
                                                        class="btn btn-success">
                                                        <i class="icon-list"></i>Search</button>
                                                </div>
                                            </div>
                                        </div>
                                    </div>
                                    <br clear="all">
                                </div>
                            </div>
                        </div>
                        <!-- END EVOUCHER DETAILS -->
                    </div>
                    <!-- END FORM-->
                    <!-- EVOUCHER LIST  -->
                    <div class="row-fluid" id="grid">
                        <div class="span12">
                            <div class="widget">
                                <div class="widget-title">
                                    <h4>
                                        <i class="icon-list-ol"></i>Member List
                                    </h4>
                                    <span class="tools"><a href="javascript:;" class="icon-download-alt element" data-original-title="Download"
                                        data-toggle="tooltip" data-placement="top"></a><a href="javascript:;" class="icon-print element"
                                            data-original-title="Print" onclick="callPrint();" data-toggle="tooltip" data-placement="top"></a><a href="javascript:;" class="icon-chevron-down"></a></span>
                                </div>
                                <div class="widget-body" id="printT">
                                    <form name="Activate" class="form-horizontal">
                                        <table class="table table-bordered table-hover" id="example">
                                            <thead>
                                                <tr style="background-color: #F0F0F0">
                                                    <th>#
                                                    </th>
                                                    <th>User Name
                                                    </th>
                                                    <th>Name
                                                    </th>
                                                    <th>Sponsor ID
                                                    </th>
                                                    <th>Pan No.
                                                    </th>
                                                    <th width="100px">Released Balance
                                                    </th>
                                                    <th width="100px">Available Balance
                                                    </th>
                                                    <th width="100px">Ledger Balance
                                                    </th>
                                                </tr>
                                            </thead>
                                            <tbody id="repMsg">
                                            </tbody>
                                        </table>
                                    </form>
                                </div>
                            </div>
                        </div>
                    </div>
                    <!-- END EVOUCHER LIST -->
                    <!-- END PAGE CONTENT-->
                </div>
                <!-- END PAGE CONTAINER-->
            </div>
        </div>
    </div>
</asp:Content>