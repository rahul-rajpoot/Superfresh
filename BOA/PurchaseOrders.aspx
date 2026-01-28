<%@ Page Title="" Language="C#" MasterPageFile="~/BOA/AdminMaster.master" AutoEventWireup="true" CodeFile="PurchaseOrders.aspx.cs" Inherits="BOA_PurchaseOrders" %>
<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="cc1" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
        <!-- PAGE SPECIFIC SCRIPTS -->
    <link rel="stylesheet" type="text/css" href="../assets/gritter/css/jquery.gritter.css" />
    <link rel="stylesheet" type="text/css" href="../assets/uniform/css/uniform.default.css" />
    <link rel="stylesheet" type="text/css" href="../assets/chosen-bootstrap/chosen/chosen.css" />
    <link rel="stylesheet" type="text/css" href="../assets/bootstrap-daterangepicker/daterangepicker.css" />
    <link rel="stylesheet" type="text/css" href="../assets/bootstrap-datepicker/css/datepicker.css" />
    <link rel="stylesheet" href="../assets/data-tables/DT_bootstrap.css" />
    <!--- PAGE SPECIFIC SCRIPTS ENDS -->
    <%--    <script src="../Controler%20JS/list_voucher.aspx.js" type="text/javascript"></script>--%>
    <script>
        $(function () {
            $("#ctl00_ContentPlaceHolder1_datepicker").datepicker();
            $("#ctl00_ContentPlaceHolder1_datepicker1").datepicker();
            $("#ctl00_ContentPlaceHolder1_datepicker2").datepicker();
        });
    </script>
    <style type="text/css">
        .completionList
        {
            border: solid 1px Gray;
            margin: 0px;
            padding: 3px;
            height: 120px;
            overflow: auto;
            font-size: 10px;
            background-color: #FFFFFF;
        }
        
        .listItem
        {
            color: #191919;
        }
        
        .itemHighlighted
        {
            background-color: #ADD6FF;
        }
        
        
        label
        {
            display: inline-block;
            margin-bottom: 5px;
            padding: 0 10px 10px 10px;
        }
    </style>
    <script>


        //________________________________________________Document Ready _________________________________


        jQuery(document).ready(function () {
            warehouse('0', '2', '0');
            bindmss('0', '3', '0');
            binddsp('0', '1', '0');
            bindVendor();
            FilterListEvoucherf('0');
            // EvoucherCountDetails();

        });


        function bindVendor() {
            $.ajax({
                type: "POST",
                url: "getSellerData.asmx/GetVendor",
                //Pass the "Count" parameter, via JSON object.
                data: "{VID:'0'}",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: BuildVendorTable,
                error: function (xhr, status, error) {

                }

            });
        }
        function BuildVendorTable(msg) {
            var JoinCtr = 0;
            var RechargeCtr = 0;
            var table = '<option  value="" >--Vendor--</option>';
            var jsonData = msg.d;
            for (var iCount = 0; iCount < jsonData.length; iCount++) {
                table += '<option value=' + jsonData[iCount].storeid + ' >' + jsonData[iCount].Name + '</option>';
            }
            $('#vendor').html(table);


        }

        //_______________________________________________warehouse bind _________________________________________

        function warehouse(s, f, pid) {

            $.ajax({
                type: "POST",
                url: "getSellerData.asmx/GetStoreListP",
                //Pass the "Count" parameter, via JSON object.
                data: "{BRID:'" + s + "',Franchisee:'" + f + "',pid:'" + pid + "'}",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: BuildTable,
                error: function (xhr, status, error) {
                }
            });
        }
        function BuildTable(msg) {
            var JoinCtr = 0;
            var RechargeCtr = 0;
            var table = '<option  value="" > --Warehouse--</option>';
            var jsonData = msg.d;
            for (var iCount = 0; iCount < jsonData.length; iCount++) {
                table += '<option value=' + jsonData[iCount].storeid + ' >' + jsonData[iCount].Name + '</option>';
            }
            $('#warehousse').html(table);


        }

        //_____________________________________________Bind mss________________________________
        function bindmss(s, f, pid) {

            $.ajax({
                type: "POST",
                url: "getSellerData.asmx/GetStoreListP",
                //Pass the "Count" parameter, via JSON object.
                data: "{BRID:'" + s + "',Franchisee:'" + f + "',pid:'" + pid + "'}",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: BuildTable1,
                error: function (xhr, status, error) {

                }

            });
        }
        function BuildTable1(msg) {
            var JoinCtr = 0;
            var RechargeCtr = 0;
            var table = '<option  value="">--MSS--</option>';
            var jsonData = msg.d;
            for (var iCount = 0; iCount < jsonData.length; iCount++) {
                table += '<option value=' + jsonData[iCount].storeid + ' >' + jsonData[iCount].Name + '</option>';
            }
            $('#mss').html(table);

        }
        //_____________________________________________Bind dss________________________________
        function Ddl_MSP_SelectedIndexChanged(event) {
            if (event == 0) {

                binddsp('0', '1', '0');
            }
            else {

                binddsp('0', '1', event);
                warehouse('0', '4', event);
            }


        }
        function Ddl_DSP_SelectedIndexChanged(event) {
            if (event == 0) {

                
            }
            else {

               
                warehouse('0', '4', event);
            }


        }

        function binddsp(s, f, pid) {

            $.ajax({
                type: "POST",
                url: "getSellerData.asmx/GetStoreListP",
                //Pass the "Count" parameter, via JSON object.
                data: "{BRID:'" + s + "',Franchisee:'" + f + "',pid:'" + pid + "'}",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: BuildTable2,
                error: function (xhr, status, error) {

                }

            });
        }
        function BuildTable2(msg) {
            //var JoinCtr = 0;
            //var RechargeCtr = 0;
            var table = '<option  value="" > --DSP--</option>';
            var jsonData = msg.d;
            for (var iCount = 0; iCount < jsonData.length; iCount++) {
                table += '<option value=' + jsonData[iCount].storeid + ' >' + jsonData[iCount].Name + '</option>';
            }
            $('#dsp').html(table);


        }


        function ConvertDateFormat(dateFromTo) {
            var dateString = dateFromTo.substr(6);
            var currentTime = new Date(parseInt(dateString));
            var month = currentTime.getMonth() + 1;
            var day = currentTime.getDate();
            var year = currentTime.getFullYear();
            var date = day + "/" + month + "/" + year;
            return date;
        }





        //_______________________________________________ Filter  _________________________________________

        function FilterListEvoucherf(a) {
            // var calender = $('#form-date-range').text();
            var warehouse = $('#warehousse').val();
            var mss = $('#mss').val();
            var vendor = $('#vendor').val();
            var dsp = $('#dsp').val();
            
            if (a === 1) {
                var calender = $('#ctl00_ContentPlaceHolder1_datepicker').val();
                var calender1 = $('#ctl00_ContentPlaceHolder1_datepicker1').val();
                var calender2 = $('#ctl00_ContentPlaceHolder1_datepicker2').val();
            }
            else {
                var calender = '';
                var calender1 = '';
                var calender2 = '';
            }
            var vInvoice = $('<%=txtInvNo.ClientID%>').val();
            var status = 0;
            var querytype = 'GettempPOList';
            $('#progressdiv').html('<img src="../img/progress_loading.GIF" />');
            GetInventory(warehouse, mss, dsp, status, calender, calender1, querytype, vendor, vInvoice, calender2);
        }
        function GetInventory(warehouse, mss, dsp, status, calender, calender1, querytype, vendor, vInvoice, calender2) {
            

            if (mss == null || mss == "") {
                mss = 0;
            }
            if (dsp == null || dsp == "") {
                dsp = 0;
            }
            if (warehouse == null || warehouse == "") {
                warehouse = 0;
            }
            if (vendor == null || vendor == "") {
                vendor = 0;
            }
            if (status == null || status == "") {
                status = 0;
            }
            if (calender2 === 'undefined')
                calender2 = '';
            //alert(warehouse); alert(mss); alert(dsp); alert(status); alert(vendor); alert(calender2);
            
            $.ajax({

                type: "POST",
                url: "getSellerData.asmx/GetPOTODetails",
                data: "{WHID:'" + warehouse + "',MSS:'" + mss + "',BRID:'" + dsp + "',Status:'" + status + "', DateFrom:'" + calender + "', DateTO:'" + calender1 + "',Querytype:'" + querytype + "',VID:'" + vendor + "', vInvoiceNo:'" + vInvoice +"', vInvoiceDate:'"+calender2+"'}",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: BindListInventory1,
                error: function (xhr, status, error) {

                }

            });
        }
        function BindListInventory1(msg) {

            var table = '';
            var jsonData = msg.d;
            $('#example').dataTable().fnDestroy();
            for (var iCount = 0; iCount < jsonData.length; iCount++) {
                
                var row = '<tr>';

                row += '<td>' + (iCount + 1) + '</td>';
                row += '<td>' + jsonData[iCount].Pcode + '</td>';
                row += '<td>' + ConvertDateFormat(jsonData[iCount].Orderdate) + '</td>';
                row += '<td>' + jsonData[iCount].VendorIVN + '</td>';
                row += '<td>' + ConvertDateFormat(jsonData[iCount].VendorIVNDate) + '</td>';
                row += '<td class="hidden-phone" >' + jsonData[iCount].CommodityName + '</td>';
                row += '<td  class="hidden-phone">' + jsonData[iCount].UnitName + '</td>';
                row += '<td class="hidden-phone" >' + jsonData[iCount].Remark + '</td>';
                row += '<td class="hidden-phone" >' + jsonData[iCount].QTY + '</td>';
                row += '<td class="hidden-phone" >' + jsonData[iCount].FromName + '</td>';            
                row += '</tr>';
                table += row;
            }

            $('#repMsg').html(table);

            $('#example').dataTable().val(table);
            $('#progressdiv').html("");
            $('#progressicon_text').html("");
        }

        //_______________________________________________ Print _________________________________________


        function callPrint() {
            w = window.open("printwelcome.htm?name=PO List", "", "location=0,status=1,scrollbars=1,width=1000,height=650");
            w.moveTo(0, 0);
        }
 
    </script>

