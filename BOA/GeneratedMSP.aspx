<%@ Page Title="" Language="C#" MasterPageFile="~/BOA/adminDynamic.master" AutoEventWireup="true"
    CodeFile="GeneratedMSP.aspx.cs" Inherits="BOA_GeneratedMSP" %>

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
            warehouse('0', '4', '0');
            bindmss('0', '3', '0');
            binddsp('0', '1', '0');
            FilterListEvoucherf();
            // EvoucherCountDetails();

        });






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
            var table = '<option  value="" > --MSP--</option>';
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
            var table = '<option  value="" > --MSS--</option>';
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

        function FilterListEvoucherf() {
            // var calender = $('#form-date-range').text();


            var warehouse = $('#warehousse').val();
            var mss = $('#mss').val();

            var dsp = $('#dsp').val();
            var calender = $('#ctl00_ContentPlaceHolder1_datepicker').val();
            var calender1 = $('#ctl00_ContentPlaceHolder1_datepicker1').val();
            var status = 0;
            var querytype = 'GettempMSPPOList';
            $('#progressdiv').html('<img src="../img/progress_loading.GIF" />');
            GetInventory(warehouse, mss, dsp, status, calender, calender1, querytype);
            //GetInventory(1, 1, 1, 0, '12/11/2015', '15/11/2015', 'GettempPOList');
            // setTimeout(function FilterListEvoucher() {  }, 100);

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
                row += '<td class="hidden-phone" ><a target="_black" href="getInvoice.aspx?id=' + jsonData[iCount].TOName + '"  style="text-decoration:none;">GetInvoive</a></td>';
                row += '<td  class="hidden-phone" ><a target="_black" href="GeneratetotoBdetails.aspx?id=' + jsonData[iCount].PID + '"  style="text-decoration:none;">Details</a></td>';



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
            w = window.open("printwelcome.htm?name=TO List", "", "location=0,status=1,scrollbars=1,width=1000,height=650");
            w.moveTo(0, 0);
        }
 
    </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">
    <asp:ScriptManager ID="ScriptManager1" runat="server">
    </asp:ScriptManager>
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
                        Logistics <small>MSP Transfer</small>
                    </h3>
                    <ul class="breadcrumb">
                        <li><a href="Default.aspx"><i class="icon-home"></i></a><span class="divider">&nbsp;</span></li>
                        <li><a href="#">Logistics</a> <span class="divider">&nbsp;</span></li>
                        <li><a href="GeneratedBF.aspx">MSP Transfer</a><span class="divider-last">&nbsp;</span></li>
                        <li class="pull-right search-wrap">
                            <form class="hidden-phone" action="MemberSearch.aspx" method="get">
                            <div class="search-input-area">
                                <input id="Quick_member_Serch" class="search-query" type="text" placeholder="Quick Member Search">
                                <i class="icon-search" id="btn_QuickMemberSearch"></i>
                            </div>
                            </form>
                        </li>
                    </ul>
                </div>
            </div>
            <!-- END PAGE HEADER-->
            <!-- BEGIN PAGE CONTENT-->
            <!-- BEGIN FORM-->
            <%-- <form action="#"   class="form-horizontal">--%>
            <div class="form-horizontal">
                <%--  <div class="row-fluid">
                    <div class="span12">
                        <div class="widget">
                            <div class="widget-title">
                                <div class="span4 widget-title">
                                    <h4 align="center">
                                        <i class="icon-random"></i>Total No. of Pending Order :
                                        <asp:Label ID="lbl_totalevoucher" runat="server" Text=""></asp:Label>
                                    </h4>
                                </div>
                                <div class="span4 widget-title">
                                    <h4>
                                        <i class=" icon-tint"></i>Total No. of Sold :
                                        <asp:Label ID="lbl_soldevoucher" runat="server" Text=""></asp:Label>
                                    </h4>
                                </div>
                                <div class="span4 widget-title">
                                    <h4>
                                        <i class="icon-ok-circle"></i>Available Stock :
                                        <asp:Label ID="lbl_freeevoucher" runat="server" Text=""></asp:Label>
                                    </h4>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>--%>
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
                                       
                                        <div class="form-group span4" style="margin-bottom: 5px;">
                                            <select data-placeholder="  --MSS-- " class="span12" tabindex="-1" id="mss" onchange="Ddl_MSP_SelectedIndexChanged(this.value);">
                                            </select>
                                        </div>
                                        <div class="form-group span4" style="margin-bottom: 5px;">
                                            <select data-placeholder=" --DSP-- " class="span12" tabindex="-1" id="dsp"  onchange="Ddl_DSP_SelectedIndexChanged(this.value);">
                                            </select>
                                        </div>
                                         <div class="form-group span4 " style="margin-bottom: 5px;">
                                            <select data-placeholder=" --MSP-- " class="span12" tabindex="-1" id="warehousse">
                                            </select>
                                        </div>
                                    </div>
                                </div>
                                <div class="span6">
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
                                <div class="clearfix">
                                </div>
                            </div>
                            <%--<div class="widget-body" style="display: none">
                                <div class="span4">
                                    <div class="control-group ">
                                        <label class="control-label span5">
                                            Product Name</label>
                                        <div class="controls input-icon">
                                            <asp:TextBox ID="txtproductname" runat="server" placeholder="Type Product Name" Width="320px"></asp:TextBox>
                                            <cc1:AutoCompleteExtender ID="AutoCompleteExtender6" runat="server" TargetControlID="txtproductname"
                                                MinimumPrefixLength="1" EnableCaching="true" CompletionSetCount="1" CompletionInterval="1000"
                                                ServiceMethod="GetPname" CompletionListCssClass="completionList" CompletionListHighlightedItemCssClass="itemHighlighted"
                                                CompletionListItemCssClass="listItem">
                                            </cc1:AutoCompleteExtender>
                                            <input visible="false" type="text" id="txtUserName" placeholder="Type Product Name"
                                                class="span8" onkeyup="return GetMemberWise();" runat="server" />
                                            <span id="span_id_fname" class="input-warning "><i id="progressicon_text"></i></span>
                                        </div>
                                    </div>
                                </div>
                                <div class="span6 hidden">
                                    <div class="control-group">
                                        <label class="control-label">
                                            e-Pin Type</label>
                                        <div class="controls">
                                            <label class="radio">
                                                <div class="radio" id="Div1">
                                                    <span class="checked">
                                                        <input onclick="Free();" runat="server" id="Radio_free" type="radio" name="optionsRadios1"
                                                            value="Free" style="opacity: 0;"></span></div>
                                                Available
                                            </label>
                                            <label class="radio">
                                                <div class="radio" id="Div2">
                                                    <span class="checked">
                                                        <input onclick="Sold();" runat="server" id="Radio_sold" type="radio" name="optionsRadios1"
                                                            value="Sold" style="opacity: 0;"></span></div>
                                                Alloted
                                            </label>
                                            <label class="radio">
                                                <div class="radio" id="Div3">
                                                    <span class="checked">
                                                        <input runat="server" onclick="SoldBNJ();" id="Radio_soldbnj" type="radio" name="optionsRadios1"
                                                            checked="" value="SoldButNotJoin" style="opacity: 0;"></span></div>
                                                Alloted But Not Registered
                                            </label>
                                        </div>
                                    </div>
                                </div>
                            </div>--%>
                            <div class="widget-body">
                                <div class="span4" align="right">
                                    <div class="control-group">
                                        <div class="controls right">
                                            <button type="button" id="btnlistvoucher" onclick="return FilterListEvoucherf();"
                                                class="btn btn-success">
                                                <i class="icon-list"></i>Search</button>
                                        </div>
                                    </div>
                                </div>
                                <div id="progressdiv" class="span6">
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
                                Inventory Details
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
                                            TO No.
                                        </th>
                                        <th style="width: 20%">
                                            TO Date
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
                                        <th class="hidden-phone" style="width: 8%">
                                            Invoice No.
                                        </th>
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
