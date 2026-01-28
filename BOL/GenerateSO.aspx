<%@ Page Title="" Language="C#" MasterPageFile="~/BOL/Locmaster.master" AutoEventWireup="true"
    CodeFile="GenerateSO.aspx.cs" Inherits="LOC_GenerateSO" %>

<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="cc1" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server">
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

        });
    </script>
    <script>
        $(function () {
            $("#ctl00_ContentPlaceHolder1_datepicker1").datepicker();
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
            vendor('0');
            bindWH('0', '2', '0');
       
            FilterListEvoucherf();
            // EvoucherCountDetails();

        });

        //_______________________________________________warehouse bind _________________________________________

        function vendor(s) {

            $.ajax({
                type: "POST",
                url: "getSellerData.asmx/GetVendor",
                //Pass the "Count" parameter, via JSON object.
                data: "{VID:'" + s + "'}",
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
            var table = '<option  value="" > --Vendor--</option>';
            var jsonData = msg.d;
            for (var iCount = 0; iCount < jsonData.length; iCount++) {
                table += '<option value=' + jsonData[iCount].storeid + ' >' + jsonData[iCount].Name + '</option>';
            }
            $('#warehousse').html(table);


        }

        //_____________________________________________Bind mss________________________________
        function bindWH(s, f, pid) {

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
            var table = '<option  value="" > --Warehouse--</option>';
            var jsonData = msg.d;
            for (var iCount = 0; iCount < jsonData.length; iCount++) {
                table += '<option value=' + jsonData[iCount].storeid + ' >' + jsonData[iCount].Name + '</option>';
            }
            $('#mss').html(table);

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



        //------------Transfer to MSS/DDS transfer Form ------------------
        function GotoMDSS() {
            window.location = "CreateSO.aspx";
            // window.location("CreateMDSSWI.aspx");
        }
        //----------------------------------------------------------------


        //_______________________________________________ Filter  _________________________________________

        function FilterListEvoucherf() {
            // var calender = $('#form-date-range').text();


            var warehouse = $('#warehousse').val();
            var mss = $('#mss').val();

            var dsp = 0;
            var calender = $('#ctl00_ContentPlaceHolder1_datepicker').val();
            var calender1 = $('#ctl00_ContentPlaceHolder1_datepicker1').val();
            var status = 0;
            var querytype = 'GettempPOList';
            $('#progressdiv').html('<img src="../img/progress_loading.GIF" />');
            GetInventory(warehouse, mss, dsp, status, calender, calender1, querytype);
            
        }
        function GetInventory(warehouse, mss, dsp, status, calender, calender1, querytype) {


            if (mss == null || mss == "") {
                mss = 0;
            }
            if (dsp == null || dsp == "") {
                dsp = 0;
            }
            if (warehouse == null || warehouse == "") {
                warehouse = 0;
            }


            $.ajax({

                type: "POST",
                url: "getSellerData.asmx/GetPOTODetails",
                data: "{WHID:'" + warehouse + "',MSS:'" + mss + "',BRID:'" + dsp + "',Status:'" + status + "', DateFrom:'" + calender + "', DateTO:'" + calender1 + "',Querytype:'" + querytype + "'}",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: BindListInventory1,
                error: function (xhr, status, error) {

                }

            });
        }
        function BindListInventory1(msg) {

            //            var calender = $('#ctl00_ContentPlaceHolder1_datepicker').val();
            //            var calender1 = $('#ctl00_ContentPlaceHolder1_datepicker1').val();
            //            var parm = document.getElementById("sel1");
            //            var statename = parm.options[parm.selectedIndex].text;

            var table = '';
            var jsonData = msg.d;
            $('#example').dataTable().fnDestroy();
            for (var iCount = 0; iCount < jsonData.length; iCount++) {
                var row = '<tr>';

                row += '<td>' + (iCount + 1) + '</td>';
                row += '<td>' + jsonData[iCount].Pcode + '</td>';
                row += '<td>' + ConvertDateFormat(jsonData[iCount].Orderdate) + '</td>';

                row += '<td class="hidden-phone" >' + jsonData[iCount].CommodityName + '</td>';
                row += '<td  class="hidden-phone">' + jsonData[iCount].UnitName + '</td>';
                row += '<td class="hidden-phone" >' + jsonData[iCount].Remark + '</td>';
                row += '<td class="hidden-phone" >' + jsonData[iCount].QTY + '</td>';
                row += '<td class="hidden-phone" >' + jsonData[iCount].FromName + '</td>';
              //  row += '<td class="hidden-phone" ><a target="_black" href="getInvoice.aspx?id=' + jsonData[iCount].TOName + '"  style="text-decoration:none;">GetInvoive</a></td>';
                row += '<td  class="hidden-phone" ><a target="_black" href="SODetails.aspx?id=' + jsonData[iCount].PID + '"  style="text-decoration:none;">Details</a></td>';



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
            w = window.open("printwelcome.htm?name=SO List", "", "location=0,status=1,scrollbars=1,width=1000,height=650");
            w.moveTo(0, 0);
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
                    <!-- BEGIN THEME CUSTOMIZER
                   <div id="theme-change" class="hidden-phone">
                       <i class="icon-cogs"></i>
                        <span class="settings">
                            <span class="text">Theme:</span>
                            <span class="colors">
                                <span class="color-default" data-style="default"></span>
                                <span class="color-gray" data-style="gray"></span>
                                <span class="color-purple" data-style="purple"></span>
                                <span class="color-navy-blue" data-style="navy-blue"></span>
                            </span>
                        </span>
                   </div>-->
                    <!-- END THEME CUSTOMIZER-->
                    <h3 class="page-title">
                        Logistics <small>Receive PO</small>
                    </h3>
                    <ul class="breadcrumb">
                        <li><a href="Default.aspx"><i class="icon-home"></i></a><span class="divider">&nbsp;</span></li>
                        <li><a href="#">Logistics</a> <span class="divider">&nbsp;</span></li>
                        <li><a href="GeneratedBF.aspx">Receive PO</a><span class="divider-last">&nbsp;</span></li>
                    </ul>
                </div>
            </div>
            <!-- END PAGE HEADER-->
            <!-- BEGIN PAGE CONTENT-->
            <!-- BEGIN FORM-->
            <%-- <form action="#"   class="form-horizontal">--%>
            <div class="form-horizontal">
                <!-- EVOUCHER DETAILS -->
                <div class="row-fluid">
                    <div class="span12">
                        <div class="widget">
                            <div class="widget-title">
                                <h4>
                                    <i class="icon-credit-card"></i>Logistics List</h4>
                                <span class="tools"><a href="javascript:;" class="icon-chevron-down"></a></span>
                            </div>
                            <div id="errorDiv">
                            </div>
                             <div class="widget-body" style="padding-bottom: 0px;">
                                <div class="span6">
                                    <div class="control-group">
                                        <div class="form-group span4 " style="margin-bottom: 5px;">
                                            <select data-placeholder=" --Vendor-- " class="span12" tabindex="-1" id="warehousse">
                                            </select>
                                        </div>
                                        <div class="form-group span4" style="margin-bottom: 5px;">
                                            <select data-placeholder="  --Warehouse-- " class="span12" tabindex="-1" id="mss">
                                            </select>
                                        </div>
                                       
                                    </div>
                                </div>
                                <div class="span6" style="margin-left: -134px;">
                                    <div class="control-group">
                                        <label class="control-label span3">
                                            Select Date
                                        </label>
                                        <div class="form-group span4 " style="margin-bottom: 5px;">
                                            <input type="text" class="form-control m-bot15 span11" placeholder="Date From" id="datepicker"
                                                runat="server" />
                                        </div>
                                        <div class="form-group span4" style="margin-bottom: 5px;">
                                            <input type="text" class="form-control m-bot15 span11" runat="server" placeholder="Date To"
                                                id="datepicker1" />
                                        </div>
                                    </div>
                                </div>
                                <div class="control-group">
                                    <div class="controls right">
                                        <button type="button" id="btnlistvoucher" onclick="return FilterListEvoucherf();"
                                            class="btn btn-success">
                                            <i class="icon-list"></i>Search</button>
                                             <div id="progressdiv" class="span6">
                                    </div>
                                    </div>
                                   
                                </div>
                                <div class="clearfix">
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
            <div class="row-fluid">
                <div class="span12">
                    <div class="widget">
                        <div class="widget-title">
                            <h4>
                                SO List&nbsp;&nbsp;&nbsp; <button type="button" id="Button1" onclick="return GotoMDSS();" class="btn btn-success">
                                                <i class="icon-list"></i>Create New</button>
                            </h4>
                            <span class="tools"><a href="javascript:;" class="icon-download-alt element" data-original-title="Download"
                                data-toggle="tooltip" data-placement="top"></a><a href="javascript:;" class="icon-print element"
                                    data-original-title="Print" onclick="callPrint();" data-toggle="tooltip" data-placement="top">
                                </a><a href="javascript:;" class="icon-chevron-down"></a>
                                <!--<a href="javascript:;" class="icon-remove"></a>-->
                            </span>
                        </div>
                        <div class="widget-body" id="printT">
                            <table class="table table-bordered table-hover" id="example">
                                <thead>
                                    <tr style="background-color: #F0F0F0">
                                        <th style="width: 2%">
                                            #
                                        </th>
                                        <th style="width: 8%">
                                            SO No.
                                        </th>
                                        <th style="width: 20%">
                                            SO Date
                                        </th>
                                        <th style="width: 18%">
                                            From
                                        </th>
                                        <th class="hidden-phone" style="width: 10%">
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
                                        </th>--%>
                                        <th class="hidden-phone" style="width: 8%">
                                            Details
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
   <script src="js/excanvas.js"></script>
   <script src="js/respond.js"></script>
   <![endif]-->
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
    <!-- END JAVASCRIPTS -->
    </div> </label> </label> </label>
</asp:Content>
