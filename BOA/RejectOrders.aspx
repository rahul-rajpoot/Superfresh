<%@ Page Title="" Language="C#" MasterPageFile="~/BOA/AdminMaster.master" AutoEventWireup="true" CodeFile="RejectOrders.aspx.cs" Inherits="BOA_RejectOrders" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server">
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
    <!--- PAGE SPECIFIC SCRIPTS ENDS -->
    <script type="text/javascript">
        var type_value = 0;
        jQuery(document).ready(function () {
            $('#progressdiv').fadeTo('slow', .6); //E6E6E6
            $('#progressdiv').html('<div   style="background-color:white;position: absolute;top:0;left:0;width: 100%;height:300%;z-index:100;-moz-opacity: 0.8;opacity:.80;filter: alpha(opacity=80);"><img src="../img/progress_loadings.GIF" style="background-color:#E6E6E6;position:fixed; top:50%; left:55%;" /></div>');
            var orderno = getUrlVars()["id"];
            if (orderno == undefined) {

                setTimeout(function FilterListEvoucher() { getPendingdispatch('', '', '', '', '2') }, 100);
                $('#txtlabelshow').hide();
                $('#txtdismode').hide();
                $('#Deatail').hide();
            }
            else {
                getPending2(orderno);
                getProductdetails(orderno);
                $('#txtsearch').hide();
                $('#txtgrid').hide();
                $('#txtlabelshow').show();
                $('#txtdismode').show();
                $('#Deatail').show();
            }
        });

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
        function updatestatus() {
            var orderno = getUrlVars()["id"];
            var selctedval = $('input[name=rdbage]:checked').val();
            if (selctedval != '' && typeof selctedval != 'undefined') {
            }
            else {
                alert('Please select Confirm Or Reject')
            }
            var errortext = '';
            $("#<%= btSubmit.ClientID%>").attr("disabled", "disabled");
            $.ajax({
                type: "POST",
                url: "getData.asmx/updatestatus",
                data: "{status:'" + selctedval + "',orderno:'" + orderno + "'}",
                dataType: "json",
                contentType: "application/json; charset=utf-8",
                success: binddetail,
                error: function (xhr, status, error) {
                }
            });
            function binddetail() {

                if (selctedval == '1') {
                    $("#btSubmit").attr("disabled", "disabled");
                    $('html, body').animate({ scrollTop: 0 }, '0.2');
                    $('#errorDiv').html("" + '<%=  MSG.Show("OrderConfirm") %>' + "");
                    $('#errorDiv').removeClass().addClass("<button data-dismiss='alert' class='close'>×</button> alert alert-success");
                    $('#errorDiv').show();
                }
                else {
                    $("#btSubmit").attr("disabled", "disabled");
                    $('html, body').animate({ scrollTop: 0 }, '0.2');
                    $('#errorDiv').html("" + '<%=  MSG.Show("orderreject") %>' + "");
                    $('#errorDiv').removeClass().addClass("<button data-dismiss='alert' class='close'>×</button> alert alert-error");
                    $('#errorDiv').show();

                }
            }
        }
        //_________________________Bind Grid_________________________
        function getPendingdispatch(loginid, datefrom, dateto, orderno, ostatus) {

            $.ajax({
                type: "POST",
                url: "getData.asmx/getRejectOrder",
                data: "{loginid:'" + loginid + "',solddate_from:'" + datefrom + "',solddate_to:'" + dateto + "',orderno:'" + orderno + "',status:'" + ostatus + "'}",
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
                row += '<td class="hidden-phone">' + jsonData[iCount].Username + '</td>';
                row += '<td><a target="_blank" href="PrintProductInvoice.aspx?id=' + jsonData[iCount].mpoid + '&n=O"> <span class="label label-' + jsonData[iCount].Activeclass + '">' + jsonData[iCount].orderno + '</span></a></td>';
                row += '<td>' + jsonData[iCount].orderdate + '</td>';
                row += '<td class="hidden-phone">' + jsonData[iCount].totalamount + '</td>';
                row += '<td class="hidden-phone">' + jsonData[iCount].bv + '</td>';
                row += '<td class="hidden-phone">' + jsonData[iCount].Packname + '</td>';
                row += '<td class="hidden-phone">' + jsonData[iCount].Couriername + '</td>';
                if (jsonData[iCount].changestatus == '--Select--') {
                    row += '<td class="hidden-phone">N/A</td>';
                }
                else {
                    row += '<td class="hidden-phone">' + jsonData[iCount].changestatus + '</td>';
                }
                row += '<td class="hidden-phone">' + jsonData[iCount].oActive + '</td>';
                row += '<td class="hidden-phone"><a href="ViewProductdetails.aspx?id=' + jsonData[iCount].mpoid + '"><span class="label label-' + jsonData[iCount].Activeclass + '">' + jsonData[iCount].noofitems + '</span></a></td>';
                if (jsonData[iCount].Active == 'Pending') {
                    row += '<td style="text-decoration:none;"><span class="label label-' + jsonData[iCount].Activeclass + '">' + jsonData[iCount].Active + '</span></td>';
                }
                else {
                    row += '<td style="text-decoration:none;"><a href="#"> <span class="label label-' + jsonData[iCount].Activeclass + '">' + jsonData[iCount].Active + '</span></a></td>';
                }
                row += '</tr>';
                table += row;
            }
            $('#repMsg').html(table);
            $('#progressdiv').html("");
            $('#example').dataTable().val(table);
        }
        //______________________________________________Evoucher Type Select______________________________

        function Free() {
            var free_v = $("#<%= Radio_free.ClientID%>").val();
            type_value = free_v;
        }

        function Sold() {
            var sold_v = $("#<%= Radio_sold.ClientID%>").val();
            type_value = sold_v;
        }
        function reject() {
            var reject_v = $("#<%= Radio_reject.ClientID%>").val();
            type_value = reject_v;
        }

        //_______________________________________________ Filter Kid, Username and Sale Date on List Evoucher Button _________________________________________

        function FilterListEvoucher() {
            var calender = $('#form-date-range').text();
            var orderno = $("#<%=txtorderno.ClientID%>").val();
            var loginid = $("#<%=txtUserName.ClientID%>").val();
            $('#progressdiv').html('<img src="../img/progress_loadings.GIF" />');
            setTimeout(function FilterListEvoucher() { getPendingdispatch(loginid, $('#datepicker').val(), $('#datepicker1').val(), orderno, type_value) }, 100);
        }

        //---------------------------------------for printing-------------------------
        function callPrint() {
            w = window.open("printwelcome.htm?name=E-Voucher List", "", "location=0,status=1,scrollbars=1,width=1000,height=650");
            w.moveTo(0, 0);
        }
        //--------------------------------Bind Label------------------------
        function getPending2(mpoid) {
            $.ajax({
                type: "POST",
                url: "getData.asmx/getPending2",
                data: "{mpoid:" + mpoid + "}",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: bindDetail1,
                error: function (xhr, status, error) {
                    $('#errorDiv').html("" + '<%=  MSG.Show("Invalid_UserId") %>' + "");
                    $('#errorDiv').addClass("alert alert-error");
                    $('#errorDiv').show();
                }
            });
            }
            function bindDetail1(msg) {
                var jsonData = msg.d;

                if (jsonData.length > 0) {
                    var Susername = document.getElementById("lblusername");
                    var id = document.getElementById("Label2");
                    var ordernumber = document.getElementById("lblOrderNo");
                    var package = document.getElementById("lblPackage");
                    var orderdate = document.getElementById("lblOrderdate");
                    var paymod = document.getElementById("lblpaymode");
                    var paydat = document.getElementById("lblpaydate");
                    var paybname = document.getElementById("lblbankname");
                    var paybv = document.getElementById("lblbv");
                    var payref = document.getElementById("lblrefno");
                    var payqty = document.getElementById("lblq");
                    var payremark = document.getElementById("Label1");
                    $('#errorDiv').hide();
                    for (var iCount = 0; iCount < jsonData.length; iCount++) {
                        Susername.innerHTML = (jsonData[0].Username);
                        id.innerHTML = (jsonData[0].deliverstatus);
                        ordernumber.innerHTML = (jsonData[0].orderno);
                        package.innerHTML = (jsonData[0].totalamount);
                        orderdate.innerHTML = (jsonData[0].orderdate);
                        paymod.innerHTML = (jsonData[0].paymentmode);
                        paydat.innerHTML = (jsonData[0].Paydate);
                        paybname.innerHTML = (jsonData[0].Bankname);
                        payref.innerHTML = (jsonData[0].Refno);
                        paybv.innerHTML = (jsonData[0].BV);
                        payqty.innerHTML = (jsonData[0].pdid);
                        payremark.innerHTML = (jsonData[0].Remark);
                    }
                }
                else {

                    Susername.innerHTML = "";
                    id.innerHTML = "";
                    ordernumber.innerHTML = "";
                    package.innerHTML = "";
                    orderdate.innerHTML = "";
                    paymod.innerHTML = "";
                    paydat.innerHTML = "";
                    paybname.innerHTML = "";
                    payref.innerHTML = "";
                    paybv.innerHTML = "";
                    payqty.innerHTML = "";
                    payremark.innerHTML = "";
                    $('#errorDiv').html("" + '<%=  MSG.Show("No_Record") %>' + "");
                    $('#errorDiv').addClass("alert alert-error");
                    $('#errorDiv').show();
                    return false;
                }
            }

            function GetChangeOrderStatus() {
                var mpoid1 = getUrlVars()["id"];
                var errorText = '';
                var selctedval = $('input[name=rdbage]:checked').val();
                if (selctedval != '' && typeof selctedval != 'undefined') {

                }
                else {
                    alert('Please Select Order Status')
                }

                if (errorText != '') {
                    $('html, body').animate({ scrollTop: 0 }, '0.2');
                    $('#errorDiv').html(errorText);
                    $('#errorDiv').addClass("alert alert-error");
                    $('#errorDiv').show();
                    return false;
                }
                else {
                    $('#errorDiv').hide();
                }

                $.ajax({
                    type: "POST",
                    url: "getData.asmx/getOrderStatus",
                    data: "{MPOID:'" + mpoid1 + "', orderstatus:'" + dispmode + "'}",

                    contentType: "application/json; charset=utf-8",
                    dataType: "json",
                    success: showSuccess,
                    error: function (xhr, status, error) {
                        $('html, body').animate({ scrollTop: 0 }, '0.2');

                        $('#errorDiv').html("" + '<%=  MSG.Show("Dispatch_success") %>' + "");
                        $('#errorDiv').addClass("<button data-dismiss='alert' class='close'>×</button> alert alert-success");
                        $('#errorDiv').show();

                    }
                });
            }
            function showSuccess(msg) {

                $('html, body').animate({ scrollTop: 0 }, '0.2');

                $('#errorDiv').html("" + '<%=  MSG.Show("Dispatch_success") %>' + "");
            $('#errorDiv').removeClass().addClass("<button data-dismiss='alert' class='close'>×</button> alert alert-success");
            $('#errorDiv').show();

        }
        function getProductdetails(mpoid) {
            $.ajax({
                type: "POST",
                url: "getData.asmx/getProductdetails",
                data: "{mpoid:'" + mpoid + "'}",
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
                row += '<td>' + jsonData[iCount].Companyname + '</td>';
                row += '<td>' + jsonData[iCount].Categoryname + '</td>';
                row += '<td>' + jsonData[iCount].Activeclass + '</td>';
                row += '<td>' + jsonData[iCount].noofitems + '</td>';
                row += '<td>' + jsonData[iCount].Packname + '</td>';

                row += '</tr>';
                table += row;
            }
            $('#Tbody1').html(table);
            $('#Table1').dataTable().val(table);

        }

        function redic() {

            if (confpay == '0') {

                //   window.location = "ActivateM.aspx?Usename='" + $("#<%=txtUserName.ClientID%>").val() + "'";
            }
            else {
                //  window.location = "ActivationDetails.aspx?Usename='" + $("#<%=txtUserName.ClientID%>").val() + "'";
            }
        }

        //_____________________ Reset Button _______

        function Reset() {
            window.location = "ConfirmOrders.aspx";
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
                            <h3 class="page-title">Rejected Order <small>rejected order of member</small>
                            </h3>
                            <ul class="breadcrumb">
                                <li><a href="Default.aspx"><i class="icon-home"></i></a><span class="divider">&nbsp;</span></li>
                                <li><a href="#">Voucher Delivery</a> <span class="divider">&nbsp;</span></li>
                                <li><a href="RejectOrder.aspx">Rejected Order</a><span class="divider-last">&nbsp;</span></li>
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
                        <!-- EVOUCHER DETAILS -->
                        <div class="row-fluid" id="txtsearch">
                            <div class="span12">
                                <div class="widget">
                                    <div class="widget-title">
                                        <h4>
                                            <i class="icon-credit-card"></i>Rejected Order</h4>
                                        <span class="tools"><a href="javascript:;" class="icon-chevron-down"></a></span>
                                    </div>
                                    <div>
                                    </div>
                                    <div class="widget-body">
                                        <div class="span6">
                                            <div class="control-group">
                                                <label class="control-label">
                                                    User Name</label>
                                                <div class="controls input-icon">
                                                    <input type="text" id="txtUserName" class="span8" runat="server" />
                                                    <span id="span_id_fname" class="input-warning "><i id="progressicon_text"></i></span>
                                                </div>
                                            </div>
                                        </div>
                                        <div class="span6">
                                            <div class="control-group">
                                                <label class="control-label">
                                                    Select Order Date
                                                </label>
                                                <div class="controls">
                                                    <input class="span4" type="text" id="datepicker"><b> - </b>
                                                    <input class="span4" type="text" id="datepicker1">
                                                    <%--<div id="form-date-range" class="btn">
                                                <i class="icon-calendar"></i>&nbsp;<span></span> <b class="caret"></b>
                                            </div>--%>
                                                </div>
                                            </div>
                                        </div>
                                        <div class="clearfix">
                                        </div>
                                    </div>
                                    <div class="widget-body">
                                        <div class="span6">
                                            <div class="control-group">
                                                <label class="control-label">
                                                    Order Number</label>
                                                <div class="controls input-icon">
                                                    <input type="text" id="txtorderno" class="span8" runat="server" />
                                                    <span id="span_id_fname1" class="input-warning "><i id="progressicon_text1"></i>
                                                    </span>
                                                </div>
                                            </div>
                                        </div>
                                        <div class="span6">
                                            <div class="control-group">
                                                <div id="progressdiv" class="span6">
                                                </div>
                                            </div>
                                        </div>
                                        <div class="span6" style="display: none;">
                                            <div class="control-group">
                                                <label class="control-label">
                                                    Order Status</label>
                                                <div class="controls">
                                                    <label class="radio">
                                                        <div class="radio" id="Div1">
                                                            <span class="checked">
                                                                <input runat="server" id="Radio_free" type="radio" name="optionsRadios1" onclick="Free();"
                                                                    value="0" checked="" style="opacity: 0;"></span>
                                                        </div>
                                                        Pending
                                                    </label>
                                                    <label class="radio">
                                                        <div class="radio" id="Div2">
                                                            <span class="checked">
                                                                <input runat="server" id="Radio_sold" type="radio" name="optionsRadios1" onclick="Sold();"
                                                                    value="1" style="opacity: 0;"></span>
                                                        </div>
                                                        Confirmed
                                                    </label>
                                                    <label class="radio" style="display: none;">
                                                        <div class="radio" id="Div5">
                                                            <span class="checked">
                                                                <input runat="server" id="Radio_reject" type="radio" name="optionsRadios1" onclick="reject();"
                                                                    value="2" style="opacity: 0;"></span>
                                                        </div>
                                                        Rejected
                                                    </label>
                                                </div>
                                            </div>
                                        </div>
                                    </div>
                                    <div class="widget-body">
                                        <div class="span12" align="center">
                                            <div class="control-group">
                                                <div class="controls center">
                                                    <button type="button" id="btnlistvoucher" onclick="return FilterListEvoucher();"
                                                        class="btn btn-success">
                                                        <i class="icon-list"></i>Search</button>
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
                        <div class="row-fluid" id="txtlabelshow">
                            <div class="span12">
                                <!-- BEGIN SAMPLE FORM widget-->
                                <div class="widget">
                                    <div class="widget-title">
                                        <h4>
                                            <i class="icon-credit-card"></i>Reject Order Details :</h4>
                                        <span class="tools"><a href="javascript:;" class="icon-chevron-down"></a></span>
                                    </div>
                                    <div class="widget-body">
                                        <div action="#" class="form-horizontal">
                                            <div class="span6">
                                                <div class="control-group">
                                                    <label class="control-label">
                                                        User ID
                                                    </label>
                                                    <div class="controls">
                                                        <label class="control-label" id="lblusername">
                                                        </label>
                                                    </div>
                                                </div>
                                                <div class="control-group">
                                                    <label class="control-label">
                                                        Amount</label>
                                                    <div class="controls">
                                                        <label class="control-label" id="lblPackage">
                                                        </label>
                                                    </div>
                                                </div>
                                                <div class="control-group">
                                                    <label class="control-label">
                                                        BV</label>
                                                    <div class="controls">
                                                        <label class="control-label" id="lblbv">
                                                        </label>
                                                    </div>
                                                </div>
                                                <div class="control-group">
                                                    <label class="control-label">
                                                        Payment Mode
                                                    </label>
                                                    <div class="controls">
                                                        <label class="control-label" id="lblpaymode">
                                                        </label>
                                                    </div>
                                                </div>
                                                <div class="control-group">
                                                    <label class="control-label">
                                                        Bank Name</label>
                                                    <div class="controls">
                                                        <label class="control-label" id="lblbankname">
                                                        </label>
                                                    </div>
                                                </div>
                                                <div class="control-group">
                                                    <label class="control-label">
                                                        Remark</label>
                                                    <div class="controls">
                                                        <label class="control-label" id="Label1">
                                                        </label>
                                                    </div>
                                                </div>
                                            </div>
                                            <div class="span6">
                                                <div class="control-group">
                                                    <label class="control-label">
                                                        User Name
                                                    </label>
                                                    <div class="controls">
                                                        <label class="control-label" id="Label2">
                                                        </label>
                                                    </div>
                                                </div>
                                                <div class="control-group">
                                                    <label class="control-label">
                                                        Order No.
                                                    </label>
                                                    <div class="controls">
                                                        <label class="control-label" id="lblOrderNo">
                                                        </label>
                                                    </div>
                                                </div>
                                                <div class="control-group">
                                                    <label class="control-label">
                                                        Order Date</label>
                                                    <div class="controls">
                                                        <label class="control-label" id="lblOrderdate">
                                                        </label>
                                                    </div>
                                                </div>
                                                <div class="control-group">
                                                    <label class="control-label">
                                                        Total Quantity</label>
                                                    <div class="controls">
                                                        <label class="control-label" id="lblq">
                                                        </label>
                                                    </div>
                                                </div>
                                                <div class="control-group">
                                                    <label class="control-label">
                                                        Payment Date
                                                    </label>
                                                    <div class="controls">
                                                        <label class="control-label" id="lblpaydate">
                                                        </label>
                                                    </div>
                                                </div>
                                                <div class="control-group">
                                                    <label class="control-label">
                                                        Reference No.</label>
                                                    <div class="controls">
                                                        <label class="control-label" id="lblrefno">
                                                        </label>
                                                    </div>
                                                </div>
                                            </div>
                                            <br clear="all">
                                        </div>
                                    </div>
                                </div>
                                <!-- END SAMPLE FORM widget-->
                            </div>
                        </div>
                        <div class="row-fluid" id="Deatail">
                            <div class="span12">
                                <div class="widget">
                                    <div class="widget-title">
                                        <h4>
                                            <i class="icon-list-ol"></i>Order Details
                                        </h4>
                                        <span class="tools"><a href="javascript:;" class="icon-download-alt element" data-original-title="Download"
                                            data-toggle="tooltip" data-placement="top"></a><a href="javascript:;" class="icon-print element"
                                                data-original-title="Print" onclick="callPrint();" data-toggle="tooltip" data-placement="top"></a><a href="javascript:;" class="icon-chevron-down"></a>
                                            <!--<a href="javascript:;" class="icon-remove"></a>-->
                                        </span>
                                    </div>
                                    <div class="widget-body" id="Div6">
                                        <table class="table table-bordered table-hover" id="Table1">
                                            <thead>
                                                <tr style="background-color: #F0F0F0">
                                                    <th>#
                                                    </th>
                                                    <th>Company
                                                    </th>
                                                    <th class="hidden-phone">Category
                                                    </th>
                                                    <th class="hidden-phone">MRP
                                                    </th>
                                                    <th class="hidden-phone">Product Qty.
                                                    </th>
                                                    <th class="hidden-phone">Total Amount
                                                    </th>
                                                </tr>
                                            </thead>
                                            <tbody id="Tbody1">
                                            </tbody>
                                        </table>
                                    </div>
                                </div>
                            </div>
                        </div>
                        <div class="row-fluid" id="txtdismode">
                            <div class="span12">
                                <div class="widget">
                                    <div class="widget-title">
                                        <h4>
                                            <i class="icon-money"></i>Confirm Order</h4>
                                        <span class="tools"><a href="javascript:;" class="icon-chevron-down"></a></span>
                                    </div>
                                    <div id="errorDiv">
                                    </div>
                                    <div id="errorT" runat="server">
                                    </div>
                                    <div class="widget-body">
                                        <div class="form-horizontal">
                                            <%-- <div class="span6">
                                        <div class="control-group">
                                            <label class="control-label">
                                                Confirm Order</label>
                                            <div class="controls" id="divpending">
                                                <input runat="server" id="Radio1" type="radio" name="rdbage" value="1" checked=""
                                                    style="opacity: 0;" />
                                                Confirm
                                                <input runat="server" id="Radio2" type="radio" name="rdbage" value="2" style="opacity: 0;" />
                                                Reject
                                            </div>
                                        </div>
                                        <div class="control-group" id="divcname">
                                        </div>
                                    </div>--%>
                                            <div class="span6">
                                                <div class="control-group">
                                                    <label class="control-label">
                                                        Confirm Order</label>
                                                    <div class="controls">
                                                        <label class="radio">
                                                            <div class="radio" id="Div3">
                                                                <span class="checked">
                                                                    <input type="radio" name="rdbage" value="1" checked="" style="opacity: 0;"></span>
                                                            </div>
                                                            Confirm
                                                        </label>
                                                        <label class="radio">
                                                            <div class="radio" id="Div4">
                                                                <span class="checked">
                                                                    <input type="radio" name="rdbage" value="2" style="opacity: 0;"></span>
                                                            </div>
                                                            Reject
                                                        </label>
                                                    </div>
                                                </div>
                                            </div>
                                            <div class="span6">
                                            </div>
                                            <br clear="all">
                                            <p align="center" id="progressbar">
                                            </p>
                                            <p align="center">
                                                <button class="btn btn-success" type="button" id="btSubmit" runat="server" onclick="return updatestatus();">
                                                    <i class="icon-ok icon-white"></i>Submit</button>
                                                <button class="btn btn-danger" onclick="javascript:cancel();">
                                                    <i class="icon-ban-circle icon-white"></i>Cancel</button>
                                                <button class="btn btn-inverse" runat="server" type="reset" id="btn_reset" onclick="Reset();">
                                                    <i class="icon-remove icon-white"></i>Back</button>
                                            </p>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>
                        <!-- EVOUCHER LIST  -->
                        <div class="row-fluid" id="txtgrid">
                            <div class="span12">
                                <div class="widget">
                                    <div class="widget-title">
                                        <h4>
                                            <i class="icon-list-ol"></i>Reject Order List
                                        </h4>
                                        <span class="tools"><a href="#" onclick="tableToExcel('example', 'List of Reject Order' , 'TABLE HEADER ALL LIST')"
                                            class="icon-download-alt element" data-original-title="Download" data-toggle="tooltip"
                                            data-placement="top"></a><a href="javascript:;" class="icon-print element" data-original-title="Print"
                                                onclick="callPrint();" data-toggle="tooltip" data-placement="top"></a><a href="javascript:;"
                                                    class="icon-chevron-down"></a>
                                            <!--<a href="javascript:;" class="icon-remove"></a>-->
                                        </span>
                                    </div>
                                    <div class="widget-body" id="printT">
                                        <table class="table table-bordered table-hover" id="example">
                                            <thead>
                                                <tr style="background-color: #F0F0F0">
                                                    <th>#
                                                    </th>
                                                    <th>User Name
                                                    </th>
                                                    <th>Order No.
                                                    </th>
                                                    <th>Order Date
                                                    </th>
                                                    <th class="hidden-phone">Total Amount
                                                    </th>
                                                    <th class="hidden-phone">Total BV
                                                    </th>
                                                    <th class="hidden-phone">Payment Mode
                                                    </th>
                                                    <th class="hidden-phone">Refrence No.
                                                    </th>
                                                    <th class="hidden-phone">Bank Name
                                                    </th>
                                                    <th class="hidden-phone">Remark
                                                    </th>
                                                    <th class="hidden-phone">Product Qty.
                                                    </th>
                                                    <th>Order Status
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
                        <!-- END EVOUCHER LIST -->
                        <!-- END PAGE CONTENT-->
                    </div>
                    <!-- END PAGE CONTAINER-->
                </div>
                <!-- END PAGE -->
                <!-- BEGIN JAVASCRIPTS -->
                <!-- Load javascripts at bottom, this will reduce page load time -->
                <!-- ie8 fixes -->
                <!--[if lt IE 9]>

        <![endif]-->

                <!-- END JAVASCRIPTS -->
            </div>
        </div>
    </div>
</asp:Content>