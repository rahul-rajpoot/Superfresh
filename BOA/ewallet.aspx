<%@ Page Title="" Language="C#" MasterPageFile="~/BOA/adminDynamic.master" AutoEventWireup="true"
    EnableEventValidation="false" CodeFile="ewallet.aspx.cs" Inherits="BOA_ewallet" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server">
    <link href="http://ajax.googleapis.com/ajax/libs/jqueryui/1.8.1/themes/base/jquery-ui.css"
        rel="stylesheet" type="text/css" />
    <%-- <script type="text/javascript" src="http://ajax.googleapis.com/ajax/libs/jquery/1.4.2/jquery.min.js"></script>  --%>
    <script type="text/javascript" src="http://ajax.googleapis.com/ajax/libs/jqueryui/1.8.1/jquery-ui.min.js"></script>
    <style>
        .DisplayNone
        {
            display: none;
        }
    </style>
    <script>
        //________________________________________________ Document ready _________________________________
        var mloginid = '<%= Session["MloginiD"] %>';

        $(document).ready(function () {

            //  GetEvoucherDetails(mloginid)
            GetMemberIncome(mloginid);


        });



        //________________________________________________Get E-Voucher Details _________________________________


        function GetEvoucherDetails(mloginid) {
            $.ajax({
                type: "POST",
                url: "../BOA/getData.asmx/GetMember_Details",
                data: "{ username:'" + mloginid + "' }",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: BindEvoucherStatus,
                error: function (xhr, status, error) {
                    $('html, body').animate({ scrollTop: 0 }, '0.2');
                    $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button>Sorry, Wrong Distributor ID. or User Name !!");
                    $('#errorDiv').addClass("alert alert-error");
                    $('#errorDiv').show();
                    // Empty Text BoX Start
                    var username = document.getElementById("lbl_username");
                    var name = document.getElementById("lbl_name");
                    var doj = document.getElementById("lbl_doj");
                    var designation = document.getElementById("lbl_designation");
                    var sponame = document.getElementById("lbl_sponame");
                    var spousername = document.getElementById("lbl_spousername");
                    var Currentbalance = document.getElementById("txt_currentbal");
                    username.innerHTML = "";
                    name.innerHTML = "";
                    doj.innerHTML = "";
                    designation.innerHTML = "";
                    sponame.innerHTML = "";
                    spousername.innerHTML = "";
                    Currentbalance.value = "00";
                    // End


                }

            });
        }

        function BindEvoucherStatus(Result) {
            //  $('#progressbar').html("");
            FillData(Result);
        }



        //________________________________________________Bind Label  _________________________________
        var Regno = 0;
        var fullname = "";
        function FillData(Result) {
            var jsonData = Result.d;
            var username = document.getElementById("lbl_username");
            var name = document.getElementById("lbl_name");
            var doj = document.getElementById("lbl_doj");
            var designation = document.getElementById("lbl_designation");
            var sponame = document.getElementById("lbl_sponame");
            var spousername = document.getElementById("lbl_spousername");
            var Currentbalance = document.getElementById("txt_currentbal");

            if (jsonData.length > 0) {
                $("#Div_memberDetails").removeClass("DisplayNone");
                $("#printT").removeClass("DisplayNone");
                $('#errorDiv').hide();
                $('#DisableDiv').fadeTo('slow', .6); //E6E6E6
                $('#DisableDiv').html('<div   style="background-color:white;position: absolute;top:0;left:0;width: 100%;height:300%;z-index:100;-moz-opacity: 0.8;opacity:.80;filter: alpha(opacity=80);"><img src="../img/progress_loadingText.GIF" style="background-color:#E6E6E6;position:fixed; top:50%; left:55%;"/></div>');
                setTimeout(function FillData(Result) { GetSponsorList(jsonData[0].Username); }, 100);

                for (var iCount = 0; iCount < jsonData.length; iCount++) {
                    username.innerHTML = (jsonData[0].Username);
                    name.innerHTML = (jsonData[0].Name);
                    fullname = (jsonData[0].Name);
                    doj.innerHTML = (jsonData[0].Doj);
                    designation.innerHTML = (jsonData[0].Designation);
                    sponame.innerHTML = (jsonData[0].Sponame);
                    spousername.innerHTML = (jsonData[0].Spousername);
                    Currentbalance.value = jsonData[0].CurrentBalance;
                    Regno = jsonData[0].regno;

                }
            }
            else {
                var username = document.getElementById("lbl_username");
                var name = document.getElementById("lbl_name");
                var doj = document.getElementById("lbl_doj");
                var designation = document.getElementById("lbl_designation");
                var sponame = document.getElementById("lbl_sponame");
                var spousername = document.getElementById("lbl_spousername");
                var Currentbalance = document.getElementById("txt_currentbal");
                username.innerHTML = "";
                name.innerHTML = "";
                doj.innerHTML = "";
                designation.innerHTML = "";
                sponame.innerHTML = "";
                spousername.innerHTML = "";
                Currentbalance.value = "00";
                $('html, body').animate({ scrollTop: 0 }, '0.2');
                $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> No Record Found.");
                $('#errorDiv').addClass("alert alert-error");
                $('#errorDiv').show();
                return false;
            }
        }



        //________________________________________________Bind Income  _________________________________
        function GetMemberIncome(mloginid) {

            $.ajax({
                type: "POST",
                url: "../BOA/getData.asmx/GetMember_Income",
                data: "{ username:'" + mloginid + "' }",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: BindEvoucherStatus,
                error: function (xhr, status, error) {

                    $('html, body').animate({ scrollTop: 0 }, '0.2');
                    $('#errorDiv').html("" + '<%=  MSG.Show("Invalid_DistributorID") %>' + "");
                    $('#errorDiv').addClass("alert alert-error");
                    $('#errorDiv').show();
                    // Empty Text BoX Start
                    var BI = document.getElementById("lblbinaryincome");
                    var IR = document.getElementById("lblIR");
                    var SLI = document.getElementById("lblSLI");
                    var LI = document.getElementById("lblleadership");
                    
                    var DEPOSIT = document.getElementById("lbldeposit");
                    var TOTALIN = document.getElementById("lbltotalin");

                    var DEDUCT = document.getElementById("lbldeduct");
                    var TDS = document.getElementById("lbltds");
                    var HC = document.getElementById("lblhc");
                    var SLD = document.getElementById("lblsld");
                    var TOTALOUT = document.getElementById("lbltotalout");

                    var MI = document.getElementById("lblmi");
                    var LSLI = document.getElementById("lbllsli");
                    var LHC = document.getElementById("lbllhc");
                    var TDSLOCK = document.getElementById("lbltdslock");
                    var LOCK = document.getElementById("lbllock");

                    var AvailBAl = document.getElementById("lbltotalavilbalance");
                    var TlezBal = document.getElementById("lbltotalledgerbal");

                    BI.innerHTML = "";
                    IR.innerHTML = "";
                    SLI.innerHTML = "";
                    LI.innerHTML = "";
                  
                    DEPOSIT.innerHTML = "";
                    TOTALIN.innerHTML = "";

                    DEDUCT.innerHTML = "";
                    TDS.innerHTML = "";
                    HC.innerHTML = "";
                    SLD.innerHTML = "";
                    TOTALOUT.innerHTML = "";

                    MI.innerHTML = "";
                    LSLI.innerHTML = "";
                    LHC.innerHTML = "";
                    TDSLOCK.innerHTML = "";
                    LOCK.innerHTML = "";

                    AvailBAl.innerHTML = "";
                    TlezBal.innerHTML = "";
                    // End
                }

            });
        }
        function BindEvoucherStatus(Result) {
            //  $('#progressbar').html("");
            FillData(Result);
        }
        //________________________________________________Bind Income  _________________________________
        var Regno = 0;
        var fullname = "";
        function FillData(Result) {
            var jsonData = Result.d;

            var BI = document.getElementById("lblbinaryincome");
            var SLI = document.getElementById("lblSLI");
            var LI = document.getElementById("lblleadership");
            
            var DEPOSIT = document.getElementById("lbldeposit");
            var TOTALIN = document.getElementById("lbltotalin");
            var IR = document.getElementById("lblIR");
            var DEDUCT = document.getElementById("lbldeduct");
            var TDS = document.getElementById("lbltds");
            var HC = document.getElementById("lblhc");
            var SLD = document.getElementById("lblsld");
            var TOTALOUT = document.getElementById("lbltotalout");

            var MI = document.getElementById("lblmi");
            var LSLI = document.getElementById("lbllsli");
            var TDSLOCK = document.getElementById("lbltdslock");
            var LHC = document.getElementById("lbllhc");
            var LOCK = document.getElementById("lbllock");

            var AvailBAl = document.getElementById("lbltotalavilbalance");
            var TlezBal = document.getElementById("lbltotalledgerbal");
            if (jsonData.length > 0) {
                $("#Div_memberDetails").removeClass("DisplayNone");
                $("#Div_InDetails").removeClass("DisplayNone");
                $("#Div_outdetails").removeClass("DisplayNone");
                $("#Div1").removeClass("DisplayNone");
                $('#errorDiv').hide();
                for (var iCount = 0; iCount < jsonData.length; iCount++) {
                    BI.innerHTML = (jsonData[0].BI);
                    SLI.innerHTML = (jsonData[0].SLI);
                    LI.innerHTML = (jsonData[0].LI);
                    IR.innerHTML = (jsonData[0].IR);
                    DEPOSIT.innerHTML = (jsonData[0].DEPOSIT);
                    TOTALIN.innerHTML = (jsonData[0].TotalIn);
                    DEDUCT.innerHTML = (jsonData[0].Deduct);
                    TDS.innerHTML = (jsonData[0].TDS);
                    HC.innerHTML = (jsonData[0].HC);
                    SLD.innerHTML = (jsonData[0].SLD);
                    TOTALOUT.innerHTML = (jsonData[0].TotalOut);
                    MI.innerHTML = (jsonData[0].MI);
                    LSLI.innerHTML = (jsonData[0].LSLI);
                    TDSLOCK.innerHTML = (jsonData[0].TDSLock);
                    LHC.innerHTML = (jsonData[0].LHC);
                    LOCK.innerHTML = (jsonData[0].LockAmt);
                    AvailBAl.innerHTML = (jsonData[0].TOtalAvoil);
                    TlezBal.innerHTML = (jsonData[0].totalledzerBal);
                }
            }
            else {
                var BI = document.getElementById("lblbinaryincome");
                var SLI = document.getElementById("lblSLI");
                var LI = document.getElementById("lblleadership");
                
                var DEPOSIT = document.getElementById("lbldeposit");
                var TOTALIN = document.getElementById("lbltotalin");
                var IR = document.getElementById("lblIR");
                var DEDUCT = document.getElementById("lbldeduct");
                var TDS = document.getElementById("lbltds");
                var HC = document.getElementById("lblhc");
                var SLD = document.getElementById("lblsld");
                var TOTALOUT = document.getElementById("lbltotalout");

                var MI = document.getElementById("lblmi");
                var LSLI = document.getElementById("lbllsli");
                var LHC = document.getElementById("lbllhc");
                var TDSLOCK = document.getElementById("lbltdslock");
                var LOCK = document.getElementById("lbllock");

                var AvailBAl = document.getElementById("lbltotalavilbalance");

                BI.innerHTML = "0.00";
                SLI.innerHTML = "0.00";
                LI.innerHTML = "0.00";
                IR.innerHTML = "0.00";
                DEPOSIT.innerHTML = "0.00";
                TOTALIN.innerHTML = "0.00";

                DEDUCT.innerHTML = "0.00";
                TDS.innerHTML = "0.00";
                HC.innerHTML = "0.00";
                SLD.innerHTML = "0.00";
                TOTALOUT.innerHTML = "0.00";

                MI.innerHTML = "0.00";
                LSLI.innerHTML = "0.00";
                LHC.innerHTML = "0.00";
                TDSLOCK.innerHTML = "0.00";
                LOCK.innerHTML = "0.00";

                AvailBAl.innerHTML = "0.00";

//                $('html, body').animate({ scrollTop: 0 }, '0.2');
//                $('#errorDiv').html("" + '<%=  MSG.Show("No_Record") %>' + "");
//                $('#errorDiv').addClass("alert alert-error");
//                $('#errorDiv').show();
                return false;
            }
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
                        Ewallet Status <small>Check Member Ewallet Status</small>
                    </h3>
                    <ul class="breadcrumb">
                        <li><a href="Default.aspx"><i class="icon-home"></i></a><span class="divider">&nbsp;</span></li>
                        <li><a href="#">Financial </a><span class="divider">&nbsp;</span></li>
                        <li><a href="ProfileEdit.aspx">Ewallet</a><span class="divider-last">&nbsp;</span></li>
                    </ul>
                    <!-- END PAGE TITLE & BREADCRUMB-->
                </div>
            </div>
            <!-- END PAGE HEADER-->
            <!--Enter Evoucher -->
            <div id="errorDiv">
            </div>
            <div id="errorT" runat="server">
            </div>
            <!-- END Enter Evoucher -->
            <!-- Deposit In Account CONTENT -->
            <div class="row-fluid">
                <div class="span12">
                    <div class="widget">
                        <div class="widget-title">
                            <h4>
                                <i class=" icon-pencil"></i>In Account :</h4>
                            <span class="tools"><a href="javascript:;" id="EvoucherDetails" class="icon-chevron-down">
                            </a></span>
                        </div>
                        <div id="div_EvoucherDetails" class="widget-body">
                            <div class="form-horizontal">
                                <div class="span6">
                                    <div class="control-group">
                                        <label class="control-label">
                                            Group Matching Bonus</label>
                                        <div class="controls">
                                            <a href="AccountStatement.aspx?id=BI" id="accunt" target="_blank">
                                                <label id="lblbinaryincome" class="control-label">
                                                    0.00</label></a>
                                        </div>
                                    </div>
                                    <div id="div_border_fname" class="control-group">
                                        <!--Border Color-->
                                        <label class="control-label">
                                            Startup Bonus</label>
                                        <div class="controls input-icon">
                                            <a href="AccountStatement.aspx?id=SLI" id="acount1" target="_blank">
                                                <label id="lblSLI" class="control-label">
                                                    0.00</label></a>
                                        </div>
                                    </div>
                                    <div class="control-group">
                                        <label class="control-label">
                                            Ledership Income</label>
                                        <div class="controls">
                                            <a href="AccountStatement.aspx?id=LI" id="acount2" target="_blank">
                                                <label id="lblleadership" class="control-label">
                                                    0.00</label></a>
                                        </div>
                                    </div>
                                     <div class="control-group">
                                        <label class="control-label">
                                            Repurchase Income</label>
                                        <div class="controls">
                                            <a href="AccountStatement.aspx?id=RI" id="a10" target="_blank">
                                                <label id="Label1" class="control-label">
                                                    0.00</label></a>
                                        </div>
                                    </div>
                                    <div id="div1" class="control-group">
                                        <!--Border Color-->
                                        <label class="control-label">
                                            Deposit By Admin</label>
                                        <div class="controls input-icon">
                                            <a href="AccountStatement.aspx?id=DE" id="acount4" target="_blank">
                                                <label id="lbldeposit" class="control-label">
                                                    0.00</label></a>
                                        </div>
                                    </div>
                                    <div id="div2" class="control-group">
                                        <!--Border Color-->
                                        <label class="control-label">
                                            Total In Amount</label>
                                        <div class="controls input-icon">
                                            <a href="AccountStatement.aspx?id=TI" id="acount5" target="_blank" style="color: Blue;
                                                font-weight: bold; font-size: large;">
                                                <label id="lbltotalin" class="control-label">
                                                    0.00</label></a>
                                        </div>
                                    </div>
                                </div>
                                <span id="span_id_lname" data-original-title="please write a valid Last Name"><span
                                    id="span_fh" data-original-title="please write a valid Father Husband Name"><span
                                        id="span1_email" data-original-title="please write a valid Last Name">
                                        <br clear="all">
                            </div>
                        </div>
                    </div>
                </div>
            </div>
            <!-- END Deposit In Account CONTENT -->
            <div class="row-fluid">
                <div class="span12">
                    <div class="widget">
                        <div class="widget-title">
                            <h4>
                                <i class=" icon-money"></i>Out Account :</h4>
                            <span class="tools"><a href="javascript:;" id="A1" class="icon-chevron-down"></a>
                            </span>
                        </div>
                        <div id="div_AccountDetails" class="widget-body">
                            <div class="form-horizontal">
                                <div class="span6">
                                    <div class="control-group">
                                        <label class="control-label">
                                            Deduct by admin</label>
                                        <div class="controls">
                                            <a href="AccountStatement.aspx?id=D" id="a4" target="_blank">
                                                <label id="lbldeduct" class="control-label">
                                                    0.00</label></a>
                                        </div>
                                    </div>
                                    <div class="control-group">
                                        <label class="control-label">
                                            TDS</label>
                                        <div class="controls">
                                            <a href="AccountStatement.aspx?id=TDS" id="a5" target="_blank">
                                                <label id="lbltds" class="control-label">
                                                    0.00</label></a>
                                        </div>
                                    </div>
                                    <div class="control-group">
                                        <label class="control-label">
                                            Handling Charge</label>
                                        <div class="controls">
                                            <a href="AccountStatement.aspx?id=HC" id="a6" target="_blank">
                                                <label id="lblhc" class="control-label">
                                                    0.00</label></a>
                                        </div>
                                    </div>
                                    <div class="control-group">
                                        <label class="control-label">
                                            Startup Bonus Deduction</label>
                                        <div class="controls">
                                            <a href="AccountStatement.aspx?id=SLD" id="a7" target="_blank">
                                                <label id="lblsld" class="control-label">
                                                    0.00</label></a>
                                        </div>
                                    </div>
                                     <div class="control-group">
                                        <label class="control-label">
                                            Incentive Released</label>
                                        <div class="controls">
                                            <a href="AccountStatement.aspx?id=IR" id="a11" target="_blank">
                                                <label id="lblIR" class="control-label">
                                                    0.00</label></a>
                                        </div>
                                    </div>
                                    <div class="control-group">
                                        <label class="control-label">
                                            Total Out Amount</label>
                                        <div class="controls">
                                            <a href="AccountStatement.aspx?id=TO" id="a8" target="_blank" style="color: Blue;
                                                font-weight: bold; font-size: large;">
                                                <label id="lbltotalout" class="control-label">
                                                    0.00</label></a>
                                        </div>
                                    </div>
                                </div>
                                <span id="span1_landmark" data-original-title="please write a valid LandMark">
                                    <br clear="all">
                            </div>
                        </div>
                    </div>
                </div>
            </div>
            <div class="row-fluid">
                <div class="span12">
                    <div class="widget">
                        <div class="widget-title">
                            <h4>
                                <i class="icon-user"></i>Ledger Account :</h4>
                            <span class="tools"><a href="javascript:;" id="A2" class="icon-chevron-down"></a>
                            </span>
                        </div>
                        <div id="div_LoginDetails" class="widget-body">
                            <div class="form-horizontal">
                                <div class="span6">
                                    <div id="div1_username" class="control-group">
                                        <!--Border Color-->
                                        <label class="control-label">
                                            Matching Bonus</label>
                                        <div class="controls input-icon">
                                            <a href="AccountStatement.aspx?id=MI" id="id1" target="_blank">
                                                <label id="lblmi" class="control-label">
                                                    0.00</label></a>
                                        </div>
                                    </div>
                                    <div id="div3" class="control-group">
                                        <!--Border Color-->
                                        <label class="control-label">
                                            Startup Bonus</label>
                                        <div class="controls input-icon">
                                            <a href="AccountStatement.aspx?id=LSLI" id="id2" target="_blank">
                                                <label id="lbllsli" class="control-label">
                                                    0.00</label></a>
                                        </div>
                                    </div>
                                    <div id="div4" class="control-group">
                                        <!--Border Color-->
                                        <label class="control-label">
                                            TDS Lock</label>
                                        <div class="controls input-icon">
                                            <a href="AccountStatement.aspx?id=TDSL" id="id3" target="_blank">
                                                <label id="lbltdslock" class="control-label">
                                                    0.00</label></a>
                                        </div>
                                    </div>
                                    <div id="div5" class="control-group">
                                        <!--Border Color-->
                                        <label class="control-label">
                                            Handling Charge</label>
                                        <div class="controls input-icon">
                                            <a href="AccountStatement.aspx?id=LHC" id="id4" target="_blank">
                                                <label id="lbllhc" class="control-label">
                                                    0.00</label></a>
                                        </div>
                                    </div>
                                    <div id="div6" class="control-group">
                                        <!--Border Color-->
                                        <label class="control-label">
                                            Total Lock Amount</label>
                                        <div class="controls input-icon">
                                            <a href="AccountStatement.aspx?id=L" id="id5" target="_blank" style="color: Blue;
                                                font-weight: bold; font-size: large;">
                                                <label id="lbllock" class="control-label">
                                                    0.00</label></a>
                                        </div>
                                    </div>
                                </div>
                                <br clear="all">
                            </div>
                        </div>
                    </div>
                </div>
            </div>
            <div class="row-fluid">
                <div class="span12">
                    <div class="widget">
                        <div class="widget-title">
                            <h4>
                                <i class=" icon-star"></i>Balance :</h4>
                            <span class="tools"><a href="javascript:;" id="A3" class="icon-chevron-down"></a>
                            </span>
                        </div>
                        <div id="div_Bankdetails" class="widget-body">
                            <div class="form-horizontal">
                                <div class="span6">
                                    <div class="control-group">
                                        <label class="control-label">
                                            Total Available Balance</label>
                                        <div class="controls">
                                            <a href="AccountStatement.aspx?id=TotalAvail" id="totalamount" target="_blank" style="color: Blue;
                                                font-weight: bold; font-size: large;">
                                                <label id="lbltotalavilbalance" class="control-label">
                                                    0.00</label></a>
                                        </div>
                                    </div>
                                    <div class="control-group">
                                        <label class="control-label">
                                            Total Ledger Balance</label>
                                        <div class="controls">
                                            <a href="#" id="A9" target="_blank" style="color: Blue; font-weight: bold; font-size: large;">
                                                <label id="lbltotalledgerbal" class="control-label">
                                                    0.00</label></a>
                                        </div>
                                    </div>
                                </div>
                                <br clear="all">
                            </div>
                            <div id="InfoDiv">
                            </div>
                            <%--Password Changed Popup Begin--%>
                            <div id="myModal2" class="modal hide fade" tabindex="-1" role="dialog" aria-labelledby="myModalLabel2"
                                aria-hidden="true">
                                <div class="modal-header">
                                    <button type="button" class="close" data-dismiss="modal" aria-hidden="true">
                                        ×</button>
                                    <h4 id="myModalLabel2">
                                        Change Password</h4>
                                </div>
                                <div class="modal-body">
                                    <div id="ErrorDiv_Popup">
                                    </div>
                                    <div class="form-horizontal">
                                        <div id="div1_old" class="control-group">
                                            <!--Border Color-->
                                            <label class="control-label">
                                                Previous Password.</label>
                                            <div class="controls input-icon">
                                                <!--Icon put within Textbox-->
                                                <asp:TextBox ID="txt_p_old" onkeyup="checkoldPassword();" TextMode="Password" CssClass="span6 tooltips"
                                                    runat="server" data-placement="right" data-original-title="Enter Previous Password"></asp:TextBox>
                                                <span id="span1_old" data-original-title="please write a valid Previous Password">
                                                    <!--Tooltip-->
                                                    <i id="i1_old"></i>
                                                    <!--Icon-->
                                                </span>
                                            </div>
                                        </div>
                                        <div id="div1_new" class="control-group">
                                            <!--Border Color-->
                                            <label class="control-label">
                                                New Password</label>
                                            <div class="controls input-icon">
                                                <!--Icon put within Textbox-->
                                                <asp:TextBox ID="txt_p_new" onkeyup="NewPassword();" CssClass="span6 tooltips" TextMode="Password"
                                                    runat="server" data-placement="right" data-original-title="Enter New Password"></asp:TextBox>
                                                <span id="span1_new" data-original-title="please write a valid New Password">
                                                    <!--Tooltip-->
                                                    <i id="i1_new"></i>
                                                    <!--Icon-->
                                                </span>
                                            </div>
                                        </div>
                                        <div id="div1_repassword" class="control-group">
                                            <!--Border Color-->
                                            <label class="control-label">
                                                Re-Password</label>
                                            <div class="controls input-icon">
                                                <!--Icon put within Textbox-->
                                                <asp:TextBox ID="txt_p_re" onkeyup="RepasswordP();" CssClass="span6 tooltips" TextMode="Password"
                                                    runat="server" data-placement="right" data-original-title="Enter Re-Password"></asp:TextBox>
                                                <span id="span1_repassword" data-original-title="please write a valid Re-Password">
                                                    <!--Tooltip-->
                                                    <i id="i1_repassword"></i>
                                                    <!--Icon-->
                                                </span>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                                <div class="modal-footer">
                                    <button class="btn btn-success" type="button" id="PasswordSubmit" onclick="javascrip:changepassword();">
                                        <i class="icon-ok icon-white"></i>Change Password</button>
                                    <button class="btn btn-danger" data-dismiss="modal" runat="server" type="button"
                                        id="Button2">
                                        <i class="icon-ban-circle icon-white"></i>Cancel</button>
                                </div>
                            </div>
                            <%--  Password Change Popup End--%>
                            <div id="myModal3" class="modal hide fade" tabindex="-1" role="dialog" aria-labelledby="myModalLabel2"
                                aria-hidden="true">
                                <div class="modal-header">
                                    <button type="button" class="close" data-dismiss="modal" aria-hidden="true">
                                        ×</button>
                                    <h4 id="H1">
                                        Change Transaction Password</h4>
                                </div>
                                <div class="modal-body">
                                    <div id="ErrorDiv_Popup2">
                                    </div>
                                    <div class="form-horizontal">
                                        <div id="div1_old2" class="control-group">
                                            <!--Border Color-->
                                            <label class="control-label">
                                                Previous Password.</label>
                                            <div class="controls input-icon">
                                                <!--Icon put within Textbox-->
                                                <asp:TextBox ID="txt_p_old2" onkeyup="checkoldPassword2();" TextMode="Password" CssClass="span6 tooltips"
                                                    runat="server" data-placement="right" data-original-title="Enter Previous Password"></asp:TextBox>
                                                <span id="span1_old2" data-original-title="please write a valid Previous Password">
                                                    <!--Tooltip-->
                                                    <i id="i1_old2"></i>
                                                    <!--Icon-->
                                                </span>
                                            </div>
                                        </div>
                                        <div id="div1_new2" class="control-group">
                                            <!--Border Color-->
                                            <label class="control-label">
                                                New Password</label>
                                            <div class="controls input-icon">
                                                <!--Icon put within Textbox-->
                                                <asp:TextBox ID="txt_p_new2" onkeyup="NewPassword2();" CssClass="span6 tooltips"
                                                    TextMode="Password" runat="server" data-placement="right" data-original-title="Enter New Password"></asp:TextBox>
                                                <span id="span1_new2" data-original-title="please write a valid New Password">
                                                    <!--Tooltip-->
                                                    <i id="i1_new2"></i>
                                                    <!--Icon-->
                                                </span>
                                            </div>
                                        </div>
                                        <div id="div1_repassword2" class="control-group">
                                            <!--Border Color-->
                                            <label class="control-label">
                                                Re-Password</label>
                                            <div class="controls input-icon">
                                                <!--Icon put within Textbox-->
                                                <asp:TextBox ID="txt_p_re2" onkeyup="RepasswordP2();" CssClass="span6 tooltips" TextMode="Password"
                                                    runat="server" data-placement="right" data-original-title="Enter Re-Password"></asp:TextBox>
                                                <span id="span1_repassword2" data-original-title="please write a valid Re-Password">
                                                    <!--Tooltip-->
                                                    <i id="i1_repassword2"></i>
                                                    <!--Icon-->
                                                </span>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                                <div class="modal-footer">
                                    <button class="btn btn-success" type="button" id="PasswordTransactionSubmit" onclick="javascrip:changepassword2();">
                                        <i class="icon-ok icon-white"></i>Change Password</button>
                                    <button class="btn btn-danger" data-dismiss="modal" runat="server" type="button"
                                        id="Button4">
                                        <i class="icon-ban-circle icon-white"></i>Cancel</button>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
            <%--Success Div Begin--%>
            <%--  Success Div End--%>
        </div>
        <!-- END PAGE CONTAINER-->
    </div>
    <!-- END PAGE -->
    <!-- END FOOTER -->
    <!-- BEGIN JAVASCRIPTS -->
    <!-- Load javascripts at bottom, this will reduce page load time -->
    <!--[if lt IE 9]>
   <script src="js/excanvas.js"></script>
   <script src="js/respond.js"></script>
   <![endif]-->
    <!-- ie8 fixes -->
    <!--[if lt IE 9]>
   <script src="js/excanvas.js"></script>
   <script src="js/respond.js"></script>
   <![endif]-->
    <script src="../assets/chosen-bootstrap/chosen/chosen.jquery.min.js" type="text/javascript"></script>
    <script src="../assets/uniform/jquery.uniform.min.js" type="text/javascript"></script>
    <script src="../js/scripts.js" type="text/javascript"></script>
    <script src="../assets/bootstrap-inputmask/bootstrap-inputmask.min.js" type="text/javascript"></script>
    <script src="../js/scripts.js"></script>
    <!-- END JAVASCRIPTS -->
    <script type="text/javascript" src="../assets/bootstrap-datepicker/js/bootstrap-datepicker.js"></script>
    <script type="text/javascript" src="../assets/bootstrap-daterangepicker/date.js"></script>
    <script type="text/javascript" src="../assets/bootstrap-daterangepicker/daterangepicker.js"></script>
    <script type="text/javascript" src="../assets/bootstrap-timepicker/js/bootstrap-timepicker.js"></script>
    <script src="../js/scripts.js"></script>
    </span></span></span></span></span></span></span></span>
</asp:Content>
