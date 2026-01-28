<%@ Page Title="" Language="C#" MasterPageFile="~/BOA/AdminMaster.master" AutoEventWireup="true" CodeFile="ProductWise.aspx.cs" Inherits="BOA_ProductsWise" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server">


     <link href="http://ajax.googleapis.com/ajax/libs/jqueryui/1.8.1/themes/base/jquery-ui.css" rel="stylesheet" type="text/css"/>
    <script type="text/javascript" src="http://ajax.googleapis.com/ajax/libs/jqueryui/1.8.1/jquery-ui.min.js"></script>  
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
    <link rel="stylesheet" href="//code.jquery.com/ui/1.11.4/themes/smoothness/jquery-ui.css">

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
      $(function () {
          $("#datepicker2").datepicker();
      });
  </script>
   <script>
       $(function () {
           $("#datepicker3").datepicker();
       });
  </script>


    <script type="text/javascript">
        var type_value = 0;
        jQuery(document).ready(function () {

            var today = new Date();
            var dd = today.getDate();
            var mm = today.getMonth() + 1; //January is 0!
            var yyyy = today.getFullYear();

            if (dd < 10) {
                dd = '0' + dd
            }

            if (mm < 10) {
                mm = '0' + mm
            }

            today = dd + '/' + mm + '/' + yyyy;
            $('#error_div').removeClass();
            $('#error_div').hide();
            SearchText();
            $('#ddldsp').html('<option  value="0" >  Select MSP  </option>');
            GetDSPList('0');
            GetMSS("0");

            // $("#datepicker2").val(today);
            // $("#datepicker3").val(today);
            var orderno = getUrlVars()["id"];
            if (orderno == undefined) {
                //  $('#progressdiv').html('<img src="../img/progress_loadings.GIF" />');
                //    getPendingdispatch('', '', '', '', '0', '', '', '', '', '', '', '');

                // getPendingdispatch('0');
                $('#txtlabelshow').hide();
                $('#txtdismode').hide();
                $('#dispdetails').hide();
            }
            else {
                getPending(orderno);
                $('#txtsearch').hide();
                $('#txtgrid').hide();
                $('#txtlabelshow').show();
                $('#txtdismode').hide();
                $('#dispdetails').show();
                getdispatchmode('0');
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

        function SearchText() {
            $(".autosuggest").autocomplete({
                source: function (request, response) {
                    $.ajax({
                        type: "POST",
                        contentType: "application/json; charset=utf-8",
                        url: "getdata.asmx/GetAutoCompleteproduct",
                        data: "{'username':'" + document.getElementById('Text2').value + "'}",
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
        function getPendingdispatch(dspid, achdatefrom, achdateto, pid) {

            $.ajax({
                type: "POST",
                url: "../BOA/getData.asmx/GetInventory",
                data: "{Pname:'" + pid + "',DateFrom:'" + achdatefrom + "',DateTO:'" + achdateto + "',StoreID:'" + dspid + "'}",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: BindActivetionRequest,
                error: function (xhr, status, error) {

                }
            });
        }
        function BindActivetionRequest(msg) {

            $('#example').DataTable().fnDestroy();
            var totamt = 0;
            var tobv = 0;
            var table = '';
            var jsonData = msg.d;
            for (var iCount = 0; iCount < jsonData.length; iCount++) {

                var row = '<tr>';
                row += '<td>' + (iCount + 1) + '</td>';

                row += '<td class="hidden-phone">' + jsonData[iCount].Name + '</td>';
                row += '<td class="hidden-phone">' + jsonData[iCount].oaddress + '</td>';
                row += '<td> ' + jsonData[iCount].Pname + ' (' + jsonData[iCount].SKUNO + ')' + '</td>';

                row += '<td class="hidden-phone"><span class="label label-success">' + jsonData[iCount].OpenQTY + '</span></td>';
                row += '<td class="hidden-phone"><span class="label label-success">' + jsonData[iCount].InQTY + '</span></td>';
                row += '<td class="hidden-phone"><span class="label label-success">' + jsonData[iCount].OUTQTY + '</span></td>';
                //<a href="sellreport_V.aspx?id=' + jsonData[iCount].mpoid + '">
                row += '<td class="hidden-phone">' + parseFloat(jsonData[iCount].vendorcost).toFixed(2) + '</td>';
                row += '<td class="hidden-phone">' + parseFloat(jsonData[iCount].handlingcharge).toFixed(2) + '</td>';
                //row += '<td class="hidden-phone">' + parseFloat(parseFloat(jsonData[iCount].handlingcharge) * 10 / 100).toFixed(2) + '</td>';
                row += '<td>' + jsonData[iCount].StockQTY + '</td>';

                totamt = parseFloat(totamt) + parseFloat(jsonData[iCount].vendorcost)
                tobv = parseFloat(tobv) + parseFloat(jsonData[iCount].handlingcharge)
                row += '</tr>';
                table += row;

            }

            $('#lblpayoutDate').html(' Total Amount: ' + parseFloat(totamt).toFixed(2) + '   ');
            $('#lbltotbv').html('Total BV: ' + parseFloat(tobv).toFixed(2) + '');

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

        function recet() {

            $('#ctl00_ContentPlaceHolder1_txtUserName').val('');
            $('#ctl00_ContentPlaceHolder1_txtsponid').val('');
            $('#ctl00_ContentPlaceHolder1_txtorderno').val('');
            $('#ctl00_ContentPlaceHolder1_Text1').val('');
            $('#Text2').val('');
            $('#ddl_country').val(0);
            $('#ddlstate').val(0);
            $('#datepicker').val('');

            $('#datepicker1').val('');

            $('#datepicker2').val('');

            $('#datepicker3').val('');

        }
        //_______________________________________________ Filter Kid, Username and Sale Date on List Evoucher Button _________________________________________

        function FilterListEvoucher() {

            var brid = 0;
            //if ($('#ddl_country').val() != '0') {
            //    brid = $('#ddl_country').val();
            //}

            //if ($('#ddlstate').val() != '0') {

            //    brid = $('#ddlstate').val();
            //}
            //if ($('#ddldsp').val() != '0') {
            //    brid = $('#ddldsp').val();

            //}

            var sponsid = $('#ctl00_ContentPlaceHolder1_txtsponid').val();
            var invno = $('#ctl00_ContentPlaceHolder1_Text1').val();
            var proid = $('#Text2').val();
            if (proid == "") {
                $('#error_div').html(" Enter Product");
                $('#error_div').addClass("alert alert-error");
                $('#error_div').show();
                return false;
            }
            var achdatefrom = $('#datepicker2').val();
            var achdateto = $('#datepicker3').val();
            if ($('#datepicker2').val() == "" || $('#datepicker3').val() == "") {

                $('#error_div').html(" Enter Confirmation Date From And To");
                $('#error_div').addClass("alert alert-error");
                $('#error_div').show();
                return false;
            }

            $('#error_div').removeClass();
            $('#error_div').hide();
            // var calender = $('#datepicker').text();
            var orderno = $("#<%=txtorderno.ClientID%>").val();
            var loginid = $("#<%=txtUserName.ClientID%>").val();
            $('#progressdiv').html('<img src="../img/progress_loadings.GIF" />');
            setTimeout(function FilterListEvoucher() { getPendingdispatch(brid, achdatefrom, achdateto, proid) }, 100);
        }

        //---------------------------------------for printing-------------------------
        function callPrint() {
            w = window.open("printwelcome.htm?name=E-Voucher List", "", "location=0,status=1,scrollbars=1,width=1000,height=650");
            w.moveTo(0, 0);
        }
        //--------------------------------Bind Label------------------------
        function getPending(mpoid) {
            $.ajax({
                type: "POST",
                url: "../BOA/getData.asmx/getPending1",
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
                    var ordernumber = document.getElementById("lblOrderNo");
                    var package = document.getElementById("lblPackage");
                    var orderdate = document.getElementById("lblOrderdate");
                    var paymod = document.getElementById("lblpaymode");
                    var paydat = document.getElementById("lblpaydate");
                    var paybname = document.getElementById("lblbankname");
                    var payref = document.getElementById("lblrefno");
                    var ordstatus = document.getElementById("lblordstatus");
                    var dispstats = document.getElementById("lbldstatus");
                    var bv = document.getElementById("lblbv");
                    var qty = document.getElementById("lblq");
                    $('#errorDiv').hide();
                    for (var iCount = 0; iCount < jsonData.length; iCount++) {
                        Susername.innerHTML = (jsonData[0].Username);
                        ordernumber.innerHTML = (jsonData[0].orderno);
                        package.innerHTML = (jsonData[0].totalamount);
                        orderdate.innerHTML = (jsonData[0].orderdate);
                        paymod.innerHTML = (jsonData[0].paymentmode);
                        paydat.innerHTML = (jsonData[0].Paydate);
                        paybname.innerHTML = (jsonData[0].Bankname);
                        payref.innerHTML = (jsonData[0].Refno);
                        ordstatus.innerHTML = (jsonData[0].oActive);
                        dispstats.innerHTML = (jsonData[0].Active);
                        bv.innerHTML = (jsonData[0].BV);
                        qty.innerHTML = (jsonData[0].pdid);
                    }
                }
                else {

                    Susername.innerHTML = "";
                    ordernumber.innerHTML = "";
                    package.innerHTML = "";
                    orderdate.innerHTML = "";
                    paymod.innerHTML = "";
                    paydat.innerHTML = "";
                    paybname.innerHTML = "";
                    payref.innerHTML = "";
                    ordstatus.innerHTML = "";
                    dispstats.innerHTML = "";
                    bv.innerHTML = "";
                    qty.innerHTML = "";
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
                    url: "../BOA/getData.asmx/getdispatchmode",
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
            }

            function GetCouriertype(s) {
                $.ajax({
                    type: "POST",
                    url: "../BOA/getData.asmx/GetCouriertype",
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

            if ($("#<%=Select1.ClientID%>").val() == 'Courier') {

                $('#divAWBNO').hide();
                $('#divecname').hide();

            }

            else {

            }

        }

        function GetDispatchDetails() {

            var mpoid1 = getUrlVars()["id"];

            var errorText = '';
            var parm = document.getElementById('<%= Sel1.ClientID %>')
            var dispmode = parm.options[parm.selectedIndex].text;

            // var dispmode = $("#<%=Sel1.ClientID%>").val();
            var payDate = $("#<%=txtdispatchdate.ClientID%>").val();

            var parm1 = document.getElementById('<%= Select1.ClientID %>')
            var cname = parm1.options[parm1.selectedIndex].text;
            //  var cname = $("#<%=Select1.ClientID%>").val();
            var AWBNumber = $("#<%=txtAWBNo.ClientID%>").val();
            var remark = $("#<%=txtRemark.ClientID%>").val();
            if (dispmode == "") {
                errorText += "" + '<%=  MSG.Show("Valid_dismode") %>' + "<br>";
            }

            if (cname == "") {
                errorText += "" + '<%=  MSG.Show("Valid_CourierName") %>' + "<br>";
            }

            if (AWBNumber == "") {
                errorText += "" + '<%=  MSG.Show("Valid_AWBNo") %>' + "<br>";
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
                data: "{MPOID:'" + mpoid1 + "', dmode:'" + dispmode + "', dDate:'" + payDate + "', Couriername:'" + cname + "', AWBNo:'" + AWBNumber + "',Remark:'" + remark + "' }",

                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: showSuccess,
                error: function (xhr, status, error) {
                    $('html, body').animate({ scrollTop: 0 }, '0.2');
                    if ($("#<%=Sel1.ClientID%>").val() != "") {
                        $('#errorDiv').html("" + '<%=  MSG.Show("Dispatch_success") %>' + "");
                        $('#errorDiv').addClass("<button data-dismiss='alert' class='close'>×</button> alert alert-success");
                        $('#errorDiv').show();
                    }
                    else {
                        $('#errorDiv').html("" + '<%=  MSG.Show("NotDispatch_success") %>' + "");
                        $('#errorDiv').addClass("<button data-dismiss='alert' class='close'>×</button> alert alert-success");
                        $('#errorDiv').show();

                    }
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

        function redic() {

            if (confpay == '0') {

                //   window.location = "ActivateM.aspx?Usename='" + $("#<%=txtUserName.ClientID%>").val() + "'";
            }
            else {
                //  window.location = "ActivationDetails.aspx?Usename='" + $("#<%=txtUserName.ClientID%>").val() + "'";
            }
        }

        function GetMSS(countryid) {

            var _Category = {};
            _Category.CID = countryid;
            //alert(countryid);
            _Category.countryid = 96;
            $.ajax(
			{
			    type: "POST",
			    url: "getData.asmx/getMSSlist",
			    data: "{distid:0 }",
			    contentType: "application/json; charset=utf-8",
			    dataType: "json",
			    success: BuildMSSDownList,
			    error: function (xhr, status, error) {
			        $('html, body').animate({ scrollTop: 0 }, '0.2');
			        $('#errorDiv').show();
			        $('#errorDiv').removeClass().addClass('alert alert-error');
			        $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Error , </strong>There are some technical error. Please Try Again.");
			    }

			});
        }

        function BuildMSSDownList(result) {

            var JoinCtr = 0;
            var RechargeCtr = 0;
            var table = '<option  value="0" >  Select MSS  </option>';

            var table
            var jsonData = result.d;

            for (var iCount = 0; iCount < jsonData.length; iCount++) {
                table += '<option value=' + jsonData[iCount].CTID + '>' + jsonData[iCount].cityName + '</option>';
            }
            $('#ddl_country').html(table);

        }

        function cheangemss(dsp) {
            GetDSPList(dsp);
            GetMSPList(dsp);
        }

        function cheangedspnsp(dsp) {
            GetMSPList(dsp);

        }
        //_____________________ Reset Button _______
        function GetDSPList(countryid) {

            var _Category = {};
            _Category.CID = countryid;
            //alert(countryid);
            _Category.countryid = 96;
            $.ajax(
			{
			    type: "POST",
			    url: "getData.asmx/getDSPlist",
			    data: "{distid:'" + countryid + "' }",
			    contentType: "application/json; charset=utf-8",
			    dataType: "json",
			    success: BuildDSpDownList,
			    error: function (xhr, status, error) {
			        $('html, body').animate({ scrollTop: 0 }, '0.2');
			        $('#errorDiv').show();
			        $('#errorDiv').removeClass().addClass('alert alert-error');
			        $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Error , </strong>There are some technical error. Please Try Again.");
			    }

			});
        }

        function BuildDSpDownList(result) {

            var JoinCtr = 0;
            var RechargeCtr = 0;
            var table = '<option  value="0" >  Select DSP/NSP  </option>';

            var table
            var jsonData = result.d;

            for (var iCount = 0; iCount < jsonData.length; iCount++) {
                table += '<option value=' + jsonData[iCount].CTID + '>' + jsonData[iCount].cityName + '</option>';
            }
            $('#ddlstate').html(table);

        }

        function GetMSPList(countryid) {

            var _Category = {};
            _Category.CID = countryid;
            //alert(countryid);
            _Category.countryid = 96;
            $.ajax(
			{
			    type: "POST",
			    url: "getData.asmx/getMSPlist",
			    data: "{distid:'" + countryid + "' }",
			    contentType: "application/json; charset=utf-8",
			    dataType: "json",
			    success: BuildMSPDownList,
			    error: function (xhr, status, error) {
			        $('html, body').animate({ scrollTop: 0 }, '0.2');
			        $('#errorDiv').show();
			        $('#errorDiv').removeClass().addClass('alert alert-error');
			        $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Error , </strong>There are some technical error. Please Try Again.");
			    }

			});
        }

        function BuildMSPDownList(result) {

            var JoinCtr = 0;
            var RechargeCtr = 0;
            var table = '<option  value="0" >  Select MSP  </option>';

            var table
            var jsonData = result.d;

            for (var iCount = 0; iCount < jsonData.length; iCount++) {
                table += '<option value=' + jsonData[iCount].CTID + '>' + jsonData[iCount].cityName + '</option>';
            }
            $('#ddldsp').html(table);

        }

        function Reset() {
            window.location = "Pendingdispatch.aspx";
        }
    </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">
    <!-- Top Bar -->
  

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
                        <h2>Product Wise</h2>
                        <span>List Of Order From  Hicofi</span>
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
            <!-- BEGIN PAGE -->
            <div id="main-content">
                    <!-- BEGIN PAGE HEADER-->
                   
                    <!-- END PAGE HEADER-->
                    <!-- BEGIN PAGE CONTENT-->
                    <!-- BEGIN FORM-->
                    <div class="form-horizontal">
                        <!-- EVOUCHER DETAILS -->
                        <div class="row" id="txtsearch">
		<div class="col-md-12" >
			<div class="inbox-sec">
				<div class="row">
					
					<div class="col-sm-12">
						<div class="inbox-lists">
                                    <div class="inbox-action mainheading">
                                        <h4>
                                            <i class="fa fa-credit-card"></i> Filter</h4>
                                    </div>
                                    

                                    <div class="widget-body" id="error_div">
                                    </div>
                            <div class="mesages-lists">
								<div id="searchDir" class="stepsForm sf-theme-red">
                                     <div class=" ng-pristine ng-valid" action="#">
                                <div class="row">
                                    <div class="widget-body" style="display: none;">

                                        <div class="span6">
                                            <div class="col-sm-4">
                                                <label >
                                                    MSS</label>
                                                <div class="sf_columns">

                                                    <select data-placeholder="-- Select  Country--" class="span8" id="ddl_country" onchange="cheangemss(this.value);"></select>
                                                </div>
                                            </div>
                                        </div>
                                        <div class="span6">
                                            <div class="col-sm-4">
                                                <label >
                                                    DSP/NSP</label>
                                                <div class="sf_columns">

                                                    <select data-placeholder="-- Select state--" class="span8" id="ddlstate" onchange="cheangedspnsp(this.value);"></select>
                                                </div>
                                            </div>
                                        </div>
                                    </div>
                                    <div class="widget-body" style="display: none;">
                                        <div class="span12">
                                            <div class="span6">
                                                <div class="col-sm-4">
                                                    <label >
                                                        MSP</label>
                                                    <div class="sf_columns">
                                                        <select data-placeholder="-- Select  MSP--" class="span8" id="ddldsp">
                                                        </select>
                                                    </div>
                                                </div>
                                            </div>
                                            <div class="span6">
                                                <div class="col-sm-4">
                                                    <label >
                                                    </label>
                                                    <div class="sf_columns">
                                                    </div>
                                                </div>
                                            </div>
                                        </div>
                                    </div>
                                    <div class="widget-body" style="display: none">
                                        <div class="span6">
                                            <div class="col-sm-4">
                                                <label >
                                                    Select Order Date From</label>
                                                <div class="sf_columns input-icon">
                                                    <input class="span8" type="text" id="datepicker">
                                                </div>
                                            </div>
                                        </div>
                                        <div class="span6">
                                            <div class="col-sm-4">
                                                <label >
                                                    To
                                                </label>
                                                <div class="sf_columns">

                                                    <input class="span8" type="text" id="datepicker1">
                                                    <%-- <div id="form-date-range" class="btn">
                                                <i class="icon-calendar"></i>&nbsp;<span></span> <b class="caret"></b>
                                            </div>--%>
                                                </div>
                                            </div>
                                        </div>
                                    </div>


                                  
                                            <div class="col-sm-4">
                                                <label >
                                                   Date From</label>
                                                <div class="sf_columns input-icon">
                                                    <input class="span8" type="text" id="datepicker2">
                                                    <span id="span2" class="input-warning "><i id="I2"></i></span>
                                                </div>
                                            </div>
                                      
                                            <div class="col-sm-4">
                                                <label >
                                                    To
                                                </label>
                                                <div class="sf_columns">

                                                    <input class="span8" type="text" id="datepicker3">
                                                    <%-- <div id="form-date-range" class="btn">
                                                <i class="icon-calendar"></i>&nbsp;<span></span> <b class="caret"></b>
                                            </div>--%>
                                                </div>
                                            </div>
                                       

                                    <div class="widget-body" style="display: none">
                                        <div class="span6">
                                            <div class="col-sm-4">
                                                <label >
                                                    Order No</label>
                                                <div class="sf_columns input-icon">
                                                    <input type="text" id="txtorderno" class="span8" runat="server" />

                                                    <span id="span1" class="input-warning "><i id="I1"></i></span>
                                                </div>
                                            </div>
                                        </div>
                                        <div class="span6">
                                            <div class="col-sm-4">
                                                <label >
                                                    Invoice No.
                                                </label>
                                                <div class="sf_columns">
                                                    <input type="text" id="Text1" class="span8" runat="server" />
                                                </div>
                                            </div>
                                        </div>
                                    </div>
                                    <div class="widget-body" style="display: none">
                                        <div class="span6">
                                            <div class="col-sm-4">
                                                <label >
                                                    User Name</label>
                                                <div class="sf_columns input-icon">
                                                    <input type="text" id="txtUserName" class="span8" runat="server" />
                                                    <span id="span_id_fname" class="input-warning "><i id="progressicon_text"></i></span>
                                                </div>
                                            </div>
                                        </div>
                                        <div class="span6">
                                            <div class="col-sm-4">
                                                <label >
                                                    Sponsor Id
                                                </label>
                                                <div class="sf_columns">
                                                    <input type="text" id="txtsponid" class="span8" runat="server" />
                                                    <%-- <div id="form-date-range" class="btn">
                                                <i class="icon-calendar"></i>&nbsp;<span></span> <b class="caret"></b>
                                            </div>--%>
                                                </div>
                                            </div>
                                        </div>
                                    </div>
                                
                                            <div class="col-sm-4">
                                                <label>
                                                    Product Name</label>
                                                <div class="sf_columns input-icon">
                                                    <input type="text" id="Text2" class="autosuggest span11  classic-search" placeholder="Enter Product Name" />
                                                    <span id="span3" class="input-warning "><i id="I3"></i></span>
                                                </div>
                                            </div>
                                  
                                        <div class="span4 "  style="display: none">
                                            <div class="col-sm-4">
                                                <label >
                                                    Order Status</label>
                                                <div class="sf_columns" style="display: none">
                                                    <label class="radio">
                                                        <div class="radio" id="Div1">
                                                            <span class="checked">
                                                                <input runat="server" id="Radio_free" type="radio" name="optionsRadios1" onclick="Free();"
                                                                    value="0" style="opacity: 0;"></span>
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
                                   
                                    <div class="widget-body" style="display: none">
                                        <div class="span12">
                                            <div class="col-sm-4">
                                                <label >
                                                </label>
                                                <div class="sf_columns input-icon">

                                                    <span id="span_id_fname1" class="input-warning "><i id="progressicon_text1"></i>
                                                    </span>
                                                </div>
                                            </div>
                                        </div>
                                    </div>
                                    <div id="progressdiv" class="span12">
                                    </div>

                                    <div class="col-sm-12" style="text-align: center;">
                                        <div class="col-sm-12">
                                                <button type="button" id="btnlistvoucher" onclick="return FilterListEvoucher();"
                                                    class="btn btn-success"> Submit</button> 
                                      
                                        </div>
                                    </div>




                                </div>
                            </div>   </div>
                            </div>   </div>
                            </div>
                            <!-- END EVOUCHER DETAILS -->
                        </div>
                        <!-- END FORM-->
                        <div class="row-fluid" id="txtlabelshow" style="display:none">
                            <div class="span12">
                                <!-- BEGIN SAMPLE FORM widget-->
                                <div class="widget">
                                    <div class="widget-title">
                                        <h4>
                                            <i class="icon-credit-card"></i>Order Details :</h4>
                                        <span class="tools"><a href="javascript:;" class="icon-chevron-down"></a></span>
                                    </div>
                                    <div class="widget-body">
                                        <div action="#" class="form-horizontal">
                                            <div class="span6">
                                                <div class="col-sm-4">
                                                    <label >
                                                        User Name
                                                    </label>
                                                    <div class="sf_columns">
                                                        <label  id="lblusername">
                                                        </label>
                                                    </div>
                                                </div>
                                                <div class="col-sm-4">
                                                    <label >
                                                        Amount</label>
                                                    <div class="sf_columns">
                                                        <label  id="lblPackage">
                                                        </label>
                                                    </div>
                                                </div>
                                                <div class="col-sm-4">
                                                    <label >
                                                        BV</label>
                                                    <div class="sf_columns">
                                                        <label  id="lblbv">
                                                        </label>
                                                    </div>
                                                </div>
                                                <div class="col-sm-4">
                                                    <label >
                                                        Payment Mode
                                                    </label>
                                                    <div class="sf_columns">
                                                        <label  id="lblpaymode">
                                                        </label>
                                                    </div>
                                                </div>
                                                <div class="col-sm-4">
                                                    <label >
                                                        Bank Name</label>
                                                    <div class="sf_columns">
                                                        <label  id="lblbankname">
                                                        </label>
                                                    </div>
                                                </div>
                                                <div class="col-sm-4">
                                                    <label >
                                                        Order Status</label>
                                                    <div class="sf_columns">
                                                        <label  id="lblordstatus">
                                                        </label>
                                                    </div>
                                                </div>
                                            </div>
                                            <div class="span6">
                                                <div class="col-sm-4">
                                                    <label >
                                                        Order No.
                                                    </label>
                                                    <div class="sf_columns">
                                                        <label  id="lblOrderNo">
                                                        </label>
                                                    </div>
                                                </div>
                                                <div class="col-sm-4">
                                                    <label >
                                                        Order Date</label>
                                                    <div class="sf_columns">
                                                        <label  id="lblOrderdate">
                                                        </label>
                                                    </div>
                                                </div>
                                                <div class="col-sm-4">
                                                    <label >
                                                        Total Quantity</label>
                                                    <div class="sf_columns">
                                                        <label  id="lblq">
                                                        </label>
                                                    </div>
                                                </div>
                                                <div class="col-sm-4">
                                                    <label >
                                                        Payment Date
                                                    </label>
                                                    <div class="sf_columns">
                                                        <label  id="lblpaydate">
                                                        </label>
                                                    </div>
                                                </div>
                                                <div class="col-sm-4">
                                                    <label >
                                                        Reference No.</label>
                                                    <div class="sf_columns">
                                                        <label  id="lblrefno">
                                                        </label>
                                                    </div>
                                                </div>
                                                <div class="col-sm-4">
                                                    <label >
                                                        Dispatch Status</label>
                                                    <div class="sf_columns">
                                                        <label  id="lbldstatus">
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
                        <!-- Confirm dispatch-->
                        <div class="row-fluid" id="dispdetails" style="display:none">
                            <div class="span12">
                                <!-- BEGIN SAMPLE FORM widget-->
                                <div class="widget">
                                    <div class="widget-title">
                                        <h4>
                                            <i class="icon-credit-card"></i>Dispatch Details :</h4>
                                        <span class="tools"><a href="javascript:;" class="icon-chevron-down"></a></span>
                                    </div>
                                    <div class="widget-body">
                                        <div action="#" class="form-horizontal">
                                            <div class="span6">
                                                <div class="col-sm-4">
                                                    <label >
                                                        Dispatch Mode
                                                    </label>
                                                    <div class="sf_columns">
                                                        <label  id="lbldispatchmode">
                                                            N/A
                                                        </label>
                                                    </div>
                                                </div>
                                                <div class="col-sm-4">
                                                    <label >
                                                        Courier Name</label>
                                                    <div class="sf_columns">
                                                        <label  id="lblCouriername">
                                                            N/A
                                                        </label>
                                                    </div>
                                                </div>
                                                <div class="col-sm-4">
                                                    <label >
                                                        Remark
                                                    </label>
                                                    <div class="sf_columns">
                                                        <label  id="lblRemark">
                                                            N/A
                                                        </label>
                                                    </div>
                                                </div>
                                            </div>
                                            <div class="span6">
                                                <div class="col-sm-4">
                                                    <label >
                                                        Dispatch Date
                                                    </label>
                                                    <div class="sf_columns">
                                                        <label  id="lbldispatchdate">
                                                            N/A
                                                        </label>
                                                    </div>
                                                </div>
                                                <div class="col-sm-4">
                                                    <label >
                                                        AWB No.</label>
                                                    <div class="sf_columns">
                                                        <label  id="lblAWBNo">
                                                            N/A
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
                        <!-- End Confirm dispatch-->
                        <div class="row-fluid" id="txtdismode" style="display:none">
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
                                                <div class="col-sm-4">
                                                    <label >
                                                        Dispatch Mode</label>
                                                    <div class="sf_columns">
                                                        <select data-placeholder="-- Select Dispatch Mode --" class="span10" tabindex="-1"
                                                            id="Sel1" runat="server" onchange="GetCouriertype(this.value);">
                                                            <option value='0'>--Select Mode--</option>
                                                            <option value="Courier">Courier</option>
                                                            <option value="Speed Post">Speed Post</option>
                                                        </select>
                                                    </div>
                                                </div>
                                                <div class="col-sm-4" id="divcname">
                                                    <label >
                                                        Courier Name</label>
                                                    <div class="sf_columns">
                                                        <select data-placeholder="-- Select Courier Name --" class="span10" id="Select1"
                                                            runat="server">
                                                        </select>
                                                    </div>
                                                </div>
                                                <div class="col-sm-4">
                                                    <label >
                                                        Remark</label>
                                                    <div class="sf_columns">
                                                        <textarea type="text" id="txtRemark" class="span10 " rows="2" runat="server"></textarea>
                                                    </div>
                                                </div>
                                            </div>
                                            <div class="span6">
                                                <div class="col-sm-4">
                                                    <label >
                                                        Dispatch Date</label>
                                                    <div class="sf_columns">
                                                        <input class="m-ctrl-medium date-picker span10" size="16" type="text" id="txtdispatchdate"
                                                            runat="server" />
                                                    </div>
                                                </div>
                                                <div id="divAWBNO" class="col-sm-4">
                                                    <label >
                                                        AWB NO.</label>
                                                    <div class="sf_columns input-icon">
                                                        <input type="text" class="span10" id="txtAWBNo" runat="server" />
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
                        <!-- EVOUCHER LIST  -->

                <div class="inbox-sec">
				<div class="row">
					
					<div class="col-sm-12">

                        <div class="inbox-lists" id="txtgrid">
                        
                                    <div class="inbox-action mainheading">
                                        <div class="row">
                                            <div class="col-sm-6">

                                        <h4>
                                            <i class="fa fa-list"></i> Product Wise List
                                        </h4>
                                                </div>
                                            <div class="col-sm-6">
                                        <span class="tools"><a href="#" onclick="tableToExcel('example', 'Munna' , 'TABLE HEADER ALL LIST')"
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
                                        <table class="table table-bordered table-hover" id="example">
                                            <thead>
                                                <tr style="background-color: #F0F0F0;" id="hide">
                                                    <td colspan="6" style="font-weight: bold; color: Black" id="lblpayoutDate"></td>
                                                    <td colspan="4" style="font-weight: bold; color: Black; text-align: right" id="lbltotbv"></td>
                                                </tr>
                                                <tr style="background-color: #F0F0F0">
                                                    <th>#
                                                    </th>

                                                    <th>Under
                                                    </th>
                                                    <th>Stockist Name
                                                    </th>
                                                    <th>Product Name
                                                    </th>

                                                    <th>B/F
                                                    </th>
                                                    <th class="hidden-phone">IN
                                                    </th>
                                                    <th class="hidden-phone">Sold
                                                    </th>
                                                    <th class="hidden-phone">Sold Amount
                                                    </th>

                                                    <th class="hidden-phone">Total BV
                                                    </th>

                                                    <th>QS
                                                    </th>
                                                </tr>
                                            </thead>
                                            <tbody id="repMsg">
                                            </tbody>
                                        </table>
                                    </div>
                               
                        
                
                </div></div></div></div> </div>
                               
                        
                
                </div></div></div></div>
                
                
                        <!-- END EVOUCHER LIST -->
                        <!-- END PAGE CONTENT-->
                    </div>
                    <!-- END PAGE CONTAINER-->
            <div>
                                    </div>
            </div>
        </div>
</asp:Content>