<%@ Page Title="" Language="C#" MasterPageFile="~/BOA/AdminMaster.master" AutoEventWireup="true" CodeFile="orderlist.aspx.cs" Inherits="BOA_orderlist" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server">
    <script type="text/javascript" src="https://ajax.googleapis.com/ajax/libs/jquery/2.2.4/jquery.min.js"></script>
    <script src="js/table2excel.js"></script>
    <!--- PAGE SPECIFIC SCRIPTS ENDS -->
    <script type="text/javascript">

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
        var type_value = 0;
        var lnid = '<%= Session["ssloginid"] %>';
        var userid = '<%=  Session["ADID"] %>';
        
        jQuery(document).ready(function () {
            $("#datepicker1").val(today);
            $("#datepicker2").val(today);
            var orderno = getUrlVars()["id"];
            $('#lbH').html("Pending");
            branch();
            if (orderno == undefined) {
                getPendingdispatch('', $("#datepicker1").val(), $("#datepicker2").val(), '', '0', '0','-1');
                $('#txtlabelshow').hide();
                $('#txtdismode').hide();
                $('#Deatail').hide();
            }
            else {
                getPendingdispatch(lnid, '', '', '', '0', '0', '-1');
                $('#txtlabelshow').hide();
                $('#txtdismode').hide();
                $('#Deatail').hide();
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
        function Exportexcel() {
            var temtablem = $('#example').clone();
            $(temtablem).find('tr').each(function (i) {
                $(this).find('th:eq(8)').remove();
                $(this).find('td:eq(8)').remove();
                return;
            });
            $(temtablem).table2excel({
                filename: "OrderList.xls"
            });
        }
        function reset() {
            $('#datepicker1').val('');
            $('#datepicker2').val('');
             $("#<%=txtorderno.ClientID%>").val('');
              $("#<%=txtUserName.ClientID%>").val('');

        }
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
        function updatestatus() {
            var orderno = getUrlVars()["id"];
            var selctedval = $('input[name=rdbage]:checked').val();
            if (selctedval != '' && typeof selctedval != 'undefined') {
            }
            else {
                alert('Please select Confirm Or Reject')
            }
            var errortext = '';
            $("#<%= btSubmit.ClientID%>").attr("disabled", "disabled");
            $.ajax({
                type: "POST",
                url: "getData.asmx/updatestatus",
                data: "{status:'" + selctedval + "',orderno:'" + orderno + "',remark:'" + $("#<%=txtRemark.ClientID%>").val() + "'}",
                dataType: "json",
                contentType: "application/json; charset=utf-8",
                success: binddetail,
                error: function (xhr, status, error) {
                }
            });
            function binddetail() {

                if (selctedval == '1') {
                    $("#btSubmit").attr("disabled", "disabled");
                    $('html, body').animate({ scrollTop: 0 }, '0.2');
                    $('#errorDiv').html("" + '<%=  MSG.Show("OrderConfirm") %>' + "");
                    $('#errorDiv').removeClass().addClass("<button data-dismiss='alert' class='close'>×</button> alert alert-success");
                    $('#errorDiv').show();
                }
                else {
                    $("#btSubmit").attr("disabled", "disabled");
                    $('html, body').animate({ scrollTop: 0 }, '0.2');
                    $('#errorDiv').html("" + '<%=  MSG.Show("orderreject") %>' + "");
                    $('#errorDiv').removeClass().addClass("<button data-dismiss='alert' class='close'>×</button> alert alert-error");
                    $('#errorDiv').show();

                }
            }
        }
        //_________________________Bind Grid_________________________
        function getPendingdispatch(loginid, datefrom, dateto, orderno, ostatus, pstatus, branch) {
		    if (ostatus==-1)
                $('#lbH').html("All");
            if (ostatus==0)
                $('#lbH').html("Pending");
            if (ostatus == 1)
                $('#lbH').html("Completed");
            if (ostatus == 2)
                $('#lbH').html("Rejected");
				
            if (datefrom == "") { datefrom = ""; }

            $.ajax({
                type: "POST",
                url: "getData.asmx/getPendingOrder",
                data: "{loginid:'" + loginid + "',solddate_from:'" + datefrom + "',solddate_to:'" + dateto + "',orderno:'" + orderno + "',status:'" + ostatus + "' ,pstatus:'" + pstatus + "',branch:'" + branch +"'}",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: BindActivetionRequest,
                error: function (xhr, status, error) {
                    alert(error);
                }
            });

        }
        function BindActivetionRequest(msg) {
            var table = '';
            var jsonData = msg.d;
            $('#example').dataTable().fnDestroy();
            for (var iCount = 0; iCount < jsonData.length; iCount++) {
                var row = '<tr>';
                row += '<td>' + (iCount + 1) + '</td>';
                row += '<td class="hidden-phone">' + jsonData[iCount].Username + '</td>';
                if (jsonData[iCount].BV=="A")
                    row += '<td><span class="label label-' + jsonData[iCount].Activeclass + '">' + jsonData[iCount].orderno + '</span><sub><span class="label label-info">Activation</span></sub></td>';
                //row += '<td class="hidden-phone">' + jsonData[iCount].AWBNo + '<sub><span class="label label-info">Activation</span></sub></td>';
                else
                    row += '<td><span class="label label-' + jsonData[iCount].Activeclass + '">' + jsonData[iCount].orderno + '</span><sub><span class="label label-info">Repurchase</span></sub></td>';
                    //row += '<td class="hidden-phone">' + jsonData[iCount].AWBNo + '<sub><span class="label label-info">Re Purchase</span></sub></td>';
                //row += '<td><span class="label label-' + jsonData[iCount].Activeclass + '">' + jsonData[iCount].orderno + '</span></td>';
                row += '<td>' + jsonData[iCount].orderdate + '</td>';
                row += '<td>' + jsonData[iCount].DOA + '</td>'; 
                row += '<td class="hidden-phone">' + jsonData[iCount].totalamount + '</td>';
                row += '<td class="hidden-phone">' + jsonData[iCount].bv + '</td>';
                row += '<td class="hidden-phone">' + jsonData[iCount].Packname + '</td>';
                row += '<td class="hidden-phone">' + jsonData[iCount].Couriername + '</td>';
                row += '<td class="hidden-phone">' + jsonData[iCount].changestatus + '</td>';                
                row += '<td class="hidden-phone"><span class="label label-' + jsonData[iCount].Activeclass + '">' + jsonData[iCount].noofitems + '</span></td>';
                //row += '<td class="hidden-phone">' + jsonData[iCount].dismode + '</td>';
                if (jsonData[iCount].Active == 'Pending' ) {
                    //if (jsonData[iCount].deliverstatus == 1 && jsonData[iCount].dispatchstaus == 1 && userid != 3) {
                    //    row += '<td style="text-decoration:none;"> <span class="label label-' + jsonData[iCount].Activeclass + '">' + jsonData[iCount].Active + '</span></td>';
                    //}
                    //else if (jsonData[iCount].deliverstatus != 1 && (jsonData[iCount].dispatchstaus != 1 || jsonData[iCount].dispatchstaus == 1) && userid != 3) {
                        row += '<td style="text-decoration:none;"><a href="ConfirmOrder.aspx?id=' + jsonData[iCount].mpoid + '"> <span class="label label-' + jsonData[iCount].Activeclass + '">' + jsonData[iCount].Active + '</span></a></td>';
                    //}
                    //else {
                    //    row += '<td style="text-decoration:none;"><a href="javascript:;"> <span class="label label-' + jsonData[iCount].Activeclass + '">' + jsonData[iCount].Active + '</span></a></td>';
                    //}
                }
                else {
                    row += '<td style="text-decoration:none;"><a href="javascript:;"> <span class="label label-' + jsonData[iCount].Activeclass + '">' + jsonData[iCount].Active + '</span></a></td>';
                }
                row += '</tr>';
                table += row;
            }
            $('#repMsg').html(table);
            $('#progressdiv').html("");
            $('#example').dataTable({ "lengthMenu": [[10, 25, 50, -1], [10, 25, 50, "All"]] }).val(table);
        }
        //______________________________________________Evoucher Type Select______________________________

        type_value = "-1";
        
        //_______________________________________________ Filter Kid, Username and Sale Date on List Evoucher Button _________________________________________

        function FilterListEvoucher() {
            var orderno = $("#<%=txtorderno.ClientID%>").val();
            var loginid = $("#<%=txtUserName.ClientID%>").val();
            type_value = $('#dlODstatus').val();
            var pType = $('#dlPayStatus').val();
            var branch = $('#dlBranch').val();

            $('#progressdiv').html('<img src="../img/progress_loadings.GIF" />');
            setTimeout(function FilterListEvoucher() { getPendingdispatch(loginid, $('#datepicker1').val(), $('#datepicker2').val(), orderno, type_value, pType, branch) }, 100);
        }

        //---------------------------------------for printing-------------------------
        function callPrint() {
            w = window.open("printwelcome.htm?name=E-Voucher List", "", "location=0,status=1,scrollbars=1,width=1000,height=650");
            w.moveTo(0, 0);
        }
        //--------------------------------Bind Label------------------------
        function getPending2(mpoid) {
            $.ajax({
                type: "POST",
                url: "getData.asmx/getPending2",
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
                var id = document.getElementById("Label2");
                var ordernumber = document.getElementById("lblOrderNo");
                var package = document.getElementById("lblPackage");
                var orderdate = document.getElementById("lblOrderdate");
                var paymod = document.getElementById("lblpaymode");
                var paydat = document.getElementById("lblpaydate");
                var paybname = document.getElementById("lblbankname");
                var paybv = document.getElementById("lblbv");
                var payref = document.getElementById("lblrefno");
                var payqty = document.getElementById("lblq");
                var payremark = document.getElementById("Label1");
                $('#errorDiv').hide();
                for (var iCount = 0; iCount < jsonData.length; iCount++) {
                    Susername.innerHTML = (jsonData[0].Username);
                    id.innerHTML = (jsonData[0].deliverstatus);
                    ordernumber.innerHTML = (jsonData[0].orderno);
                    package.innerHTML = (jsonData[0].totalamount);
                    orderdate.innerHTML = (jsonData[0].orderdate);
                    paymod.innerHTML = (jsonData[0].paymentmode);
                    paydat.innerHTML = (jsonData[0].Paydate);
                    paybname.innerHTML = (jsonData[0].Bankname);
                    payref.innerHTML = (jsonData[0].Refno);
                    paybv.innerHTML = (jsonData[0].BV);
                    payqty.innerHTML = (jsonData[0].pdid);
                    payremark.innerHTML = (jsonData[0].Remark);
                }
            }
            else {

                Susername.innerHTML = "";
                id.innerHTML = "";
                ordernumber.innerHTML = "";
                package.innerHTML = "";
                orderdate.innerHTML = "";
                paymod.innerHTML = "";
                paydat.innerHTML = "";
                paybname.innerHTML = "";
                payref.innerHTML = "";
                paybv.innerHTML = "";
                payqty.innerHTML = "";
                payremark.innerHTML = "";
                $('#errorDiv').html("" + '<%=  MSG.Show("No_Record") %>' + "");
                $('#errorDiv').addClass("alert alert-error");
                $('#errorDiv').show();
                return false;
            }
        }

        function GetChangeOrderStatus() {
            var mpoid1 = getUrlVars()["id"];
            var errorText = '';
            var selctedval = $('input[name=rdbage]:checked').val();
            if (selctedval != '' && typeof selctedval != 'undefined') {

            }
            else {
                alert('Please Select Order Status')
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

            $.ajax({
                type: "POST",
                url: "getData.asmx/getOrderStatus",
                data: "{MPOID:'" + mpoid1 + "', orderstatus:'" + dispmode + "'}",

                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: showSuccess,
                error: function (xhr, status, error) {
                    $('html, body').animate({ scrollTop: 0 }, '0.2');
                    $('#errorDiv').html("" + '<%=  MSG.Show("Dispatch_success") %>' + "");
                    $('#errorDiv').addClass("<button data-dismiss='alert' class='close'>×</button> alert alert-success");
                    $('#errorDiv').show();
                }
            });
        }
        function showSuccess(msg) {
            $('html, body').animate({ scrollTop: 0 }, '0.2');
            $('#errorDiv').html("" + '<%=  MSG.Show("Dispatch_success") %>' + "");
            $('#errorDiv').removeClass().addClass("<button data-dismiss='alert' class='close'>×</button> alert alert-success");
            $('#errorDiv').show();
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
                row += '<td>' + jsonData[iCount].changestatus + '</td>';
                row += '</tr>';
                table += row;
            }
            $('#Tbody1').html(table);
            $('#Table1').dataTable().val(table);
        }

        function redic() {

            if (confpay == '0') {
            }
            else {
            }
        }

        //_____________________ Reset Button _______

        function Reset() {
            window.location = "ConfirmOrder.aspx";
        }
    </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">
    <div class="main-content">
        <div class="breadcrumbs">
            <ul>
                <li><a href="Default.aspx" title="">Home</a></li>
                <li><a href="#/" title="">Shop</a></li>
                <li><a href="#/" title="">Orders</a></li>
            </ul>
        </div>
        <div class="heading-sec">
            <div class="row">
                <div class="col-md-4 column">
                    <div class="heading-profile">
                        <h2>Requested Orders</h2>
                        <span>Manage your orders placed by users</span>
                    </div>
                </div>
                <div class="col-md-8 column hidden">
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
                                            Select Order Date From
                                        </label>
                                        <div class="controls">
                                            <input type="date" class="form-control square" id="datepicker1" placeholder="Pay Date From" name="datepicker1" />
                                        </div>
                                    </div>
                                </div>

                                <div class="col-sm-6">
                                    <div class="control-group">
                                        <label class="control-label">
                                            Order Date To
                                        </label>
                                        <div class="controls">
                                            <input type="date" class="form-control square" id="datepicker2" placeholder="Pay Date To" name="datepicker2" />
                                        </div>
                                    </div>
                                </div>
                                <div class="clearfix">
                                </div>
                            </div>
                            <div class="widget-body">
                                <div class="col-sm-6">
                                    <div class="control-group">
                                        <label class="control-label">
                                            User Name</label>
                                        <div class="controls input-icon">
                                            <input type="text" id="txtUserName" class="span8" runat="server" />
                                            <span id="span_id_fname" class="input-warning "><i id="progressicon_text"></i></span>
                                        </div>
                                    </div>
                                </div>

                                <div class="col-sm-6">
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
                               
                            </div>
                            <div class="widget-body">
                                <div class="col-sm-6">
                                    <div class="control-group">
                                        <label class="control-label">
                                            Order Status</label>
                                        <div class="controls">
                                         <select class="span8" id="dlODstatus" tabindex="1" >
                                         <option  value="-1" > All Order   </option>
                                            <option  value="0" selected="selected" > Pending   </option>
                                            <option  value="1" > Completed  </option>
                                            <option  value="2" > Rejected  </option>                                            
                                            </select>
                                        </div>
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
                             
                            </div>
                            
                            <div class="widget-body">
                                <div class="col-sm-6" align="right">
                                    <div class="control-group">
                                        <div class="controls right">
                                            <button type="button" id="btnlistvoucher" onclick="return FilterListEvoucher();"
                                                class="btn btn-success">
                                                <i class="icon-list"></i>Search</button>
                                                    <button type="button" id="Button1" onclick="return reset();"
                                                class="btn btn-danger">
                                                 Reset</button>
                                        </div>
                                    </div>
                                </div>
                                <br clear="all">
                                <div id="progressdiv" class="col-sm-6">
                                </div>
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

                               <div class="row">
                                <div class="col-md-6"><h4> <i class="icon-credit-card"></i>Pending Order Details :</h4> <span class="tools"><a href="javascript:;" class="icon-chevron-down"></a></span>   </div>
                                <div class="col-md-6" align="right" style="padding: 10px 60px 0px 0px;" >  <button id="btCreate21" type="button" value="Create" class="btn btn-sm btn-warning" onclick="Exportexcel();"><i class="fa fa-export"></i> Export to Excel</button></div>                                                   
                            </div>



                            </div>
                            <div class="widget-body">
                                <div action="#" class="form-horizontal">
                                    <div class="col-sm-6">
                                        <div class="control-group">
                                            <label class="control-label">
                                                User ID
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
                                                PV</label>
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
                                                Remark</label>
                                            <div class="controls">
                                                <label class="control-label" id="Label1">
                                                </label>
                                            </div>
                                        </div>
                                    </div>
                                    <div class="col-sm-6">
                                        <div class="control-group">
                                            <label class="control-label">
                                                Name
                                            </label>
                                            <div class="controls">
                                                <label class="control-label" id="Label2">
                                                </label>
                                            </div>
                                        </div>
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
                            <div class="widget-body" id="Div6">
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
                                                Product Qty.
                                            </th>
                                            <th class="hidden-phone">
                                                Total Amount
                                            </th>
                                            <th class="hidden-phone">
                                                PV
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
                <div class="row-fluid" id="txtdismode">
                    <div class="span12">
                        <div class="widget">
                            <div class="widget-title">
                                <h4>
                                    <i class="icon-money"></i>Confirm Order</h4>
                                <span class="tools"><a href="javascript:;" class="icon-chevron-down"></a></span>
                            </div>
                            <div id="errorDiv">
                            </div>
                            <div id="errorT" runat="server">
                            </div>
                            <div class="widget-body">
                                <div class="form-horizontal">
                                    <div class="col-sm-6">
                                        <div class="control-group">
                                            <label class="control-label">
                                                Confirm Order</label>
                                            <div class="controls">
                                                <label class="radio">
                                                    <div class="radio" id="Div3">
                                                        <span class="checked">
                                                            <input type="radio" name="rdbage" value="1" checked="" style="opacity: 0;"></span></div>
                                                    Confirm
                                                </label>
                                                <label class="radio">
                                                    <div class="radio" id="Div4">
                                                        <span class="checked">
                                                            <input type="radio" name="rdbage" value="2" style="opacity: 0;"></span></div>
                                                    Reject
                                                </label>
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
                                    <div class="col-sm-6">
                                    </div>
                                    <br clear="all">
                                    <p align="center" id="progressbar">
                                    </p>
                                    <p align="center">
                                        <button class="btn btn-success" type="button" id="btSubmit" runat="server" onclick="return updatestatus();">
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
                                

                              <div class="row">
                                <div class="col-md-6"><h4><i class="icon-list-ol"></i><label id="lbH"></label> Order List</h4>    </div>
                                <div class="col-md-6" align="right" style="padding: 10px 60px 0px 0px;" >  <button id="btCreate1" type="button" value="Create" class="btn btn-sm btn-warning" onclick="Exportexcel();"><i class="fa fa-export"></i> Export to Excel</button></div>                                                   
                            </div>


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
                                               Confirmation Date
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
                                                Refrence No.
                                            </th>
                                            <th class="hidden-phone">
                                                Bank Name
                                            </th>
                                            <th class="hidden-phone">
                                                Product Qty.
                                            </th>
<%--                                            <th class="hidden-phone">
                                                Stock Point
                                            </th>--%>
                                            <th>
                                                Payment Status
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

                    </div>
                </div>
           </div>
        </div>
     </div>
</asp:Content>

