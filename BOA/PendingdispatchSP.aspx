<%@ Page Title="" Language="C#" MasterPageFile="~/BOA/AdminMaster.master" AutoEventWireup="true"
    CodeFile="PendingdispatchSP.aspx.cs" Inherits="BOA_Pendingdispatch" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server">
    <!-- PAGE SPECIFIC SCRIPTS -->
    <link rel="stylesheet" type="text/css" href="../assets/gritter/css/jquery.gritter.css" />
    <link rel="stylesheet" type="text/css" href="../assets/uniform/css/uniform.default.css" />
    <link rel="stylesheet" type="text/css" href="../assets/chosen-bootstrap/chosen/chosen.css" />
    <link rel="stylesheet" type="text/css" href="../assets/bootstrap-daterangepicker/daterangepicker.css" />
    <link rel="stylesheet" type="text/css" href="../assets/bootstrap-datepicker/css/datepicker.css" />
    <link rel="stylesheet" href="../assets/data-tables/DT_bootstrap.css" />
    <script type="text/javascript" src="../assets/bootstrap-datepicker/js/bootstrap-datepicker.js"></script>
    <script type="text/javascript" src="../assets/bootstrap-daterangepicker/date.js"></script>
    <script type="text/javascript" src="../assets/bootstrap-daterangepicker/daterangepicker.js"></script>
    <script type="text/javascript" src="../assets/bootstrap-timepicker/js/bootstrap-timepicker.js"></script>
    <script src="../Controler%20JS/voucher_status.js" type="text/javascript"></script>
    <script src="../assets/bootstrap-inputmask/bootstrap-inputmask.min.js" type="text/javascript"></script>
    <!--- PAGE SPECIFIC SCRIPTS ENDS -->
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
    <style>
        .BoxClose
        {
            display: none;
        }
    </style>
    <script type="text/javascript">
        var type_value = 0;
        var dispatchtype = 0;
        var orderno = 0;
        var status = "";
        jQuery(document).ready(function () {
            $('#txtlabelshow').hide();
            $('#txtdismode').hide();
            $('#divconfirmdispatch1').hide();
            $('#divconfirmdispatch').hide();
            orderno = getQuery('id');
            status = getQuery('comment');
            getdispatchmode('0');
            $("#<%=Sel1.ClientID%>").val('3');
            $("#<%=Sel1.ClientID%>").attr('disabled', 'disabled');
            if (orderno == undefined) {
                FilterListEvoucher();
                $('#txtlabelshow').hide();
                $('#txtdismode').hide();
                $('#Deatail').hide();
                $('#divconfirmdispatch1').hide();
                $('#divconfirmdispatch').hide();
            }
            else if (orderno && status == "Confirmed") {
                getdispached(orderno, status);
                getVoucherDeatils(orderno);
                $('#txtsearch').hide();
                $('#txtgrid').hide();
                $('#Deatail').hide();
                $('#divconfirmdispatch').show();
                $('#divconfirmdispatch1').show();
                $('#txtlabelshow').hide();
                $('#txtdismode').hide();
            }
            else {
                $("#<%= btSubmit.ClientID%>").attr("disabled", "disabled");
                getVoucherDeatils(orderno);
                getProductdetails(orderno);
                getPending(orderno, status);
                $('#txtsearch').hide();
                $('#txtgrid').hide();
                $('#txtlabelshow').show();
                $('#txtdismode').show();
                $('#Deatail').show();
                $('#divconfirmdispatch1').show();
                $('#divconfirmdispatch').hide();
                getdispatchmode('0');
                $("#<%=Sel1.ClientID%>").val('3');
                $("#<%=Sel1.ClientID%>").attr('disabled', 'disabled');
            }
        });
        function getQuery(key) {
            var temp = location.search.match(new RegExp(key + "=(.*?)($|\&)", "i"));
            if (!temp) return;
            return temp[1];
        }
        //_________________________Bind Grid_________________________
        function getPendingdispatch(loginid, datefrom, dateto, orderno, ostatus) {
            $.ajax({
                type: "POST",
                url: "getData.asmx/getPendingdispatchlist",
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
            $('#example1').dataTable().fnDestroy();
            for (var iCount = 0; iCount < jsonData.length; iCount++) {
                var row = '<tr>';
                row += '<td>' + (iCount + 1) + '</td>';
                row += '<td class="hidden-phone">' + jsonData[iCount].Username + '</td>';
                row += '<td><a target="_blank" href="MemberInvoice.aspx?id=' + jsonData[iCount].mpoid + '" > <span class="label label-success">' + jsonData[iCount].orderno + '</span></a></td>';
                row += '<td>' + jsonData[iCount].orderdate + '</td>';
                if (jsonData[iCount].Active == "Pending") {
                    row += '<td>N/A</td>';
                }
                else {
                    row += '<td class="hidden-phone">' + jsonData[iCount].invono + '</td>';
                }
                row += '<td class="hidden-phone">' + jsonData[iCount].totalamount + '</td>';
                row += '<td class="hidden-phone">' + jsonData[iCount].bv + '</td>';
                row += '<td class="hidden-phone">' + jsonData[iCount].dispatchmode + '</td>';
                if (jsonData[iCount].dispatchdate == '--Select--') {
                    row += '<td class="hidden-phone">N/A</td>';
                }
                else {
                    row += '<td class="hidden-phone">' + jsonData[iCount].dispatchdate + '</td>';
                }

                row += '<td class="hidden-phone">' + jsonData[iCount].Couriername + '</td>';
                row += '<td class="hidden-phone"><a href="ViewProductdetails.aspx?id=' + jsonData[iCount].mpoid + '"><span class="label label-success">' + jsonData[iCount].noofitems + '</span></a></td>';
                if (jsonData[iCount].CashBack == '0') {
                    if (jsonData[iCount].Active == "Dispatched") {
                        row += '<td style="text-decoration:none;"><a href="#" > <span class="label label-' + jsonData[iCount].Activeclass + '">' + jsonData[iCount].Active + '</span></a></td>';
                    }
                    else {
                        row += '<td style="text-decoration:none;"><a href="Pendingdispatch.aspx?id=' + jsonData[iCount].mpoid + '&comment=' + jsonData[iCount].Active + '" > <span class="label label-' + jsonData[iCount].Activeclass + '">' + jsonData[iCount].Active + '</span></a></td>';
                    }
                }
                else {
                    row += '<td style="text-decoration:none;"><a href="PendingDispatchSP.aspx?id=' + jsonData[iCount].mpoid + '&comment=' + jsonData[iCount].Active + '" > <span class="label label-' + jsonData[iCount].Activeclass + '">Stock Point</span></a></td>';
                }
                row += '</tr>';
                table += row;
            }
            $('#repMsg').html(table);
            $('#progressdiv').html("");
            $('#example1').dataTable().val(table);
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

        function check2() {


            if ($('#ctl00_ContentPlaceHolder1_txtAWBNo').val() != '') {
                var sizenumbers = $('#ctl00_ContentPlaceHolder1_txtAWBNo').val();
                var sinumber = parseFloat(sizenumbers);

                if (isNaN(sinumber)) {

                    $('#ctl00_ContentPlaceHolder1_txtAWBNo').val('');
                    confirm("Enter Only Numbers");

                    $('#ctl00_ContentPlaceHolder1_txtAWBNo').focus();
                    return false;
                }
            }


        }

        function check() {

            //  var orderno = var orderno = getQuery('id');
            //   alert($("#<%=txtAWBNo.ClientID%>").val() + orderno);
            $.ajax({

                type: "POST",
                url: "../BOA/getData.asmx/CheckDeliveryPIn",
                data: "{mpoid:'" + orderno + "', pinno:'" + $("#<%=txtAWBNo.ClientID%>").val() + "'}",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: bindDetail234,
                error: function (xhr, status, error) {
                    $('#errorDiv').html("Invalid Delivery Pin");
                    $('#errorDiv').addClass("alert alert-error");
                    $('#errorDiv').show();
                }
            });
        }
        function bindDetail234(msg) {
            var jsonData = msg.d;
            if (msg.d > 0) {
                if (msg.d == 1) {
                    $("#<%= btSubmit.ClientID%>").removeAttr("disabled", "disabled");

                    $('#errorDiv').hide();
                }
                else {
                    $("#<%= btSubmit.ClientID%>").attr("disabled", "disabled");
                    $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button>Enter Correct Delivery Pin!!");
                    $('#errorDiv').removeClass().addClass("alert alert-error");
                    $('#errorDiv').show();
                    return false;
                }
            }
            else {
                //                $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button>Quantity Out Of stock!!");
                //                $('#errorDiv').removeClass().addClass("alert alert-error");
                //                $('#errorDiv').show();
                //                return false;

                $("#<%= btSubmit.ClientID%>").attr("disabled", "disabled");
                $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button>Enter Correct Delivery Pin!!");
                $('#errorDiv').removeClass().addClass("alert alert-error");
                $('#errorDiv').show();
                return false;
            }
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
        function getPending(mpoid, status) {

            $.ajax({
                type: "POST",
                url: "getData.asmx/getPending",
                data: "{mpoid:" + mpoid + ",status:'" + status + "'}",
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
                //  var Susername = document.getElementById("lblusername");
                var ordernumber = document.getElementById("lblOrderNo");
                var package = document.getElementById("lblPackage");
                var totalbv = document.getElementById("lblbv");
                var orderdate = document.getElementById("lblOrderdate");
                var paymod = document.getElementById("lblpaymode");
                var paydat = document.getElementById("lblpaydate");
                var paybname = document.getElementById("lblbankname");
                var payref = document.getElementById("lblrefno");

                var userid = document.getElementById("lbluserid");
                var username = document.getElementById("lblusername1");
                var sponsorid = document.getElementById("lbldisponsirid");
                var sponsorname = document.getElementById("lblsponsorname");
                var joingdate = document.getElementById("lbldoj");
                var DOC = document.getElementById("lbldoc");

                $('#errorDiv').hide();
                for (var iCount = 0; iCount < jsonData.length; iCount++) {
                    //   Susername.innerHTML = (jsonData[0].Username);
                    ordernumber.innerHTML = (jsonData[0].Username);
                    package.innerHTML = (jsonData[0].totalamount);
                    totalbv.innerHTML = (jsonData[0].BV);
                    orderdate.innerHTML = (jsonData[0].orderdate);
                    paymod.innerHTML = (jsonData[0].paymentmode);
                    paydat.innerHTML = (jsonData[0].Paydate);
                    if (jsonData[0].Bankname == '--Select--') {
                        paybname.innerHTML = "N/A";
                    } else {
                        paybname.innerHTML = (jsonData[0].Bankname);
                    }

                    payref.innerHTML = (jsonData[0].Refno);


                    userid.innerHTML = (jsonData[0].uid);
                    username.innerHTML = (jsonData[0].uname);
                    sponsorid.innerHTML = (jsonData[0].spid);
                    sponsorname.innerHTML = (jsonData[0].sponsname);
                    joingdate.innerHTML = (jsonData[0].doj);
                    DOC.innerHTML = (jsonData[0].DOC);
                    dispatchtype = jsonData[0].AWBNO;

                }
            }
            else {
                //  Susername.innerHTML = "";
                ordernumber.innerHTML = "";
                package.innerHTML = "";
                totalbv.innerHTML = "";
                orderdate.innerHTML = "";
                paymod.innerHTML = "";
                paydat.innerHTML = "";
                paybname.innerHTML = "";
                payref.innerHTML = "";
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
        //--------------------------------bind dispatch mode----------------------------
        function getdispatchmode(s) {
            $.ajax({
                type: "POST",
                url: "getData.asmx/getdispatchmode",
                //Pass the "Count" parameter, via JSON object.
                data: "{did:'" + s + "'}",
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
            var table = '<option  value="-1" >--Select Dispatch Mode--</option>';
            var jsonData = msg.d;
            for (var iCount = 0; iCount < jsonData.length; iCount++) {
                table += '<option value=' + jsonData[iCount].did + '>' + jsonData[iCount].dmode + '</option>';
            }
            $("#<%=Sel1.ClientID%>").html(table);
            $("#<%=Sel1.ClientID%>").val('3')
           
        }


        function GetCouriertype(s) {
            $.ajax({
                type: "POST",
                url: "getData.asmx/GetCouriertype",
                data: "{did:" + s + " }",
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
            var table = '<option  value="-1" > --Select Courier Name-- </option>';
            var jsonData = result.d;
            for (var iCount = 0; iCount < jsonData.length; iCount++) {
                table += '<option value=' + jsonData[iCount].courierid + '>' + jsonData[iCount].couriername + '</option>';
            }
            $("#<%=Select1.ClientID%>").html(table);

            if ($("#<%=Sel1.ClientID%>").val() == '1') {
                $('#divAWBNO').show();
                $('#divecname').show();
                $("#<%=Select1.ClientID%>").show();
                $('#divcname').show();
            }
            else {
                $('#divAWBNO').hide();
                $('#divecname').hide();
                $("#<%=Select1.ClientID%>").hide();
                $('#divcname').hide();
            }
        }

        function GetDispatchDetails() {

            //   var mpoid1 = getUrlVars()["id"];
            var mpoid1 = getQuery('id');
            var errorText = '';

            var parm = document.getElementById('<%= Sel1.ClientID %>')
            var dispmode = parm.options[parm.selectedIndex].text;

            // var dispmode = $("#<%=Sel1.ClientID%>").val();
            var payDate = $("#<%=txtdispatchdate.ClientID%>").val();

            //var parm1 = document.getElementById('<%= Select1.ClientID %>')
            var cname = '--Select Courier Name--';

            var AWBNumber = $("#<%=txtAWBNo.ClientID%>").val();

            var remark = $("#<%=txtRemark.ClientID%>").val();

            if (dispmode == "") {
                errorText += "" + '<%=  MSG.Show("Valid_dismode") %>' + "<br>";
            }
            if ($("#<%=Sel1.ClientID%>").val() == '1') {
                if (cname == '--Select Courier Name--') {
                    errorText += "" + '<%=  MSG.Show("Valid_CourierName") %>' + "<br>";
                }
            }
            if ($("#<%=Sel1.ClientID%>").val() == '1') {
                if (AWBNumber == "") {
                    errorText += "" + '<%=  MSG.Show("Valid_AWBNo") %>' + "<br>";
                }
            }
            if (payDate == "") {
                errorText += "" + '<%=  MSG.Show("Valid_dispatchDate") %>' + "<br>";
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
                url: "../BOA/getData.asmx/getdispatch",
                data: "{MPOID:'" + mpoid1 + "', dmode:'" + dispmode + "', dDate:'" + payDate + "', Couriername:'" + cname + "', AWBNo:'" + AWBNumber + "',Remark:'" + remark + "',brid:'2' }",

                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: showSuccess,
                error: function (xhr, status, error) {

                    $('html, body').animate({ scrollTop: 0 }, '0.2');

                    $('#errorDiv').html("" + '<%=  MSG.Show("NotDispatch_success") %>' + "");
                    $('#errorDiv').addClass("<button data-dismiss='alert' class='close'>×</button> alert alert-success");
                    $('#errorDiv').show();


                }
            });
        }
        function showSuccess(msg) {
            $('html, body').animate({ scrollTop: 0 }, '0.2');
            if ($("#<%=Sel1.ClientID%>").val() != "") {
                $('#errorDiv').html("" + '<%=  MSG.Show("Dispatch_success") %>' + "");
                $('#errorDiv').removeClass().addClass("<button data-dismiss='alert' class='close'>×</button> alert alert-success");
                $('#errorDiv').show();
            }
            else {
                $('#errorDiv').html("" + '<%=  MSG.Show("NotDispatch_success") %>' + "");
                $('#errorDiv').removeClass().addClass("<button data-dismiss='alert' class='close'>×</button> alert alert-success");
                $('#errorDiv').show();
            }

        }


        //--------------------------------Bind Confirm Dispached------------------------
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



                $('#errorDiv').hide();
                for (var iCount = 0; iCount < jsonData.length; iCount++) {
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
                row += '<td>' + jsonData[iCount].orderdate + '</td>';
                row += '<td>' + jsonData[iCount].Packname + '</td>';
                if (jsonData[iCount].changestatus == '2') {
                    row += '<td>' + jsonData[iCount].changestatus + '</td>';
                }
                else {
                    row += '<td><a href="#myModal2" data-toggle="modal" style="text-decoration:none;">' + jsonData[iCount].changestatus + '</a></td>';
                }

                row += '</tr>';
                table += row;
            }
            $('#Tbody1').html(table);
            $('#Table1').dataTable().val(table);

        }
        function getVoucherDeatils(mpoid) {
            $.ajax({
                type: "POST",
                url: "getData.asmx/getVoucherDeatils",
                data: "{mpoid:" + mpoid + "}",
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
            window.location = "PendingdispatchSP.aspx";
        }
    </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">
    <!-- BEGIN PAGE -->
    <div class="main-content">
        <!-- BEGIN PAGE CONTAINER-->
        <div class="container-fluid">
            <!-- BEGIN PAGE HEADER-->
            <div class="row-fluid">
                <div class="span12">
                    <h3 class="page-title">
                        Pending Dispatch List <small></small>
                    </h3>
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
                                    <i class="icon-credit-card"></i>Pending Dispatch</h4>
                                <span class="tools"><a href="javascript:;" class="icon-chevron-down"></a></span>
                            </div>
                            <div>
                            </div>
                            <div class="widget-body">
                                <div class="span6">
                                    <div class="control-group">
                                        <label class="control-label">
                                            UserID</label>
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
                                            <%-- <div id="form-date-range" class="btn">
                                                <i class="icon-calendar"></i>&nbsp;<span></span> <b class="caret"></b>
                                            </div>--%>
                                            <input class="span4" type="text" id="datepicker"><b> - </b>
                                            <input class="span4" type="text" id="datepicker1">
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
                                        <label class="control-label">
                                            Dispatch Status</label>
                                        <div class="controls">
                                            <label class="radio">
                                                <div class="radio" id="Div1">
                                                    <span class="checked">
                                                        <input runat="server" id="Radio_free" type="radio" name="optionsRadios1" onclick="Free();"
                                                            value="0" checked="" style="opacity: 0;"></span></div>
                                                Pending
                                            </label>
                                            <label class="radio">
                                                <div class="radio" id="Div2">
                                                    <span class="checked">
                                                        <input runat="server" id="Radio_sold" type="radio" name="optionsRadios1" onclick="Sold();"
                                                            value="1" style="opacity: 0;"></span></div>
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
                                                <i class="icon-list"></i>Search</button>
                                        </div>
                                    </div>
                                </div>
                                <br clear="all">
                                <div id="progressdiv" class="span6">
                                </div>
                            </div>
                        </div>
                    </div>
                    <!-- END EVOUCHER DETAILS -->
                </div>
                <!-- END FORM-->
                <!-- Member Details Status CONTENT -->
                <%--    <UserControl:Distributor ID="Distributroid1" runat="server" />--%>
                <!-- END Member Details Status CONTENT -->
                <!-- Confirm dispatch--->
                <div class="row-fluid" id="divconfirmdispatch1">
                    <div class="span12">
                        <!-- BEGIN SAMPLE FORM widget-->
                        <div class="widget">
                            <div class="widget-title">
                                <h4>
                                    <i class="icon-credit-card"></i>View Details :</h4>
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
                                                <label class="control-label" id="lbluserid">
                                                </label>
                                            </div>
                                        </div>
                                        <div class="control-group">
                                            <label class="control-label">
                                                Sponsor ID
                                            </label>
                                            <div class="controls">
                                                <label class="control-label" id="lbldisponsirid">
                                                </label>
                                            </div>
                                        </div>
                                        <div class="control-group">
                                            <label class="control-label">
                                                D.O.J.
                                            </label>
                                            <div class="controls">
                                                <label class="control-label" id="lbldoj">
                                                </label>
                                            </div>
                                        </div>
                                    </div>
                                    <div class="span6">
                                        <div class="control-group">
                                            <label class="control-label">
                                                &nbsp;Name
                                            </label>
                                            <div class="controls">
                                                <label class="control-label" id="lblusername1">
                                                </label>
                                            </div>
                                        </div>
                                        <div class="control-group">
                                            <label class="control-label">
                                                Sponsor Name
                                            </label>
                                            <div class="controls">
                                                <label class="control-label" id="lblsponsorname">
                                                </label>
                                            </div>
                                        </div>
                                        <div class="control-group">
                                            <label class="control-label">
                                                D.O.A
                                            </label>
                                            <div class="controls">
                                                <label class="control-label" id="lbldoc">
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
                <!-- End Confirm Dispatch-->
                <!--Pending dispatch--->
                <div class="row-fluid" id="txtlabelshow">
                    <div class="span12">
                        <!-- BEGIN SAMPLE FORM widget-->
                        <div class="widget">
                            <div class="widget-title">
                                <h4>
                                    <i class="icon-credit-card"></i>Pending Dispatch Details :</h4>
                                <span class="tools"><a href="javascript:;" class="icon-chevron-down"></a></span>
                            </div>
                            <div class="widget-body">
                                <div action="#" class="form-horizontal">
                                    <div class="span6">
                                        <%-- <div class="control-group">
                                            <label class="control-label">
                                                User Name
                                            </label>
                                            <div class="controls">
                                                <label class="control-label" id="lblusername">
                                                </label>
                                            </div>
                                        </div>--%>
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
                                                Amount</label>
                                            <div class="controls">
                                                <label class="control-label" id="lblPackage">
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
                                    <div class="span6">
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
                                                BV
                                            </label>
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
                                        data-original-title="Print" onclick="callPrint();" data-toggle="tooltip" data-placement="top">
                                    </a><a href="javascript:;" class="icon-chevron-down"></a>
                                    <!--<a href="javascript:;" class="icon-remove"></a>-->
                                </span>
                            </div>
                            <div class="widget-body" id="Div3">
                                <table class="table table-bordered table-hover" id="Table1">
                                    <thead>
                                        <tr style="background-color: #F0F0F0">
                                            <th>
                                                #
                                            </th>
                                            <th>
                                                Category
                                            </th>
                                            <th class="hidden-phone">
                                                Product
                                            </th>
                                            <th class="hidden-phone">
                                                MRP
                                            </th>
                                            <th class="hidden-phone">
                                                Quantity
                                            </th>
                                            <th class="hidden-phone">
                                                Total Amount
                                            </th>
                                            <th class="hidden-phone">
                                                BV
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
                <!-- End Pending dispatch--->
                <div class="row-fluid" id="txtdismode">
                    <div class="span12">
                        <div class="widget">
                            <div class="widget-title">
                                <h4>
                                    <i class="icon-money"></i>Dispatch Details</h4>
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
                                                Dispatch Mode</label>
                                            <div class="controls">
                                                <select data-placeholder="-- Select Dispatch Mode --" class="span10" tabindex="-1"
                                                    id="Sel1" runat="server" onchange="GetCouriertype(this.value);">
                                                </select>
                                            </div>
                                        </div>
                                        <div class="control-group" id="divcname" style="display: none;">
                                            <label class="control-label">
                                                Courier Name</label>
                                            <div class="controls">
                                                <select data-placeholder="-- Select Courier Name --" class="span10" id="Select1"
                                                    runat="server">
                                                </select>
                                            </div>
                                        </div>
                                        <div class="control-group">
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
                                                Dispatch Date</label>
                                            <div class="controls">
                                                <input class="m-ctrl-medium date-picker span10" size="16" type="text" id="txtdispatchdate"
                                                    runat="server" />
                                            </div>
                                        </div>
                                        <div id="divAWBNO" class="control-group">
                                            <label class="control-label">
                                                Enter Pin</label>
                                            <div class="controls input-icon">
                                                <input type="text" class="span10" id="txtAWBNo" onkeyup="check2();" onchange="check();"
                                                    runat="server" />
                                            </div>
                                        </div>
                                    </div>
                                    <br clear="all">
                                    <p align="center" id="progressbar">
                                    </p>
                                    <p align="center">
                                        <button class="btn btn-success" type="button" id="btSubmit" runat="server" onclick="return GetDispatchDetails();">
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
                <!-- End Pending dispatch--->
                <!-- Confirm dispatch--->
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
                                                Dispatch By
                                            </label>
                                            <div class="controls">
                                                <label class="control-label" id="lbldispmode">
                                                </label>
                                            </div>
                                        </div>
                                        <div class="control-group" style="display: none;">
                                            <label class="control-label">
                                                Courier Name</label>
                                            <div class="controls">
                                                <label class="control-label" id="lblCourier">
                                                </label>
                                            </div>
                                        </div>
                                        <div class="control-group">
                                            <label class="control-label">
                                                Remark</label>
                                            <div class="controls">
                                                <label class="control-label" id="lblRemark">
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
                                    </div>
                                    <br clear="all">
                                </div>
                            </div>
                        </div>
                        <!-- END SAMPLE FORM widget-->
                    </div>
                </div>
                <!-- End Confirm Dispatch-->
                <!-- EVOUCHER LIST  -->
                <div class="row-fluid" id="txtgrid">
                    <div class="span12">
                        <div class="widget">
                            <div class="widget-title">
                                <h4>
                                    <i class="icon-list-ol"></i>Pending Dispatch List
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
                                <table class="table table-bordered table-hover" id="example1">
                                    <thead>
                                        <tr style="background-color: #F0F0F0">
                                            <th>
                                                #
                                            </th>
                                            <th>
                                                User Name
                                            </th>
                                            <th>
                                                Order No.
                                            </th>
                                            <th>
                                                Order Date
                                            </th>
                                            <th>
                                                INV No.
                                            </th>
                                            <th class="hidden-phone">
                                                Total Amount
                                            </th>
                                            <th class="hidden-phone">
                                                Total BV
                                            </th>
                                            <th class="hidden-phone">
                                                Payment Mode
                                            </th>
                                            <th class="hidden-phone">
                                                Bank Name
                                            </th>
                                            <th class="hidden-phone">
                                                Refrence No.
                                            </th>
                                            <th class="hidden-phone">
                                                Qty.
                                            </th>
                                            <th>
                                                Dispatch Status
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
                    <h3 id="myModalLabel2">
                        Details Of Voucher</h3>
                </div>
                <div class="modal-body">
                    <p>
                        This voucher is Allot/lock for this order.</p>
                    <p>
                        <div class="controls">
                            <table class="table table-bordered table-hover" id="Table2">
                                <thead>
                                    <tr style="background-color: #F0F0F0">
                                        <th>
                                            #
                                        </th>
                                        <th>
                                            Company
                                        </th>
                                        <th class="hidden-phone">
                                            Category
                                        </th>
                                        <th class="hidden-phone">
                                            Dinomation
                                        </th>
                                        <th class="hidden-phone">
                                            Voucher Code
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
        <script type="text/javascript" src="../assets/chosen-bootstrap/chosen/chosen.jquery.min.js"></script>
        <script type="text/javascript" src="../assets/uniform/jquery.uniform.min.js"></script>
        <script type="text/javascript" src="../assets/data-tables/jquery.dataTables.js"></script>
        <script type="text/javascript" src="../assets/data-tables/DT_bootstrap.js"></script>
        <script type="text/javascript" src="../assets/bootstrap-datepicker/js/bootstrap-datepicker.js"></script>
        <script type="text/javascript" src="../assets/bootstrap-daterangepicker/date.js"></script>
        <script type="text/javascript" src="../assets/bootstrap-daterangepicker/daterangepicker.js"></script>
        <script src="../js/scripts.js"></script>
    </div>
</asp:Content>
