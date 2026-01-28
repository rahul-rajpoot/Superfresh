<%@ Page Title="" Language="C#" MasterPageFile="~/BOA/adminDynamic.master" AutoEventWireup="true"
    CodeFile="ReceiveTransaction.aspx.cs" Inherits="BOA_ReceiveTransaction" %>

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
        var orderno = '';
        jQuery(document).ready(function () {
            $('#txtlabelshow').hide();
            orderno = getQuery('id');
            if (orderno == undefined) {
                FilterListEvoucher();
                $('#txtlabelshow').hide();
                $('#Div9').hide();
            }
            else {
                getPending(orderno);
                $('#txtsearch').hide();
                $('#txtlabelshow').show();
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
                url: "getData.asmx/getConfirmendTransaction",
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
                row += '<td class="hidden-phone">' + jsonData[iCount].orderno + '</td>';
                row += '<td>' + jsonData[iCount].Username + '</td>';
                row += '<td>' + jsonData[iCount].orderdate + '</td>';

                row += '<td class="hidden-phone">' + jsonData[iCount].invono + '</td>';

                row += '<td class="hidden-phone">' + jsonData[iCount].Couriername + '</td>';
                row += '<td class="hidden-phone">' + jsonData[iCount].totalamount + '</td>';
                row += '<td class="hidden-phone">' + jsonData[iCount].dispatchmode + '</td>';


                row += '<td style="text-decoration:none;"><span class="label label-' + jsonData[iCount].Activeclass + '">' + jsonData[iCount].oActive + '</span></td>';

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
            $('#progressdiv').html('<img src="../img/progress_loadings.GIF" />');
            setTimeout(function FilterListEvoucher() { getPendingdispatch(loginid, $('#datepicker').val(), $('#datepicker1').val(), orderno, type_value) }, 100);
        }

        //---------------------------------------for printing-------------------------
        function callPrint() {
            w = window.open("printwelcome.htm?name=Transaction List", "", "location=0,status=1,scrollbars=1,width=1000,height=650");
            w.moveTo(0, 0);
        }
        function ProductmangeBox() {
            $('#txtlabelshow').show();
            $('#txtsearch').hide();
            $('#txtgrid').hide();
        }
        //--------------------------------Bind Label------------------------

        function getPending(mpoid) {
            $.ajax({
                type: "POST",
                url: "getData.asmx/GetBranchListAll",
                data: "{BRID:" + mpoid + "}",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: bindDetail123,
                error: function (xhr, status, error) {
                    $('#errorDiv').html("" + '<%=  MSG.Show("Invalid_UserId") %>' + "");
                    $('#errorDiv').addClass("alert alert-error");
                    $('#errorDiv').show();
                }
            });
        }
        function bindDetail123(msg) {
            var jsonData = msg.d;
            if (jsonData.length > 0) {

                $('#Div9').show();
                var partyname = document.getElementById("lblpartyname");
                var tin = document.getElementById("lbltin");
                var mobile = document.getElementById("lblmobile");
                var contactperson = document.getElementById("lblcontactperson");
                var address = document.getElementById("lbladdress");
                var emailid = document.getElementById("lblemailid");

                $('#errorDiv').hide();
                for (var iCount = 0; iCount < jsonData.length; iCount++) {
                    partyname.innerHTML = (jsonData[0].Icon);
                    tin.innerHTML = (jsonData[0].GBP);
                    mobile.innerHTML = (jsonData[0].Invoice);
                    contactperson.innerHTML = (jsonData[0].Activeclass);
                    address.innerHTML = (jsonData[0].changestatus);
                    emailid.innerHTML = (jsonData[0].gp1);
                }
            }
            else {
                partyname.innerHTML = "";
                tin.innerHTML = "";
                mobile.innerHTML = "";
                contactperson.innerHTML = "";
                address.innerHTML = "";
                emailid.innerHTML = "";
                $('#errorDiv').html("" + '<%=  MSG.Show("No_Record") %>' + "");
                $('#errorDiv').addClass("alert alert-error");
                $('#errorDiv').show();
                return false;
            }
        }
        function updatestatus() {

            var errortext = '';

            $.ajax({
                type: "POST",
                url: "getData.asmx/updateTransactionstatus",
                data: "{status:'" + selctedval + "',orderno:'" + orderno + "'}",
                dataType: "json",
                contentType: "application/json; charset=utf-8",
                success: binddetail,
                error: function (xhr, status, error) {
                }
            });
            function binddetail() {
                if (selctedval == '1') {
                    $("#<%= Button1.ClientID%>").attr("disabled", "disabled");
                    $('html, body').animate({ scrollTop: 0 }, '0.2');
                    $('#errorDiv').html("Congratulations Payment Received Successfully !!");
                    $('#errorDiv').removeClass().addClass("<button data-dismiss='alert' class='close'>×</button> alert alert-success");
                    $('#errorDiv').show();
                }
                else {
                    $("#<%= Button1.ClientID%>").attr("disabled", "disabled");
                    $('html, body').animate({ scrollTop: 0 }, '0.2');
                    $('#errorDiv').html("Payment Rejected Successfully !!");
                    $('#errorDiv').removeClass().addClass("<button data-dismiss='alert' class='close'>×</button> alert alert-error");
                    $('#errorDiv').show();

                }
            }
        }
        function changecommodity1() {
            if ($("#Select2").val() == '0') {
                $('html, body').animate({ scrollTop: 0 }, '0.2');
                $('#errorDiv').html("Please Select Type !!");
                $('#errorDiv').removeClass("alert alert-error").addClass("alert alert-info");
                $('#errorDiv').show();
            }
            else {


                GetHead($("#Select2").val());
            }
        }
        function GetHead(ComoID) {

            $.ajax({
                type: "POST",
                url: "getData.asmx/GetheadType",
                //Pass the "Count" parameter, via JSON object.
                data: "{id:'" + ComoID + "'}",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: BuildTaxHead,
                error: function (xhr, status, error) {
                }
            });
        }
        function BuildTaxHead(result) {
            var JoinCtr = 0;
            var RechargeCtr = 0;
            var table = '<option  value="0" >--Select Head Name--</option>';
            var jsonData = result.d;
            for (var iCount = 0; iCount < jsonData.length; iCount++) {
                table += '<option value=' + jsonData[iCount].deliverstatus + '>' + jsonData[iCount].deliverstatus + '</option>';
            }
            $('#Select3').html(table);
        }
        function changecommodity() {
            if ($("#dlcommodity").val() == '0') {
                $('html, body').animate({ scrollTop: 0 }, '0.2');
                $('#errorDiv').html("Please Select Account !!");
                $('#errorDiv').removeClass("alert alert-error").addClass("alert alert-info");
                $('#errorDiv').show();
                return;
            }
            else {

                GetPartyType($("#dlcommodity").val());
            }
        }
        function GetPartyType(ComoID) {

            $.ajax({
                type: "POST",
                url: "getData.asmx/GetPartyType",
                //Pass the "Count" parameter, via JSON object.
                data: "{id:'" + ComoID + "'}",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: BuildTaxHeadDropDownList,
                error: function (xhr, status, error) {
                }
            });
        }
        function BuildTaxHeadDropDownList(result) {
            var JoinCtr = 0;
            var RechargeCtr = 0;
            var table = '<option  value="0" >--Select Party Name--</option>';
            var jsonData = result.d;
            for (var iCount = 0; iCount < jsonData.length; iCount++) {
                table += '<option value=' + jsonData[iCount].categoryid + '>' + jsonData[iCount].categoryname + '</option>';
            }
            $('#Select1').html(table);
        }
        function changepaymode() {
            if ($("#Select4").val() == "Cash") {

                $("#divbank").hide();
                $("#divref").hide();
            }
            else {
                $("#divbank").show();
                $("#divref").show();
            }
        }
        function receivetransaction() {
            if ($("#dlcommodity").val() == '0') {
                $('html, body').animate({ scrollTop: 0 }, '0.2');
                $('#errorDiv').html("Please Select Account !!");
                $("#dlcommodity").focus();
                $('#errorDiv').removeClass("alert alert-error").addClass("alert alert-info");
                $('#errorDiv').show();
                return;
            }
            if ($("#Select1").val() == '0') {
                $('html, body').animate({ scrollTop: 0 }, '0.2');
                $('#errorDiv').html("Please Select Party Name !!");
                $("#Select1").focus();
                $('#errorDiv').removeClass("alert alert-error").addClass("alert alert-info");
                $('#errorDiv').show();
                return;
            }
            if ($("#Select2").val() == '0') {
                $('html, body').animate({ scrollTop: 0 }, '0.2');
                $('#errorDiv').html("Please Select Type !!");
                $("#Select2").focus();
                $('#errorDiv').removeClass("alert alert-error").addClass("alert alert-info");
                $('#errorDiv').show();
                return;
            }
            if ($("#Select3").val() == '0') {
                $('html, body').animate({ scrollTop: 0 }, '0.2');
                $('#errorDiv').html("Please Select Head !!");
                $("#Select3").focus();
                $('#errorDiv').removeClass("alert alert-error").addClass("alert alert-info");
                $('#errorDiv').show();
                return;
            }
//            else {
////                alert($("#Select3").val());
////                alert($("#dlcommodity").val());
//                if ($("#dlcommodity").val() == '3') {
//                    if ($("#Select3").val() != 'Recharge') {
//                        if ($("#Select3").val() != 'Security') {
//                            $('html, body').animate({ scrollTop: 0 }, '0.2');
//                            $('#errorDiv').html("Please select MSS-Security !!");
//                            $("#Select3").focus();
//                            $('#errorDiv').removeClass("alert alert-error").addClass("alert alert-info");
//                            $('#errorDiv').show();
//                            return;
//                        }
//                    }
//                }
//                if ($("#dlcommodity").val() == '1') {
//                    if ($("#Select3").val() != 'Security') {
//                        if ($("#Select3").val() != 'Recharge') {
//                            $('html, body').animate({ scrollTop: 0 }, '0.2');
//                            $('#errorDiv').html("Please select DSP-Security !!");
//                            $("#Select3").focus();
//                            $('#errorDiv').removeClass("alert alert-error").addClass("alert alert-info");
//                            $('#errorDiv').show();
//                            return;
//                        }
//                    }
//                }

          //  }
            
            if ($("#txtamount").val() == "") {
                $('html, body').animate({ scrollTop: 0 }, '0.2');
                $('#errorDiv').html("Please Enter Amount !!");
                $("#txtamount").focus();
                $('#errorDiv').removeClass("alert alert-error").addClass("alert alert-info");
                $('#errorDiv').show();
                return;
            }
          
            if ($("#Select4").val() == '0') {
                $('html, body').animate({ scrollTop: 0 }, '0.2');
                $('#errorDiv').html("Select Payment Mode !!");
                $("#Select4").focus();
                $('#errorDiv').removeClass("alert alert-error").addClass("alert alert-info");
                $('#errorDiv').show();
                return;
            }
            if ($("#Select4").val() != "Cash") {
                if ($("#txtbankname").val() == "") {
                    $('html, body').animate({ scrollTop: 0 }, '0.2');
                    $('#errorDiv').html("Please Enter Bank !!");
                    $("#txtbankname").focus();
                    $('#errorDiv').removeClass("alert alert-error").addClass("alert alert-info");
                    $('#errorDiv').show();
                    return;
                }
                if ($("#Text2").val() == "") {
                    $('html, body').animate({ scrollTop: 0 }, '0.2');
                    $('#errorDiv').html("Please Refrence No. !!");
                    $("#Text2").focus();
                    $('#errorDiv').removeClass("alert alert-error").addClass("alert alert-info");
                    $('#errorDiv').show();
                    return;
                }
            }

            if ($("#<%=txtpayment.ClientID%>").val() == "") {
                $('html, body').animate({ scrollTop: 0 }, '0.2');
                $('#errorDiv').html("Select Payment Date !!");
                $("#txtpayment").focus();
                $('#errorDiv').removeClass("alert alert-error").addClass("alert alert-info");
                $('#errorDiv').show();
                return;
            }
            if ($("#txtRemark").val() == "") {
                $('html, body').animate({ scrollTop: 0 }, '0.2');
                $('#errorDiv').html("Please Enter Description !!");
                $("#txtRemark").focus();
                $('#errorDiv').removeClass("alert alert-error").addClass("alert alert-info");
                $('#errorDiv').show();
                return;
            }
            if ($("#Text3").val() == "") {
                $('html, body').animate({ scrollTop: 0 }, '0.2');
                $('#errorDiv').html("Enter Transfer By !!");
                $("#txtRemark").focus();
                $('#errorDiv').removeClass("alert alert-error").addClass("alert alert-info");
                $('#errorDiv').show();
                return;
            }
            var selctedval = $('input[name=rdbage]:checked').val();
            if (selctedval != '' && typeof selctedval != 'undefined') {
            }
            else {
                alert('Please select Confirm Or Reject')
            }
            $.ajax({
                type: "POST",
                url: "getData.asmx/InsertTransaction",
                data: "{ Account:'" + $("#dlcommodity option:selected").text() + "', partyid:'" + $("#Select1").val() + "', transtype:'" + $("#Select3 option:selected").text() + "', amount:'" + $("#txtamount").val() + "',date:'" + $("#<%=txtpayment.ClientID%>").val() + "',mode:'" + $("#Select4").val() + "',bankname:'" + $("#txtbankname").val() + "',refno:'" + $("#Text2").val() + "',refdate:'" + $("#<%=txtpayment.ClientID%>").val() + "',description:'" + $("#txtRemark").val() + "',transferby:'" + $("#Text3").val() + "',status:'" + selctedval + "',type:'" + $("#Select2 option:selected").text() + "' }",

                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: showSuccess,
                error: function (xhr, status, error) {
                    $('html, body').animate({ scrollTop: 0 }, '0.2');

                }
            });
        }
        function showSuccess(msg) {
            $('html, body').animate({ scrollTop: 0 }, '0.2');
            var resultss = msg.d;
            if (resultss > 0) {
                $("#<%=Button1.ClientID %>").attr('disabled', 'disabled');
                $('html, body').animate({ scrollTop: 0 }, '0.2');
                $('#errorDiv').html("Payment Received Successfully !!");
                $("#txtRemark").focus();
                $('#errorDiv').removeClass("alert alert-error").addClass("alert alert-success");
                $('#errorDiv').show();
            }
            else if (resultss == -2) {
                $('html, body').animate({ scrollTop: 0 }, '0.2');
                $('#errorDiv').html("Please try After 2 Min !!");
                $("#txtRemark").focus();
                $('#errorDiv').removeClass("alert alert-success").addClass("alert alert-error");
                $('#errorDiv').show();
            }
            else if (resultss == -0) {
                $('html, body').animate({ scrollTop: 0 }, '0.2');
                $('#errorDiv').html("Please Some error Please Check Entry Fill By You !!");
                $("#txtRemark").focus();
                $('#errorDiv').removeClass("alert alert-success").addClass("alert alert-error");
                $('#errorDiv').show();
            }

        }


        function Reset() {
            window.location = "ReceiveTransaction.aspx";
        }
    </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">
    <div id="main-content">
        <!-- BEGIN PAGE CONTAINER-->
        <div class="container-fluid">
            <!-- BEGIN PAGE HEADER-->
            <div class="row-fluid">
                <div class="span12">
                    <h3 class="page-title">
                        Pending Transaction Request <small>Transaction Request</small>
                    </h3>
                    <ul class="breadcrumb">
                        <li><a href="Default.aspx"><i class="icon-home"></i></a><span class="divider">&nbsp;</span>
                        </li>
                        <li><a href="#">Account Manager</a><span class="divider">&nbsp;</span></li>
                        <li><a href="Transaction1.aspx">Confirm Transaction</a><span class="divider-last">&nbsp;</span></li>
                        <li class="pull-right search-wrap">
                            <form class="hidden-phone" action="MemberSearch.aspx" method="get">
                            <div class="search-input-area">
                                <input id="Quick_member_Serch" class="search-query" type="text" placeholder="Quick Member Search">
                                <i class="icon-search" id="btn_QuickMemberSearch"></i>
                            </div>
                            </form>
                        </li>
                    </ul>
                    <!-- END PAGE TITLE & BREADCRUMB-->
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
                                    <i class="icon-filter"></i>Filter</h4>
                                <span class="tools"><a href="javascript:;" class="icon-chevron-down"></a></span>
                            </div>
                            <div>
                            </div>
                            <div class="widget-body">
                                <div class="span6">
                                    <div class="control-group">
                                        <label class="control-label">
                                            Party Name</label>
                                        <div class="controls input-icon">
                                            <input type="text" id="txtUserName" class="span8" runat="server" />
                                            <span id="span_id_fname" class="input-warning "><i id="progressicon_text"></i></span>
                                        </div>
                                    </div>
                                </div>
                                <div class="span6">
                                    <div class="control-group">
                                        <label class="control-label">
                                            Select Transaction Date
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
                                            Transaction Head</label>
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
                                            Transaction Status</label>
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
                <div class="row-fluid" id="txtlabelshow">
                    <div class="span12">
                        <!-- BEGIN SAMPLE FORM widget-->
                        <div class="widget">
                            <div class="widget-title">
                                <h4>
                                    <i class="icon-credit-card"></i>Receive New Transaction:</h4>
                                <span class="tools"><a href="javascript:;" class="icon-chevron-down"></a></span>
                            </div>
                            <div id="errorDiv">
                            </div>
                            <div class="widget-body">
                                <div action="#" class="form-horizontal">
                                    <div class="span6">
                                        <div id="div30" class="control-group">
                                            <label class="control-label">
                                                Account<span style="color: Red;">*</span></label>
                                            <div class="controls input-icon">
                                                <select class="span10" id="dlcommodity" tabindex="1" onchange="changecommodity()">
                                                    <option value="0">--Account--</option>
                                                   <%-- <option value="2">Company</option>--%>
                                                    <option value="3">MSS</option>
                                                    <option value="1">DSP</option>
                                                     <option value="4">MSP</option>
                                                </select>
                                                <span id="span23" data-original-title="Enter Valid Product Code" class="tooltips"><i
                                                    id="i29"></i></span>
                                            </div>
                                        </div>
                                        <div id="div3" class="control-group">
                                            <label class="control-label">
                                                Party Name<span style="color: Red;">*</span></label>
                                            <div class="controls input-icon">
                                                <select class="span10" id="Select1" onchange="return getPending(this.value);" tabindex="1">
                                                </select>
                                                <span id="span1" data-original-title="Enter Valid Product Code" class="tooltips"><i
                                                    id="i1"></i></span>
                                            </div>
                                        </div>
                                    </div>
                                    <div class="span6">
                                        <div id="div6" class="control-group">
                                            <label class="control-label">
                                                Type<span style="color: Red;">*</span></label>
                                            <div class="controls input-icon">
                                                <select class="span10" id="Select2" tabindex="1" onchange="changecommodity1()">
                                                    <option value="0">--Select--</option>
                                                    <option value="1">Payment</option>
                                                     <option value="2">Receive</option>
                                                </select>
                                                <span id="span2" data-original-title="Enter Valid Product Code" class="tooltips"><i
                                                    id="i2"></i></span>
                                            </div>
                                        </div>
                                        <div id="div7" class="control-group">
                                            <label class="control-label">
                                                Head<span style="color: Red;">*</span></label>
                                            <div class="controls input-icon">
                                                <select class="span10" id="Select3" tabindex="1">
                                                </select>
                                                <span id="span3" data-original-title="Enter Valid Product Code" class="tooltips"><i
                                                    id="i3"></i></span>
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
                <div class="row-fluid" id="Div9">
                    <div class="span12">
                        <!-- BEGIN SAMPLE FORM widget-->
                        <div class="widget">
                            <div class="widget-title">
                                <h4>
                                    <i class="icon-credit-card"></i>Details :</h4>
                                <span class="tools"><a href="javascript:;" class="icon-chevron-down"></a></span>
                            </div>
                            <div class="widget-body">
                                <div action="#" class="form-horizontal">
                                    <div class="span6">
                                        <div class="control-group">
                                            <label class="control-label">
                                                Party Name
                                            </label>
                                            <div class="controls">
                                                <label class="control-label" id="lblpartyname">
                                                </label>
                                            </div>
                                        </div>
                                        <div class="control-group">
                                            <label class="control-label">
                                                TIN/GRN No.</label>
                                            <div class="controls">
                                                <label class="control-label" id="lbltin">
                                                </label>
                                            </div>
                                        </div>
                                        <div class="control-group">
                                            <label class="control-label">
                                                Mobile</label>
                                            <div class="controls">
                                                <label class="control-label" id="lblmobile">
                                                </label>
                                            </div>
                                        </div>
                                        <div class="control-group">
                                            <label class="control-label">
                                                Amount<span style="color: Red;">*</span></label>
                                            <div class="controls input-icon">
                                                <input type="text" class="span10" id="txtamount" tabindex="1" />
                                                <span id="span_id_bcode" data-original-title="Enter Valid Amount" class="tooltips"><i
                                                    id="icon_id_bcode"></i>
                                            </div>
                                        </div>
                                        <div class="control-group" id="divbank">
                                            <label class="control-label">
                                                Bank Name<span style="color: Red;">*</span></label>
                                            <div class="controls">
                                                <input type="text" class="span10" id="txtbankname" tabindex="3" />
                                                <span id="span5" data-original-title="Enter Valid Amount" class="tooltips"><i id="i5">
                                                </i>
                                            </div>
                                        </div>
                                        <div class="control-group">
                                            <label class="control-label">
                                                Payment Date<span style="color: Red;">*</span></label>
                                            <div class="controls">
                                                <input class="m-ctrl-medium date-picker span10" size="16" tabindex="5" type="text"
                                                    id="txtpayment" runat="server" />
                                            </div>
                                        </div>
                                        <div class="control-group">
                                            <label class="control-label">
                                                Description<span style="color: Red;">*</span></label>
                                            <div class="controls">
                                                <textarea type="text" id="txtRemark" class="span10 " rows="2" tabindex="7"></textarea>
                                            </div>
                                        </div>
                                        <div class="control-group">
                                            <label class="control-label">
                                                Confirm Transaction<span style="color: Red;">*</span></label>
                                            <div class="controls">
                                                <label class="radio">
                                                    <div class="radio" id="Div4">
                                                        <span class="checked">
                                                            <input type="radio" name="rdbage" value="1" checked="" style="opacity: 0;"></span></div>
                                                    Confirm
                                                </label>
                                                <label class="radio">
                                                    <div class="radio" id="Div5">
                                                        <span class="checked">
                                                            <input type="radio" name="rdbage" value="2" style="opacity: 0;"></span></div>
                                                    Reject
                                                </label>
                                            </div>
                                        </div>
                                        <p align="right">
                                            <button class="btn btn-success" type="button" id="Button1" runat="server" onclick="return receivetransaction();">
                                                <i class="icon-ok icon-white"></i>Submit</button>
                                            <button class="btn btn-inverse" runat="server" type="reset" id="Button2" onclick="Reset();">
                                                <i class="icon-remove icon-white"></i>Back</button>
                                        </p>
                                    </div>
                                    <div class="span6">
                                        <div class="control-group">
                                            <label class="control-label">
                                                Contact Person
                                            </label>
                                            <div class="controls">
                                                <label class="control-label" id="lblcontactperson">
                                                </label>
                                            </div>
                                        </div>
                                        <div class="control-group">
                                            <label class="control-label">
                                                Address</label>
                                            <div class="controls">
                                                <label class="control-label" id="lbladdress">
                                                </label>
                                            </div>
                                        </div>
                                        <div class="control-group">
                                            <label class="control-label">
                                                Email ID</label>
                                            <div class="controls">
                                                <label class="control-label" id="lblemailid">
                                                </label>
                                            </div>
                                        </div>
                                        <div id="div8" class="control-group">
                                            <label class="control-label">
                                                Mode Of Payment<span style="color: Red;">*</span></label>
                                            <div class="controls input-icon">
                                                <select class="span10" id="Select4" tabindex="2" onchange="changepaymode()">
                                                    <option value="0">--Select--</option>
                                                    <option value="BankDeposit">Bank Deposit</option>
                                                    <option value="BankTransfer">Bank Transfer</option>
                                                    <option value="OnlinePayment">Payment Gateway</option>
                                                    <option value="Cheque">Cheque</option>
                                                    <option value="Draft">Draft</option>
                                                    <option value="Cash">Cash</option>
                                                </select>
                                                <span id="span4" data-original-title="Enter Valid Product Code" class="tooltips"><i
                                                    id="i4"></i></span>
                                            </div>
                                        </div>
                                        <div class="control-group" id="divref">
                                            <label class="control-label">
                                                Refrence No.<span style="color: Red;">*</span></label>
                                            <div class="controls">
                                                <input type="text" class="span10" id="Text2" tabindex="4" />
                                                <span id="span6" data-original-title="Enter Valid Amount" class="tooltips"><i id="i6">
                                                </i>
                                            </div>
                                        </div>
                                        <div class="control-group">
                                            <label class="control-label">
                                                Transfer By<span style="color: Red;">*</span></label>
                                            <div class="controls">
                                                <input type="text" class="span10" id="Text3" tabindex="6" />
                                                <span id="span7" data-original-title="Enter Valid Amount" class="tooltips"><i id="i7">
                                                </i>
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
                <!-- EVOUCHER LIST  -->
                <div class="row-fluid" id="txtgrid">
                    <div class="span12">
                        <div class="widget">
                            <div class="widget-title">
                                <h4>
                                    <i class="icon-list-ol"></i>Transactions List
                                </h4>
                                <span class="tools"><a href="#" onclick="tableToExcel('example', 'Transactions List' , 'List Of All Transactions')"
                                    class="icon-download-alt element" data-original-title="Download" data-toggle="tooltip"
                                    data-placement="top"></a><a href="javascript:;" class="icon-print element" data-original-title="Print"
                                        onclick="callPrint();" data-toggle="tooltip" data-placement="top"></a><a href="javascript:;"
                                            class="icon-chevron-down"></a>
                                    <!--<a href="javascript:;" class="icon-remove"></a>-->
                                </span>
                            </div>
                            <div class="widget-body" id="printT">
                                <div class="clearfix">
                                    <div class="btn-group">
                                        <button class="btn btn-success" type="button" id="Button4" runat="server" onclick="return ProductmangeBox();">
                                            New Receiving <i class="icon-plus"></i>
                                        </button>
                                    </div>
                                </div>
                                <div class="space15">
                                </div>
                                <table class="table table-bordered table-hover" id="example1">
                                    <thead>
                                        <tr style="background-color: #F0F0F0">
                                            <th>
                                                #
                                            </th>
                                            <th>
                                                Ledger
                                            </th>
                                            <th>
                                                Party Name
                                            </th>
                                            <th>
                                                Transaction Date
                                            </th>
                                            <th>
                                                Head
                                            </th>
                                            <th class="hidden-phone">
                                                Particulars
                                            </th>
                                            <th class="hidden-phone">
                                                Amount
                                            </th>
                                            <th>
                                                Payment Mode
                                            </th>
                                            <th>
                                                Status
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
        <script type="text/javascript" src="../assets/bootstrap-datepicker/js/bootstrap-datepicker.js"></script>
        <script type="text/javascript" src="../assets/bootstrap-daterangepicker/date.js"></script>
        <script type="text/javascript" src="../assets/bootstrap-daterangepicker/daterangepicker.js"></script>
        <script src="../js/scripts.js"></script>
    </div>
    </span> </span></span></span>
</asp:Content>
