<%@ Page Title="" Language="C#" MasterPageFile="~/BOA/AdminMaster.master" AutoEventWireup="true" CodeFile="ConfirmOrder.aspx.cs" Inherits="BOA_ConfirmOrder" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server">
    <script type="text/javascript" src="http://ajax.googleapis.com/ajax/libs/jqueryui/1.8.1/jquery-ui.min.js"></script>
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
        var type_value = 0;
        jQuery(document).ready(function () {
            $("#datepicker1").val(today);
            $("#datepicker").val(today);
            var orderno = getUrlVars()["id"];
            if (orderno == undefined) {

                getPendingdispatch('', '', today, '', '', '0');
                $('#txtlabelshow').hide();
                $('#txtdismode').hide();
                $('#Deatail').hide();
            }
            else {
                getPending2(orderno);
                getProductdetails(orderno);
                $('#txtsearch').hide();
                $('#txtgrid').hide();
                $('#txtlabelshow').show();
                $('#txtdismode').show();
                $('#Deatail').show();
            }
        });

        function reset() {
            $('#datepicker').val('');
            $('#datepicker1').val('');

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
            var selctedval = $('#dlODstatus').val();
            var cStatus = $('#<%=hdStatus.ClientID%>').val();
            if (selctedval <cStatus) {
                alert('Please select correct status');
                return;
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
            function binddetail(msg) {
                if (msg.d == '1') {
                    $("#btSubmit").attr("disabled", "disabled");
                    $('html, body').animate({ scrollTop: 0 }, '0.2');
                    $('#errorDiv').html("Order Status Changed Successfully");
                    $('#errorDiv').removeClass().addClass("<button data-dismiss='alert' class='close'>×</button> alert alert-success");
                    $('#errorDiv').show();

                    return;
                }
                else if (msg.d == '5') {
                    window.location = "../Stopwesite.htm";
                }
                else if (msg.d == '6') {
                    $("#btSubmit").attr("disabled", "disabled");
                    $('html, body').animate({ scrollTop: 0 }, '0.2');
                    $('#errorDiv').html(" Please Confirm First Order");
                    $('#errorDiv').removeClass().addClass("<button data-dismiss='alert' class='close'>×</button> alert alert-error");
                    $('#errorDiv').show();
                    return;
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
function getPendingdispatch(loginid, datefrom, dateto, orderno, ostatus, oDstatus) {
    debugger;

    $.ajax({
        type: "POST",
        url: "getData.asmx/getPendingOrder",
        data: "{loginid:'" + loginid + "',solddate_from:'" + datefrom + "',solddate_to:'" + dateto + "',orderno:'" + orderno + "',status:'" + ostatus + "' ,ostatus:'" + oDstatus + "'}",
        contentType: "application/json; charset=utf-8",
        dataType: "json",
        success: BindActivetionRequest,
        error: function (xhr, status, error) {

        }
    });
}
function BindActivetionRequest(msg) {
    debugger;
    var table = '';
    var jsonData = msg.d;
    $('#example').dataTable().fnDestroy();
    for (var iCount = 0; iCount < jsonData.length; iCount++) {
        var row = '<tr>';
        row += '<td>' + (iCount + 1) + '</td>';
        row += '<td class="hidden-phone">' + jsonData[iCount].Username + '</td>';
        row += '<td><a target="_blank" href="PrintProductInvoice.aspx?id=' + jsonData[iCount].mpoid + '&n=O"> <span class="label label-' + jsonData[iCount].Activeclass + '">' + jsonData[iCount].orderno + '</span></a></td>';
        row += '<td>' + jsonData[iCount].orderdate + '</td>';
        row += '<td>' + jsonData[iCount].AWBNO + '</td>';
        row += '<td>' + jsonData[iCount].CashBack + '</td>';
        row += '<td>' + jsonData[iCount].Bankname + '</td>';

        row += '<td>' + jsonData[iCount].DOA + '</td>';
        row += '<td class="hidden-phone">' + jsonData[iCount].totalamount + '</td>';
        row += '<td class="hidden-phone">' + jsonData[iCount].bv + '</td>';
        row += '<td class="hidden-phone">' + jsonData[iCount].Packname + '</td>';
        row += '<td class="hidden-phone">' + jsonData[iCount].Couriername + '</td>';
        row += '<td class="hidden-phone">' + jsonData[iCount].changestatus + '</td>';
        row += '<td class="hidden-phone"><a href="ViewProductdetails.aspx?id=' + jsonData[iCount].mpoid + '"><span class="label label-' + jsonData[iCount].Activeclass + '">' + jsonData[iCount].noofitems + '</span></a></td>';
        if (jsonData[iCount].Active == 'Pending' && userid != 3) {
            if (jsonData[iCount].deliverstatus == 1 && (jsonData[iCount].dispatchstaus == 1 || jsonData[iCount].cbv < jsonData[iCount].fmbv)) {
                row += '<td style="text-decoration:none;"><a href="ConfirmOrder.aspx?id=' + jsonData[iCount].mpoid + '"> <span class="label label-' + jsonData[iCount].Activeclass + '">' + jsonData[iCount].Active + '</span></a></td>';
            }
            else if (jsonData[iCount].deliverstatus != 1 && (jsonData[iCount].dispatchstaus != 1 || jsonData[iCount].dispatchstaus == 1)) {
                row += '<td style="text-decoration:none;"><a href="ConfirmOrder.aspx?id=' + jsonData[iCount].mpoid + '"> <span class="label label-' + jsonData[iCount].Activeclass + '">' + jsonData[iCount].Active + '</span></a></td>';
            }
            else {
                row += '<td style="text-decoration:none;"><a href="ConfirmOrder.aspx?id=' + jsonData[iCount].mpoid + '"> <span class="label label-' + jsonData[iCount].Activeclass + '">' + jsonData[iCount].Active + '</span></a></td>';
                // row += '<td style="text-decoration:none;"><a role="button" data-toggle="modal" id="anccheck" style="text-decoration: none;" href="#myModal2"><span class="label label-' + jsonData[iCount].Activeclass + '">' + jsonData[iCount].Active + '</span></a></td>';
                //row += '<td style="text-decoration:none;"><a href="javascript:;"> <span class="label label-' + jsonData[iCount].Activeclass + '">' + jsonData[iCount].Active + '</span></a></td>';
            }
        }
        else if (jsonData[iCount].Active == 'Confirmed' && userid != 3) {
            row += '<td style="text-decoration:none;"><a href="' + jsonData[iCount].Icon + '"> <span class="label label-' + jsonData[iCount].Activeclass + '">' + jsonData[iCount].Active + '</span></a></td>';
        }
        else {
            row += '<td style="text-decoration:none;"><a href="javascript:;"> <span class="label label-' + jsonData[iCount].Activeclass + '">' + jsonData[iCount].Active + '</span></a></td>';
        }
        row += '</tr>';
        table += row;
    }
    $('#repMsg').html(table);
    $('#progressdiv').html("");
    $('#example').dataTable().val(table);
}
//______________________________________________Evoucher Type Select______________________________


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
                    var osss = document.getElementById("lblOstatus");
                    
                    $('#errorDiv').hide();
                    for (var iCount = 0; iCount < jsonData.length; iCount++) {
                        Susername.innerHTML = (jsonData[0].Username);
                        id.innerHTML = (jsonData[0].deliverstatus);
                        ordernumber.innerHTML = (jsonData[0].orderno);
                        package.innerHTML = ('<%= Session["A_CurrencySymbol"]%>'+jsonData[0].totalamount);
                        orderdate.innerHTML = (jsonData[0].orderdate);
                        paymod.innerHTML = (jsonData[0].paymentmode);
                        paydat.innerHTML = (jsonData[0].Paydate);
                        paybname.innerHTML = (jsonData[0].Bankname);
                        payref.innerHTML = (jsonData[0].Refno);
                        paybv.innerHTML = (jsonData[0].BV);
                        payqty.innerHTML = (jsonData[0].pdid);
                        payremark.innerHTML = (jsonData[0].Remark);
                        $('#<%=hdStatus.ClientID%>').val(jsonData[0].Active);

                        osss.innerHTML = (jsonData[0].oActive);
                        if ($('#<%=hdStatus.ClientID%>').val() == "0")
                        {
                            $('#lblOstatus').addClass("badge red-skin");
                            var table = '<option  value="-1" >--Select Status--</option>';
                            table += '<option value="1">Confirm</option>';
                            //table += '<option value="4">On Hold</option>';
                            //table += '<option value="5">Complete</option>';                            
                            table += '<option value="2">Reject</option>';                            
                            //table += '<option value="3">Failed</option>';                            
                            $('#dlODstatus').html(table);
                        }
                        else {
                            $('#lblOstatus').addClass("badge green-skin");

                            var table = '<option  value="-1" >--Select Status--</option>';
                            table += '<option value="1">Complete</option>';                            
                            $('#dlODstatus').html(table);                                                      
                        }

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
              //  row += '<td>' + jsonData[iCount].Companyname + '</td>';
                row += '<td>' + jsonData[iCount].Categoryname + '</td>';
                row += '<td class="text-right">' + jsonData[iCount].Active + '/' + jsonData[iCount].Activeclass + '</td>';
                row += '<td class="text-center">' + jsonData[iCount].orderdate + '</td>';
                row += '<td class="text-right">' + jsonData[iCount].Packname + '</td>';
                //row += '<td>' + jsonData[iCount].Icon + '</td>';
                row += '<td class="text-right">' + jsonData[iCount].changestatus + '</td>';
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
            window.location = "ConfirmOrders.aspx";
        }
    </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">

    <div class="main-content">
        <div class="breadcrumbs">
            <ul>
                <li><a href="Default.aspx" title="">Home</a></li>
                <li><a href="#" title="">Shop</a></li>
                <li><a href="#" title="">Change Order Status</a></li>
            </ul>
        </div>
        <div class="heading-sec">
            <div class="row">
                <div class="col-md-4 column">
                    <div class="heading-profile">
                        <h2>Update Order Status</h2>
                        <span>List of all unconfirmed order</span>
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
                <!-- BEGIN PAGE CONTAINER-->
          
             	<div class="row">
	            	<div class="col-md-12" >
			                
                            <div class="inbox-sec">
				            <div class="row">
					            <div class="col-sm-12">
					            	<div class="inbox-lists">
                                        <div id="txtlabelshow">
                                              <div class="inbox-action mainheading">
                                                    <h4><i class="icon-credit-card"></i>Order Details :</h4>
                                               </div>
                                               <div class="mesages-lists">
										            <div class="stepsForm sf-theme-red">
                                                        <table class="table profile-detail table-condensed table-hover">
                                                            <tr>
                                                                <td class="span2">User ID:</td>
                                                                <td><label  id="lblusername"></label></td>
                                                                <td class="span2">Name:</td>
                                                                <td><label  id="Label2"></label></td>
                                                            </tr>
                                                            <tr>
                                                                <td class="span2">Order No:</td>
                                                                <td><label  id="lblOrderNo" class="badge sky-skin"></label></td>
                                                                <td class="span2">Order Date:</td>
                                                                <td><label  id="lblOrderdate"></label></td>
                                                            </tr>
                                                            <tr>
                                                                 <td class="span2">Amount:</td>
                                                                 <td><label  id="lblPackage" class="badge green-skin"></label></td>
                                                                 <td class="span2">BV:</td>
                                                                 <td><label  id="lblbv" class="badge pink-skin"></label></td>
                                                            </tr>
                                                            <tr>
                                                             <td class="span2">
                                                                Payment Date:
                                                             </td>
                                                             <td>
                                                            <label  id="lblpaydate">
                                                            </label>
                                                             </td>
                                                             
                                                             <td class="span2">
                                                                Total Quantity
                                                             </td>
                                                             <td>
                                                                 <label  id="lblq">
                                                            </label>
                                                             </td>

                                                         </tr>
                                                        <tr>
                                                            
                                                             <td class="span2">
                                                                 Payment Mode:

                                                             </td>
                                                             <td>
                                                                 <label  id="lblpaymode">
                                                            </label>
                                                             </td>
                                                            <td class="span2">
                                                                Reference No.
                                                             </td>
                                                             <td>
                                                                <label  id="lblrefno">
                                                                </label>
                                                             </td>
                                                         </tr>
                                                         <tr>
                                                             <td class="span2">
                                                                Bank Name:
                                                             </td>
                                                             <td>
                                                             <label  id="lblbankname">
                                                            </label>
                                                             </td>
                                                             <td class="span2">
                                                                 Remarks:

                                                             </td>
                                                             <td>
                                                                 <label  id="Label1">
                                                            </label>
                                                             </td>
                                                         </tr>
                                                            <tr>
                                                                <td class="span2">
                                                                    Status:
                                                                </td>
                                                                <td colspan="3">
                                                                    <label  id="lblOstatus"></label>
                                                                </td>
                                                            </tr>
                                                        
                                                        </table>
                                                        <asp:HiddenField ID="hdStatus" runat="server" />
                                                    </div>
                                                </div>
                                         </div>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>


                            <div class="inbox-sec">
				<div class="row">
					
					<div class="col-sm-12">
						<div class="inbox-lists">

                        <div id="Deatail">
                         
                                    <div class="inbox-action mainheading">
                                        <h4>
                                            <i class="fa fa-list"></i>Products List
                                        </h4>
                                        <span class="tools"><a href="javascript:;" class="icon-download-alt element" data-original-title="Download"
                                            data-toggle="tooltip" data-placement="top"></a><a href="javascript:;" class="icon-print element"
                                                data-original-title="Print" onclick="callPrint();" data-toggle="tooltip" data-placement="top"></a><a href="javascript:;" class="icon-chevron-down"></a>
                                            <!--<a href="javascript:;" class="icon-remove"></a>-->
                                        </span>
                                    </div>
                                     <div class="mesages-lists">
									
									<div class="slimScrollDiv" style="position: relative; overflow: hidden; width: 100%;">

                                        <div class="row">
								<div class="col-sm-12">
								<div class="table-d">
                                    <div class="table-responsive" id="Div6">
                                        <table class="table table-bordered table-hover" id="Table1">
                                            <thead>
                                                <tr style="background-color: #F0F0F0">
                                                    <th>#
                                                    </th>
                                                    
                                                    <th class="hidden-phone">Product
                                                    </th>
                                                    <th class="hidden-phone">MRP/DP
                                                    </th>
                                                    <th class="hidden-phone">Product Qty.
                                                    </th>
                                                    <th class="hidden-phone">Total Amount(<%= Session["A_CurrencySymbol"]%>)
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
                                         </div></div>
                                </div>
                                         </div>
                                   
                        </div>


                        </div>
                        </div>
                    </div>
                </div>


                            <div class="inbox-sec">
				<div class="row">
					
					<div class="col-sm-12">
						<div class="inbox-lists">


                        <div id="txtdismode">
                        
                                    <div class="inbox-action mainheading">
                                        <h4>
                                            <i class="fa fa-money"></i>Change Status</h4>
                                        <span class="tools"><a href="javascript:;" class="icon-chevron-down"></a></span>
                                    </div>
                                    <div id="errorDiv">
                                    </div>
                                    <div id="errorT" runat="server">
                                    </div>
                                    <div class="widget-body">
                                         <div class="mesages-lists">
										<div id="searchDir" class="stepsForm sf-theme-red">
                                        <div class="form-horizontal">
                                            <div class="span6">
                                                <div class="col-sm-4">
                                                    <div class="control-group">
                                                        <label class="control-label">Order Status</label>
                                                        <div class="controls">
                                                             <select class="span8" id="dlODstatus" tabindex="1" >
                                                                 <option  value="-1" > Select Status   </option>
                                                                 <option  value="1" > Confirm  </option>
                                                                <%-- <option  value="4" > On Hold  </option>
                                                                 <option  value="5" > Completed  </option>--%>
                                                                  <option value="2" > Reject  </option>
                                                                  <%--<option value="3" > Failed  </option>--%>
                                                               </select>
                                                            </div>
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
                                            </div>
                                            <br clear="all">
                                            <p align="center" id="progressbar">
                                            </p>
                                            <p align="center">
                                                <button class="btn btn-success" type="button" id="btSubmit" runat="server" onclick="return updatestatus();">
                                                    <i class="icon-ok icon-white"></i>Submit</button>
                                                <button class="btn btn-danger" onclick="javascript:cancel();">
                                                    <i class="icon-ban-circle icon-white"></i>Cancel</button>
                                                <button class="btn btn-danger" runat="server" type="reset" id="btn_reset" onclick="Reset();">
                                                    <i class="icon-remove icon-white"></i>Back</button>
                                            </p>
                                        </div>
                                            </div>
                                             </div>
                                    </div>
                              
                        </div>



                            </div>
                        </div>
                    </div>
                </div>


                            <div class="inbox-sec">
				<div class="row">
					
					<div class="col-sm-12">
						<div class="inbox-lists">


                        <!-- EVOUCHER LIST  -->
                        <div class="row-fluid" id="txtgrid">
                         
                                    <div class="inbox-action mainheading">
                                        <div class="row">
                                        <div class="col-sm-6">
                                        <h4>
                                            <i class="fa fa-list"></i> Pending Order List
                                        </h4>
                                            </div>
                                        <div class="col-sm-6">
                                        <span class="tools"><a href="javascript:;" onclick="tableToExcel('example', 'Pending Order List' , 'Pending Order List')"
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
									
								<div class="rowa">
								<div class="col-sm-12">
								<div class="table-d">
                                    <div class="table-responsive" id="printT">
                                        <table class="table table-bordered table-hover" id="example">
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
                                                    <th>Name
                                                    </th>
                                                    <th>Mobile No.
                                                    </th>
                                                    <th>City
                                                    </th>
                                                    <th>Confirmation Date
                                                    </th>
                                                    <th class="hidden-phone">Total Amount
                                                    </th>
                                                    <th class="hidden-phone">Total BV
                                                    </th>
                                                    <th class="hidden-phone">Payment Mode
                                                    </th>
                                                    <th class="hidden-phone">Refrence No.
                                                    </th>
                                                    <th class="hidden-phone">Bank Name
                                                    </th>
                                                    <th class="hidden-phone">Product Qty.
                                                    </th>
                                                    <th>Payment Status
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
                        </div></div>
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
                            <h4 id="myModalLabel2">Order Status</h4>
                        </div>
                        <div class="modal-body">
                            <h5>
                                <p align="center">
                                    Please confirm the first order first...!!
                                </p>
                            </h5>
                        </div>
                        <div class="modal-footer">
                            <button data-dismiss="modal" id="btnok" runat="server" class="btn btn-primary">
                                OK</button>
                            <button class="btn btn-danger" data-dismiss="modal" runat="server" type="button"
                                id="Button6">
                                <i class="icon-ban-circle icon-white"></i>Cancel</button>
                        </div>
                    </div>
                             </div>
                        </div>
                    <!-- END PAGE CONTAINER-->
                </div>
            </div> 

            </div>
            
    <style>
        .stepsForm .sf-radio label, .stepsForm .sf-check label {
    display: inline-block;
    font-weight: 500;
    margin-right: 18px !important;
    margin-bottom: 12px;
    line-height: 17px;
}
    </style>
</asp:Content>