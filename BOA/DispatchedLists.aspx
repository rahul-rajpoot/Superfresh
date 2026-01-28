<%@ Page Title="" Language="C#" MasterPageFile="~/BOA/AdminMaster.master" AutoEventWireup="true" CodeFile="DispatchedLists.aspx.cs" Inherits="BOA_DispatchedLists" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server">
    <script type="text/javascript">

        var type_value = 0;
        $('#progressdiv').fadeTo('slow', .6); //E6E6E6
        $('#progressdiv').html('<div   style="background-color:white;position: absolute;top:0;left:0;width: 100%;height:300%;z-index:100;-moz-opacity: 0.8;opacity:.80;filter: alpha(opacity=80);"><img src="../img/progress_loadingText.GIF" style="background-color:#E6E6E6;position:fixed; top:50%; left:55%;" /></div>');
        jQuery(document).ready(function () {
            var mpoid = getQuery('id');
            if (mpoid == undefined) {
                getdispatchedlist('', '', '', '', '0')
                $('#txtdismode').hide();
                $('#txtsearch').show();
                $('#Deatail').hide();
                $('#txtgrid').show();
                $('#divconfirmdispatch').hide();
            }
            else {
                getdispached(mpoid, 'Confirmed');
                getProductdetails(mpoid)
                $('#Deatail').show();
                $('#txtdismode').show();
                $('#divconfirmdispatch').show();
                $('#txtsearch').hide();
                $('#txtgrid').hide();
            }

        });
        function getQuery(key) {
            var temp = location.search.match(new RegExp(key + "=(.*?)($|\&)", "i"));
            if (!temp) return;
            return temp[1];
        }
        function getVoucherDeatils(mpoid1, catalogid, categoryid) {
            $.ajax({
                type: "POST",
                url: "getData.asmx/getVoucherDeatils",
                data: "{mpoid:'" + mpoid1 + "', catalogid:'" + catalogid + "',categoryid:'" + categoryid + "'}",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: bindDetail21,
                error: function (xhr, status, error) {
                    $('#errorDiv').html("" + '<%=  MSG.Show("Invalid_UserId") %>' + "");
                    $('#errorDiv').addClass("alert alert-error");
                    $('#errorDiv').show();
                }
            });
            }
            function bindDetail21(msg) {
                var table = '';
                var jsonData = msg.d;
                for (var iCount = 0; iCount < jsonData.length; iCount++) {
                    var row = '<tr>';
                    row += '<td>' + (iCount + 1) + '</td>';
                    row += '<td>' + jsonData[iCount].couriername + '</td>';
                    row += '<td>' + jsonData[iCount].Delremark + '</td>';
                    row += '<td>' + jsonData[iCount].dismode + '</td>';
                    row += '<td>' + jsonData[iCount].Active + '</td>';
                    row += '</tr>';
                    table += row;
                }
                $('#Tbody2').html(table);
                $('#Table2').dataTable().val(table);

            }
            //_________________________Bind Grid_________________________
            function getdispatchedlist(loginid, datefrom, dateto, orderno, ostatus) {

                $.ajax({
                    type: "POST",
                    url: "getData.asmx/getdispatchedlist",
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
                    row += '<td class="hidden-phone"><a target="_blank" href="PrintProductInvoice.aspx?id=' + jsonData[iCount].mpoid + '&n=I">' + jsonData[iCount].invono + '</a></td>';
                    row += '<td>' + jsonData[iCount].orderdate + '</td>';
                    row += '<td class="hidden-phone">' + jsonData[iCount].dispatchdate + '</td>';
                    row += '<td class="hidden-phone">' + jsonData[iCount].dispatchmode + '</td>';
                    row += '<td class="hidden-phone"><span class="label label-' + jsonData[iCount].Activeclass + '">' + jsonData[iCount].dispatchstaus + '</span></td>';
                    row += '<td class="hidden-phone"><a href="DispatchedList.aspx?id=' + jsonData[iCount].mpoid + '"> <span class="label label-' + jsonData[iCount].Active + '">' + jsonData[iCount].oActive + '</span></a></td>';
                    row += '</tr>';
                    table += row;
                }
                $('#repMsg').html(table);
                $('#example').dataTable().val(table);
            }
            function getdispached(mpoid, status) {
                $.ajax({
                    type: "POST",
                    url: "getData.asmx/getdispached",
                    data: "{mpoid:" + mpoid + ",status:'" + status + "'}",
                    contentType: "application/json; charset=utf-8",
                    dataType: "json",
                    success: bindDetail2,
                    error: function (xhr, status, error) {
                        $('#errorDiv').html("" + '<%=  MSG.Show("Invalid_UserId") %>' + "");
                        $('#errorDiv').addClass("alert alert-error");
                        $('#errorDiv').show();
                    }
                });
                }
                function bindDetail2(msg) {
                    var jsonData = msg.d;

                    if (jsonData.length > 0) {
                        for (var iCount = 0; iCount < jsonData.length; iCount++) {
                            if ((jsonData[0].deliverstatus) == "Delivered") {

                                $('#txtdismode').hide();
                            }
                            else {

                                $('#txtdismode').show();
                            }
                        }
                        var dismo = document.getElementById("lbldispmode");
                        var courier = document.getElementById("lblCourier");
                        var remark = document.getElementById("lblRemark");
                        var awbno = document.getElementById("lblAWBNo");
                        var disdate = document.getElementById("lbldispdate");
                        var userid = document.getElementById("lbluserid");
                        var username = document.getElementById("lblusername1");
                        var sponsorid = document.getElementById("lbldisponsirid");
                        var sponsorname = document.getElementById("lblsponsorname");
                        var joingdate = document.getElementById("lbldoj");
                        var DOC = document.getElementById("lbldoc");
                        var ds = document.getElementById("Label2");
                        var dr = document.getElementById("lbldeliveryremark");
                        var dd = document.getElementById("Label3");
                        var receivedb = document.getElementById("Label1");
                        $('#errorDiv').hide();
                        for (var iCount = 0; iCount < jsonData.length; iCount++) {
                            ds.innerHTML = (jsonData[0].deliverstatus);
                            if (jsonData[0].Delremark == "") {
                                dr.innerHTML = "N/A";
                            } else {
                                dr.innerHTML = (jsonData[0].Delremark);
                            }
                            if (jsonData[0].receivedon == "") {
                                dd.innerHTML = "N/A";
                            } else {
                                dd.innerHTML = (jsonData[0].receivedon);
                            }
                            if (jsonData[0].receivedby == "") {
                                receivedb.innerHTML = "N/A";
                            } else {
                                receivedb.innerHTML = (jsonData[0].receivedby);
                            }
                            dismo.innerHTML = (jsonData[0].dismode);
                            courier.innerHTML = (jsonData[0].couriername);
                            remark.innerHTML = (jsonData[0].Remark);
                            awbno.innerHTML = (jsonData[0].AWBNO);
                            disdate.innerHTML = (jsonData[0].disdate);
                            userid.innerHTML = (jsonData[0].uid);
                            username.innerHTML = (jsonData[0].uname);
                            sponsorid.innerHTML = (jsonData[0].spid);
                            sponsorname.innerHTML = (jsonData[0].sponsname);
                            joingdate.innerHTML = (jsonData[0].doj);
                            DOC.innerHTML = (jsonData[0].DOC);
                        }
                    }
                    else {
                        ds.innerHTML = "";
                        dr.innerHTML = "";
                        dd.innerHTML = "";
                        receivedb.innerHTML = "";
                        dismo.innerHTML = "";
                        courier.innerHTML = "";
                        remark.innerHTML = "";
                        awbno.innerHTML = "";
                        disdate.innerHTML = "";
                        userid.innerHTML = "";
                        username.innerHTML = "";
                        sponsorid.innerHTML = "";
                        sponsorname.innerHTML = "";
                        joingdate.innerHTML = "";
                        DOC.innerHTML = "";
                        $('#errorDiv').html("" + '<%=  MSG.Show("No_Record") %>' + "");
                    $('#errorDiv').addClass("alert alert-error");
                    $('#errorDiv').show();
                    return false;
                }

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
                    if (jsonData[iCount].changestatus == '2') {
                        row += '<td>' + jsonData[iCount].orderdate + '</td>';
                    }
                    else {
                        row += '<td><a href="#myModal2" data-toggle="modal" style="text-decoration:none;" onclick="return getVoucherDeatils(' + jsonData[iCount].mpoid + ',' + jsonData[iCount].Package + ',' + jsonData[iCount].orderno + ');">' + jsonData[iCount].orderdate + '</a></td>';
                    }

                    row += '</tr>';
                    table += row;
                }
                $('#Tbody1').html(table);
                $('#Table1').dataTable().val(table);

            }
            function GetReceiveDetails() {
                var mpoid1 = getQuery('id');
                var errorText = '';
                var payDate = $("#<%=txtdispatchdate.ClientID%>").val();
            var AWBNumber = $("#<%=Text1.ClientID%>").val();
            var remark = $("#<%=txtRemark.ClientID%>").val();
            if (remark == "") {
                errorText += "" + '<%=  MSG.Show("fillremark") %>' + "<br>";
            }

            if (AWBNumber == "") {
                errorText += "" + '<%=  MSG.Show("Fillby") %>' + "<br>";
            }
            if (payDate == "") {
                errorText += "" + '<%=  MSG.Show("FillDate") %>' + "<br>";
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
            $("#<%= btSubmit.ClientID%>").attr("disabled", "disabled");
            $.ajax({
                type: "POST",
                url: "getData.asmx/getReceive",
                data: "{MPOID:'" + mpoid1 + "', dDate:'" + payDate + "', AWBNo:'" + AWBNumber + "',Remark:'" + remark + "',status:'1'  }",

                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: showSuccess,
                error: function (xhr, status, error) {
                }
            });
        }
        function showSuccess(msg) {
            var jsonData = msg.d;
            if (jsonData == "1") {
                $('html, body').animate({ scrollTop: 0 }, '0.2');

                $('#errorDiv').html("" + '<%=  MSG.Show("Received_success") %>' + "");
                $('#errorDiv').removeClass().addClass("<button data-dismiss='alert' class='close'>×</button> alert alert-success");
                $('#errorDiv').show();
            }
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

        //_______________________________________________ Filter Kid, Username and Sale Date on List Evoucher Button _________________________________________

        function FilterListEvoucher() {
            var calender = $('#form-date-range').text();
            var orderno = $("#<%=txtorderno.ClientID%>").val();

            var loginid = $("#<%=txtUserName.ClientID%>").val();
            setTimeout(function FilterListEvoucher() { getdispatchedlist(loginid, calender, '', orderno, type_value) }, 100);
        }

        //---------------------------------------for printing-------------------------
        function callPrint() {
            w = window.open("printwelcome.htm?name=Dispatched List", "", "location=0,status=1,scrollbars=1,width=1000,height=650");
            w.moveTo(0, 0);
        }

        function Reset() {
            window.location = "DispatchedLists.aspx";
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
                            <h3 class="page-title">Dispatched List <small>Confirm Dispatched List</small>
                            </h3>
                            <ul class="breadcrumb">
                                <li><a href="Default.aspx"><i class="icon-home"></i></a><span class="divider">&nbsp;</span><a
                                    href="javascript:return;">Order Dispatch</a><span class="divider">&nbsp;</span><a
                                        href="DispatchedList.aspx">Dispatched List</a><span class="divider-last">&nbsp;</span></li>
                                <li class="pull-right search-wrap">
                                    <form class="hidden-phone" action="MemberSearch.aspx" method="get">
                                        <div class="search-input-area">
                                            <input id="Quick_member_Serch" class="search-query" type="text" placeholder="Quick Customer Search">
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
                                            <i class="icon-filter"></i>&nbsp;Filter
                                        </h4>
                                        <span class="tools"><a href="javascript:;" class="icon-chevron-down"></a></span>
                                    </div>
                                    <div>
                                    </div>
                                    <div class="widget-body">
                                        <div class="span6">
                                            <div class="control-group">
                                                <label class="control-label">
                                                    User Name/Unique ID</label>
                                                <div class="controls input-icon">
                                                    <input type="text" id="txtUserName" class="span8" runat="server" />
                                                    <span id="span_id_fname" class="input-warning "><i id="progressicon_text"></i></span>
                                                </div>
                                            </div>
                                        </div>
                                        <div class="span6">
                                            <div class="control-group">
                                                <label class="control-label">
                                                    Select Dispatched Date
                                                </label>
                                                <div class="controls">
                                                    <div id="form-date-range" class="btn">
                                                        <i class="icon-calendar"></i>&nbsp;<span></span> <b class="caret"></b>
                                                    </div>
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
                                                    Invoice No</label>
                                                <div class="controls input-icon">
                                                    <input type="text" id="txtorderno" class="span8" runat="server" />
                                                    <span id="span_id_fname1" class="input-warning "><i id="progressicon_text1"></i>
                                                    </span>
                                                </div>
                                            </div>
                                        </div>
                                        <div class="span6">
                                            <div class="control-group">
                                                <label class="control-label">
                                                    Delivery Status</label>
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
                                                </div>
                                            </div>
                                        </div>
                                    </div>
                                    <div class="widget-body">
                                        <div class="span6" align="right">
                                            <div class="control-group">
                                                <div class="controls right">
                                                    <button type="button" id="btnlistvoucher" onclick="return FilterListEvoucher();"
                                                        class="btn btn-success">
                                                        <i class="icon-search"></i>&nbsp;Apply Filter</button>
                                                </div>
                                            </div>
                                        </div>
                                        <div id="progressdiv" class="span6">
                                        </div>
                                    </div>
                                    <div class="clearfix">
                                    </div>
                                </div>
                            </div>
                            <!-- END EVOUCHER DETAILS -->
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
                                    <div class="widget-body" id="Div3">
                                        <table class="table table-bordered table-hover" id="Table1">
                                            <thead>
                                                <tr style="background-color: #F0F0F0">
                                                    <th>#
                                                    </th>
                                                    <th>Company
                                                    </th>
                                                    <th class="hidden-phone">Category
                                                    </th>
                                                    <th class="hidden-phone">Denomination
                                                    </th>
                                                    <th class="hidden-phone">Qty
                                                    </th>
                                                    <th class="hidden-phone">GBP
                                                    </th>
                                                    <th class="hidden-phone">Status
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
                        <!-- END FORM-->
                        <div class="row-fluid" id="divconfirmdispatch">
                            <div class="span12">
                                <!-- BEGIN SAMPLE FORM widget-->
                                <div class="widget">
                                    <div class="widget-title">
                                        <h4>
                                            <i class="icon-credit-card"></i>Confirm Dispatched Details :</h4>
                                        <span class="tools"><a href="javascript:;" class="icon-chevron-down"></a></span>
                                    </div>
                                    <div class="widget-body">
                                        <div action="#" class="form-horizontal">
                                            <div class="span6">
                                                <div class="control-group">
                                                    <label class="control-label">
                                                        Dispatch Mode
                                                    </label>
                                                    <div class="controls">
                                                        <label class="control-label" id="lbldispmode">
                                                        </label>
                                                    </div>
                                                </div>
                                                <div class="control-group">
                                                    <label class="control-label">
                                                        Courier Name</label>
                                                    <div class="controls">
                                                        <label class="control-label" id="lblCourier">
                                                        </label>
                                                    </div>
                                                </div>
                                                <div class="control-group">
                                                    <label class="control-label">
                                                        Dispatch Remark</label>
                                                    <div class="controls">
                                                        <label class="control-label" id="lblRemark">
                                                        </label>
                                                    </div>
                                                </div>
                                                <div class="control-group">
                                                    <label class="control-label">
                                                        Received By</label>
                                                    <div class="controls">
                                                        <label class="control-label" id="Label1">
                                                        </label>
                                                    </div>
                                                </div>
                                                <div class="control-group">
                                                    <label class="control-label">
                                                        Delivery Remark</label>
                                                    <div class="controls">
                                                        <label class="control-label" id="lbldeliveryremark">
                                                        </label>
                                                    </div>
                                                </div>
                                            </div>
                                            <div class="span6">
                                                <div class="control-group">
                                                    <label class="control-label">
                                                        Dispatch Date
                                                    </label>
                                                    <div class="controls">
                                                        <label class="control-label" id="lbldispdate">
                                                        </label>
                                                    </div>
                                                </div>
                                                <div class="control-group">
                                                    <label class="control-label">
                                                        AWB No.
                                                    </label>
                                                    <div class="controls">
                                                        <label class="control-label" id="lblAWBNo">
                                                        </label>
                                                    </div>
                                                </div>
                                                <div class="control-group">
                                                    <label class="control-label">
                                                        Delivery Status</label>
                                                    <div class="controls">
                                                        <label class="control-label" id="Label2">
                                                        </label>
                                                    </div>
                                                </div>
                                                <div class="control-group">
                                                    <label class="control-label">
                                                        Received On</label>
                                                    <div class="controls">
                                                        <label class="control-label" id="Label3">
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
                        <div class="row-fluid" id="txtdismode">
                            <div class="span12">
                                <div class="widget">
                                    <div class="widget-title">
                                        <h4>
                                            <i class="icon-money"></i>Delivery Details</h4>
                                        <span class="tools"><a href="javascript:;" class="icon-chevron-down"></a></span>
                                    </div>
                                    <div id="errorDiv">
                                    </div>
                                    <div id="errorT" runat="server">
                                    </div>
                                    <div class="widget-body">
                                        <div class="form-horizontal">
                                            <div class="span6">
                                                <div class="control-group">
                                                    <label class="control-label">
                                                        Received By</label>
                                                    <div class="controls">
                                                        <input type="text" class="span10" id="Text1" runat="server" />
                                                    </div>
                                                </div>
                                                <div class="control-group" id="divcname">
                                                    <label class="control-label">
                                                        Remark</label>
                                                    <div class="controls">
                                                        <textarea type="text" id="txtRemark" class="span10 " rows="2" runat="server"></textarea>
                                                    </div>
                                                </div>
                                            </div>
                                            <div class="span6">
                                                <div class="control-group">
                                                    <label class="control-label">
                                                        Received On</label>
                                                    <div class="controls">
                                                        <input class="m-ctrl-medium date-picker span10" size="16" type="text" id="txtdispatchdate"
                                                            runat="server" />
                                                    </div>
                                                </div>
                                            </div>
                                            <br clear="all">
                                            <p align="center" id="progressbar">
                                            </p>
                                            <p align="center">
                                                <button class="btn btn-success" type="button" id="btSubmit" runat="server" onclick="return GetReceiveDetails();">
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
                                            <i class="icon-list-ol"></i>Dispatched List
                                        </h4>
                                        <span class="tools"><a href="#" onclick="tableToExcel('example', 'Munna' , 'TABLE HEADER ALL LIST')"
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
                                                    <th>Invoice No.
                                                    </th>
                                                    <th class="hidden-phone">Order Date
                                                    </th>
                                                    <th>Dispatch Date
                                                    </th>
                                                    <th class="hidden-phone">Dispatch Mode
                                                    </th>
                                                    <th class="hidden-phone">Dispatch Status
                                                    </th>
                                                    <th class="hidden-phone">Delivery Status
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
                    <div id="myModal2" class="modal hide fade" tabindex="-1" role="dialog" aria-labelledby="myModalLabel2"
                        aria-hidden="true">
                        <div class="modal-header">
                            <button type="button" class="close" data-dismiss="modal" aria-hidden="true">
                                ×</button>
                            <h3 id="myModalLabel2">Details Of Voucher</h3>
                        </div>
                        <div class="modal-body">
                            <p>
                                This voucher is Allot/lock for this order.
                            </p>
                            <p>
                                <div class="controls">
                                    <table class="table table-bordered table-hover" id="Table2">
                                        <thead>
                                            <tr style="background-color: #F0F0F0">
                                                <th>#
                                                </th>
                                                <th>Company
                                                </th>
                                                <th class="hidden-phone">Category
                                                </th>
                                                <th class="hidden-phone">Denomination
                                                </th>
                                                <th class="hidden-phone">Voucher Code
                                                </th>
                                            </tr>
                                        </thead>
                                        <tbody id="Tbody2">
                                        </tbody>
                                    </table>
                                </div>
                            </p>
                        </div>
                        <div class="modal-footer">
                            <button data-dismiss="modal" class="btn btn-primary">
                                Close</button>
                        </div>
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