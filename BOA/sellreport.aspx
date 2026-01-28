<%@ Page Title="" Language="C#" MasterPageFile="~/BOA/AdminMaster.master" AutoEventWireup="true"  CodeFile="~/BOA/sellreport.aspx.cs" Inherits="BOA_sellReport" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server">
    <script type="text/javascript">
        var type_value = 0;
        jQuery(document).ready(function () {

            var orderno = getUrlVars()["id"];
            if (orderno == undefined) {
                getPendingdispatch('', '', '', '', '0')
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
            //alert(datefrom);
            //alert(dateto);
            $.ajax({
                type: "POST",
                url: "../BOA/getData.asmx/getsellreport",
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
            var Totalamount = 0;
            $('#example').dataTable().fnDestroy();
            for (var iCount = 0; iCount < jsonData.length; iCount++) {
                var row = '<tr>';
                row += '<td>' + (iCount + 1) + '</td>';
                row += '<td>' + jsonData[iCount].Delremark + '</td>';
                row += '<td>' + jsonData[iCount].orderno + '</td>';
                row += '<td>' + jsonData[iCount].orderdate + '</td>';
                row += '<td class="hidden-phone">' + jsonData[iCount].Username + '</td>';
                row += '<td class="hidden-phone">' + jsonData[iCount].uname + '</td>';                
                row += '<td>' + jsonData[iCount].paymentmode + '</td>';
                row += '<td>' + jsonData[iCount].Bankname+ '</td>';
                row += '<td style="text-align:right;">' + jsonData[iCount].totalamount + '</td>';
                row += '<td style="text-align:right;">' + jsonData[iCount].noofitems + '</td>';
//                row += '<td style="text-decoration:none;"> <span class="label label-' + jsonData[iCount].Activeclass + '">' + jsonData[iCount].oActive + '</span></td>';
                row += '<td style="text-align:right;">' + jsonData[iCount].bv + '</td>';
                row += '</tr>';
                table += row;
                 Totalamount = parseInt(Totalamount) + parseInt(jsonData[iCount].bv);
            }
             $("#lbltotalamount").text(parseFloat(Totalamount).toFixed(2));
            $('#repMsg').html(table);
            $('#progressdiv').html("");
            $('#example').dataTable().val(table);
        }


        
        function FilterListEvoucher() {
            var calender1 = $('#datepicker1').val();
            var calender2 = $('#datepicker2').val();
            type_value = $('#sel1').val();
            var orderno = "";
            var loginid = "";
            //alert(type_value);
            $('#progressdiv').html('<img src="../img/progress_loadings.GIF" />');
            setTimeout(function FilterListEvoucher() { getPendingdispatch(loginid, calender1, calender2, orderno, type_value) }, 100);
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
    <div class="main-content">
        <div class="breadcrumbs">
            <ul>
                <li><a href="Default.aspx" title="">Home</a></li>
                <li><a href="#" title="">Reports</a></li>
                <li><a href="#" title="">Sales Report</a></li>
            </ul>
        </div>

        <div class="heading-sec">
            <div class="row">
                <div class="col-md-4 column">
                    <div class="heading-profile">
                        <h2>Sales Report</h2>
                        <span>Sales Report</span>
                    </div>
                </div>
            </div>
        </div>


        
        <div class="panel-content ng-scope">
            <div id="main-content">

                <div class="row" id="txtsearch">
                    
                    <div class="col-md-12">
                        <div class="inbox-sec">
                            <div class="row">
                                <div class="col-sm-12">
                                <div class="inbox-lists">
                                    <div class="inbox-action mainheading">
                                        <h4><i class="icon-money"></i>Filter</h4>
                                        <span class="tools">
                                            <a href="javascript:;" class="icon-chevron-up"></a>
                                        </span>
                                    </div>
                                    <div class="mesages-lists">
                                            <div id="searchDir" class="stepsForm sf-theme-red">


                            <div class="widget-body">
                                <div class="col-sm-6">
                                    <div class="control-group">
                                        <label class="control-label">
                                            Date From
                                        </label>
                                        <div class="controls">
                                            <input type="date" class="form-control square" id="datepicker1" placeholder="Pay Date From" name="datepicker1" />
                                        </div>
                                    </div>
                                </div>

                                <div class="col-sm-6">
                                    <div class="control-group">
                                        <label class="control-label">
                                            To
                                        </label>
                                        <div class="controls">
                                            <input type="date" class="form-control square" id="datepicker2" placeholder="Pay Date To" name="datepicker2" />
                                        </div>
                                    </div>
                                </div>                                
                            </div>

                            <div class="widget-body">
                                <div class="col-sm-6">
                                    <div class="control-group">
                                        <label class="control-label">
                                            Type</label>
                                        <div class="controls input-icon">
                                            <select id="sel1" class="form-control">
                                                <option value="-1">All</option>
                                                <option value="A">Codes</option>
                                                <option value="R">Repurchase</option>
                                            </select>
                                        </div>
                                    </div>
                                </div>                               
                                <div class="col-sm-6" style="margin-top: 25px;">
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
                                <div class="clearfix">
                                </div>
                            </div>
                        </div>
                    </div>
                                <!-- END EVOUCHER DETAILS -->
                                </div>
                            </div>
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
                            <div class="row" id="txtgrid">
                                <div class="col-sm-12">
                                    <div class="widget">
                                        <div class="widget-title">
                                            <h4>
                                                <i class="icon-list-ol"></i>Sell List
                                            </h4>
                                            <span class="tools"><a href="#" onclick="tableToExcel('example', 'Customer Sell Report' , 'List Of Customer Sell')"
                                                class="icon-download-alt element" data-original-title="Download" data-toggle="tooltip"
                                                data-placement="top"></a><a href="javascript:;" class="icon-print element" data-original-title="Print"
                                                    onclick="callPrint();" data-toggle="tooltip" data-placement="top"></a><a href="javascript:;"
                                                        class="icon-chevron-down"></a></span>
                                        </div>
                                        <div class="widget-body" id="printT">
                                            <table class="table table-bordered table-hover" id="example">
                                                <thead>
                                                    <tr style="background-color: #F0F0F0">
                                                        <th>
                                                            #
                                                        </th>
                                                        <th>
                                                            Store
                                                        </th>
                                                        <th>
                                                            Order No.
                                                        </th>
                                                        <th>
                                                            Order Date
                                                        </th>                                                        
                                                        <th>
                                                            Username
                                                        </th>                                                        
                                                        <th>
                                                            Name
                                                        </th>
                                                        
                                                        <th>
                                                            Product Name
                                                        </th>
                                                        
                                                        <th>
                                                            Type
                                                        </th>
                                                        <th>
                                                            Amount
                                                        </th>
                                                        <th>
                                                            Quantity
                                                        </th>
                                                        <th>
                                                            Sub Total
                                                        </th>                                                        
                                                    </tr>
                                                </thead>
                                                <tbody id="repMsg">
                                                </tbody>
                                                <tfoot>
                                                    <tr> <td colspan="9" style="text-align:right;"><strong>Total Gross</strong></td><td style="text-align:right;"><strong><label id="lbltotalamount"></label></strong></td></tr>
                                                   
                                                </tfoot>
                                            </table>
                                        </div>
                                    </div>
                                </div>
                            </div>
                            <!-- END EVOUCHER LIST -->
                            <!-- END PAGE CONTENT-->
                        </div>
                    </div>
        </div>
                </div>
            </div>
        </div>
    
</asp:Content>
