<%@ Page Title="" Language="C#" MasterPageFile="~/BOM/DynamicMember.master" AutoEventWireup="true"
    CodeFile="Pendingdispatch.aspx.cs" Inherits="BOA_Pendingdispatch" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server">
    <link rel="stylesheet" type="text/css" href="../assets/gritter/css/jquery.gritter.css" />
    <link rel="stylesheet" type="text/css" href="../assets/uniform/css/uniform.default.css" />
    <link rel="stylesheet" type="text/css" href="../assets/chosen-bootstrap/chosen/chosen.css" />
    <link rel="stylesheet" href="../assets/data-tables/DT_bootstrap.css" />
    <script src="../js/PDFExport/basic.js" type="text/javascript"></script>
    <!-- <script src="../js/PDFExport/jquery-ui-1.8.17.custom.min.js" type="text/javascript"></script>-->
    <script src="../js/PDFExport/jspdf.debug.js" type="text/javascript"></script>
    <!--- PAGE SPECIFIC SCRIPTS ENDS -->
    <script type="text/javascript">
        var type_value = 0;
        var ADID = '<%= Session["MaxReg"] %>';
        jQuery(document).ready(function () {

            var orderno = getUrlVars()["id"];
            if (orderno == undefined) {
                getPendingdispatch(ADID, '', '', '', '0')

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

        //_________________________Bind Grid_________________________
        function getPendingdispatch(loginid, datefrom, dateto, orderno, ostatus) {
            $.ajax({
                type: "POST",
                url: "../BOA/getData.asmx/getPendingdispatchlist1",
                data: "{loginid:'" + ADID + "',solddate_from:'" + datefrom + "',solddate_to:'" + dateto + "',orderno:'" + orderno + "',status:'" + ostatus + "'}",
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
                row += '<td><a target="_blank" href="MemberInvoice.aspx?id=' + jsonData[iCount].mpoid + '"> <span class="label label-success">' + jsonData[iCount].orderno + '</span></a></td>';
                row += '<td>' + jsonData[iCount].orderdate + '</td>';
                if (jsonData[iCount].Active == "Pending") {
                    row += '<td>N/A</td>';
                }
                else {
                    row += '<td class="hidden-phone">' + jsonData[iCount].invono + '</td>';
                }
                row += '<td class="hidden-phone">' + jsonData[iCount].totalamount + '</td>';
                row += '<td class="hidden-phone">' + jsonData[iCount].bv + '</td>';
                row += '<td class="hidden-phone">' + jsonData[iCount].noofitems + '</td>';
                row += '<td style="text-decoration:none;"><a href="Pendingdispatch.aspx?id=' + jsonData[iCount].mpoid + '"> <span class="label label-' + jsonData[iCount].Activeclass + '">' + jsonData[iCount].oActive + '</span></a></td>';
                row += '<td style="text-decoration:none;"><a href="Pendingdispatch.aspx?id=' + jsonData[iCount].mpoid + '"> <span class="label label-' + jsonData[iCount].Packname + '">' + jsonData[iCount].Active + '</span></a></td>';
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
        function reject() {
            var reject_v = $("#<%= Radio1.ClientID%>").val();
            type_value = reject_v;
        }

        function Sold() {
            var sold_v = $("#<%= Radio_sold.ClientID%>").val();
            type_value = sold_v;
        }

        //_______________________________________________ Filter Kid, Username and Sale Date on List Evoucher Button _________________________________________

        function FilterListEvoucher() {
            var calender = $('#form-date-range').text();
            var orderno = $("#<%=txtorderno.ClientID%>").val();
            var loginid = '';
            $('#progressdiv').html('<img src="../img/progress_loadings.GIF" />');
            setTimeout(function FilterListEvoucher() { getPendingdispatch(loginid, calender, '', orderno, type_value) }, 100);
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
            var payDate = $("#<%=txtdispatchdate.ClientID%>").val();
            var parm1 = document.getElementById('<%= Select1.ClientID %>')
            var cname = parm1.options[parm1.selectedIndex].text;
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


        }

        //_____________________ Reset Button _______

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
                        Purchase Details <small></small>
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
                                            Select Order Date
                                        </label>
                                        <div class="controls">
                                            <div id="form-date-range" class="btn">
                                                <i class="icon-calendar"></i>&nbsp;<span></span> <b class="caret"></b>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                                <br clear="all">
                                <div class="clearfix">
                                </div>
                            </div>
                            <div class="widget-body">
                                <div class="span6">
                                    <div class="control-group">
                                        <label class="control-label">
                                            Order Status</label>
                                        <div class="controls">
                                            <label class="radio">
                                                <div class="radio" id="Div1">
                                                    <span class="checked">
                                                        <input runat="server" checked id="Radio_free" type="radio" name="optionsRadios1" onclick="Free();"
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
                                             <label class="radio">
                                                <div class="radio" id="Div3">
                                                    <span class="checked">
                                                        <input runat="server" id="Radio1" type="radio" name="optionsRadios1" onclick="reject();"
                                                            value="2" style="opacity: 0;"></span></div>
                                                Rejected
                                            </label>
                                        </div>
                                    </div>
                                </div>
                                <div class="span6">
                                </div>
                                <br clear="all">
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
                                <div id="progressdiv" class="span6">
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
                                                <asp:Label ID="lbldispatchmode" CssClass="control-label"  runat="server" Text="N/A"></asp:Label>
                                              
                                            </div>
                                        </div>
                                        <div class="control-group">
                                            <label class="control-label">
                                                Courier Name</label>
                                            <div class="controls">
                                               
                                                  <asp:Label ID="lblCouriername" CssClass="control-label"  runat="server" Text="N/A"></asp:Label>
                                            </div>
                                        </div>
                                        <div class="control-group">
                                            <label class="control-label">
                                                Remark
                                            </label>
                                            <div class="controls">
                                               <asp:Label ID="lblRemark" CssClass="control-label"  runat="server" Text="N/A"></asp:Label>
                                                
                                            </div>
                                        </div>
                                    </div>
                                    <div class="span6">
                                        <div class="control-group">
                                            <label class="control-label">
                                                Dispatch Date
                                            </label>
                                            <div class="controls">
                                             <asp:Label ID="lbldispatchdate" CssClass="control-label"  runat="server" Text="N/A"></asp:Label>
                                               
                                            </div>
                                        </div>
                                        <div class="control-group">
                                            <label class="control-label">
                                                AWB No.</label>
                                            <div class="controls">
                                             <asp:Label ID="lblAWBNo" CssClass="control-label"  runat="server" Text="N/A"></asp:Label>
                                              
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
                                    <i class="icon-list-ol"></i>Purchase List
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
                                                Product Qty.
                                            </th>
                                            <th>
                                                Order Status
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
        <!-- END JAVASCRIPTS -->
    </div>
     <script type="text/javascript" src="../assets/chosen-bootstrap/chosen/chosen.jquery.min.js"></script>
    <script type="text/javascript" src="../assets/uniform/jquery.uniform.min.js"></script>
    <script type="text/javascript" src="../assets/data-tables/jquery.dataTables.js"></script>
    <script type="text/javascript" src="../assets/data-tables/DT_bootstrap.js"></script>
    <script src="../js/scripts.js"></script>
</asp:Content>
