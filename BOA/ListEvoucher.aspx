<%@ Page Title="" Language="C#" MasterPageFile="~/BOA/adminDynamic.master" AutoEventWireup="true"
    CodeFile="ListEvoucher.aspx.cs" Inherits="BOA_list_voucher" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server">
    <!-- PAGE SPECIFIC SCRIPTS -->
    <link href="../assets/fancybox/source/jquery.fancybox.css" rel="stylesheet" />
    <link rel="stylesheet" type="text/css" href="../assets/gritter/css/jquery.gritter.css" />
    <link rel="stylesheet" type="text/css" href="../assets/uniform/css/uniform.default.css" />
    <link rel="stylesheet" type="text/css" href="../assets/chosen-bootstrap/chosen/chosen.css" />
    <link rel="stylesheet" type="text/css" href="../assets/bootstrap-daterangepicker/daterangepicker.css" />
    <link rel="stylesheet" type="text/css" href="../assets/bootstrap-datepicker/css/datepicker.css" />
    <link rel="stylesheet" href="../assets/data-tables/DT_bootstrap.css" />
    <script type="text/javascript" src="../assets/bootstrap-datepicker/js/bootstrap-datepicker.js"></script>
    <script type="text/javascript" src="../assets/bootstrap-daterangepicker/date.js"></script>
    <script type="text/javascript" src="../assets/bootstrap-daterangepicker/daterangepicker.js"></script>
    <script type="text/javascript" src="../assets/bootstrap-timepicker/js/bootstrap-timepicker.js"></script>
    <script src="../Controler%20JS/voucher_status.js" type="text/javascript"></script>
    <script src="../assets/bootstrap-inputmask/bootstrap-inputmask.min.js" type="text/javascript"></script>
    <!--- PAGE SPECIFIC SCRIPTS ENDS -->
    <%--    <script src="../Controler%20JS/list_voucher.aspx.js" type="text/javascript"></script>--%>
    <script type="text/javascript">
        var type_value = 0;
        jQuery(document).ready(function () {
            Getlot('0');
            GetCatalog('0');
            GetCategoryCatalogwise('0');
            var lotid = getUrlVars()["id"];
            if (lotid == undefined) {
                $('#progressdiv').html('<img src="../img/progress_loadings.GIF" />');
                setTimeout(function () {
                    GetProductEvoucher('0', '', '', '0', '0', '0', '', '0');
                }, 200);
            }
            else {
                $('#progressdiv').html('<img src="../img/progress_loadings.GIF" />');
                setTimeout(function () {
                    GetProductEvoucher(lotid, '', '', '0', '0', '0', '', '0');
                }, 200);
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


        //------------------Bind Catalog-----------------------------

        function GetCatalog(catalogid) {
            var _Catelog = {};
            _Catelog.catalogid = catalogid;
            $.ajax({
                type: "POST",
                url: "getData.asmx/GetCatalog",
                data: "{catalogid:" + catalogid + " }",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: BuildCategoryDropDownList,
                error: function (xhr, status, error) {
                    $('html, body').animate({ scrollTop: 0 }, '0.2');
                    $('#errorDiv').show();
                    $('#errorDiv').removeClass().addClass('alert alert-error');
                    $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Error , </strong>There are some technical error. Please Try Again.");
                }
            });
        }
        function BuildCategoryDropDownList(result) {
            var JoinCtr = 0;
            var RechargeCtr = 0;
            var table = '<option  value="0" > Select Company </option>';
            var jsonData = result.d;
            for (var iCount = 0; iCount < jsonData.length; iCount++) {
                table += '<option value=' + jsonData[iCount].catalogid + '>' + jsonData[iCount].catalogname + '</option>';
            }
            $("#<%=Select1.ClientID%>").html(table);
        }

        //--------------------------Bind Category --------------

        function GetCategoryCatalogwise(catalogid) {
            var _Catalog = {};
            _Catalog.catalogid = catalogid;
            $.ajax({
                type: "POST",
                url: "getData.asmx/GetCategorycatalogwise",
                data: "{catalog:" + JSON.stringify(_Catalog) + " }",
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
            var table = '<option  value="0" >  Select </option>';
            var jsonData = result.d;
            for (var iCount = 0; iCount < jsonData.length; iCount++) {
                table += '<option value=' + jsonData[iCount].categoryid + '>' + jsonData[iCount].catname + '</option>';
            }
            $("#<%=Select2.ClientID%>").html(table);
        }

        //_________________________Bind Grid_________________________
        function GetProductEvoucher(lotid, datefrom, dateto, catalog, category, lotno, Evouchercode, ostatus) {

            $.ajax({
                type: "POST",
                url: "getData.asmx/GetProductEvoucher",
                data: "{lotid:" + lotid + ",solddate_from:'" + datefrom + "',solddate_to:'" + dateto + "', Catalog:'" + catalog + "' ,Category:'" + category + "',lotno:'" + lotno + "',code:'" + Evouchercode + "',status:'" + ostatus + "'}",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: BindProductEvoucher,
                error: function (xhr, status, error) {

                }

            });
        }
        function BindProductEvoucher(msg) {

            var table = '';
            var jsonData = msg.d;
            $('#example').DataTable().fnDestroy();
            for (var iCount = 0; iCount < jsonData.length; iCount++) {
                var row = '<tr>';

                row += '<td>' + (iCount + 1) + '</td>';
                row += '<td>' + jsonData[iCount].lotno + '</td>';
                row += '<td>' + jsonData[iCount].catalogname + '</td>';
                row += '<td>' + jsonData[iCount].categoryname + '</td>';
                row += '<td>' + jsonData[iCount].pcode + '</td>';
                row += '<td class="hidden-phone">' + jsonData[iCount].mrp + '</td>';
                row += '<td class="hidden-phone">' + jsonData[iCount].lotconfirmdate + '</td>';
                row += '<td class="hidden-phone">' + jsonData[iCount].oactive + '</td>';
                row += '</tr>';
                table += row;
            }

            $('#repMsg').html(table);
            $('#progressdiv').html("");
            $('#example').dataTable().val(table);

        }
        //_________________________________ Bind Lot_______________________
        function Getlot(lotid) {

            $.ajax({
                type: "POST",
                url: "getData.asmx/GetLotDetails",
                data: "{lotid:" + lotid + " }",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: BindDdlLot,
                error: function (xhr, status, error) {
                    $('html, body').animate({ scrollTop: 0 }, '0.2');
                    $('#errorDiv').show();
                    $('#errorDiv').removeClass().addClass('alert alert-error');
                    $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Error , </strong>There are some technical error. Please Try Again.");
                }

            });
        }
        function BindDdlLot(result) {
            var JoinCtr = 0;
            var RechargeCtr = 0;
            var table = '<option  value="0" > -- Select --  </option>';
            var jsonData = result.d;
            for (var iCount = 0; iCount < jsonData.length; iCount++) {
                table += '<option value=' + jsonData[iCount].lid + '>' + jsonData[iCount].lotno + '</option>';
            }
            $("#<%=sel1.ClientID%>").html(table);
        }

        //______________________________________________Evoucher Type Select______________________________

        function Free() {
            var free_v = $("#<%= Radio_free.ClientID%>").val();
            type_value = free_v;


        }

        function Sold() {
            var sold_v = $("#<%= Radio_sold.ClientID%>").val();
            type_value = sold_v;

        }

        //_________________Filter_____________________
        function FilterListEvoucher() {
            var errorText = '';
            var lotid = getUrlVars()["id"];

            var calender = $('#form-date-range').text();

            var parm = document.getElementById('<%= sel1.ClientID %>')
            var lotno = parm.options[parm.selectedIndex].value;

            var code = $("#<%=txtUserName.ClientID%>").val();

            var parm1 = document.getElementById('<%= Select1.ClientID %>')
            var catalog = parm1.options[parm1.selectedIndex].value;

            var parm2 = document.getElementById('<%= Select2.ClientID %>')
            var category = parm2.options[parm2.selectedIndex].value;

            if (lotid == undefined) {
                $('#progressdiv').html('<img src="../img/progress_loadings.GIF" />');
                setTimeout(function FilterListEvoucher() { GetProductEvoucher('0', calender, '', catalog, category, lotno, code, type_value) }, 100);
            }
            else {
                $('#progressdiv').html('<img src="../img/progress_loadings.GIF" />');
                setTimeout(function FilterListEvoucher() { GetProductEvoucher(lotid, calender, '', catalog, category, lotno, code, type_value) }, 100);
            }
        }


        function callPrint() {
            w = window.open("printwelcome.htm?name=Voucher List", "", "location=0,status=1,scrollbars=1,width=1000,height=650");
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
                    <!-- BEGIN THEME CUSTOMIZER-->
                    <!-- END THEME CUSTOMIZER-->
                    <h3 class="page-title">
                        Lot Wise List <small></small>
                    </h3>
                    <ul class="breadcrumb">
                        <li><a href="Default.aspx"><i class="icon-home"></i></a><span class="divider">&nbsp;</span></li>
                        <li><a href="#">Voucher Manager</a> <span class="divider">&nbsp;</span></li>
                        <li><a href="list_voucher.aspx">Lot Wise List</a><span class="divider-last">&nbsp;</span></li>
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
                <!-- EVOUCHER DETAILS -->
                <div class="row-fluid">
                    <div class="span12">
                        <div class="widget">
                            <div class="widget-title">
                                <h4>
                                    <i class="icon-credit-card"></i>Lot Wise List</h4>
                                <span class="tools"><a href="javascript:;" class="icon-chevron-down"></a></span>
                            </div>
                            <div id="errorDiv">
                            </div>
                            <div id="errorT" runat="server">
                            </div>
                            <div class="widget-body">
                                <div class="span6">
                                    <div class="control-group">
                                        <label class="control-label">
                                            &nbsp;Lot No.</label>
                                        <div class="controls">
                                            <select class="span8" tabindex="-1" runat="server" id="sel1">
                                            </select>
                                        </div>
                                    </div>
                                </div>
                                <div class="span6">
                                    <div class="control-group">
                                        <label class="control-label">
                                            Select Import Date
                                        </label>
                                        <div class="controls">
                                            <div id="form-date-range" class="btn">
                                                <i class="icon-calendar"></i>&nbsp;<span></span> <b class="caret"></b>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                                <div class="clearfix">
                                </div>
                            </div>
                            <div class="widget-body">
                                <div class="span6">
                                    <div class="control-group">
                                        <label class="control-label">
                                            Company</label>
                                        <div class="controls">
                                            <select data-placeholder="-- Select Company --" class="span8" id="Select1" runat="server"
                                                onchange="GetCategoryCatalogwise(this.value);">
                                            </select>
                                        </div>
                                    </div>
                                </div>
                                <div class="span6">
                                    <div class="control-group" id="divcname">
                                        <label class="control-label">
                                            Category Name</label>
                                        <div class="controls">
                                            <div class="input-prepend input-append span10">
                                                <select data-placeholder="-- Select Category --" class="span10" id="Select2" runat="server"
                                                    onchange="return getdiscount();">
                                                </select>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                                <div class="clearfix">
                                </div>
                            </div>
                            <div class="widget-body">
                                <div class="span6">
                                    <div class="control-group">
                                        <label class="control-label">
                                            Voucher</label>
                                        <div class="controls input-icon">
                                            <input type="text" id="txtUserName" class="span8" onkeyup="return GetMemberWise();"
                                                runat="server" />
                                            <span id="span_id_fname" class="input-warning "><i id="progressicon_text"></i></span>
                                        </div>
                                    </div>
                                </div>
                                <div class="span6">
                                    <div class="control-group">
                                        <label class="control-label">
                                            Voucher Status</label>
                                        <div class="controls">
                                            <label class="radio">
                                                <div class="radio" id="Div1">
                                                    <span class="checked">
                                                        <input onclick="Free();" runat="server" id="Radio_free" type="radio" name="optionsRadios1"
                                                            value="0" checked="" style="opacity: 0;" /></span></div>
                                                Available
                                            </label>
                                            <label class="radio">
                                                <div class="radio" id="Div2">
                                                    <span class="checked">
                                                        <input onclick="Sold();" runat="server" id="Radio_sold" type="radio" name="optionsRadios1"
                                                            value="1" style="opacity: 0;" /></span></div>
                                                Sold
                                            </label>
                                            <%-- <label class="radio">
                                                <div class="radio" id="Div3">
                                                    <span class="checked">
                                                        <input runat="server" onclick="SoldBNJ();" id="Radio_soldbnj" type="radio" name="optionsRadios1"
                                                            value="SoldButNotJoin" style="opacity: 0;"></span></div>
                                                Allot but not Joined
                                            </label>--%>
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
                                <i class="icon-list-ol"></i>Lot Wise List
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
                                        <th>
                                            #
                                        </th>
                                        <th>
                                            Lot No
                                        </th>
                                        <th>
                                            Company
                                        </th>
                                        <th>
                                            Category
                                        </th>
                                        <th>
                                            Voucher Code
                                        </th>
                                        <th class="hidden-phone">
                                            Denomination
                                        </th>
                                        <th class="hidden-phone">
                                            Imported On
                                        </th>
                                        <th class="hidden-phone">
                                            Status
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
    <script type="text/javascript" src="../js/scripts.js"></script>
    <!-- END JAVASCRIPTS -->
    </div>
</asp:Content>
