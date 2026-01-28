<%@ Page Title="" Language="C#" MasterPageFile="~/BOM/newMaster.master" AutoEventWireup="true" CodeFile="PurchaseList.aspx.cs" Inherits="BOM_newPurchaseList" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server">
    
    <script type="text/javascript">
        var type_value = 0;
        var ADID = '<%= Session["MaxReg"] %>';
        jQuery(document).ready(function ()
        {
            var orderno = getUrlVars()["id"];
            if (orderno == undefined) {
                $('#progressdiv').html('<img src="../img/progress_loadings.GIF" />');
                setTimeout(function FilterListProductOrder() { getPendingdispatch(ADID, '', '', '', '0') }, 100);
                getYearMonth('0');
                getMonth('0');
            }
            else {
                getPending(orderno);
                $('#progressdiv').html('<img src="../img/progress_loadings.GIF" />');
                setTimeout(function FilterListProductOrder() { getPendingdispatch(ADID, orderno, '', '', '') }, 100);
                $('#txtlabelshow').removeClass().addClass("row-fluid");
            }

        });

        function confirmed() {
            var free_v = $("#<%= radioWithout.ClientID%>").val();
            type_value = free_v;

        }
        function Rejected() {
            var linkto = $("#<%= radioAll.ClientID%>").val();
            type_value = linkto;
        }
        function pending() {
            var linkto1 = $("#<%= radioAtleast.ClientID%>").val();
            type_value = linkto1;
        }
        function getPendingdispatch(loginid, orderno, DateTo, datefrom, ostatus) {
            $.ajax({
                type: "POST",
                url: "../BOM/Getdata_member.asmx/getProductOrderToday",
                data: "{loginid:'" + ADID + "',orderno:'" + orderno + "',status:'" + ostatus + "',datefrom:'" + datefrom + "' ,DateTo:'" + DateTo + "'}",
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
            $('#example').dataTable().fnDestroy();
            for (var iCount = 0; iCount < jsonData.length; iCount++) {
                var row = '<tr>';
                row += '<td>' + (iCount + 1) + '</td>';
                
                row += '<td class="hidden-phone"><a target="_blank" href="PrintProductInvoice.aspx?id=' + jsonData[iCount].mpoid + '&n=O" >' + jsonData[iCount].orderno + '</a></td>';
                row += '<td>' + jsonData[iCount].orderdate + '</td>';

                //row += '<td class="hidden-phone">' + jsonData[iCount].gp2 + '</td>';

                if (jsonData[iCount].gp1 == "1") {
                    row += '<td> <a target="_blank" href="PrintProductInvoice.aspx?id=' + jsonData[iCount].mpoid + '&n=I" > ' + jsonData[iCount].Invoice + '</a> </td>';
                    row += '<td>' + jsonData[iCount].Paydate + '</td>';
                }
                else {
                    row += '<td>N/A</td>';
                    row += '<td>N/A</td>';
                }
                row += '<td>' + jsonData[iCount].GBP + '</td>';
                row += '<td>' + jsonData[iCount].noofitems + ' </td>';

                row += '<td style="display:none;">' + jsonData[iCount].LRP + '</td>';

                //row += '<td>' + jsonData[iCount].states + ' </td>';
                row += '<td ><a <span class="badge ' + jsonData[iCount].Activeclass + '">' + jsonData[iCount].CashBack + '</span></a></td>';
                row += '</tr>';
                table += row;
            }
            $('#repMsg').html(table);
            $('#progressdiv').html("");
            $('#example').dataTable().val(table);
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
                        Susername.innerHTML = (jsonData[0].uid);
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

            function FilterListProductOrder() {
                var YearValue = '';
                var MonthValue = '';
                var Invoice = '';
                $('#progressdiv').html('<img src="../img/progress_loadings.GIF" />');
                setTimeout(function FilterListProductOrder() { getPendingdispatch(ADID, $("#ctl00_ContentPlaceHolder1_txtorderno").val(), $("#datepicker1").val(), $("#datepicker").val(), type_value) }, 100);
            }
            //_______________________________________________ Print _________________________________________

            function callPrint() {
                w = window.open("printwelcome.htm?name=Purchase  List", "", "location=0,status=1,scrollbars=1,width=1300,height=650");
                w.moveTo(0, 0);
            }
            function Reset() {
                window.location.assign("PurchaseList.aspx");
            }
    </script>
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
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">
    <div class="app-content content">
        <div class="content-wrapper">
            <div class="content-header row">
      <div class="content-header-left col-md-6 col-12 mb-2 breadcrumb-new">
                    <h3 class="content-header-title mb-0 d-inline-block">Purchase List </h3>
        <div class="row breadcrumbs-top d-inline-block">
          <div class="breadcrumb-wrapper col-12">
            <ol class="breadcrumb">
              <li class="breadcrumb-item"><a href="#"> Shopping</a> </li>
              <li class="breadcrumb-item active">Purchase List </li>
            </ol>
          </div>
        </div>
      </div>
    </div>



            <div class="content-header row"></div>
            <div class="content-body">
                <!-- eCommerce statistic -->
                <!-- Basic Horizontal Timeline -->
                <div class="row match-height">
                    <div class="col-xl-12 col-lg-12">
                        
                            <div class="card">
                                <div class="card-header">
                                    <h4 class="card-title" ><i class="ft-filter"></i> Filter</h4>
                                    <a class="heading-elements-toggle"><i class="la la-ellipsis-v font-medium-3"></i></a>
                                    <div class="heading-elements">
                                        <ul class="list-inline mb-0">
                                            <li><a data-action="collapse"><i class="ft-minus"></i></a></li>
                                            <li><a data-action="reload"><i class="ft-rotate-cw"></i></a></li>
                                            <li><a data-action="expand"><i class="ft-maximize"></i></a></li>
                                            <li><a data-action="close"><i class="ft-x"></i></a></li>
                                        </ul>
                                    </div>
                                </div>
                                <div class="row-fluid hidden" id="txtlabelshow">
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
                           


                            <div class="card-content collpase show">
                                <div class="card-body card-bodyother">
                                    <form class="form">
                                        <div class="form-body">
                                            <div class="row">

                                                <div class="col-sm-2">
                                                        <div class="form-group">
                                                            <input class="form-control" type="text" id="txtorderno" runat="server" placeholder="Order No." />
                                                        </div>
                                                    </div>
                                                <div class="col-sm-3">
                                                        <div class="form-group">
                                                            <input type="date" class="form-control" placeholder="Order Date From" id="datepicker" />
                                                        </div>
                                                    
                                                    </div>
                                                <div class="col-sm-3">    
                                                    <div class="form-group">
                                                            <input type="date" class="form-control" placeholder="Order Date To" id="datepicker1" />
                                                        </div>
                                                    
                                                    </div>
                                                <div class="col-sm-4">
									
                                                        <div class="form-group pt-1">


                                                            	<div class="d-inline-block custom-control custom-radio mr-1">
                                        		 <input runat="server" checked id="radioAtleast" type="radio" name="optionsRadios1"
                                                                                onclick="pending();" value="0" class="custom-control-input"/>
                                                <label class="custom-control-label" for="ctl00_ContentPlaceHolder1_radioAtleast">Pending</label>
                                            </div>


                                                            	<div class="d-inline-block custom-control custom-radio mr-1">
                                        		  <input runat="server" id="radioWithout" type="radio" name="optionsRadios1" onclick="confirmed();"
                                                                                value="1" class="custom-control-input"/>
                                                <label class="custom-control-label" for="ctl00_ContentPlaceHolder1_radioWithout">Confirmed</label>
                                            </div>
                                                            	<div class="d-inline-block custom-control custom-radio mr-1">
                                        		 <input runat="server" id="radioAll" type="radio" name="optionsRadios1" onclick="Rejected();"
                                                                                value="2" class="custom-control-input" />
                                                <label class="custom-control-label" for="ctl00_ContentPlaceHolder1_radioAll">Rejected</label>
                                            </div>


                                                           
                                                  
                                                        </div>
                                                 
                                                    </div>
                                                        <div class="col-sm-12 center">
                                                            <div id="progressdiv" class="span6">
                                                            </div>
                                                        </div>
                                                        
                                          
                                            </div>


                                        </div>

                                        <div class="form-actions center">
                                                            <button type="button" class="btn btn-success btn-min-width box-shadow-2 mr-1 mb-1" data-original-title="" title="" onclick="return FilterListProductOrder();">
                                                                <i class="la la-check"></i> Apply Filter</button>
                                                            <button type="button" class="btn btn-danger btn-min-width box-shadow-2 mr-1 mb-1" data-original-title="" title="" onclick="return Reset();" id="Button1" >
                                                                <i class="la la-refresh"></i> Reset</button>
                                                        </div>
                                </div>
                            </div>
                        </div>
                        </div>

                        <div class="col-md-12 order-md-1">
                            <div class="card">
                                <div class="card-head">
                                    <div class="card-header">
                                        <h4 class="card-title"><i class="ft-list"></i> Purchase list</h4>
                                        <a class="heading-elements-toggle"><i class="la la-ellipsis-v font-medium-3"></i></a>
                                        <div class="heading-elements">
                                            <ul class="list-inline mb-0">
                                                <li><a data-action="collapse"><i class="ft-minus"></i></a></li>
                                            <li><a data-action="reload"><i class="ft-rotate-cw"></i></a></li>
                                            <li><a data-action="expand"><i class="ft-maximize"></i></a></li>
                                            <li><a data-action="download" onclick="tableToExcel('example', 'Purchase list' , 'ALL LIST of Purchase list ');"><i class="ft-download-cloud"></i></a></li>
                                            <li><a data-action="printer" onclick="return callPrint();"><i class="ft-printer"></i></a></li>
                                            <li><a data-action="close"><i class="ft-x"></i></a></li>
                                            </ul>
                                        </div>
                                    </div>
                                </div>
                                <div class="card-content">
                                    <div class="card-body card-bodyother">
                                        <!-- Invoices List table -->
                                        <div class="table-responsive">
                                            <div class="widget-body" id="printT">
                                          <table class="table table-bordered table-hover" id="example" style="overflow-y: scroll;">
                                    <thead>
                                        <tr style="background-color: #F0F0F0">
                                            <th>
                                                #
                                            </th>
                                            <th>
                                                Order No.
                                            </th>
                                            <th>
                                                Order Date.
                                            </th>
                                            <%--<th>
                                                Product
                                            </th>--%>
                                            <th>
                                                INV No.
                                            </th>
                                            <th>
                                               Date
                                            </th>
                                            <th>
                                                Total Amount
                                            </th>
                                            <th>
                                                Qty.
                                            </th>
                                            <th style="display:none;">
                                                PV
                                            </th>
                                            <%--<th>
                                                Delivery Pin.
                                            </th>--%>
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
                                        <!--/ Invoices table -->
                                    </div>
                                </div>

                            </div>
                        </div>
                        <!--/ Basic Horizontal Timeline -->

           
                </div>
            </div>
        </div>
    </div>
    <!-- ////////////////////////////////////////////////////////////////////////////-->
</asp:Content>
<asp:Content ID="Content3" ContentPlaceHolderID="ContentPlaceHolder2" runat="Server">
    <script type="text/javascript">

        $(window).load(function () {
            $('.is-shown4').addClass('active');
            $('.nav-item').removeClass('active');
        });

    </script>
</asp:Content>

