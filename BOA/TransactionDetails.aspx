<%@ Page Title="" Language="C#" MasterPageFile="~/BOA/adminDynamic.master" AutoEventWireup="true"
    CodeFile="TransactionDetails.aspx.cs" Inherits="BOA_list_voucher" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server">
    <!-- PAGE SPECIFIC SCRIPTS -->
    <link rel="stylesheet" type="text/css" href="../assets/gritter/css/jquery.gritter.css" />
    <link rel="stylesheet" type="text/css" href="../assets/uniform/css/uniform.default.css" />
    <link rel="stylesheet" type="text/css" href="../assets/chosen-bootstrap/chosen/chosen.css" />
    <link rel="stylesheet" type="text/css" href="../assets/bootstrap-daterangepicker/daterangepicker.css" />
    <link rel="stylesheet" href="../assets/data-tables/DT_bootstrap.css" />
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
    <%--    <script src="../Controler%20JS/list_voucher.aspx.js" type="text/javascript"></script>--%>
    <script>

        var type_value = "Free";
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
            if (sepinid == undefined) {
            }
            else {
                GetEVoucherbysepinid(sepinid);
            }

        });

        //________________________________________________Evoucher Cout Details _________________________________


        function EvoucherCountDetails() {
            $.ajax({
                type: "POST",
                url: "getData.asmx/CountEvoucherDetails",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: BuildLabel,
                error: function (xhr, status, error) {

                }

            });
        }
        function BuildLabel(msg) {
            $('#<%= lbl_totalevoucher.ClientID%>').html(msg.d.TotalGenerated);
            $('#<%= lbl_freeevoucher.ClientID%>').html(msg.d.Free);
            $('#<%= lbl_soldevoucher.ClientID%>').html(msg.d.Sold);
        }


        //______________________________________________Evoucher Type Select______________________________

        function Free() {
            var free_v = $("#<%= Radio_free.ClientID%>").val();
            type_value = free_v;
            var kid = $('#sel1').val();
            $('#progressdiv').html('<img src="../img/progress_loading.GIF" />');
            setTimeout(function FilterListEvoucher() { GetEVoucher(kid, '', '', '', 'Free') }, 100);
        }
        function SoldBNJ() {
            var solbnj_v = $("#<%= Radio_soldbnj.ClientID%>").val();
            type_value = solbnj_v;
            var kid = $('#sel1').val();
            GetEVoucher(kid, '', '', '', 'SoldButNotJoin');
            $('#progressdiv').html('<img src="../img/progress_loading.GIF" />');
            setTimeout(function FilterListEvoucher() { GetEVoucher(kid, '', '', '', 'SoldButNotJoin') }, 100);
        }
        function Sold() {
            var sold_v = $("#<%= Radio_sold.ClientID%>").val();
            type_value = sold_v;
            var kid = $('#sel1').val();
            GetEVoucher(kid, '', '', '', 'Sold');
            $('#progressdiv').html('<img src="../img/progress_loading.GIF" />');
            setTimeout(function FilterListEvoucher() { GetEVoucher(kid, '', '', '', 'Sold') }, 100);
        }
        function Linked() {
            var Linked_v = $("#<%= Radio1.ClientID%>").val();
            type_value = Linked_v;
            var kid = $('#sel1').val();
            GetEVoucher(kid, '', '', '', 'Linked');
            $('#progressdiv').html('<img src="../img/progress_loading.GIF" />');
            setTimeout(function FilterListEvoucher() { GetEVoucher(kid, '', '', '', 'Linked') }, 100);
        }

        //_______________________________________________Kit Bind _________________________________________

        function getKit(s) {
            $.ajax({
                type: "POST",
                url: "getData.asmx/GetKit",
                //Pass the "Count" parameter, via JSON object.
                data: "{kid:'" + s + "', kitType:'-1'}",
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
            var table = '<option  value="" >--Select Code--</option>';
            var jsonData = msg.d;
            for (var iCount = 0; iCount < jsonData.length; iCount++) {
                table += '<option value=' + jsonData[iCount].kID + ' selected=true >' + jsonData[iCount].kitCode + '</option>';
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
            $('#example').dataTable().fnDestroy();
            for (var iCount = 0; iCount < jsonData.length; iCount++) {
                var row = '<tr>';
                row += '<td>' + (iCount + 1) + '</td>';
                row += '<td>' + jsonData[iCount].epincode + '</td>';
                row += '<td>' + jsonData[iCount].epinNumber + '</td>';
                row += '<td class="hidden-phone">' + jsonData[iCount].kitType + '</td>';
                row += '<td class="hidden-phone">' + jsonData[iCount].SoldTo + '</td>';
                row += '<td class="hidden-phone">' + jsonData[iCount].SName + '</td>';
                row += '<td>' + jsonData[iCount].gDate + '</td>';
                row += '</tr>';
                table += row;
            }

            $('#repMsg').html(table);

            $('#example').dataTable().val(table);
            $('#progressdiv').html("");
            $('#progressicon_text').html("");
        }
        //_______________________________________________Get All E- Voucher List _________________________________________





        //_______________________________________________ Username Search on (TextChang) _________________________________________

        function GetMemberWise() {
            if ($("#<%=txtUserName.ClientID%>").val().length >= 0) {

                $('#progressicon_text').html('<img src="../assets/pre-loader/Textpreloader.GIF"   />');
                setTimeout(function GetMemberWise() { GetEVoucher('', '', '', $("#<%=txtUserName.ClientID%>").val(), type_value) }, 100);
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
                GetEVoucher('', '', '', loginid, type_value);

            }
            else {
                GetEVoucher(kid, '', '', loginid, type_value);
            }
        }

        //_______________________________________________ Filter Kid, Username and Sale Date on List Evoucher Button _________________________________________

        function FilterListEvoucher() {

            var kid = $('#sel1').val();
            $('#progressdiv').html('<img src="../img/progress_loading.GIF" />');
            setTimeout(function FilterListEvoucher() { GetEVoucher(kid, $('#datepicker').val(), $('#datepicker1').val(), $("#<%=txtUserName.ClientID%>").val(), type_value) }, 100);

        }


        //_______________________________________________ Print _________________________________________


        function callPrint() {
            w = window.open("printwelcome.htm?name=Card List", "", "location=0,status=1,scrollbars=1,width=1000,height=650");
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
                        Card Transaction Details <small></small>
                    </h3>
                    <ul class="breadcrumb">
                        <li><a href="Default.aspx"><i class="icon-home"></i></a><span class="divider">&nbsp;</span></li>
                        <li><a href="#">Card Manager</a> <span class="divider">&nbsp;</span></li>
                        <li><a href="list_voucher.aspx">Card Transaction</a><span class="divider-last">&nbsp;</span></li>
                        <li class="pull-right search-wrap">
                            <form class="hidden-phone" action="MemberSearch.aspx" method="get">
                            <div class="search-input-area">
                                <input id="Quick_member_Serch" class="search-query" type="text" placeholder="Quick Customer Search">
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
                <div class="row-fluid" style="display: none;">
                    <div class="span12">
                        <div class="widget">
                            <div class="widget-title">
                                <div class="span4 widget-title">
                                    <h4 align="center">
                                        <i class="icon-random"></i>Total Card Generated :
                                        <asp:Label ID="lbl_totalevoucher" runat="server" Text=""></asp:Label>
                                    </h4>
                                </div>
                                <div class="span4 widget-title">
                                    <h4>
                                        <i class=" icon-tint"></i>Alloted Card :
                                        <asp:Label ID="lbl_soldevoucher" runat="server" Text=""></asp:Label>
                                    </h4>
                                </div>
                                <div class="span4 widget-title">
                                    <h4>
                                        <i class="icon-ok-circle"></i>Available Card :
                                        <asp:Label ID="lbl_freeevoucher" runat="server" Text=""></asp:Label>
                                    </h4>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
                <!-- EVOUCHER DETAILS -->
                <div class="row-fluid" style="display: none;">
                    <div class="span12">
                        <div class="widget">
                            <div class="widget-title">
                                <h4>
                                    <i class="icon-credit-card"></i>Filter</h4>
                                <span class="tools"><a href="javascript:;" class="icon-chevron-down"></a></span>
                            </div>
                            <div id="errorDiv">
                            </div>
                            <div class="widget-body">
                                <div class="span6">
                                    <div class="control-group">
                                        <label class="control-label">
                                            Alloted To</label>
                                        <div class="controls input-icon">
                                            <input type="text" id="txtUserName" placeholder="Enter Card No." class="span8" onkeyup="return GetMemberWise();"
                                                runat="server" />
                                            <span id="span_id_fname" class="input-warning "><i id="progressicon_text"></i></span>
                                        </div>
                                    </div>
                                    <div class="control-group" style="display: none;">
                                        <label class="control-label">
                                            Card Code</label>
                                        <div class="controls">
                                            <select data-placeholder="-- Select Kit --" class="span8" tabindex="-1" id="sel1"
                                                onchange="return GetListEVoucher_ByKitID();">
                                            </select>
                                        </div>
                                    </div>
                                </div>
                                <div class="span6">
                                    <div class="control-group">
                                        <label class="control-label">
                                            Select Alloted Date
                                        </label>
                                        <div class="controls">
                                            <input class="span4" type="text" id="datepicker"><b> - </b>
                                            <input class="span4" type="text" id="datepicker1">
                                            <%--  <div id="form-date-range" class="btn">
                                                <i class="icon-calendar"></i>&nbsp;<span></span> <b class="caret"></b>
                                            </div>--%>
                                        </div>
                                    </div>
                                </div>
                                <div class="clearfix">
                                </div>
                            </div>
                            <div class="widget-body">
                                <div class="span12">
                                    <div class="control-group">
                                        <label class="control-label">
                                            Card Type</label>
                                        <div class="controls">
                                            <label class="radio">
                                                <div class="radio" id="Div1">
                                                    <span class="checked">
                                                        <input onclick="Free();" checked="" runat="server" id="Radio_free" type="radio" name="optionsRadios1"
                                                            value="Free" style="opacity: 0;"></span></div>
                                                Available Open
                                            </label>
                                            <label class="radio">
                                                <div class="radio" id="Div4">
                                                    <span class="checked">
                                                        <input onclick="Linked();" runat="server" id="Radio1" type="radio" name="optionsRadios1"
                                                            value="Linked" style="opacity: 0;"></span></div>
                                                Linked & Activated
                                            </label>
                                            <label class="radio">
                                                <div class="radio" id="Div2">
                                                    <span class="checked">
                                                        <input onclick="Sold();" runat="server" id="Radio_sold" type="radio" name="optionsRadios1"
                                                            value="Sold" style="opacity: 0;"></span></div>
                                                Activated
                                            </label>
                                            <label class="radio">
                                                <div class="radio" id="Div3">
                                                    <span class="checked">
                                                        <input runat="server" onclick="SoldBNJ();" id="Radio_soldbnj" type="radio" name="optionsRadios1"
                                                            value="SoldButNotJoin" style="opacity: 0;"></span></div>
                                                Not Activated (Linked)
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
                                                <i class="icon-search"></i>&nbsp;Apply Filter</button>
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
                                Card List
                            </h4>
                            <span class="tools"><a href="#" onclick="tableToExcel('example', 'Transaction List' , 'List Of Card Transaction')"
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
                                            Transaction No.
                                        </th>
                                        <th>
                                            Card No
                                        </th>
                                        <th class="hidden-phone">
                                            Allotted By
                                        </th>
                                        <th class="hidden-phone">
                                            Allotted To
                                        </th>
                                        <th class="hidden-phone">
                                            Linked To
                                        </th>
                                        <th class="hidden-phone">
                                            Allotted On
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
    <!-- END JAVASCRIPTS -->
    </div>
</asp:Content>
