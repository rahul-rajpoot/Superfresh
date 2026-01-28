<%@ Page Title="" Language="C#" MasterPageFile="~/BOL/Locmaster.master" AutoEventWireup="true"
    CodeFile="InventoryReport.aspx.cs" Inherits="BOA_InventoryReport" %>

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

        var type_value = "SoldButNotJoin";
        //________________________________________________Document Ready _________________________________


        jQuery(document).ready(function () {
            var sepinid = GetParameterValues('id');

            function GetParameterValues(param) {
                var url = window.location.href.slice(window.location.href.indexOf('?') + 1).split('&');
                for (var i = 0; i < url.length; i++) {
                    var urlparam = url[i].split('=');
                    if (urlparam[0] == param) {
                        return urlparam[1];
                    }
                }
            }
            //            if (sepinid == undefined) {
            //                GetEVoucher('');
            //            }
            //            else {

            //                GetEVoucherbysepinid(sepinid);

            //            }

            EvoucherCountDetails();
            getKit('0');
        });

        //________________________________________________Evoucher Cout Details _________________________________


        function EvoucherCountDetails() {
            $.ajax({
                type: "POST",
                url: "getSellerData.asmx/InventoryProduct",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: BuildLabel,
                error: function (xhr, status, error) {

                }

            });
        }
        function BuildLabel(msg) {
            $('#<%= lbl_totalevoucher.ClientID%>').html(msg.d.Free);
            $('#<%= lbl_freeevoucher.ClientID%>').html(msg.d.TotalGenerated);
            $('#<%= lbl_soldevoucher.ClientID%>').html(msg.d.Sold);
        }


        //______________________________________________Evoucher Type Select______________________________

        function Free() {
            var free_v = $("#<%= Radio_free.ClientID%>").val();
            type_value = free_v;
            var kid = $('#sel1').val();
            $('#progressdiv').html('<img src="../img/progress_loading.GIF" />');
            setTimeout(function FilterListEvoucher() { GetEVoucher('') }, 100);
        }
        function SoldBNJ() {
            var solbnj_v = $("#<%= Radio_soldbnj.ClientID%>").val();
            type_value = solbnj_v;
            var kid = $('#sel1').val();
            GetEVoucher('');
            $('#progressdiv').html('<img src="../img/progress_loading.GIF" />');
            setTimeout(function FilterListEvoucher() { GetEVoucher('') }, 100);
        }
        function Sold() {
            var sold_v = $("#<%= Radio_sold.ClientID%>").val();
            type_value = sold_v;
            var kid = $('#sel1').val();
            GetEVoucher('');
            $('#progressdiv').html('<img src="../img/progress_loading.GIF" />');
            setTimeout(function FilterListEvoucher() { GetEVoucher('') }, 100);
        }

        //_______________________________________________Kit Bind _________________________________________

        function getKit(s) {
            $.ajax({
                type: "POST",
                url: "getSellerData.asmx/GetStorePoint",
                //Pass the "Count" parameter, via JSON object.
                data: "{BRID:'" + s + "'}",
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
            var table = '<option  value="" > Select Store-Point </option>';
            var jsonData = msg.d;
            for (var iCount = 0; iCount < jsonData.length; iCount++) {
                table += '<option value=' + jsonData[iCount].kID + ' >' + jsonData[iCount].kitCode + '</option>';
            }
            $('#sel1').html(table);




        }
        // ______________________________________________get all E-voucher list by sepinid
        //_______________________________________________Get All E- Voucher List _________________________________________


        function GetEVoucherbysepinid(sepinid) {

            $.ajax({
                type: "POST",
                url: "getData.asmx/ListEVouchersbysepinid",
                data: "{sepinid:'" + sepinid + "'}",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: BindListVoucher,
                error: function (xhr, status, error) {

                }

            });
        }
        function BindListVoucher(msg) {

            var table = '';
            var jsonData = msg.d;
            for (var iCount = 0; iCount < jsonData.length; iCount++) {
                var row = '<tr>';

                row += '<td>' + (iCount + 1) + '</td>';
                row += '<td>' + jsonData[iCount].epinNumber + '</td>';
                row += '<td>' + jsonData[iCount].epincode + '</td>';
                row += '<td>' + jsonData[iCount].kitCode + '</td>';
                row += '<td class="hidden-phone">' + jsonData[iCount].gDate + '</td>';
                row += '<td class="hidden-phone">' + jsonData[iCount].SName + '</td>';
                row += '<td class="hidden-phone">' + jsonData[iCount].SDate + '</td>';
                row += '<td class="hidden-phone">' + jsonData[iCount].SDate + '</td>';
                row += '<td class="hidden-phone">' + jsonData[iCount].SDate + '</td>';
                row += '<td>' + jsonData[iCount].SoldTo + '</td>';


                row += '</tr>';
                table += row;
            }

            $('#repMsg').html(table);

            $('#example').dataTable().val(table);
            $('#progressdiv').html("");
            $('#progressicon_text').html("");
        }
        //_______________________________________________Get All E- Voucher List _________________________________________


        function GetEVoucher(type) {

            $.ajax({
                type: "POST",
                url: "getData.asmx/ListPname",
                data: "{Pname:'" + type + "'}",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: BindListVoucher,
                error: function (xhr, status, error) {

                }

            });
        }
        function BindListVoucher(msg) {

            var table = '';
            var jsonData = msg.d;
            $('#example').dataTable().fnDestroy();
            for (var iCount = 0; iCount < jsonData.length; iCount++) {
                var row = '<tr>';

                row += '<td>' + (iCount + 1) + '</td>';
                row += '<td>' + jsonData[iCount].epinNumber + '</td>';
                row += '<td>' + jsonData[iCount].epincode + '</td>';
                row += '<td>' + jsonData[iCount].kitCode + '</td>';
                row += '<td class="hidden-phone">' + jsonData[iCount].gDate + '</td>';
                row += '<td class="hidden-phone">' + jsonData[iCount].SName + '</td>';
                row += '<td class="hidden-phone">' + jsonData[iCount].SDate + '</td>';
                row += '<td>' + jsonData[iCount].SoldTo + '</td>';


                row += '</tr>';
                table += row;
            }

            $('#repMsg').html(table);

            $('#example').dataTable().val(table);
            $('#progressdiv').html("");
            $('#progressicon_text').html("");
        }




        //_______________________________________________ Username Search on (TextChang) _________________________________________

        function GetMemberWise() {
            if ($("#<%=txtUserName.ClientID%>").val().length >= 0) {

                $('#progressicon_text').html('<img src="../assets/pre-loader/Textpreloader.GIF"   />');
                setTimeout(function GetMemberWise() { GetEVoucher() }, 100);
            }
        }

        //_______________________________________________ Kit Code Search on (Kit Item Change) _________________________________________

        function GetListEVoucher_ByKitID() {
            if ($("#<%=txtUserName.ClientID%>").val().length >= 0) {
                loginid = $("#<%=txtUserName.ClientID%>").val();
            }
            else {
                loginid = '';
            }
            var kid = $('#sel1').val();
            if (kid <= 0) {
                GetEVoucher(loginid);

            }
            else {
                GetEVoucher(loginid);
            }
        }

        //_______________________________________________ Filter Kid, Username and Sale Date on List Evoucher Button _________________________________________

        function FilterListEvoucherf() {
            var calender = $('#form-date-range').text();
            var kid = $('#sel1').val();
            var loginid = "";
            var type_value = "";
            if ($("#<%=txtUserName.ClientID%>").val() != "") {
                loginid = $("#<%=txtUserName.ClientID%>").val();
            }
            if ($("#<%=Radio_free.ClientID %>").is(":checked") == true) {
                type_value = "Free";
            }
            if ($("#<%=Radio_sold.ClientID %>").is(":checked") == true) {
                type_value = "Sold";
            }
            if ($("#<%=Radio_soldbnj.ClientID %>").is(":checked") == true) {
                type_value = "SoldButNotJoin";
            }

            //$('#progressdiv').html('<img src="../img/progress_loading.GIF" />');
            GetInventory();
            // setTimeout(function FilterListEvoucher() {  }, 100);

        }
        function GetInventory() {

            var Pname = $("#<%=txtproductname.ClientID%>").val();
            var calender = $('#ctl00_ContentPlaceHolder1_datepicker').val();
            var calender1 = $('#ctl00_ContentPlaceHolder1_datepicker1').val();
            var StoreID = $('#sel1').val();
            $.ajax({
                type: "POST",
                url: "getSellerData.asmx/GetInventory",
                data: "{Pname:'" + Pname + "', DateFrom:'" + calender + "', DateTO:'" + calender1 + "',StoreID:'" + StoreID + "'}",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: BindListInventory,
                error: function (xhr, status, error) {

                }

            });
        }
        function BindListInventory(msg) {

            var calender = $('#ctl00_ContentPlaceHolder1_datepicker').val();
            var calender1 = $('#ctl00_ContentPlaceHolder1_datepicker1').val();
            var parm = document.getElementById("sel1");
            var statename = parm.options[parm.selectedIndex].text;

            var table = '';
            var jsonData = msg.d;
            $('#example').dataTable().fnDestroy();
            for (var iCount = 0; iCount < jsonData.length; iCount++) {
                var row = '<tr>';

                row += '<td>' + (iCount + 1) + '</td>';
                row += '<td>' + jsonData[iCount].SKUNO + '</td>';
                row += '<td>' + jsonData[iCount].Pname + '</td>';
                row += '<td>' + statename + '</td>';
//                row += '<td  >' + calender + '</td>';
//                row += '<td  >' + calender1 + '</td>';
                row += '<td class="hidden-phone" >' + jsonData[iCount].OpenQTY + '</td>';
                row += '<td  class="hidden-phone">' + jsonData[iCount].InQTY + '</td>';
                row += '<td class="hidden-phone" >' + jsonData[iCount].OUTQTY + '</td>';
                row += '<td class="hidden-phone" >' + jsonData[iCount].OnOrder + '</td>';
                row += '<td  class="hidden-phone" >' + jsonData[iCount].StockQTY + '</td>';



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
            w = window.open("printwelcome.htm?name=Inventory List", "", "location=0,status=1,scrollbars=1,width=1000,height=650");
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
                        Inventory Report <small></small>
                    </h3>
                    <ul class="breadcrumb">
                        <li><a href="Default.aspx"><i class="icon-home"></i></a><span class="divider">&nbsp;</span></li>
                        <li><a href="#">Inventory</a> <span class="divider">&nbsp;</span></li>
                        <li><a href="list_voucher.aspx">Inventory Details</a><span class="divider-last">&nbsp;</span></li>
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
                <div class="row-fluid">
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
                </div>
                <!-- EVOUCHER DETAILS -->
                <div class="row-fluid">
                    <div class="span12">
                        <div class="widget">
                            <div class="widget-title">
                                <h4>
                                    <i class="icon-credit-card"></i>Inventory List</h4>
                                <span class="tools"><a href="javascript:;" class="icon-chevron-down"></a></span>
                            </div>
                            <div id="errorDiv">
                            </div>
                            <div class="widget-body">
                                <div class="span4">
                                    <div class="control-group">
                                        <label class="control-label span6">
                                            Store-Point</label>
                                        <div class="controls">
                                            <select data-placeholder="  Select Stock-Point " class="span12" tabindex="-1" id="sel1">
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
                                                <input type="text" class="form-control m-bot15 span11" placeholder="Date From"
                                                    id="datepicker" runat="server"  />
                                            </div>
                                            <div class="form-group span4" style="margin-bottom: 5px;">
                                                <input type="text" class="form-control m-bot15 span11" runat="server" placeholder="Date To" id="datepicker1"
                                                     />
                                            </div>
                                        
                                    </div>
                                </div>
                                <div class="clearfix">
                                </div>
                            </div>
                            <div class="widget-body">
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
                            </div>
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
                                            SKU No.
                                        </th>
                                        <th style="width: 20%">
                                            Product Name
                                        </th>
                                        <th style="width: 18%">
                                            Store-Name
                                        </th>
                                        <%--<th class="hidden-phone" style="width: 10%">
                                            From Date
                                        </th>--%>
                                       <%-- <th class="hidden-phone" style="width: 10%">
                                            To Date
                                        </th>--%>
                                        <th class="hidden-phone" style="width: 8%">
                                            Opening Qty.
                                        </th>
                                        <th class="hidden-phone" style="width: 8%">
                                            In Qty.
                                        </th>
                                        <th class="hidden-phone" style="width: 8%">
                                            Out Qty.
                                        </th>
                                        <th class="hidden-phone" style="width: 8%">
                                            On Order Qty.
                                        </th>
                                        <th style="width: 8%">
                                            &nbsp;Current Qty.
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
    </div>
    </label>
    </label>
    </label>
</asp:Content>
