<%@ Page Title="" Language="C#" MasterPageFile="~/BOA/adminDynamic.master" AutoEventWireup="true" CodeFile="MemberwseReport.aspx.cs" Inherits="BOA_MemberwseReport" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server">
    <!-- PAGE SPECIFIC SCRIPTS -->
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
  <%-- <script src="//code.jquery.com/jquery-1.10.2.js"></script>
   <script src="//code.jquery.com/ui/1.11.4/jquery-ui.js"></script>--%>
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
            $('#datepicker2').val(today);

            $('#datepicker3').val(today);
            $('#error_div').removeClass();
            $('#error_div').hide();
            $('#ddldsp').html('<option  value="0" >  Select MSP  </option>');
            SearchText();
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
        function getPendingdispatch(dspid, achdatefrom, achdateto, pid,loginID) {
           
            $.ajax({
                type: "POST",
                url: "../BOA/getData.asmx/GetMemberwise",
                data: "{Pname:'" + pid + "',DateFrom:'" + achdatefrom + "',DateTO:'" + achdateto + "',StoreID:'" + dspid + "', UserName:'"+loginID+"'}",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: BindActivetionRequest,
                error: function (xhr, status, error) {

                }
            });
        }
        function BindActivetionRequest(msg) {
            
            var totamt = 0;
            var tobv = 0;
            var table = '';
            $('#example').dataTable().fnDestroy();
            var jsonData = msg.d;
            for (var iCount = 0; iCount < jsonData.length; iCount++) {
                var row = '<tr>';
                row += '<td>' + (iCount + 1) + '</td>';

                row += '<td >' + jsonData[iCount].Pname + '</td>';
                row += '<td class="hidden-phone">' + jsonData[iCount].SKUNO + '</td>';
                row += '<td class="hidden-phone">' + jsonData[iCount].franchiseetypee + '</td>';
                row += '<td class="hidden-phone">' + jsonData[iCount].StoreName + '</td>';
                if (jsonData[iCount].ophone=='N/A')
                {
                row += '<td class="hidden-phone">' + jsonData[iCount].ophone + '</td>';
            }
        else{
                   
                    row += '<td><a href="PrintProductInvoice.aspx?id=' + jsonData[iCount].ParentID + '&n=I">' + jsonData[iCount].ophone + '</a></td>';
            }
                row += '<td class="hidden-phone"> ' + jsonData[iCount].mobile + ' </td>';

           
                row += '<td class="hidden-phone"><span class="label label-success">' + jsonData[iCount].InQTY + '</span></td>';
            
          
                row += '<td class="hidden-phone">' + jsonData[iCount].vendorcost + '</td>';
                row += '<td class="hidden-phone">' + jsonData[iCount].handlingcharge + '</td>';
              


                row += '</tr>';
                table += row;
                totamt = parseFloat(totamt) + parseFloat(jsonData[iCount].vendorcost)
                tobv = parseFloat(tobv) + parseFloat(jsonData[iCount].handlingcharge)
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


//            if ($('#ddlstate').val() == '0') {

//                $('#error_div').html(" Select DSP/NSP");
//                $('#error_div').addClass("alert alert-error");
//                $('#error_div').show();
//                return false;
            //            }


//            if ($('#ddlstate').val() == '0' && $('#ddl_country').val() == '0' && $('#ddldsp').val() == '0') {

//                $('#error_div').html(" Select Store Type");
//                $('#error_div').addClass("alert alert-error");
//                $('#error_div').show();
//                return false;
//            }
            var brid = 0;
            if ($('#ddl_country').val() != '0') {
                brid = $('#ddl_country').val();
            }


            if ($('#ddlstate').val() != '0') {

                brid = $('#ddlstate').val();
            }
            if ($('#ddldsp').val() != '0') {
                brid = $('#ddldsp').val();

            }

            var sponsid = $('#ctl00_ContentPlaceHolder1_txtsponid').val();
            var invno = $('#ctl00_ContentPlaceHolder1_Text1').val();
            var proid = $('#Text2').val();
            // if (proid == '') {

            //    $('#error_div').html(" Enter Product Name");
            //    $('#error_div').addClass("alert alert-error");
            //    $('#error_div').show();
            //    return false;
            //}
            var achdatefrom = $('#datepicker2').val();
            var achdateto = $('#datepicker3').val();
//            if ($('#datepicker2').val() == "" || $('#datepicker3').val() == "") {

//                $('#error_div').html(" Enter Confirmation Date From And To");
//                $('#error_div').addClass("alert alert-error");
//                $('#error_div').show();
//                return false;
//            }



            $('#error_div').removeClass();
            $('#error_div').hide();
            // var calender = $('#datepicker').text();
            var orderno = $("#<%=txtorderno.ClientID%>").val();
            var loginid = $("#<%=txtUserName.ClientID%>").val();
          
            
            
            if (loginid == "") {

                $('html, body').animate({ scrollTop: 0 }, '0.2');
                $('#error_div').html("Please Enter User Name !");
                $('#error_div').addClass("alert alert-error");
                $('#error_div').show();
                return;

            }
            else {
                $('#error_div').hide();
            }
            $('#progressdiv').html('<img src="../img/progress_loadings.GIF" />');
            setTimeout(function FilterListEvoucher() { getPendingdispatch(brid, achdatefrom, achdateto, proid, loginid) }, 100);
        }

        //---------------------------------------for printing-------------------------
        function callPrint() {
            w = window.open("printwelcome.htm?name=Member Wise Sale Report", "", "location=0,status=1,scrollbars=1,width=1000,height=650");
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
    <!-- BEGIN PAGE -->
    <div id="main-content">
        <!-- BEGIN PAGE CONTAINER-->
        <div class="container-fluid">
            <!-- BEGIN PAGE HEADER-->
            <div class="row-fluid">
                <div class="span12">
                    <h3 class="page-title">
                      Member Wise <small>List Of Order From  Hicofi</small>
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
                                    <i class="icon-credit-card"></i>Filter</h4>
                                <span class="tools"><a href="javascript:;" class="icon-chevron-down"></a></span>
                            </div>
                            <div>
                            </div>
                              
                               <div class="widget-body" id="error_div">
                               </div>
                            <div class="widget-body">

                                  <div class="span6">
                                    <div class="control-group">
                                        <label class="control-label">
                                            MSS</label>
                                        <div class="controls">

                                         
                                            <select data-placeholder="-- Select  Country--" class="span8" id="ddl_country" onchange="cheangemss(this.value);"></select>
                                                
                                            
                                        </div>
                                    </div>
                                </div>
                                <div class="span6">
                                    <div class="control-group">
                                        <label class="control-label">
                                        DSP/NSP</label>
                                        <div class="controls">

                                         
                                            <select data-placeholder="-- Select state--" class="span8" id="ddlstate" onchange="cheangedspnsp(this.value);"></select>
                                                
                                          
                                        </div>
                                    </div>
                                </div>
                            </div>
                                <div class="widget-body"  >
                                    <div class="span12">
                                        <div class="span6">
                                            <div class="control-group">
                                                <label class="control-label">
                                                    MSP</label>
                                                <div class="controls">
                                                    <select data-placeholder="-- Select  MSP--" class="span8" id="ddldsp">
                                                    </select>
                                                </div>
                                            </div>
                                        </div>
                                        <div class="span6">
                                            <div class="control-group">
                                                <label class="control-label">
                                                </label>
                                                <div class="controls">
                                                </div>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                               
                                     <div class="widget-body" style="display:none">
                                <div class="span6">
                                    <div class="control-group">
                                        <label class="control-label">
                                            Select Order Date From</label>
                                        <div class="controls input-icon">
                                           <input class="span8" type="text" id="datepicker">
                                      
                                        </div>
                                    </div>
                                </div>
                                <div class="span6">
                                    <div class="control-group">
                                        <label class="control-label">
                                           To
                                        </label>
                                        <div class="controls">
                                       
                                         <input class="span8" type="text" id="datepicker1">
                                           <%-- <div id="form-date-range" class="btn">
                                                <i class="icon-calendar"></i>&nbsp;<span></span> <b class="caret"></b>
                                            </div>--%>
                                        </div>
                                    </div>
                                </div>
                                
                            </div>
                                  <div class="widget-body">
                                <div class="span6">
                                    <div class="control-group">
                                        <label class="control-label">
                                            <strong > Confirm. Date</strong> From</label>
                                        <div class="controls input-icon">
                                            <input class="span8" type="text" id="datepicker2">
                                            <span id="span2" class="input-warning "><i id="I2"></i></span>
                                        </div>
                                    </div>
                                </div>
                                <div class="span6">
                                    <div class="control-group">
                                        <label class="control-label">
                                           To
                                        </label>
                                        <div class="controls">
                                       
                                        <input class="span8" type="text" id="datepicker3">
                                           <%-- <div id="form-date-range" class="btn">
                                                <i class="icon-calendar"></i>&nbsp;<span></span> <b class="caret"></b>
                                            </div>--%>
                                        </div>
                                    </div>
                                </div>
                                 
                            </div>

                                    <div class="widget-body" style="display:none">
                                <div class="span6">
                                    <div class="control-group">
                                        <label class="control-label">
                                            Order No</label>
                                        <div class="controls input-icon">
                                         <input type="text" id="txtorderno" class="span8" runat="server" />
                                           
                                            <span id="span1" class="input-warning "><i id="I1"></i></span>
                                        </div>
                                    </div>
                                </div>
                                <div class="span6">
                                    <div class="control-group">
                                        <label class="control-label">
                                            Invoice No.
                                        </label>
                                        <div class="controls">
                                      <input type="text" id="Text1" class="span8" runat="server" />
                                         
                                         
                                        </div>
                                    </div>
                                </div>
                                 
                            </div>
                            <div class="widget-body" >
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
                                <div class="span6" style="display:none">
                                    <div class="control-group">
                                        <label class="control-label">
                                            Sponsor Id
                                        </label>
                                        <div class="controls">
                                        <input type="text" id="txtsponid" class="span8" runat="server" />
                                           <%-- <div id="form-date-range" class="btn">
                                                <i class="icon-calendar"></i>&nbsp;<span></span> <b class="caret"></b>
                                            </div>--%>
                                        </div>
                                    </div>
                                </div>
                                 
                            </div>
                             <div class="widget-body ">
                                <div class="span8">
                                    <div class="control-group hidden">
                                        <label class="control-label">
                                            Product Name</label>
                                        <div class="controls input-icon">
                                            <input type="text" id="Text2"  class="autosuggest span11  classic-search" placeholder="Enter Product Name" />
                                            <span id="span3" class="input-warning "><i id="I3"></i></span>
                                        </div>
                                    </div>
                                </div>
                                    <div class="span4 ">
                                    <div class="control-group">
                                        <label class="control-label" style="display:none">
                                            Order Status</label>
                                        <div class="controls" style="display:none">
                                            <label class="radio">
                                                <div class="radio" id="Div1">
                                                    <span class="checked">
                                                        <input runat="server" id="Radio_free" type="radio" name="optionsRadios1" onclick="Free();"
                                                            value="0" style="opacity: 0;"></span></div>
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
                            <div class="widget-body" style="display:none">
                                <div class="span12">
                                    <div class="control-group">
                                        <label class="control-label">
                                             </label>
                                        <div class="controls input-icon">
                                            
                                            <span id="span_id_fname1" class="input-warning "><i id="progressicon_text1"></i>
                                            </span>
                                        </div>
                                    </div>
                                </div>
                            
                            </div>
                            <div id="progressdiv" class="span12">
                                </div>
                           
                                <div class="span12"   style="text-align:center ; margin-left:0px" >
                                    <div class="control-group">
                                        <div class="controls" style=" margin-left:0px">
                                            <button type="button" id="btnlistvoucher" onclick="return FilterListEvoucher();"
                                                class="btn btn-success">
                                                <i class="icon-list"></i>Submit</button>&nbsp;<button type="button" id="Button1" onclick="return recet();"
                                                class="btn btn-danger">
                                                <i class="icon-list"></i>Reset</button>
                                        </div>
                                    </div>
                                   
                               
                               
                            </div>
                             <br  clear="all"/>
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
                                    <i class="icon-credit-card"></i>Order Details :</h4>
                                <span class="tools"><a href="javascript:;" class="icon-chevron-down"></a></span>
                            </div>
                            <div class="widget-body">
                                <div action="#" class="form-horizontal">
                                    <div class="span6">
                                        <div class="control-group">
                                            <label class="control-label">
                                                User Name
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
                                                Order Status</label>
                                            <div class="controls">
                                                <label class="control-label" id="lblordstatus">
                                                </label>
                                            </div>
                                        </div>
                                    </div>
                                    <div class="span6">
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
                                        <div class="control-group">
                                            <label class="control-label">
                                                Dispatch Status</label>
                                            <div class="controls">
                                                <label class="control-label" id="lbldstatus">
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
                <div class="row-fluid" id="dispdetails">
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
                                        <div class="control-group">
                                            <label class="control-label">
                                                Dispatch Mode
                                            </label>
                                            <div class="controls">
                                                <label class="control-label" id="lbldispatchmode">
                                                    N/A
                                                </label>
                                            </div>
                                        </div>
                                        <div class="control-group">
                                            <label class="control-label">
                                                Courier Name</label>
                                            <div class="controls">
                                                <label class="control-label" id="lblCouriername">
                                                    N/A
                                                </label>
                                            </div>
                                        </div>
                                        <div class="control-group">
                                            <label class="control-label">
                                                Remark
                                            </label>
                                            <div class="controls">
                                                <label class="control-label" id="lblRemark">
                                                    N/A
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
                                                <label class="control-label" id="lbldispatchdate">
                                                    N/A
                                                </label>
                                            </div>
                                        </div>
                                        <div class="control-group">
                                            <label class="control-label">
                                                AWB No.</label>
                                            <div class="controls">
                                                <label class="control-label" id="lblAWBNo">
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
                                                    <option value='0'>--Select Mode--</option>
                                                    <option value="Courier">Courier</option>
                                                    <option value="Speed Post">Speed Post</option>
                                                </select>
                                            </div>
                                        </div>
                                        <div class="control-group" id="divcname">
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
                                                AWB NO.</label>
                                            <div class="controls input-icon">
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
                <div class="row-fluid" id="txtgrid">
                    <div class="span12">
                        <div class="widget">
                            <div class="widget-title">
                                <h4>
                                    <i class="icon-list-ol"></i> Member Wise List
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
                                    <thead>  <tr style="background-color: #F0F0F0;  " id="hide"  >
                                            <td colspan="7" style="font-weight:bold; color:Black" id="lblpayoutDate">
                                                
                                               </td>
                                               <td colspan="3" style="font-weight:bold; color:Black; text-align:right" id="lbltotbv">
                                                
                                               </td>
                                                                                          
                                            </tr>
                                        <tr style="background-color: #F0F0F0">
                                            <th>
                                                #
                                            </th>
                                            
                                            
                                              
                                             <th>
                                             User Name
                                            </th>
                                             
                                             <th class="hidden-phone">
                                              Name
                                            </th>
                                             <th class="hidden-phone">
                                             Store Type
                                            </th>
                                             <th class="hidden-phone">
                                              Store Name
                                            </th>
                                             <th>
                                             Invoice No.
                                            </th>
                                            <th class="hidden-phone">
                                               City
                                            </th>
                                           
                                          
                                           
                                            <th class="hidden-phone">
                                              Qty
                                            </th>
                                             <th class="hidden-phone">
                                             Amount
                                            </th>
                                           <th class="hidden-phone">
                                               BV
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
  <script type="text/javascript" src="../assets/chosen-bootstrap/chosen/chosen.jquery.min.js"></script>
        <script type="text/javascript" src="../assets/uniform/jquery.uniform.min.js"></script>
        <script type="text/javascript" src="../assets/data-tables/jquery.dataTables.js"></script>
        <script type="text/javascript" src="../assets/data-tables/DT_bootstrap.js"></script>

        <script type="text/javascript" src="../js/scripts.js"></script>

        <!-- END JAVASCRIPTS -->
    </div>
</asp:Content>


