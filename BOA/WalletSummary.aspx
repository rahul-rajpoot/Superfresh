<%@ Page Title="" Language="C#" MasterPageFile="~/BOA/adminDynamic.master" AutoEventWireup="true"
    CodeFile="WalletSummary.aspx.cs" Inherits="BOA_ViewProductdetails" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server">
    <!-- PAGE SPECIFIC SCRIPTS -->
    <link rel="stylesheet" type="text/css" href="../assets/gritter/css/jquery.gritter.css" />
    <link rel="stylesheet" type="text/css" href="../assets/uniform/css/uniform.default.css" />
    <link rel="stylesheet" type="text/css" href="../assets/chosen-bootstrap/chosen/chosen.css" />
    <link rel="stylesheet" type="text/css" href="../assets/bootstrap-daterangepicker/daterangepicker.css" />
    <link rel="stylesheet" href="../assets/data-tables/DT_bootstrap.css" />
    <!--- PAGE SPECIFIC SCRIPTS ENDS -->
    <script type="text/javascript">
        var CurrencyCode = '<%= Session["CurrencyCode"] %>';
        var CurrencyRate = '<%= Session["CurrencyRate"] %>';
        var CurrencySymbol = '<%= Session["CurrencySymbol"] %>';
        $(document).ready(function () {
            GetCatalog('0');
            GetCategoryCatalogwise('0');
            var loginid = getQuery('id');
            var com = getQuery('comid');
            var cat = getQuery('catid');
            var uri = window.location.toString();
            if (uri.indexOf("?") > 0) {
                var clean_uri = uri.substring(0, uri.indexOf("?"));
                window.history.replaceState({}, document.title, clean_uri);
            }
            if (loginid == "") {
                $('#txtgrid').hide();
                
            }
            else {
                $('#txtgrid').show();
                $('#<%=Text1.ClientID%>').val(loginid);
            }
           
            if (loginid != undefined && cat != undefined && com != undefined) {
                getPayoutIncome(loginid, com, cat);
            }
            else {
               
                FilterListEvoucher();
            }
        });
        function getQuery(key) {
            var temp = location.search.match(new RegExp(key + "=(.*?)($|\&)", "i"));
            if (!temp) return;
            return temp[1];

        }
        //_________________________Bind Grid_________________________
        function getPayoutIncome(loginid, com, cat) {

            $.ajax({
                type: "POST",
                url: "getData.asmx/Get_VWalletDetailsall",
                data: "{username:'" + loginid + "',com :'" + com + "',cat:'" + cat + "'}",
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
            var totalamount = parseFloat(0);
            var totalcredit = parseFloat(0);
            var totaldebit = parseFloat(0);
            for (var iCount = 0; iCount < jsonData.length; iCount++) {
                var row = '<tr>';
                row += '<td>' + (iCount + 1) + '</td>';
                row += '<td>' + jsonData[iCount].payid + '</td>';
                row += '<td>' + jsonData[iCount].Loginid + '</td>';
                row += '<td>' + jsonData[iCount].Date + '</td>';
                row += '<td>' + jsonData[iCount].Remark + '</td>';
                row += '<td>' + jsonData[iCount].Income1 + '</td>';
                row += '<td>' + jsonData[iCount].Deduction + '</td>';
                row += '</tr>';
                table += row;
                totalcredit = totalcredit + parseFloat(jsonData[iCount].Income1);
                totaldebit = totaldebit + parseFloat(jsonData[iCount].Deduction);
                totalamount = totalamount + parseFloat(jsonData[iCount].Income1) - parseFloat(jsonData[iCount].Deduction);
            }
            $('#<%=Credit.ClientID %>').val(totalcredit);
            $('#<%=Credit.ClientID %>').attr('disabled','disabled')
            $('#<%=Debit.ClientID %>').val(totaldebit);
            $('#<%=Debit.ClientID %>').attr('disabled', 'disabled')
            $('#<%=total.ClientID %>').val(totalamount);
            $('#<%=total.ClientID %>').attr('disabled', 'disabled')
            $('#repMsg').html(table);
            $('#example').dataTable().val(table);
        }
        function getPending(loginid) {
            $.ajax({
                type: "POST",
                url: "../BOA/getData.asmx/GetMem",
                data: "{LoginID:'" + loginid + "'}",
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
                var userid = document.getElementById("lbluserid");
                var username = document.getElementById("lblusername1");
                var sponsorid = document.getElementById("lbldisponsirid");
                var sponsorname = document.getElementById("lblsponsorname");
                var joingdate = document.getElementById("lbldoj");
                var DOC = document.getElementById("lbldoc");


                $('#errorDiv').hide();
                for (var iCount = 0; iCount < jsonData.length; iCount++) {
                    userid.innerHTML = (jsonData[0].Loginid);
                    username.innerHTML = (jsonData[0].fullName);
                    joingdate.innerHTML = (jsonData[0].regDate);
                    DOC.innerHTML = (jsonData[0].address);
                }
            }
            else {
                userid.innerHTML = ''
                username.innerHTML = ''

                joingdate.innerHTML = ''
                DOC.innerHTML = ''

                $('#errorDiv').html("" + '<%=  MSG.Show("No_Record") %>' + "");
                $('#errorDiv').addClass("alert alert-error");
                $('#errorDiv').show();
                return false;
            }
        }

        function callPrint() {
            w = window.open("printwelcome.htm?name=AccountStatement List", "", "location=0,status=1,scrollbars=1,width=1000,height=650");
            w.moveTo(0, 0);
        }
        ///bind catelog 

        function GetCatalog(catalogid) {
            var _Catelog = {};
            _Catelog.catalogid = catalogid;
            $.ajax({
                type: "POST",
                url: "getData.asmx/GetCatalog1",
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

        function FilterListEvoucher() {
            if ($('#<%=Select1.ClientID%>').val() > 0) {
                if ($('#<%=Select2.ClientID%>').val() > 0) {
                    if ($("#<%=Text1.ClientID%>").val() != '') {
                        var username = $("#<%=Text1.ClientID%>").val();
                        var select1value = $('#<%=Select1.ClientID%>').val();
                        var select2value = $('#<%=Select2.ClientID%>').val();
                        $('#errorT').hide();
                        setTimeout(function FilterListEvoucher() { getPayoutIncome(username, select1value, select2value) }, 100);
                    }
                    else {
                        $('#errorT').html("<button data-dismiss='alert' class='close'>×</button> <Strong>Required ,</strong>" + '<%=  MSG.Show("Required_username") %>' + "");
                        $('#errorT').addClass("alert alert-error");
                        $('#errorT').show();
                        return false;
                    }
                }
                else {
                    $('#errorT').html("<button data-dismiss='alert' class='close'>×</button> <Strong>Required ,</strong>" + 'Category Name' + "");
                    $('#errorT').addClass("alert alert-error");
                    $('#errorT').show();
                    return false;
                }
            }
            else {
                $('#errorT').html("<button data-dismiss='alert' class='close'>×</button> <Strong>Required ,</strong>" + 'Company Name' + "");
                $('#errorT').addClass("alert alert-error");
                $('#errorT').show();
                return false;
            }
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
                    <h3 class="page-title">
                        V-Wallet Statement <small></small>
                    </h3>
                </div>
            </div>
            <!-- END PAGE HEADER-->
            <!-- BEGIN PAGE CONTENT-->
            <div class="form-horizontal">
                <div class="row-fluid">
                    <div class="span12">
                        <div class="widget">
                            <div class="widget-title">
                                <h4>
                                    <i class="icon-credit-card"></i>Filter</h4>
                                <span class="tools"><a href="javascript:;" class="icon-chevron-down"></a></span>
                            </div>
                            <div id="Div1">
                            </div>
                            <div id="errorT">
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
                                                <select data-placeholder="-- Select Category --" class="span10" id="Select2" runat="server">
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
                                    <div class="control-group" id="dinom">
                                        <label class="control-label">
                                            UserName</label>
                                        <div class="controls">
                                            <input type="text" id="Text1" class="span8" runat="server" />
                                            <span id="span1" class="input-warning "><i id="I1"></i></span>
                                        </div>
                                    </div>
                                </div>
                                <div id="Div2" class="span6">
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
            </div>
             <div class="form-horizontal">
                <div class="row-fluid">
                    <div class="span12">
                        <div class="widget">
                            <div class="widget-title">
                                <h4>
                                    <i class="icon-credit-card"></i>Total</h4>
                                <span class="tools"><a href="javascript:;" class="icon-chevron-down"></a></span>
                            </div>
                            <div class="widget-body">
                                <div class="span4">
                                    <div class="control-group">
                                        <label class="control-label">
                                            Credit:</label>
                                        <div class="controls">
                                            <input type="text" id="Credit"  Value="0.00" class="span8" runat="server"/>
                                        </div>
                                    </div>
                                </div>
                                <div class="span4">
                                    <div class="control-group" id="div5">
                                        <label class="control-label">
                                            Debit:</label>
                                        <div class="controls">
                                                 <input type="text" id="Debit"  Value="0.00" class="span8" runat="server"/>
                                        </div>
                                    </div>
                                </div>
                                <div class="span4">
                                    <div class="control-group" id="Div3">
                                        <label class="control-label">
                                            Current Balance:</label>
                                        <div class="controls">
                                            <input type="text" id="total" class="span8"  Value="0.00" runat="server" />

                                        </div>
                                    </div>
                                </div>
                            </div>
                            <br clear="all">
                        </div>
                    </div>
                </div>
            </div>
            <!-- BEGIN FORM-->
            <div class="form-horizontal">
                <!-- EVOUCHER DETAILS -->
                <div class="row-fluid" id="txtgrid">
                    <div class="span12">
                        <div class="widget">
                            <div class="widget-title">
                                <h4>
                                    <i class="icon-list-ol"></i>V-Wallet Summary
                                </h4>
                                <span class="tools"><a href="javascript:;" class="icon-download-alt element" data-original-title="Download"
                                    data-toggle="tooltip" data-placement="top"></a><a href="javascript:;" class="icon-print element"
                                        data-original-title="Print" onclick="callPrint();" data-toggle="tooltip" data-placement="top">
                                    </a><a href="javascript:;" class="icon-chevron-down"></a>
                                    <!--<a href="javascript:;" class="icon-remove"></a>-->
                                </span>
                            </div>
                            <div class="widget-body" id="BI">
                                <table class="table table-bordered table-hover" id="example">
                                    <thead>
                                        <tr style="background-color: #F0F0F0">
                                            <th>
                                                #
                                            </th>
                                            <th class="hidden-phone">
                                                Company
                                            </th>
                                             <th class="hidden-phone">
                                                Category
                                            </th>
                                            <th class="hidden-phone">
                                                Date
                                            </th>
                                            <th class="hidden-phone">
                                                Particulars
                                            </th>
                                            <th class="hidden-phone">
                                                Credit
                                            </th>
                                            <th class="hidden-phone">
                                                Debit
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
            <!-- END PAGE CONTAINER-->
        </div>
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