</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <asp:ScriptManager ID="ScriptManager1" runat="server"></asp:ScriptManager>
    <div class="main-content">
        <div class="breadcrumbs">
            <ul>
                <li><a href="Default.aspx" title="">Home</a></li>
                <li><a href="#" title="">Product Manager</a></li>
                <li><a href="#" title="">Manage Vendor Orders</a></li>
            </ul>
        </div>
        <div class="heading-sec">
            <div class="row">
                <div class="col-md-4 column">
                    <div class="heading-profile">
                        <h2>Vendor Order List</h2>
                        <span>Manage your Supplier Orders</span>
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

        <%-- <form action="#"   class="form-horizontal">--%>
        <div class="form-horizontal">
                
        <!-- EVOUCHER DETAILS -->
        <div class="row">
            <div class="col-md-12">
                <div class="widget">
                    <div class="widget-title">
                        <h4>
                            <i class="icon-credit-card"></i>Filter</h4>
                        <span class="tools"><a href="javascript:;" class="icon-chevron-down"></a></span>
                    </div>
                    <div id="errorDiv">
                    </div>
                    <div class="widget-body" style="padding-bottom: 0px;">
                        <div class="col-md-6">
                            <div class="control-group">
                                       
                                <div class="form-group col-md-4 hidden" style="margin-bottom: 5px;">
                                    <select data-placeholder="  --MSS-- " class="col-md-12" tabindex="-1" id="mss" onchange="Ddl_MSP_SelectedIndexChanged(this.value);">
                                    </select>
                                </div>
                                <div class="form-group col-md-4 hidden" style="margin-bottom: 5px;">
                                    <select data-placeholder=" --DSP-- " class="col-md-12" tabindex="-1" id="dsp"  onchange="Ddl_DSP_SelectedIndexChanged(this.value);">
                                    </select>
                                </div>
                                    <div class="form-group col-md-6 " style="margin-bottom: 5px;">
                                    <select data-placeholder=" --Warehouse-- " class="form-control" tabindex="-1" id="warehousse">
                                    </select>
                                </div>
                                <div class="form-group col-md-6 " style="margin-bottom: 5px;">
                                    <select data-placeholder=" --Vendor-- " class="form-control" tabindex="-1" id="vendor">
                                    </select>
                                </div>
                            </div>
                        </div>
                        <div class="col-md-6">
                            <div class="control-group">
                                <label class="control-label col-md-4">
                                    Select PO Date
                                </label>
                                <div class="form-group col-md-4 " style="margin-bottom: 5px;">
                                    <input type="text" class="form-control m-bot15 span11" placeholder="Date From" id="datepicker"
                                        runat="server" />
                                </div>
                                <div class="form-group col-md-4" style="margin-bottom: 5px;">
                                    <input type="text" class="form-control m-bot15 span11" runat="server" placeholder="Date To"
                                        id="datepicker1" />
                                </div>
                            </div>
                        </div>
                        <div class="clearfix">
                        </div>
                    </div>
                    <div class="widget-body">
                        <div class="col-md-6">
                            <div class="control-group ">
                                <label class="control-label span5">
                                    Vendor Invoice No</label>
                                <div class="controls input-icon">
                                    <asp:TextBox ID="txtInvNo" runat="server" placeholder="Vendor Invoice No" class="form-control m-bot15 span11"></asp:TextBox>                                            
                                </div>
                            </div>
                        </div>
                        <div class="col-md-6">
                            <div class="control-group">
                                <label class="control-label">
                                    Vendor Invoice Date</label>
                                <div class="form-group">
                                    <input type="text" class="form-control m-bot15 span11" id="datepicker2" runat="server" />
                                </div>
                            </div>
                        </div>
                    </div>
                    <div class="widget-body">
                        <div class="col-md-4" align="right"  style="padding-bottom:20px; margin-top:20px;">
                            <div class="control-group">
                                <div class="controls right">
                                    <button type="button" id="btnlistvoucher" onclick="return FilterListEvoucherf('1');"
                                        class="btn btn-success">
                                        <i class="icon-list"></i>Search</button>
                                </div>
                            </div>
                        </div>
                        <div id="progressdiv" class="col-md-6">
                        </div>
                    </div>

                    <br clear="all">
                </div>
            </div>
        </div>
        <!-- END EVOUCHER DETAILS -->
    </div>
        <!-- END FORM-->
        <!-- EVOUCHER LIST  -->
        <div class="row">
        <div class="col-md-12">
            <div class="widget">
                <div class="widget-title">
                    <div class="col-md-6">
                        <h4>
                            Vendor Order List
                        </h4>
                    </div>
                    <div class="col-md-6 text-right">
                        <span class="tools"><a href="javascript:;" class="fa fa-download element" data-original-title="Download"
                            data-toggle="tooltip" data-placement="top"></a>
                            <a href="javascript:;" class="fa fa-print element"
                                data-original-title="Print" onclick="callPrint();" data-toggle="tooltip" data-placement="top">
                            </a><a href="javascript:;" class="icon-chevron-down"></a>
                            <!--<a href="javascript:;" class="icon-remove"></a>-->
                        </span>
                    </div>
                </div>
                <div class="widget-body" id="printT">
                    <table class="table table-bordered table-hover" id="example">
                        <thead>
                            <tr style="background-color: #F0F0F0">
                                <th style="width: 2%">
                                    #
                                </th>
                                <th style="width: 8%">
                                    PO No.
                                </th>
                                <th style="width: 8%">
                                    PO Date
                                </th>
                                <th style="width: 8%">
                                    Invoice No.
                                </th>
                                <th style="width: 8%">
                                    Invoice Date
                                </th>
                                <th style="width: 18%">
                                    From
                                </th>
                                <th class="hidden-phone" style="width: 20%">
                                    To
                                </th>
                                <th class="hidden-phone" style="width: 10%">
                                    No. of Items
                                </th>
                                <th class="hidden-phone" style="width: 8%">
                                    No. of Qty.
                                </th>
                                <th class="hidden-phone" style="width: 8%">
                                    Status
                                </th>
                                <%--<th class="hidden-phone" style="width: 8%">
                                    Invoice No.
                                </th>
                                <th class="hidden-phone" style="width: 8%">
                                    Details
                                </th>--%>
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
    
    <script type="text/javascript" src="../assets/chosen-bootstrap/chosen/chosen.jquery.min.js"></script>
    <script type="text/javascript" src="../assets/uniform/jquery.uniform.min.js"></script>
    <script type="text/javascript" src="../assets/data-tables/jquery.dataTables.js"></script>
    <script type="text/javascript" src="../assets/data-tables/DT_bootstrap.js"></script>
    <script type="text/javascript" src="../assets/bootstrap-datepicker/js/bootstrap-datepicker.js"></script>
    <script type="text/javascript" src="../assets/bootstrap-daterangepicker/date.js"></script>
    <script type="text/javascript" src="../assets/bootstrap-daterangepicker/daterangepicker.js"></script>
    <script src="../js/scripts.js"></script>
    <script type="text/javascript" src="../assets/chosen-bootstrap/chosen/chosen.jquery.min.js"></script>
    <script type="text/javascript" src="../assets/uniform/jquery.uniform.min.js"></script>
    <script type="text/javascript" src="../assets/data-tables/jquery.dataTables.js"></script>
    <script src="../js/scripts.js"></script>
</asp:Content>

