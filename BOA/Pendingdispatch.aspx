<%@ Page Title="" Language="C#" MasterPageFile="~/BOA/AdminMaster.master" AutoEventWireup="true" CodeFile="PendingDispatch.aspx.cs" Inherits="BOA_PendingDispatch" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server">
    <script type="text/javascript" src="http://ajax.googleapis.com/ajax/libs/jqueryui/1.8.1/jquery-ui.min.js"></script>
    
    <style>
            .BoxClose {
                display: none;
            }
        </style>
    
    <script type="text/javascript">

        var type_value = 0;
        var dispatchtype = 0;

        $('#progressdiv').fadeTo('slow', .6); //E6E6E6
        $('#progressdiv').html('<div   style="background-color:white;position: absolute;top:0;left:0;width: 100%;height:300%;z-index:100;-moz-opacity: 0.8;opacity:.80;filter: alpha(opacity=80);"><img src="../img/progress_loadings.GIF" style="background-color:#E6E6E6;position:fixed; top:50%; left:55%;" /></div>');
        jQuery(document).ready(function () {
            //SearchOrder();
            //Searchuser();
            $('#txtlabelshow').hide();
            $('#txtdismode').hide();
            $('#divconfirmdispatch1').hide();
            $('#divconfirmdispatch').hide();
            var orderno = getQuery('id');
            var status = getQuery('comment');
            branch();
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
//                getVoucherDeatils(orderno);
                getdispached(orderno, status);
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
            }
        });
        function branch() {
            $.ajax({
                type: "POST",
                url: "getData.asmx/getBranchList",
                data: "{distid:'0'}",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: BindBranch,
                error: function (xhr, status, error) {
                    alert(error);
                }
            });

        }
        function BindBranch(msg) {
            var table = '<option  value="-1" >--Select Stock Point--</option>';
            var jsonData = msg.d;
            for (var iCount = 0; iCount < jsonData.length; iCount++) {
                table += '<option value=' + jsonData[iCount].CTID + '>' + jsonData[iCount].cityName + '</option>';
            }
            $('#dlBranch').html(table);
        }

        function getQuery(key) {
            var temp = location.search.match(new RegExp(key + "=(.*?)($|\&)", "i"));
            if (!temp) return;
            return temp[1];
        }
        function Searchuser() {
            $(".autosuggest1").autocomplete({
                source: function (request, response) {
                    $.ajax({
                        type: "POST",
                        contentType: "application/json; charset=utf-8",
                        url: "getdata.asmx/GetAutoCompleteuser",
                        data: "{'username':'" + $('#ctl00_ContentPlaceHolder1_txtUserName').val() + "'}",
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
        function SearchOrder() {
            $(".autosuggestord").autocomplete({
                source: function (request, response) {
                    $.ajax({
                        type: "POST",
                        contentType: "application/json; charset=utf-8",
                        url: "getdata.asmx/GetAutoCompleteOrder",
                        data: "{'username':'" + $('#ctl00_ContentPlaceHolder1_txtorderno').val() + "'}",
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
        //_________________________Bind Grid_________________________
        function getPendingdispatch(loginid, datefrom, dateto, orderno, ostatus, branch) {
            //alert(loginid);
            //alert(datefrom);
            //alert(dateto);
            //alert(orderno);
            //alert(ostatus);
            //alert(branch)
            branch = '-1';
            $.ajax({
                type: "POST",
                url: "getData.asmx/getPendingdispatchlist",
                data: "{loginid:'" + loginid + "',solddate_from:'" + datefrom + "',solddate_to:'" + dateto + "',orderno:'" + orderno + "',status:'" + ostatus + "',branch:'" + branch +"'}",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: BindActivetionRequest,
                error: function (xhr, status, error) {
            //        alert('Error');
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
                row += '<td><a target="_blank" href="PrintProductInvoice.aspx?id=' + jsonData[iCount].mpoid + '&n=O"> <span class="label label-success">' + jsonData[iCount].orderno + '</span></a></td>';
                row += '<td>' + jsonData[iCount].orderdate + '</td>';
                if (jsonData[iCount].Active == "Pending") {
                    row += '<td>N/A</td>';
                }
                else {
                    row += '<td class="hidden-phone"><a target="_blank" href="PrintProductInvoice.aspx?id=' + jsonData[iCount].mpoid + '&n=I">' + jsonData[iCount].invono + '</a></td>';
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
                //row += '<td class="hidden-phone">' + jsonData[iCount].dismode + '</td>';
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
        function check() {

        }

        //_______________________________________________ Filter Kid, Username and Sale Date on List Evoucher Button _________________________________________

        function FilterListEvoucher() {
            var calender = $('#form-date-range').text();
            var orderno = $("#<%=txtorderno.ClientID%>").val();
            var loginid = $("#<%=txtUserName.ClientID%>").val();
            var branch = $('#dlBranch').val();
            $('#progressdiv').fadeTo('slow', .6); //E6E6E6
            $('#DisableDiv').fadeTo('slow', .6); //E6E6E6
            $('#progressdiv').html('<div   style="background-color:white;position: absolute;top:0;left:0;width: 100%;height:300%;z-index:100;-moz-opacity: 0.8;opacity:.80;filter: alpha(opacity=80);"><img src="../img/progress_loadings.GIF" style="background-color:#E6E6E6;position:fixed; top:50%; left:55%;" /></div>');
            //            $('#progressdiv').html('<img src="../img/progress_loadings.GIF" />');
            setTimeout(function FilterListEvoucher() { getPendingdispatch(loginid, $('#datepicker').val(), $('#datepicker1').val(), orderno, type_value, branch) }, 100);
        }

        //---------------------------------------for printing-------------------------
        function callPrint() {
            w = window.open("printwelcome.htm?name=Pending Dispatch List", "", "location=0,status=1,scrollbars=1,width=1000,height=650");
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
                    url: "getData.asmx/getdispatchmode1",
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
                var table = '<option  value="-1" >--Select Dispatch By--</option>';
                var jsonData = msg.d;
                for (var iCount = 0; iCount < jsonData.length; iCount++) {
                    table += '<option value=' + jsonData[iCount].did + '>' + jsonData[iCount].dmode + '</option>';
                }
                $("#<%=Sel1.ClientID%>").html(table);
                if (dispatchtype == '1') {
                    $("#<%=Sel1.ClientID%>").val('3');
                    $("#<%=Sel1.ClientID%>").attr('disabled', 'disabled');
                    $('#divcname').hide();
                }
                else {
                    $('#divcname').show();
                }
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
                var payDate = $("#txtdispatchdate").val();

                var parm1 = document.getElementById('<%= Select1.ClientID %>')
                var cname = parm1.options[parm1.selectedIndex].text;
                //  var cname = $("#<%=Select1.ClientID%>").val();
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

//                alert("{MPOID:'" + mpoid1 + "', dmode:'" + dispmode + "', dDate:'" + payDate + "', Couriername:'" + cname + "', AWBNo:'" + AWBNumber + "',Remark:'" + remark + "',brid:'2' }");                

                $.ajax({
                    type: "POST",
                    url: "getData.asmx/getdispatch",
                    data: "{MPOID:'" + mpoid1 + "', dmode:'" + dispmode + "', dDate:'" + payDate + "', Couriername:'" + cname + "', AWBNo:'" + AWBNumber + "',Remark:'" + remark + "',brid:'2' }",

                    contentType: "application/json; charset=utf-8",
                    dataType: "json",
                    success: showSuccess,
                    error: function (xhr, status, error) {
                        alert(error);
                    }
                });
            }
        function showSuccess(msg) {
            
            $('html, body').animate({ scrollTop: 0 }, '0.2');
            if (msg.d==1) {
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
            window.location = "Pendingdispatchs.aspx";
        }
    </script>

</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">

    <div class="main-content">
        <div class="breadcrumbs">
            <ul>
                <li><a href="Default.aspx" title="">Home</a></li>
                <li><a href="#" title="">Shop</a></li>
                <li><a href="#" title="">Reports</a></li>
            </ul>
        </div>
        <div class="heading-sec">
            <div class="row">
                <div class="col-md-4 column">
                    <div class="heading-profile">
                        <h2>Shopping Reports</h2>
                        <span>List of shoppings</span>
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
                <div class="row">
                    <div class="col-md-12">


                        <div id="txtsearch">
                            <div class="inbox-sec">
                                <div class="row">

                                    <div class="col-sm-12">
                                        <div class="inbox-lists">
                                            <div class="inbox-action mainheading">
                                                <h4>
                                                    <i class="icon-filter"></i>Filter</h4>
                                            </div>

                                            <div class="mesages-lists">
                                                <div id="searchDir" class="stepsForm sf-theme-red">
                                                    <div class=" ng-pristine ng-valid">
                                                        <div class="row">

                                                            <div class="col-sm-6">
                                                                <label>
                                                                    Username
                                                                </label>
                                                                <div class="sf_columns">
                                                                    <input type="text" id="txtUserName" class="autosuggest1 span8  classic-search" runat="server" />
                                                                    <span id="span_id_fname" class="input-warning "><i id="progressicon_text"></i></span>
                                                                </div>
                                                            </div>

                                                            <div class="col-sm-6">
                                                                <label>
                                                                    Select Order Date
                                                                </label>
                                                                <div class="sf_columns">
                                                                    <input class="mobile-phone40" type="date" id="datepicker"><label class="mobile-phone20"> - </label>
                                                                    <input class="mobile-phone40" type="date" id="datepicker1">
                                                                </div>
                                                            </div>

                                                            <div class="col-sm-6">
                                                                <label>
                                                                    Order Number</label>
                                                                <div class="sf_columns input-icon">
                                                                    <input type="text" id="txtorderno" class="autosuggestord span8  classic-search" runat="server" />
                                                                    <span id="span_id_fname1" class="input-warning "><i id="progressicon_text1"></i>
                                                                    </span>
                                                                </div>
                                                            </div>
                                                            <div class="col-sm-6 hidden">
                                                                <div class="control-group">
                                                                    <label class="control-label">Stock Point</label>
                                                                    <div class="controls">                                            
                                                                        <select class="span8" id="dlBranch" tabindex="1"></select>
                                                                    </div>
                                                                </div>
                                                            </div>
                                                            <div class="col-sm-6">
                                                                <label>
                                                                    Dispatch Status</label>
                                                                <div class="sf-radio">
                                                                    <label id="Div1">

                                                                        <input runat="server" id="Radio_free" type="radio" name="optionsRadios1" onclick="Free();"
                                                                            value="0" checked=""><span></span>
                                                                        Pending
                                                                    </label>
                                                                    <label id="Div2">

                                                                        <input runat="server" id="Radio_sold" type="radio" name="optionsRadios1" onclick="Sold();"
                                                                            value="1"><span></span>
                                                                        Processing
                                                                    </label>
                                                                    <label id="Div3">

                                                                        <input runat="server" id="Radio1" type="radio" name="optionsRadios1" onclick="Sold();"
                                                                            value="1"><span></span>
                                                                        Completed
                                                                    </label>
                                                                </div>
                                                            </div>

                                                            <div class="col-sm-12 text-center">

                                                                <button type="button" id="btnlistvoucher" onclick="return FilterListEvoucher();"
                                                                    class="btn btn-success">
                                                                    Search</button>

                                                                <div id="progressdiv">
                                                                </div>
                                                            </div>

                                                        </div>
                                                    </div>
                                                </div>
                                                <!-- END EVOUCHER DETAILS -->
                                            </div>
                                        </div>
                    </div>
                    </div>
                                </div>
                            </div>
                         


                    <div id="divconfirmdispatch1" class="database-show-d">
                                                <div class="inbox-sec">
                                                    <div class="row">

                                                        <div class="col-sm-12">
                                                            <div class="inbox-lists">
                                                                <div class="inbox-action mainheading">
                                                                    <h4>
                                                                        <i class="icon-credit-card"></i>View Details :</h4>
                                                                    <span class="tools"><a href="javascript:;" class="icon-chevron-down"></a></span>
                                                                </div>
                                                                <div class="mesages-lists">
                                                                    <div id="searchDir" class="stepsForm sf-theme-red">
                                                                        <div class=" ng-pristine ng-valid">
                                                                            <div class="col-sm-4">
                                                                            <div class="col-sm-4">Username</div>
                                                                                <div class="col-sm-8">
                                                                                    <label id="lbluserid"></label>
                                                                                </div>
                                                                            </div>
                                                                            <div class="col-sm-4">
                                                                                <div class="col-sm-5">Sponsor ID</div>
                                                                                <div class="col-sm-7">
                                                                                    <label id="lbldisponsirid">
                                                                                    </label>
                                                                                </div>
                                                                            </div>
                                                                            <div class="col-sm-4">
                                                                                <div class="col-sm-4">D.O.J.</div>
                                                                                <div class="col-sm-8">
                                                                                    <label id="lbldoj">
                                                                                    </label>
                                                                                </div>
                                                                            </div>

                                                                            <div class="col-sm-4" style="margin-top:10px;">
                                                                                <div class="col-sm-4">Name</div>
                                                                                <div class="col-sm-8">
                                                                                    <label id="lblusername1">
                                                                                    </label>
                                                                                </div>
                                                                            </div>
                                                                            <div class="col-sm-4"  style="margin-top:10px;">
                                                                                <div class="col-sm-5">Sponsor Name</div>
                                                                                <div class="col-sm-7">
                                                                                    <label id="lblsponsorname">
                                                                                    </label>
                                                                                </div>
                                                                            </div>
                                                                            <div class="col-sm-4"  style="margin-top:10px;">
                                                                                <div class="col-sm-4">D.O.A.</div>
                                                                                <div class="col-sm-8">
                                                                                    <label id="lbldoc">
                                                                                    </label>
                                                                                </div>
                                                                            </div>
                                                                        </div>

                                                                    </div>
                                                                </div>
                                                            </div>
                                                            <!-- END SAMPLE FORM widget-->

                                                        </div>
                                                    </div>
                                                </div>
                                            </div>


                    <div id="txtlabelshow">
                       <div class="inbox-sec">
                                <div class="row">

                                    <div class="col-sm-12">
                                        <div class="inbox-lists">
                                                <div class="inbox-action mainheading">
                                                    <h4>
                                                        <i class="icon-credit-card"></i>Shpping Reports :</h4>
                                                    <span class="tools"><a href="javascript:;" class="icon-chevron-down"></a></span>
                                                </div>
                                                <div class="mesages-lists">
                                                    <div id="searchDir" class="stepsForm sf-theme-red">
                                                        <div class=" ng-pristine ng-valid">
                                                            <%-- <div class="col-sm-4">
                                            <label >
                                                User Name
                                            </label>
                                            <div class="sf_columns">
                                                <label  id="lblusername">
                                                </label>
                                            </div>
                                        </div>--%>
                                                            <div class="col-sm-4">
                                                                <div class="col-sm-4">
                                                                    Order No.
                                                                </div>
                                                                <div class="col-sm-8">
                                                                    <label id="lblOrderNo" class="badge green-skin">
                                                                    </label>
                                                                </div>
                                                            </div>
                                                            <div class="col-sm-4">
                                                                <div class="col-sm-4">
                                                                    Order Date
                                                                </div>
                                                                <div class="col-sm-8">
                                                                    <label id="lblOrderdate">
                                                                    </label>
                                                                </div>
                                                            </div>
                                                            <div class="col-sm-4" >
                                                                <div class="col-sm-5">
                                                                    Payment Mode
                                                                </div>
                                                                <div class="col-sm-7">
                                                                    <label id="lblpaymode">
                                                                    </label>
                                                                </div>
                                                            </div>
                                                            <div class="col-sm-4" style="padding-top:10px;">
                                                                <div class="col-sm-4">
                                                                    Amount
                                                                </div>
                                                                <div class="col-sm-8">
                                                                    <label id="lblPackage">
                                                                    </label>
                                                                </div>
                                                            </div>
                                                            <div class="col-sm-4" style="padding-top:10px;">
                                                                <div class="col-sm-4">
                                                                    <asp:Label ID="lblPointCap" runat="server"></asp:Label>
                                                                </div>
                                                                <div class="col-sm-8">
                                                                    <label id="lblbv">
                                                                    </label>
                                                                </div>
                                                            </div>

                                                            <div class="col-sm-4" style="padding-top:10px;">
                                                                <div class="col-sm-5">
                                                                    Payment Date
                                                                </div>
                                                                <div class="col-sm-7">
                                                                    <label id="lblpaydate">
                                                                    </label>
                                                                </div>
                                                            </div>
                                                            <div class="col-sm-4" style="padding-top:10px;">
                                                                <div class="col-sm-4">
                                                                    Reference No
                                                                </div>
                                                                <div class="col-sm-8">
                                                                    <label id="lblrefno">
                                                                    </label>
                                                                </div>
                                                            </div>                                                           
                                                                <div class="col-sm-4" style="padding-top:10px;">

                                                                </div>
                                                            
                                                            <div class="col-sm-4" style="padding-top:10px;">
                                                                <div class="col-sm-5">
                                                                    Bank Name
                                                                </div>
                                                                <div class="col-sm-7">
                                                                    <label id="lblbankname">
                                                                    </label>
                                                                </div>
                                                            </div>
                                                        </div>

                                                    </div>
                                                </div>
                                            </div>
                                            <!-- END SAMPLE FORM widget-->
                                        </div>
                </div>
            </div>
        </div>


        <div class="row-fluid" id="Deatail">
            <div class="inbox-sec">
                <div class="row">

                    <div class="col-sm-12">
                        <div class="inbox-lists">
                            <div class="inbox-action mainheading">
                                <div class="row">
                                    <div class="col-sm-6">
                                        <h4>
                                            <i class="icon-list-ol"></i>Order Details
                                        </h4>
                                    </div>
                                    <span class="tools"><a href="javascript:;" class="icon-download-alt element" data-original-title="Download"
                                        data-toggle="tooltip" data-placement="top"></a><a href="javascript:;" class="icon-print element"
                                            data-original-title="Print" onclick="callPrint();" data-toggle="tooltip" data-placement="top"></a><a href="javascript:;" class="icon-chevron-down"></a>
                                        <!--<a href="javascript:;" class="icon-remove"></a>-->
                                    </span>
                                </div>
                            </div>


                            <div class="mesages-lists">

                                <div class="slimScrollDiv" style="position: relative; overflow: hidden; width: 100%;">


                                    <div class="row">
                                        <div class="col-sm-12">
                                            <div class="table-d">
                                                <div class="table-responsive" id="Div3">
                                                    <table class="table table-bordered table-hover" id="Table1">
                                                        <thead>
                                                            <tr style="background-color: #F0F0F0">
                                                                <th>#
                                                                </th>
                                                                <th>Category
                                                                </th>
                                                                <th class="hidden-phone">Product
                                                                </th>
                                                                <th class="hidden-phone">MRP/DP
                                                                </th>
                                                                <th class="hidden-phone">Quantity
                                                                </th>
                                                                <th class="hidden-phone">Total Amount
                                                                </th>
                                                                <th class="hidden-phone">BV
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

                                </div>
                            </div>
                        </div>
                    </div>

                </div>
            </div>
        </div>



        <div id="txtdismode">
            <div class="inbox-sec">
                <div class="row">

                    <div class="col-sm-12">
                        <div class="inbox-lists">
                            <div class="inbox-action mainheading">
                                <h4>
                                    <i class="icon-money"></i>Dispatch Details (By Company Stock Point)</h4>
                                <span class="tools"><a href="javascript:;" class="icon-chevron-down"></a></span>
                            </div>
                            <div id="errorDiv">
                            </div>
                            <div id="errorT" runat="server">
                            </div>
                            <div class="mesages-lists">
                                <div id="searchDir" class="stepsForm sf-theme-red">
                                    <div class=" ng-pristine ng-valid">
                                        <div class="row">
                                            <div class="col-sm-4">
                                                <label>
                                                    Dispatch By</label>
                                                <div class="sf_columns">
                                                    <select data-placeholder="-- Select Dispatch Mode --" class="span10" tabindex="-1"
                                                        id="Sel1" runat="server" onchange="GetCouriertype(this.value);">
                                                    </select>
                                                </div>
                                            </div>
                                            <div class="col-sm-4" id="divcname">
                                                <label>
                                                    Courier Name</label>
                                                <div class="sf_columns">
                                                    <select data-placeholder="-- Select Courier Name --" class="span10" id="Select1"
                                                        runat="server">
                                                    </select>
                                                </div>
                                            </div>
                                            <div class="col-sm-4">
                                                <label>
                                                    Remark</label>
                                                <div class="sf_columns">
                                                    <textarea type="text" id="txtRemark" class="span10 " rows="2" runat="server"></textarea>
                                                </div>
                                            </div>

                                            <div class="col-sm-4">
                                                <label>
                                                    Dispatch Date</label>
                                                <div class="sf_columns">
                                                    <input class="m-ctrl-medium date-picker span10" size="16" type="date" id="txtdispatchdate"/>
                                                </div>
                                            </div>
                                            <div id="divAWBNO" class="col-sm-4">
                                                <label>
                                                    AWB NO.</label>
                                                <div class="sf_columns input-icon">
                                                    <input type="text" class="span10" id="txtAWBNo" onchange="check();" runat="server" />
                                                </div>
                                            </div>
                                        </div>
                                        <p align="center" id="progressbar">
                                        </p>
                                        <div class="col-sm-6 text-center">
                                            <button class="btn btn-success" type="button" id="btSubmit" runat="server" onclick="return GetDispatchDetails();">
                                                Submit</button>
                                            <button class="btn btn-danger" onclick="javascript:cancel();">
                                                Cancel</button>
                                            <button class="btn btn-inverse" runat="server" type="reset" id="btn_reset" onclick="Reset();">
                                                Back</button>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>

            </div>
        </div>


        <div id="divconfirmdispatch">
            <div class="inbox-sec">
                <div class="row">

                    <div class="col-sm-12">
                        <div class="inbox-lists">
                            <div class="inbox-action mainheading">
                                <h4>
                                    <i class="icon-credit-card"></i>Confirm Dispatched Details :</h4>
                                <span class="tools"><a href="javascript:;" class="icon-chevron-down"></a></span>
                            </div>
                            <div class="mesages-lists">
                                <div id="searchDir" class="stepsForm sf-theme-red">
                                    <div class=" ng-pristine ng-valid" action="#">
                                        <div class="row">
                                            <div class="col-sm-4">
                                                <label>
                                                    Dispatch Mode
                                                </label>
                                                <div class="sf_columns">
                                                    <label id="lbldispmode">
                                                    </label>
                                                </div>
                                            </div>
                                            <div class="col-sm-4">
                                                <label>
                                                    Courier Name</label>
                                                <div class="sf_columns">
                                                    <label id="lblCourier">
                                                    </label>
                                                </div>
                                            </div>
                                            <div class="col-sm-4">
                                                <label>
                                                    Remark</label>
                                                <div class="sf_columns">
                                                    <label id="lblRemark">
                                                    </label>
                                                </div>
                                            </div>

                                            <div class="col-sm-4">
                                                <label>
                                                    Dispatch Date
                                                </label>
                                                <div class="sf_columns">
                                                    <label id="lbldispdate">
                                                    </label>
                                                </div>
                                            </div>
                                            <div class="col-sm-4">
                                                <label>
                                                    AWB No.
                                                </label>
                                                <div class="sf_columns">
                                                    <label id="lblAWBNo">
                                                    </label>
                                                </div>
                                            </div>
                                        </div>

                                    </div>
                                </div>
                            </div>
                            <!-- END SAMPLE FORM widget-->

                        </div>

                    </div>
                </div>
            </div>
        </div>

        <div id="txtgrid">

            <div class="inbox-sec">
                <div class="row">

                    <div class="col-sm-12">
                        <div class="inbox-lists">
                            <div class="inbox-action mainheading">
                                <div class="row">
                                    <div class="col-sm-6">
                                        <h4>
                                            <i class="icon-list-ol"></i>Shopping Reports
                                        </h4>
                                    </div>
                                    <div class="col-sm-6">
                                        <span class="tools"><a href="#" onclick="tableToExcel('example', 'Pending Dispatch List' , 'List Of Pending Dispatch')"
                                            class="icon-download-alt element" data-original-title="Download" data-toggle="tooltip"
                                            data-placement="top"></a><a href="javascript:;" class="icon-print element" data-original-title="Print"
                                                onclick="callPrint();" data-toggle="tooltip" data-placement="top"></a><a href="javascript:;"
                                                    class="icon-chevron-down"></a>
                                            <!--<a href="javascript:;" class="icon-remove"></a>-->
                                        </span>
                                    </div>
                                </div>
                            </div>
                            <div class="mesages-lists">

                                <div class="slimScrollDiv" style="position: relative; overflow: hidden; width: 100%;">


                                    <div class="row">
                                        <div class="col-sm-12">
                                            <div class="table-d">
                                                <div class="table-responsive" id="printT">
                                                    <table class="table table-bordered table-hover" id="example1">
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
                                                                <th>INV No.
                                                                </th>
                                                                <th class="hidden-phone">Total Amount
                                                                </th>
                                                                <th class="hidden-phone">Total BV
                                                                </th>
                                                                <th class="hidden-phone">Payment Mode
                                                                </th>
                                                                <th class="hidden-phone">Bank Name
                                                                </th>
                                                                <th class="hidden-phone">Refrence No.
                                                                </th>
                                                                <th class="hidden-phone">Qty.
                                                                </th>
                                                                <%--<th class="hidden-phone">Stock Point
                                                                </th>--%>
                                                                <th>Dispatch Status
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
        </div>


        <div id="myModal2" class="modal fade" tabindex="-1" role="dialog" aria-labelledby="myModalLabel2"
            aria-hidden="true">
            <div class="modal-dialog">
                <div class="modal-content">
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
                            <div class="sf_columns">
                                <table class="table table-bordered table-hover" id="Table2">
                                    <thead>
                                        <tr style="background-color: #F0F0F0">
                                            <th>#
                                            </th>
                                            <th>Company
                                            </th>
                                            <th class="hidden-phone">Category
                                            </th>
                                            <th class="hidden-phone">Dinomation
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
            </div>
        </div>
        </div>
            </div>
        </div>
    </div>
        </div>  

</asp:Content>
