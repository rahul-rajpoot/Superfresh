<%@ Page Title="" Language="C#" MasterPageFile="~/BOA/AdminMaster.master" AutoEventWireup="true" CodeFile="Wallet1.aspx.cs" Inherits="BOA_Wallet1" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server">
    <script type="text/javascript">
        var type_value = 0;
        var ADID = '<%= Session["MaxReg"] %>';
        jQuery(document).ready(function () {

            getCreditRewardSummary(ADID);
            getDebitRewardSummary(ADID);
            getlocktransamt(ADID, 'YEPB');
            getlockHOUSEtransamt(ADID, 'HF');
            getlockTRAVELBtransamt(ADID, 'TF');
            letlockcgrc(ADID, 'CGRC');
            letlockcar(ADID, 'CF');
            last5ALC(ADID, 'TDS')
        });
        //lbl5gp1 lblppm1 lbl5gp2 lblppm2 lbl5gp3 lblppm3 lbl5gp4 lblppm4 lbl5gp5 lblppm5 lbltotal5gp lbltotalppm






        function getCreditRewardSummary(loginid) {

            $.ajax({
                type: "POST",
                url: "../BOM/GetdataPayout.asmx/last5Credit",
                data: "{regno:'" + loginid + "'}",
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

            for (var iCount = 0; iCount < jsonData.length; iCount++) {
                var row = '<tr>';
                row += '<td>' + (iCount + 1) + '</td>';
                row += '<td>' + jsonData[iCount].Paydate + '</td>';
                row += '<td><label style="font-size:8pt"   title="' + jsonData[iCount].Username + '" >' + jsonData[iCount].orderdate + '..</label></td>';
                row += '<td>  ' + jsonData[iCount].GBP + ' </td>';




                row += '</tr>';
                table += row;
            }

            if (jsonData.length > 3) {
                table += '<tr> <TD></td> <TD></td><TD></td><TD><span class="span12 pull-right">   <a style="color: Blue" target="_blank" href="Statement.aspx?id=c">MORE.. </a></td></tr>   </span>';

            }


            $('#repMsg').html(table);
            //         $('#progressdiv').html("");
            //         $('#example').dataTable().val(table);
        }









        function getDebitRewardSummary(loginid) {

            $.ajax({
                type: "POST",
                url: "../BOM/GetdataPayout.asmx/last5Debit",
                data: "{regno:'" + loginid + "'}",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: BindDebitRequest,
                error: function (xhr, status, error) {

                }
            });
        }



        function BindDebitRequest(msg) {

            var table = '';
            var jsonData = msg.d;

            for (var iCount = 0; iCount < jsonData.length; iCount++) {
                var row = '<tr>';
                row += '<td>' + (iCount + 1) + '</td>';
                row += '<td>' + jsonData[iCount].Paydate + '</td>';
                row += '<td><label style="font-size:8pt"   title="' + jsonData[iCount].Username + '"            >' + jsonData[iCount].orderdate + '..</label></td>';
                row += '<td>  ' + jsonData[iCount].GBP + ' </td>';


                row += '</tr>';
                table += row;
            }
            if (jsonData.length > 3) {

                table += '<tr> <TD></td> <TD></td><TD></td><TD><span class="span12 pull-right">   <a style="color: Blue" target="_blank" href="Statement.aspx?id=d">MORE.. </a></td></tr>   </span>';
            }


            $('#repMsgDebit').html(table);
            //         $('#progressdiv').html("");
            //         $('#example').dataTable().val(table);
        }




        function getlocktransamt(loginid, transtype) {
            debugger
            $.ajax({
                type: "POST",
                url: "../BOM/GetdataPayout.asmx/last5Amount",
                data: "{regno:'" + loginid + "', transtype:'" + transtype + "'}",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: BindYEPBRequest,
                error: function (xhr, status, error) {

                }
            });
        }



        function BindYEPBRequest(msg) {

            var table = '';
            var jsonData = msg.d;

            for (var iCount = 0; iCount < jsonData.length; iCount++) {
                var row = '<tr>';
                row += '<td>' + (iCount + 1) + '</td>';
                row += '<td><label  >' + jsonData[iCount].Paydate + '</label></td>';
                row += '<td><label     title="' + jsonData[iCount].Username + '"            >' + jsonData[iCount].orderdate + '..</label></td>';
                row += '<td> <label  > ' + jsonData[iCount].GBP + '</label> </td>';




                row += '</tr>';
                table += row;
            }

            if (jsonData.length > 4) {
                table += '<tr> <TD></td> <TD></td><TD></td><TD><span class="span12 pull-right">   <a style="color: Blue" target="_blank" href="Statement.aspx?id=d">MORE.. </a></td></tr>   </span>';

            }


            $('#LockYEP').html(table);
            //         $('#progressdiv').html("");
            //         $('#example').dataTable().val(table);
        }

        function getlockHOUSEtransamt(loginid, transtype) {
            debugger
            $.ajax({
                type: "POST",
                url: "../BOM/GetdataPayout.asmx/last5Amount",
                data: "{regno:'" + loginid + "', transtype:'" + transtype + "'}",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: BindHOUSBRequest,
                error: function (xhr, status, error) {

                }
            });
        }



        function BindHOUSBRequest(msg) {

            var table = '';
            var jsonData = msg.d;

            for (var iCount = 0; iCount < jsonData.length; iCount++) {
                var row = '<tr>';
                row += '<td>' + (iCount + 1) + '</td>';
                row += '<td><label  >' + jsonData[iCount].Paydate + '</label></td>';
                row += '<td><label     title="' + jsonData[iCount].Username + '"            >' + jsonData[iCount].orderdate + '..</label></td>';
                row += '<td> <label  > ' + jsonData[iCount].GBP + '</label> </td>';




                row += '</tr>';
                table += row;
            }

            if (jsonData.length > 4) {
                table += '<tr> <TD></td> <TD></td><TD></td><TD><span class="span12 pull-right">   <a style="color: Blue" target="_blank" href="Statement.aspx?id=d">MORE.. </a></td></tr>   </span>';

            }


            $('#LockHouse').html(table);
            //         $('#progressdiv').html("");
            //         $('#example').dataTable().val(table);
        }


        function getlockTRAVELBtransamt(loginid, transtype) {
            debugger
            $.ajax({
                type: "POST",
                url: "../BOM/GetdataPayout.asmx/last5Amount",
                data: "{regno:'" + loginid + "', transtype:'" + transtype + "'}",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: BindTRAVELBRequest,
                error: function (xhr, status, error) {

                }
            });
        }



        function BindTRAVELBRequest(msg) {

            var table = '';
            var jsonData = msg.d;

            for (var iCount = 0; iCount < jsonData.length; iCount++) {
                var row = '<tr>';
                row += '<td>' + (iCount + 1) + '</td>';
                row += '<td><label  >' + jsonData[iCount].Paydate + '</label></td>';
                row += '<td><label     title="' + jsonData[iCount].Username + '"            >' + jsonData[iCount].orderdate + '..</label></td>';
                row += '<td> <label  > ' + jsonData[iCount].GBP + '</label> </td>';




                row += '</tr>';
                table += row;
            }

            if (jsonData.length > 4) {
                table += '<tr> <TD></td> <TD></td><TD></td><TD><span class="span12 pull-right">   <a style="color: Blue" target="_blank" href="Statement.aspx?id=d">MORE.. </a></td></tr>   </span>';

            }


            $('#lockTravelFund').html(table);
            //         $('#progressdiv').html("");
            //         $('#example').dataTable().val(table);
        }


        function letlockcgrc(loginid, transtype) {
            debugger
            $.ajax({
                type: "POST",
                url: "../BOM/GetdataPayout.asmx/last5Amount",
                data: "{regno:'" + loginid + "', transtype:'" + transtype + "'}",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: BindTRAVELBRequested,
                error: function (xhr, status, error) {

                }
            });
        }



        function BindTRAVELBRequested(msg) {

            var table = '';
            var jsonData = msg.d;

            for (var iCount = 0; iCount < jsonData.length; iCount++) {
                var row = '<tr>';
                row += '<td>' + (iCount + 1) + '</td>';
                row += '<td><label  >' + jsonData[iCount].Paydate + '</label></td>';
                row += '<td><label     title="' + jsonData[iCount].Username + '"            >' + jsonData[iCount].orderdate + '..</label></td>';
                row += '<td> <label  > ' + jsonData[iCount].GBP + '</label> </td>';




                row += '</tr>';
                table += row;
            }

            if (jsonData.length > 4) {
                table += '<tr> <TD></td> <TD></td><TD></td><TD><span class="span12 pull-right">   <a style="color: Blue" target="_blank" href="Statement.aspx?id=d">MORE.. </a></td></tr>   </span>';

            }


            $('#lockcgrc').html(table);
            //         $('#progressdiv').html("");
            //         $('#example').dataTable().val(table);
        }



        function last5ALC(loginid, transtype) {

            $.ajax({
                type: "POST",
                url: "../BOM/GetdataPayout.asmx/last5ALC",
                data: "{regno:'" + loginid + "', transtype:'" + transtype + "'}",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: BindALCRequested,
                error: function (xhr, status, error) {

                }
            });
        }



        function BindALCRequested(msg) {

            var table = '';
            var jsonData = msg.d;

            for (var iCount = 0; iCount < jsonData.length; iCount++) {
                var row = '<tr>';
                row += '<td>' + (iCount + 1) + '</td>';
                row += '<td><label  >' + jsonData[iCount].Paydate + '</label></td>';
                row += '<td><label     title="' + jsonData[iCount].Username + '"  >' + jsonData[iCount].orderdate + '..</label></td>';
                row += '<td> <label  > ' + jsonData[iCount].GBP + '</label> </td>';
                row += '<td> <label  > ' + jsonData[iCount].gp1 + '</label> </td>';




                row += '</tr>';
                table += row;
            }

            if (jsonData.length > 4) {
                table += '<tr> <TD></td> <TD></td><TD></td><TD><span class="span12 pull-right">   <a style="color: Blue" target="_blank" href="Statement.aspx?id=d">MORE.. </a></td></tr>   </span>';

            }


            $('#last5alc').html(table);
            //         $('#progressdiv').html("");
            //         $('#example').dataTable().val(table);
        }


        function letlockcar(loginid, transtype) {

            $.ajax({
                type: "POST",
                url: "../BOM/GetdataPayout.asmx/last5Amount",
                data: "{regno:'" + loginid + "', transtype:'" + transtype + "'}",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: BindCARRequested,
                error: function (xhr, status, error) {

                }
            });
        }



        function BindCARRequested(msg) {

            var table = '';
            var jsonData = msg.d;

            for (var iCount = 0; iCount < jsonData.length; iCount++) {
                var row = '<tr>';
                row += '<td>' + (iCount + 1) + '</td>';
                row += '<td><label  >' + jsonData[iCount].Paydate + '</label></td>';
                row += '<td><label     title="' + jsonData[iCount].Username + '"            >' + jsonData[iCount].orderdate + '..</label></td>';
                row += '<td> <label  > ' + jsonData[iCount].GBP + '</label> </td>';




                row += '</tr>';
                table += row;
            }

            if (jsonData.length > 4) {
                table += '<tr> <TD></td> <TD></td><TD></td><TD><span class="span12 pull-right">   <a style="color: Blue" target="_blank" href="Statement.aspx?id=d">MORE.. </a></td></tr>   </span>';

            }


            $('#lockcar').html(table);
            //         $('#progressdiv').html("");
            //         $('#example').dataTable().val(table);
        }

    </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">
    <div class="main-content">
        <div class="breadcrumbs">
            <ul>
                <li><a href="default.aspx" title="">Home</a></li>
                <li><a href="#/" title="">Dashboard</a></li>
            </ul>
        </div>
        <div class="heading-sec">
            <div class="row">
                <div class="col-md-4 column">
                    <div class="heading-profile">
                        <h2>Wallet 1</h2>
                        <span>Commissions</span>
                    </div>
                </div>
                <div class="col-md-8 column" style="display:none;">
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
                <div class="row">
                    <div class="col-md-12">
                        <div class="inbox-sec">
                            <div class="row">
                                <div class="col-sm-12">
                                    <div class="inbox-lists">
                                        <div class="inbox-action mainheading">
                                            <h4><i class="fa fa-book"></i>Summary</h4>
                                        </div>
                                       <%-- <div class="mesages-lists">
                                            <div id="searchDir" class="stepsForm sf-theme-red"> --%>                                               
                                                    <div class="panel">
                                                        <div class="panel-body">
                                                            <div class="row-fluid">                                                                
                                                                <div class="col-sm-12">
                                                                    <h4 class="title-store">
                                                                        <strong><i class="icon  icon-briefcase" style="vertical-align: middle;"></i>&nbsp; <a style="font-size: 15px; vertical-align: middle" href="javascript:return;">Wallet Status :</a>&nbsp;&nbsp;&nbsp;<small>Available Balance&nbsp;</small>
                                                                            <label class="label label-info" id="lbltotal" runat="server">
                                                                                0.00
                                                                            </label>
                                                                            &nbsp;&nbsp;&nbsp;
                                                                            <small style="margin-left: 82px;">Ledger Balance&nbsp;&nbsp;&nbsp;&nbsp;</small>
                                                                            <label class="label label-info" style="margin-left: 76px;" id="lblledger" runat="server">
                                                                                0.00
                                                                            </label></strong>
                                                                    </h4>
                                                                        </div>

                                                                <div class="col-sm-12">
                                                                    <div class="col-md-6" style="margin-left: 0px">

                                                                        <div class="col-sm-12">
                                                                             <h4 class="title-store">
                                                                            <strong><i class="icon icon-pushpin" style="vertical-align: middle;"></i><a style="font-size: 15px; vertical-align: middle" href="javascript:return;">&nbsp;Credit	
                                                                            </a>&nbsp;&nbsp;&nbsp;</strong>

                                                                        </h4>
                                                                            <table class="table table-borderless" style="font-size: 9pt">
                                                                                <tbody>
                                                                                    <tr>
                                                                                        <td class="span3">
                                                                                            <label id="txtmpayout1" runat="server">
                                                                                            </label>
                                                                                        </td>
                                                                                        <td>
                                                                                            <label id="FOB" runat="server">
                                                                                                0.00
                                                                                            </label>
                                                                                        </td>
                                                                                    </tr>

                                                                                    <tr>
                                                                                        <td class="span3">
                                                                                            <label id="txtmpayout5" runat="server">
                                                                                            </label>
                                                                                        </td>
                                                                                        <td>
                                                                                            <label id="lblbillionary" runat="server">
                                                                                                0.00</label>
                                                                                        </td>
                                                                                    </tr>

                                                                                     <tr>
                                                                                        <td class="span3">
                                                                                            <label id="smbtext" runat="server">
                                                                                            </label>
                                                                                        </td>
                                                                                        <td>
                                                                                            <label id="smbvalue" runat="server">
                                                                                                0.00</label>
                                                                                        </td>
                                                                                    </tr>

                                                                                </tbody>
                                                                            </table>
                                                                        </div>

                                                                    </div>

                                                                    <div class="col-md-6" >

                                                                        <div class="col-sm-12">
                                                                               <h4 class="title-store">
                                                                            <strong><i class="icon icon-pushpin" style="vertical-align: middle;"></i><a style="font-size: 15px; vertical-align: middle" href="javascript:return;">&nbsp;Debit	
                                                                            </a>&nbsp;&nbsp;&nbsp;</strong>

                                                                        </h4>
                                                                            <table class="table table-borderless" style="font-size: 9pt">
                                                                                <tbody>

                                                                                    <tr>
                                                                                        <td class="span3">
                                                                                            <label id="txtmpayout12" runat="server">
                                                                                            </label>
                                                                                        </td>
                                                                                        <td>
                                                                                            <label id="txtdeduction" runat="server">
                                                                                            </label>
                                                                                        </td>
                                                                                    </tr>
                                                                                    <tr>
                                                                                        <td class="span3">
                                                                                            <label id="txtmpayout13" runat="server">
                                                                                            </label>
                                                                                        </td>
                                                                                        <td>
                                                                                            <label id="txtpayment" runat="server">
                                                                                            </label>
                                                                                        </td>
                                                                                    </tr>


                                                                                </tbody>
                                                                            </table>

                                                                        </div>

                                                                    </div>
                                                                </div>
                                                            </div>
                                                        </div>
                                                    <%--</div>
                                                </div>--%>
                                            </div>
                                        </div>
                                    </div>
                            </div>
                        </div>
                     </div>
                 </div>
                <div class="row">
                    <div class="col-md-4">
                        <div class="inbox-sec">
                             <div class="row">
                                    <div class="col-md-12">
                                        <div class="panel" >
                                            <div class="panel-body">
                                                <div class="row-fluid">
                                                    <div class="col-sm-12">
                                                        <h4 class="title-store">
                                                            <strong><i class="icon icon-pushpin" style="vertical-align: middle;"></i><a style="font-size: 15px; vertical-align: middle" href="javascript:return;">&nbsp;Summary
                                                            </a>&nbsp;&nbsp;&nbsp;</strong>

                                                        </h4>
                                                        <table class="table table-borderless" style="font-size: 9pt">
                                                            <tbody>
                                                                <tr>
                                                                    <td class="span3">
                                                                        <label id="Label1" runat="server">
                                                                            Monthly Payout
                                                                        </label>
                                                                    </td>
                                                                    <td>
                                                                        <label id="lblmonthlypayout" runat="server">
                                                                            0.00
                                                                        </label>
                                                                    </td>
                                                                </tr>
                                                                <tr>
                                                                    <td class="span3">
                                                                        <label id="aswee" runat="server">
                                                                            Yearly Payout
                                                                        </label>
                                                                    </td>
                                                                    <td>
                                                                        <label id="lblyearly" runat="server">
                                                                            0.00
                                                                        </label>
                                                                    </td>
                                                                </tr>
                                                                <tr>
                                                                    <td class="span3">
                                                                        <label id="Label4" runat="server">
                                                                            Yearly Payout Locked
                                                                        </label>
                                                                    </td>
                                                                    <td>
                                                                        <label id="lblyearlyLocked" runat="server">
                                                                            0.00
                                                                        </label>
                                                                    </td>
                                                                </tr>
                                                                <tr>
                                                                    <td class="span3">
                                                                        <label id="Label6" runat="server">
                                                                            Recharged Amount
                                                                        </label>
                                                                    </td>
                                                                    <td>
                                                                        <label id="lblrechargeamt" runat="server">
                                                                            0.00
                                                                        </label>
                                                                    </td>
                                                                </tr>
                                                                <tr style="display:none;">
                                                                    <td class="span3">
                                                                        <label id="Label8" runat="server">
                                                                            Adjustable Locked Amount 
                                                                        </label>
                                                                    </td>
                                                                    <td>
                                                                        <label id="lbllockedamt" runat="server">
                                                                            0.00
                                                                        </label>
                                                                    </td>
                                                                </tr>
                                                            </tbody>
                                                        </table>



                                                    </div>
                                                </div>
                                            </div>


                                        </div>
                                        <div class="panel" style="height: 250px; display: none;">

                                            <div class="panel-body">
                                                <div class="row-fluid">
                                                    <div class="col-sm-12">
                                                        <h4 class="title-store">
                                                            <strong><i class="icon icon-bar-chart" style="vertical-align: middle;"></i>&nbsp;&nbsp;<a style="font-size: 15px; vertical-align: middle" href="javascript:return;">Last
                    5 Adjustable Lock </a></strong>
                                                            <hr style="margin: 0PX 0PX" />
                                                        </h4>
                                                        <table class="table table-borderless">
                                                            <thead>
                                                                <tr>
                                                                    <td>
                                                                        <strong>#</strong>
                                                                    </td>
                                                                    <td>
                                                                        <strong>Date</strong>
                                                                    </td>
                                                                    <td>
                                                                        <strong>Particular</strong>
                                                                    </td>
                                                                    <td>
                                                                        <strong>Credit</strong>
                                                                    </td>
                                                                    <td>
                                                                        <strong>Debit</strong>
                                                                    </td>
                                                                </tr>
                                                            </thead>
                                                            <tbody id="last5alc">
                                                            </tbody>
                                                        </table>
                                                    </div>
                                                </div>
                                            </div>



                                        </div>
                                        <div class="panel" style="height: 250px; display: none;">



                                            <div class="panel-body">
                                                <div class="row-fluid">
                                                    <div class="col-sm-12">
                                                        <h4 class="title-store">
                                                            <strong><i class="icon icon-bar-chart" style="vertical-align: middle;"></i>&nbsp;&nbsp;<a style="font-size: 15px; vertical-align: middle" href="javascript:return;">Last
                    5 CGRC </a></strong>
                                                            <hr style="margin: 0PX 0PX" />
                                                        </h4>
                                                        <table class="table table-borderless">
                                                            <thead>
                                                                <tr>
                                                                    <td>
                                                                        <strong>#</strong>
                                                                    </td>
                                                                    <td>
                                                                        <strong>Date</strong>
                                                                    </td>
                                                                    <td>
                                                                        <strong>Particular</strong>
                                                                    </td>
                                                                    <td>
                                                                        <strong>Lock Amt</strong>
                                                                    </td>
                                                                </tr>
                                                            </thead>
                                                            <tbody id="lockcgrc">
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
                    <div class="col-md-4">
                        <div class="inbox-sec">
                             <div class="row">
                                   <div class="col-md-12">

                                                        <div class="panel" style="height: 250px;">
                                                            <div class="panel-body">
                                                                <div class="row-fluid">
                                                                    <div class="col-sm-12">
                                                                        <h4 class="title-store">
                                                                            <strong><i class="icon icon-bar-chart" style="vertical-align: middle;"></i>&nbsp;<a style="font-size: 15px; vertical-align: middle" href="javascript:return;">Last
                                    5 Credits </a></strong>
                                                                            <hr style="margin: 0PX 0PX" />
                                                                        </h4>
                                                                        <table class="table table-borderless">
                                                                            <thead>
                                                                                <tr>
                                                                                    <td>
                                                                                        <strong>#</strong>
                                                                                    </td>
                                                                                    <td>
                                                                                        <strong>Date</strong>
                                                                                    </td>
                                                                                    <td>
                                                                                        <strong>Particular</strong>
                                                                                    </td>
                                                                                    <td>
                                                                                        <strong>Credits</strong>
                                                                                    </td>
                                                                                </tr>
                                                                            </thead>
                                                                            <tbody id="repMsg">
                                                                            </tbody>
                                                                        </table>
                                                                    </div>
                                                                </div>
                                                            </div>


                                                        </div>
                                                        <div class="panel" style="height: 250px; display: none;">

                                                            <div class="panel-body">
                                                                <div class="row-fluid">
                                                                    <div class="col-sm-12">
                                                                        <h4 class="title-store">
                                                                            <strong><i class="icon icon-bar-chart" style="vertical-align: middle;"></i>&nbsp;&nbsp;<a style="font-size: 15px; vertical-align: middle" href="javascript:return;">Last
                                    5 Travel Fund </a></strong>
                                                                            <hr style="margin: 0PX 0PX" />
                                                                        </h4>
                                                                        <table class="table table-borderless">
                                                                            <thead>
                                                                                <tr>
                                                                                    <td>
                                                                                        <strong>#</strong>
                                                                                    </td>
                                                                                    <td>
                                                                                        <strong>Date</strong>
                                                                                    </td>
                                                                                    <td>
                                                                                        <strong>Particular</strong>
                                                                                    </td>
                                                                                    <td>
                                                                                        <strong>Lock Amt</strong>
                                                                                    </td>
                                                                                </tr>
                                                                            </thead>
                                                                            <tbody id="lockTravelFund">
                                                                            </tbody>
                                                                        </table>
                                                                    </div>
                                                                </div>
                                                            </div>



                                                        </div>


                                                        <div class="panel" style="height: 250px; display: none;">

                                                            <div class="panel-body">
                                                                <div class="row-fluid">
                                                                    <div class="col-sm-12">
                                                                        <h4 class="title-store">
                                                                            <strong><i class="icon icon-bar-chart" style="vertical-align: middle;"></i>&nbsp;&nbsp;<a style="font-size: 15px; vertical-align: middle" href="javascript:return;">Last
                                    5 House Fund</a></strong>
                                                                            <hr style="margin: 0PX 0PX" />
                                                                        </h4>
                                                                        <table class="table table-borderless">
                                                                            <thead>
                                                                                <tr>
                                                                                    <td>
                                                                                        <strong>#</strong>
                                                                                    </td>
                                                                                    <td>
                                                                                        <strong>Date</strong>
                                                                                    </td>
                                                                                    <td>
                                                                                        <strong>Particular</strong>
                                                                                    </td>
                                                                                    <td>
                                                                                        <strong>Lock Amt</strong>
                                                                                    </td>
                                                                                </tr>
                                                                            </thead>
                                                                            <tbody id="LockHouse">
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
                    <div class="col-md-4">
                        <div class="inbox-sec">
                             <div class="row">
                                    <div class="col-md-12">
                                                        <div class="panel" style="height: 250px;">
                                                            <div class="panel-body">
                                                                <div class="row-fluid">
                                                                    <div class="col-sm-12">
                                                                        <h4 class="title-store">
                                                                            <strong><i class="icon icon-gift" style="vertical-align: middle;"></i><a style="font-size: 15px; vertical-align: middle" href="javascript:return;">Last
                                    5 Debits</a>&nbsp;&nbsp;&nbsp; </strong>
                                                                            <hr style="margin: 0PX 0PX" />
                                                                        </h4>
                                                                        <div class="span12 " style="text-align: center; font-size: 16; vertical-align: middle; width: 100%;">
                                                                            <table class="table table-borderless">
                                                                                <thead>
                                                                                    <tr>
                                                                                        <td>
                                                                                            <strong>#</strong>
                                                                                        </td>
                                                                                        <td>
                                                                                            <strong>Date</strong>
                                                                                        </td>
                                                                                        <td>
                                                                                            <strong>Particular</strong>
                                                                                        </td>
                                                                                        <td>
                                                                                            <strong>Debits</strong>
                                                                                        </td>
                                                                                    </tr>
                                                                                </thead>
                                                                                <tbody id="repMsgDebit">
                                                                                </tbody>
                                                                            </table>

                                                                        </div>

                                                                    </div>
                                                                </div>
                                                            </div>
                                                        </div>

                                                        <div class="panel" style="height: 250px; display: none;">
                                                            <div class="panel-body">
                                                                <div class="row-fluid">
                                                                    <div class="col-sm-12">
                                                                        <h4 class="title-store">
                                                                            <strong><i class="icon icon-gift" style="vertical-align: middle;"></i><a style="font-size: 15px; vertical-align: middle" href="javascript:return;">Last
                                    5 YEP Fund 
                                                                            </a>&nbsp;&nbsp;&nbsp; </strong>
                                                                            <hr style="margin: 5PX 0PX" />
                                                                        </h4>
                                                                        <div class="span12 " style="text-align: center; font-size: 16; font-weight: bold; vertical-align: middle; width: 100%;">
                                                                            <table class="table table-borderless">
                                                                                <thead>
                                                                                    <tr>
                                                                                        <td>
                                                                                            <strong>#</strong>
                                                                                        </td>
                                                                                        <td>
                                                                                            <strong>Date</strong>
                                                                                        </td>
                                                                                        <td>
                                                                                            <strong>Particular</strong>
                                                                                        </td>
                                                                                        <td>
                                                                                            <strong>Lock Amt</strong>
                                                                                        </td>
                                                                                    </tr>
                                                                                </thead>
                                                                                <tbody id="LockYEP">
                                                                                </tbody>
                                                                            </table>

                                                                        </div>

                                                                    </div>
                                                                </div>
                                                            </div>
                                                        </div>

                                                        <div class="panel" style="height: 250px; display: none;">
                                                            <div class="panel-body">
                                                                <div class="row-fluid">
                                                                    <div class="col-sm-12">
                                                                        <h4 class="title-store">
                                                                            <strong><i class="icon icon-gift" style="vertical-align: middle;"></i><a style="font-size: 15px; vertical-align: middle" href="javascript:return;">Last
                                    5 Car Fund 
                                                                            </a>&nbsp;&nbsp;&nbsp; </strong>
                                                                            <hr style="margin: 5PX 0PX" />
                                                                        </h4>
                                                                        <div class="span12 " style="text-align: center; font-size: 16; font-weight: bold; vertical-align: middle; width: 100%;">
                                                                            <table class="table table-borderless">
                                                                                <thead>
                                                                                    <tr>
                                                                                        <td>
                                                                                            <strong>#</strong>
                                                                                        </td>
                                                                                        <td>
                                                                                            <strong>Date</strong>
                                                                                        </td>
                                                                                        <td>
                                                                                            <strong>Particular</strong>
                                                                                        </td>
                                                                                        <td>
                                                                                            <strong>Lock Amt</strong>
                                                                                        </td>
                                                                                    </tr>
                                                                                </thead>
                                                                                <tbody id="lockcar">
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
             </div>
        </div>
     </div>
</asp:Content>

