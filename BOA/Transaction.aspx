<%@ Page Title="" Language="C#" MasterPageFile="~/BOA/adminDynamic.master" AutoEventWireup="true"
    CodeFile="Transaction.aspx.cs" Inherits="BOA_Pendingdispatch" %>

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
            $('#txtdismode').hide();
            $('#divconfirmdispatch1').hide();
            $('#divconfirmdispatch').hide();
            orderno = getQuery('id');
            if (orderno == undefined) {
                FilterListEvoucher();
                $('#txtlabelshow').hide();
                $('#txtdismode').hide();
                $('#Deatail').hide();
                $('#divconfirmdispatch1').hide();
                $('#divconfirmdispatch').hide();
            }           
            else {
                //getVoucherDeatils(orderno);
                //getProductdetails(orderno);
                getPending(orderno);
                $('#txtsearch').hide();
                $('#txtgrid').show();
                $('#txtlabelshow').show();
                $('#txtdismode').hide();
                $('#Deatail').hide();
                $('#divconfirmdispatch1').hide();
                $('#divconfirmdispatch').hide();
                getdispatchmode('0');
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
                url: "getData.asmx/getPendingTransaction",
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


                row += '<td style="text-decoration:none;"><a href="transaction.aspx?id=' + jsonData[iCount].mpoid + '" <span class="label label-' + jsonData[iCount].Activeclass + '">' + jsonData[iCount].oActive + '</span></td>';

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
            w = window.open("printwelcome.htm?name=E-Voucher List", "", "location=0,status=1,scrollbars=1,width=1000,height=650");
            w.moveTo(0, 0);
        }
        //--------------------------------Bind Label------------------------
        function getPending(mpoid) {

            $.ajax({
                type: "POST",
                url: "getData.asmx/getTransactionsDeatils",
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

                var account = document.getElementById("lblaccount");
                var accountparty = document.getElementById("lblaccountparty");
                var partyname = document.getElementById("lblpartyname");
                var tin = document.getElementById("lbltin");
                var mobile = document.getElementById("lblmobile");
                var amount = document.getElementById("lblamount");
                var bankname = document.getElementById("lblbankname");
                var paydate = document.getElementById("lblpaydate");

                var type = document.getElementById("lbltype");
                var head = document.getElementById("lblhead");
                var contactperson = document.getElementById("lblcontactperson");
                var address = document.getElementById("lbladdress");
                var emailid = document.getElementById("lblemailid");
                var mop = document.getElementById("lblmop");
                var refrenceno = document.getElementById("lblrefrenceno");
                var transferby = document.getElementById("lbltransferby");
                var description = document.getElementById("lbldescription");
                $('#errorDiv').hide();
                for (var iCount = 0; iCount < jsonData.length; iCount++) {
                    account.innerHTML = (jsonData[0].BV);
                    accountparty.innerHTML = (jsonData[0].Username);
                    partyname.innerHTML = (jsonData[0].Active);
                    tin.innerHTML = (jsonData[0].Bankname);
                    mobile.innerHTML = (jsonData[0].uname);
                    amount.innerHTML = (jsonData[0].totalamount);
                    bankname.innerHTML = (jsonData[0].sponsname);
                    paydate.innerHTML = (jsonData[0].orderdate);

                    type.innerHTML = "";
                    head.innerHTML = (jsonData[0].oActive);
                    contactperson.innerHTML = (jsonData[0].paymentmode);
                    address.innerHTML = (jsonData[0].AWBNO);
                    emailid.innerHTML = (jsonData[0].uid);
                    mop.innerHTML = (jsonData[0].spid);
                    refrenceno.innerHTML = (jsonData[0].Refno);
                    transferby.innerHTML = (jsonData[0].couriername);
                    description.innerHTML = (jsonData[0].CashBack);
                }
            }
            else {
                account.innerHTML = "";
                accountparty.innerHTML = "";
                partyname.innerHTML = "";
                tin.innerHTML = "";
                mobile.innerHTML = "";
                amount.innerHTML = "";
                bankname.innerHTML = "";
                paydate.innerHTML = "";

                type.innerHTML = "";
                head.innerHTML = "";
                contactperson.innerHTML = "";
                address.innerHTML = "";
                emailid.innerHTML = "";
                mop.innerHTML = "";
                refrenceno.innerHTML = "";
                transferby.innerHTML = "";
                description.innerHTML = "";
                $('#errorDiv').html("" + '<%=  MSG.Show("No_Record") %>' + "");
                $('#errorDiv').addClass("alert alert-error");
                $('#errorDiv').show();
                return false;
            }
        }
        function updatestatus() {
            var selctedval = $('input[name=rdbage]:checked').val();
            if (selctedval != '' && typeof selctedval != 'undefined') {
            }
            else {
                alert('Please select Confirm Or Reject')
            }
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
            function binddetail(msg) {

                if (msg.d == '1') {
                     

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

        function Reset() {
            window.location = "Transaction.aspx";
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
                                    <i class="icon-credit-card"></i>Transaction Details :</h4>
                                <span class="tools"><a href="javascript:;" class="icon-chevron-down"></a></span>
                            </div>
                             <div id="errorDiv">
                            </div>
                            <div class="widget-body">
                                <div action="#" class="form-horizontal">
                                    <div class="span6">
                                        <div class="control-group">
                                            <label class="control-label">
                                                Account
                                            </label>
                                            <div class="controls">
                                                <label class="control-label" id="lblaccount">
                                                </label>
                                            </div>
                                        </div>
                                        <div class="control-group">
                                            <label class="control-label">
                                                Account Party</label>
                                            <div class="controls">
                                                <label class="control-label" id="lblaccountparty">
                                                </label>
                                            </div>
                                        </div>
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
                                                Amount</label>
                                            <div class="controls">
                                                <label class="control-label" id="lblamount">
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
                                                Payment Date</label>
                                            <div class="controls">
                                                <label class="control-label" id="lblpaydate">
                                                </label>
                                            </div>
                                        </div>
                                        <div class="control-group">
                                            <label class="control-label">
                                                Description</label>
                                            <div class="controls">
                                                <label class="control-label" id="lbldescription">
                                                </label>
                                            </div>
                                        </div>
                                        <div class="control-group">
                                            <label class="control-label">
                                                Confirm Transaction</label>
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
                                            <button class="btn btn-success" type="button" id="Button1" runat="server" onclick="return updatestatus();">
                                                <i class="icon-ok icon-white"></i>Submit</button>
                                            <button class="btn btn-inverse" runat="server" type="reset" id="Button2" onclick="Reset();">
                                                <i class="icon-remove icon-white"></i>Back</button>
                                        </p>
                                    </div>
                                    <div class="span6">
                                        <div class="control-group">
                                            <label class="control-label">
                                                Type</label>
                                            <div class="controls">
                                                <label class="control-label" id="lbltype">
                                                </label>
                                            </div>
                                        </div>
                                        <div class="control-group">
                                            <label class="control-label">
                                                Head
                                            </label>
                                            <div class="controls">
                                                <label class="control-label" id="lblhead">
                                                </label>
                                            </div>
                                        </div>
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
                                        <div class="control-group">
                                            <label class="control-label">
                                                Mode Of Payment</label>
                                            <div class="controls">
                                                <label class="control-label" id="lblmop">
                                                </label>
                                            </div>
                                        </div>
                                        <div class="control-group">
                                            <label class="control-label">
                                                Refrence No</label>
                                            <div class="controls">
                                                <label class="control-label" id="lblrefrenceno">
                                                </label>
                                            </div>
                                        </div>
                                        <div class="control-group">
                                            <label class="control-label">
                                                Transfer By</label>
                                            <div class="controls">
                                                <label class="control-label" id="lbltransferby">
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
</asp:Content>
