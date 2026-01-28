<%@ Page Title="" Language="C#" MasterPageFile="~/BOA/AdminMaster.master" EnableEventValidation="false" AutoEventWireup="true" CodeFile="PayoutPayments.aspx.cs" Inherits="BOA_PayoutPayments" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server">
    <script type="text/javascript">
        var type = 0;
        jQuery(document).ready(function () {
            Searchuser();
            Getddlbank();
            GetPayout();
            $('#user').show();
            $('#amount').hide();
            $('#totalbal').hide();
            $('#payout').hide();
            $("#<%= btnpayment.ClientID%>").hide();
            $("#<%= Button1.ClientID%>").hide();
            $("#<%= Button2.ClientID%>").hide();
            $('#bindbank').hide();
            // GetProductEvoucher('', '0', '0', '0', '3');
        });
        function Searchuser() {
            $(".autosuggest1").autocomplete({
                source: function (request, response) {
                    $.ajax({
                        type: "POST",
                        contentType: "application/json; charset=utf-8",
                        url: "PayoutPayment.asmx/GetAutoCompleteuser",
                        data: "{'username':'" + $("#<%= txtusename.ClientID%>").val() + "'}",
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
        function checkrelease(values) {
            var txtbal = $('#txtbal' + values).text();
            var txtamt = $('#txtamt' + values).val();
            if (parseFloat(txtamt) > parseFloat(txtbal)) {
                $('#txtamt' + values).val(txtbal)
            }
        }
        function GetProductEvoucher(loginid, payid, balance, release, type, totalbal, findbank) {
            $.ajax({
                type: "POST",
                url: "PayoutPayment.asmx/PayoutPaymentFee",
                data: "{loginid:'" + loginid + "',payid:'" + payid + "',balance:'" + balance + "',release:'" + release + "',type:'" + type + "' ,totalbalance:'" + totalbal + "',bank:'" + findbank + "'}",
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
            var DisabledText = ''
            for (var iCount = 0; iCount < jsonData.length; iCount++) {
                DisabledText = parseFloat(jsonData[iCount].ReleaseAmt) <= 0 ? "disabled=disabled " : "";
                var row = '<tr>';
                row += '<td>' + (iCount + 1) + '</td>';
                row += '<td>' + jsonData[iCount].Username + '</td>';
                row += '<td>' + jsonData[iCount].Name + '</td>';
                row += '<td>' + jsonData[iCount].mempan + '</td>';
                row += '<td>' + jsonData[iCount].bankname + '</td>';
                row += '<td>' + jsonData[iCount].accountno + '</td>';
                row += '<td>' + jsonData[iCount].ifsccode + '</td>';

                row += '<td class="hidden-phone"><span id="txtbal' + jsonData[iCount].regno + '">' + jsonData[iCount].CurrentBalance + '</span></td>';
                row += '<td class="hidden-phone"><input type="text" class="span10" onchange="checkrelease(' + jsonData[iCount].regno + ');" id="txtamt' + jsonData[iCount].regno + '" ' + DisabledText + 'name="Amount" value=' + jsonData[iCount].ReleaseAmt + '></td>';
                row += '<td><input type="checkBox" name="check_list" checked value=' + jsonData[iCount].regno + '></td>';
                row += '</tr>';
                table += row;
            }
            var row = '<tr class="hidden">';
            row += '<td></td>';
            row += '<td></td>';
            row += '<td></td>';
            row += '<td></td>';
            row += '<td class="span6"></td>';
            row += '<td></td>';
            row += '<td></td>';
            row += '<td class="hidden-phone"><span id="txtbal0"></span></td>';
            row += '<td class="hidden-phone"><input type="text" id="txtamt0" class="span10" name="Amount" value="0"></td>';
            row += '<td><input type="checkBox" name="check_list" checked value=0></td>';
            row += '</tr>';
            table += row;
            $('#repMsg').html(table);
            $('#progressdiv').html('');
            $('#example').DataTable().val(table);

            CheckedAlll(document.Activate.check_list);

        }
        function GetPayout() {

            $.ajax({
                type: "POST",
                url: "PayoutPayment.asmx/GetPayoutnotpaid",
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
            for (var iCount = 0; iCount < jsonData.length; iCount++) {
                table += '<option value=' + jsonData[iCount].payid + '>' + jsonData[iCount].pay + '</option>';
            }
            $("#<%=ddlpayout.ClientID%>").html(table);
        }
        function Getddlbank() {

            $.ajax({
                type: "POST",
                url: "PayoutPayment.asmx/Getddlbank",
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
            var table = '<option value="0">-- Select Bank --</option>';
            var jsonData = result.d;
            for (var iCount = 0; iCount < jsonData.length; iCount++) {
                table += '<option value=' + jsonData[iCount].PayID + '>' + jsonData[iCount].pay + '</option>';
            }
            $("#<%=bankselect.ClientID%>").html(table);
        }
        function Free() {
            $('#ErrorDive').hide();
            $("#ctl00_ContentPlaceHolder1_ddlpayout").val(0);
            //  Getddlbank();
            var free_v = $("#<%= Radio_free.ClientID%>").val();
            type = free_v;
            $('#user').show();
            $('#totalbal').hide();
            $('#amount').hide();
            $('#payout').hide();
            $('#bindbank').hide();
            //  $('#amount2').hide();
            $("#<%= btnpayment.ClientID%>").show();
            $('#grid').hide();
        }
        function Pay() {
            $('#ErrorDive').hide();
            $("#ctl00_ContentPlaceHolder1_txtusename").val('');
            $("#ctl00_ContentPlaceHolder1_ddlpayout").val(0);
            $("#amount").show();

            // Getddlbank();
            var pay_v = $("#<%= Radio2.ClientID%>").val();
            type = pay_v;
            $('#payout').show();
            $('#totalbal').hide();
            $('#user').hide();
            $('#amount').hide();
            $("#<%= btnpayment.ClientID%>").show();
            $('#bindbank').hide();
            $('#grid').hide();
        }
        function Sold() {
            $('#ErrorDive').hide();
            $("#ctl00_ContentPlaceHolder1_txtusename").val('');
            $("#ctl00_ContentPlaceHolder1_ddlpayout").val(0);
            // Getddlbank();
            var sold_v = $("#<%= Radio_sold.ClientID%>").val();
            type = sold_v;

            $('#user').hide();
            $('#payout').hide();
            $('#totalbal').hide();
            $('#amount').show();
            $("#<%= btnpayment.ClientID%>").show();
            $('#bindbank').hide();
            $('#grid').hide();
        }
        function All() {
            $('#ErrorDive').hide();
            $("#ctl00_ContentPlaceHolder1_txtusename").val('');
            $("#ctl00_ContentPlaceHolder1_ddlpayout").val(0);
            // Getddlbank();
            var all_v = $("#<%= Radio1.ClientID%>").val();
            type = all_v;
            $('#user').hide();
            $('#totalbal').show();
            $('#amount').hide();
            $('#payout').hide();
            $("#<%= btnpayment.ClientID%>").show();
            $('#bindbank').hide();
            $('#grid').show();
        }
        function bank() {
            $('#ErrorDive').hide();
            $("#ctl00_ContentPlaceHolder1_txtusename").val('');
            $("#ctl00_ContentPlaceHolder1_ddlpayout").val(0);
            //Getddlbank();
            var all_v = $("#<%= rdbbank.ClientID%>").val();
            type = all_v;
            $('#user').hide();
            $('#totalbal').hide();
            $('#amount').show();
            $('#payout').hide();
            $("#<%= btnpayment.ClientID%>").show();
            $('#bindbank').show();
            $('#grid').show();
            //   location.reload();
        }
        function FilterListEvoucher() {

            var loginid = $("#<%= txtusename.ClientID%>").val();

            var payid = $("#<%= ddlpayout.ClientID%>").val();

            if (payid == null) {
                payid = 0;
            }
            if (payid == null) {
                payid = 0;
            }
            var balance = $("#<%= txtbalance.ClientID%>").val();

            if (balance == '') {
                balance = 0;
            }
            var release = $("#<%= txtbalance2.ClientID%>").val();

            if (release == '') {
                release = 0;
            }
            var totalbal = $("#<%= txttotalbal.ClientID%>").val();

            if (totalbal == '') {
                totalbal = 0;
            }
            var parm = document.getElementById('<%= bankselect.ClientID %>')
            var findbank = parm.options[parm.selectedIndex].text;

            if (type == "4") {

                if ($('#ctl00_ContentPlaceHolder1_bankselect').val() == '0') {

                    $('#ErrorDive').html("<button data-dismiss='alert alert-error' class='close'>×</button> Select Bank Name  <strong>");
                    $('#ErrorDive').removeClass().addClass('alert alert-error');
                    $('#ErrorDive').show();
                    return;
                }
                    //                else if ($('#ctl00_ContentPlaceHolder1_txtbalance').val() == '') {
                    //                    $('#ErrorDive').html("<button data-dismiss='alert' class='close'>×</button> Enter Balance Amount  <strong>");
                    //                    $('#ErrorDive').removeClass().  addClass('alert alert-error');
                    //                    $('#ErrorDive').show();
                    //                    return;

                    //                }
                else {

                    $('#ErrorDive').html("");
                    $('#ErrorDive').removeClass();
                    $('#ErrorDive').hide();
                }

            }

            if (type == "1") {

                if ($('#ctl00_ContentPlaceHolder1_txtbalance').val() == 0 && $('#ctl00_ContentPlaceHolder1_txtbalance2').val() == 0) {

                    $('#ErrorDive').html("<button data-dismiss='alert alert-error' class='close'>×</button> Please enter Amount !!  <strong>");
                    $('#ErrorDive').removeClass().addClass('alert alert-error');
                    $('#ErrorDive').show();
                    return;
                }
                    //                else if ($('#ctl00_ContentPlaceHolder1_txtbalance').val() == '') {
                    //                    $('#ErrorDive').html("<button data-dismiss='alert' class='close'>×</button> Enter Balance Amount  <strong>");
                    //                    $('#ErrorDive').removeClass().  addClass('alert alert-error');
                    //                    $('#ErrorDive').show();
                    //                    return;

                    //                }
                else {

                    $('#ErrorDive').html("");
                    $('#ErrorDive').removeClass();
                    $('#ErrorDive').hide();
                }

            }

            if (findbank == '-- Select Bank --') {
                findbank = '';
            }
            $('#progressdiv').html('<img src="../img/progress_loadings.GIF" />');
            setTimeout(function FilterListEvoucher() {
                GetProductEvoucher(loginid, payid, balance, release, type, totalbal, findbank)
            }, 100);
            $('#grid').show();
        }
        function callPrint() {
            w = window.open("printwelcome.htm?name=Payout Payment List", "", "location=0,status=1,scrollbars=1,width=1000,height=650");
            w.moveTo(0, 0);
        }
        //_______________________________________________ [Deactive]  Check Unchecked CheckBox _____________________________

        function Check(chk) {
            if (document.Activate.Check_ctr.checked == true) {
                for (i = 0; i < chk.length; i++)
                    chk[i].checked = true;
            } else {

                for (i = 0; i < chk.length; i++)
                    chk[i].checked = false;
            }
        }
        function CheckedAlll(chk) {
            for (i = 0; i < chk.length; i++)
                chk[i].checked = true;

        }
        //_______________________________________________ {Active]  Check Unchecked CheckBox _____________________________
        var noofselectedMember2 = 0;
        function GetSelectedMember() {
            $('#div4').html('<img src="../img/progress_loadings.GIF" />');
            var ts;
            var regno = '';
            var amount = '';
            for (i = 0; i < document.Activate.check_list.length; i++) {
                if (document.Activate.check_list[i].checked == true) {
                    regno += document.Activate.check_list[i].value + ",";
                    amount += document.Activate.Amount[i].value + ",";
                    noofselectedMember2 = noofselectedMember2 + 1;
                    $('#div4').html('<img src="../img/progress_loadings.GIF" />');
                }
            }
            if (noofselectedMember2 > 0) {
                '<%Session["totalregnoP"] = "' + regno + '"; %>';
                '<%Session["totalamountP"] = "' + amount + '"; %>';
                $("#<%= Button1.ClientID%>").show();
                $("#<%= Button2.ClientID%>").show();
                $("#<%= btnpayment.ClientID%>").hide();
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
                url: "PayoutPayment.asmx/setRegnoAmt",
                data: "{regno:'" + regno + "',amt:'" + amt + "' }",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: BindProductEvoucher2,
                error: function (xhr, status, error) {
                }
            });
        }
        function BindProductEvoucher2(msg11) {
            $('#div4').html('');
        }
        function view() {
            $('#div4').html('');
        }
    </script>
    <script>
        function Reset() {
            window.location = "PayoutPayments.aspx";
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

        <div class="panel-content ng-scope">
            <div id="main-content">
                <!-- BEGIN PAGE CONTAINER-->
                <div class="container-fluid">
                    <!-- BEGIN PAGE HEADER-->
                    <div class="row-fluid">
                        <div class="span12">
                            <!-- BEGIN THEME CUSTOMIZER-->
                            <!-- END THEME CUSTOMIZER-->
                            <h3 class="page-title">Incentive Payment <small>Release payment of member</small>
                            </h3>
                            <ul class="breadcrumb">
                                <li><a href="Default.aspx"><i class="icon-home"></i></a><span class="divider">&nbsp;</span></li>
                                <li><a href="javascript:;">Financial Manager</a> <span class="divider">&nbsp;</span></li>
                                <li><a href="list_voucher.aspx">Incentive Payment</a><span class="divider-last">&nbsp;</span></li>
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
                                    <div id="errorDiv" runat="server" class="alert alert-error">
                                        <button data-dismiss="alert" class="close">
                                            ×</button>
                                        <asp:Label ID="lblmsg" runat="server"></asp:Label>
                                    </div>
                                    <div id="ErrorDive">
                                    </div>
                                    <div class="widget-body">
                                        <div>
                                            <div class="control-group">
                                                <label class="control-label">
                                                    Select</label>
                                                <div class="controls">
                                                    <label class="radio">
                                                        <div class="radio" id="Div1">
                                                            <span class="checked">
                                                                <input onclick="Free();" runat="server" id="Radio_free" type="radio" name="optionsRadios1"
                                                                    value="0" style="opacity: 1;" checked="" /></span>
                                                        </div>
                                                        Single
                                                    </label>
                                                    <label class="radio">
                                                        <div class="radio" id="Div2">
                                                            <span class="checked">
                                                                <input onclick="Sold();" runat="server" id="Radio_sold" type="radio" name="optionsRadios1"
                                                                    value="1" style="opacity: 1;" /></span>
                                                        </div>
                                                        Balance Wise
                                                    </label>
                                                    <label class="radio">
                                                        <div class="radio" id="Div6">
                                                            <span class="checked">
                                                                <input onclick="Pay();" runat="server" id="Radio2" type="radio" name="optionsRadios1"
                                                                    value="2" style="opacity: 1;" /></span>
                                                        </div>
                                                        Payout Wise
                                                    </label>
                                                    <label class="radio">
                                                        <div class="radio" id="bankdiv">
                                                            <span class="checked">
                                                                <input onclick="bank();" runat="server" id="rdbbank" type="radio" name="optionsRadios1"
                                                                    value="4" style="opacity: 1;" /></span>
                                                        </div>
                                                        Bank Wise
                                                    </label>
                                                    <label class="radio">
                                                        <div class="radio" id="Div5">
                                                            <span class="checked">
                                                                <input onclick="All();" runat="server" id="Radio1" type="radio" name="optionsRadios1"
                                                                    value="3" style="opacity: 1;" /></span>
                                                        </div>
                                                        Total Bal.
                                                    </label>
                                                </div>
                                            </div>
                                        </div>
                                        <div class="clearfix">
                                        </div>
                                    </div>
                                    <div id="user" class="widget-body">
                                        <div class="span6">
                                            <div class="control-group">
                                                <label class="control-label">
                                                    UserName</label>
                                                <div class="controls">
                                                    <input type="text" class="autosuggest1 span8 classic-search" runat="server" id="txtusename" tabindex="1" />

                                                </div>
                                            </div>
                                        </div>
                                        <div class="clearfix">
                                        </div>
                                    </div>
                                    <div id="totalbal" class="widget-body">
                                        <div class="span6">
                                            <div class="control-group">
                                                <label class="control-label">
                                                    Total Balance&nbsp;>=</label>
                                                <div class="controls">
                                                    <input type="text" class="span8" runat="server" id="txttotalbal" tabindex="1" />
                                                </div>
                                            </div>
                                        </div>
                                        <div class="clearfix">
                                        </div>
                                    </div>
                                    <div id="payout" class="widget-body">
                                        <div class="span6">
                                            <div class="control-group">
                                                <label class="control-label">
                                                    Payout</label>
                                                <div class="controls">
                                                    <select data-placeholder="-- Select Company --" class="span8" runat="server" id="ddlpayout"
                                                        tabindex="-1">
                                                    </select>
                                                </div>
                                            </div>
                                        </div>
                                        <div class="clearfix">
                                        </div>
                                    </div>
                                    <div id="bindbank" class="widget-body">
                                        <div class="span6">
                                            <div class="control-group">
                                                <label class="control-label">
                                                    Bank Name</label>
                                                <div class="controls">
                                                    <select data-placeholder="-- Select Bank --" class="span8" runat="server" id="bankselect"
                                                        tabindex="-1">
                                                    </select>
                                                </div>
                                            </div>
                                        </div>
                                        <div class="clearfix">
                                        </div>
                                    </div>
                                    <div id="amount" class="widget-body">
                                        <div class="span6">
                                            <div class="control-group">
                                                <label class="control-label">
                                                    Balance Amount&nbsp;>=</label>
                                                <div class="controls">
                                                    <input type="text" class="span8" runat="server" id="txtbalance" tabindex="1" />
                                                </div>
                                            </div>
                                        </div>
                                        <div class="span6">
                                            <div id="amount2" class="control-group">
                                                <label class="control-label">
                                                    Max. Release Amt.&nbsp;=</label>
                                                <div class="controls">
                                                    <input type="text" class="span8" runat="server" id="txtbalance2" tabindex="1" />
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
                                        <div>
                                            <div id="Div3" class="control-group">
                                                <div class="controls left">
                                                    Previous Payment Lot:&nbsp;<asp:LinkButton ID="LinkButton3" runat="server" OnClick="lnkshow_Click">Commit Payment</asp:LinkButton>;&nbsp;&nbsp;<asp:LinkButton
                                                        ID="LinkButton4" runat="server" OnClick="lnkshow_Click">Rollback Payment</asp:LinkButton>;&nbsp;&nbsp;<asp:LinkButton
                                                            ID="LinkButton5" runat="server" OnClick="lnkshow_Click">Details</asp:LinkButton>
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
                                    <span class="tools"><a href="javascript:;" onclick="tableToExcel('example', 'List' , 'Payout Payment List')"
                                        class="icon-download-alt element" data-original-title="Download" data-toggle="tooltip"
                                        data-placement="top"></a><a href="javascript:;" class="icon-print element" data-original-title="Print"
                                            onclick="callPrint();" data-toggle="tooltip" data-placement="top"></a><a href="javascript:;"
                                                class="icon-chevron-down"></a></span>
                                </div>
                                <div class="widget-body" id="printT">
                                    <form name="Activate" class="form-horizontal">
                                        <table class="table table-bordered table-hover" style="width: 100%" id="example">
                                            <thead>
                                                <tr style="background-color: #F0F0F0">
                                                    <th style="width: 5%">#
                                                    </th>
                                                    <th style="width: 10%">Username
                                                    </th>
                                                    <th style="width: 20%">Name
                                                    </th>
                                                    <th style="width: 10%">Pan No.
                                                    </th>
                                                    <th style="width: 10%">Bank Name
                                                    </th>
                                                    <th style="width: 10%">Account No.
                                                    </th>
                                                    <th style="width: 10%">IFSC Code
                                                    </th>
                                                    <%-- <th style="width: 30%">
                                            Address
                                        </th>--%>
                                                    <th style="width: 10%">Current Balance
                                                    </th>
                                                    <th class="hidden-phone" style="padding-left: 55px; width: 10%">Release Amt.
                                                    </th>
                                                    <th class="hidden-phone" style="width: 5%">Select<input type="checkbox" name="Check_ctr" checked="checked" value="yes" onclick="Check(document.Activate.check_list);"
                                                        class="no-margin" />
                                                    </th>
                                                </tr>
                                            </thead>
                                            <tbody id="repMsg">
                                            </tbody>
                                        </table>
                                    </form>
                                    <div id="div4">
                                    </div>
                                    <button class="btn btn-primary" runat="server" type="button" id="btnpayment" onclick="GetSelectedMember();">
                                        <i class="icon-ok icon-white"></i>Proceed</button>
                                    <button class="btn btn-success" runat="server" type="button" id="Button1" onclick="view();"
                                        onserverclick="btnpayment_Click">
                                        <i class="icon-ok icon-white"></i>Confirm</button>
                                    <button class="btn btn-danger hidden" runat="server" type="button" id="Button2" onclick="Reset();">
                                        <i class="icon-ban-circle icon-white"></i>Cancel</button>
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
