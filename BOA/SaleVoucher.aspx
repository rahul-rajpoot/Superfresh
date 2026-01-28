<%@ Page Title="" Language="C#" MasterPageFile="~/BOA/adminDynamic.master" AutoEventWireup="true"
    CodeFile="SaleVoucher.aspx.cs" Inherits="BOA_SaleVoucher" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server">
    <!-- PAGE SPECIFIC SCRIPTS -->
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
    <script>

        jQuery(document).ready(function () {
            bindasValue();
        });

        //______________________________

        function bindasValue() {
            var companyid = 0;
            if ($("#<%=ddlcompany.ClientID %>").val() != "0") {
                companyid = $("#<%=ddlcompany.ClientID %>").val()
            }
            var catid = 0;
            if ($("#<%=ddlcategory.ClientID %>").val() != "0") {
                catid = $("#<%=ddlcategory.ClientID %>").val();
            }
            var denomination = $("#<%=txtdenomination.ClientID %>").val();

            $.ajax({
                type: "POST",
                url: "getData.asmx/GetVoucherDetails",
                data: "{ catlogID:'" + companyid + "', categoryID : '" + catid + "' , Denomi : '" + denomination + "'}",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: BindEvoucher,
                error: function (xhr, status, error) {
                    alert(xhr.statusText);
                }
            });
        }

        function BindEvoucher(msg) {
            $("#Filter_box").removeClass("DisplayNone");
            $("#printT").removeClass("DisplayNone");
            var table = '';
            var jsonData = msg.d;
            $('#example').dataTable().fnDestroy();
            for (var iCount = 0; iCount < jsonData.length; iCount++) {
                var row = '<tr>';
                row += '<td>' + (iCount + 1) + '</td>';
                row += '<td>' + jsonData[iCount].companyname + ' </td>';
                row += '<td> ' + jsonData[iCount].categoryname + '</td>';
                row += '<td>' + jsonData[iCount].dinomination + '</td>';
                row += '<td>' + jsonData[iCount].customersell + '</td>';
                row += '<td>' + jsonData[iCount].Resseler + '</td>';
                row += '<td>' + jsonData[iCount].TotalBal + '</td>';
                row += '</tr>';
                table += row;
            }
            $('#repMsg').html(table);
            $('#example').dataTable().val(table);
            $('#progressdiv').html("");
        }

        //_________________________________________

        function searchmerchant() {
            bindasValue();
        }


        //___________________________________________

        function enterNumeric(txt) {
            var sText = txt.value
            validText = sText.substring(0, sText.length - 1)
            var ValidChars = "0123456789.";
            var Char;
            for (i = 0; i < sText.length; i++) {
                Char = sText.charAt(i);
                if (ValidChars.indexOf(Char) == -1) {
                    txt.value = validText
                }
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
                        Voucher Sell <small>List Of Voucher Sell Report</small>
                    </h3>
                    <ul class="breadcrumb">
                        <li><a href="Default.aspx"><i class="icon-home"></i></a><span class="divider">&nbsp;</span></li>
                        <li><a href="#">Sell Report</a> <span class="divider">&nbsp;</span></li>
                        <li><a href="sellreport.aspx">Voucher Sell</a><span class="divider-last">&nbsp;</span></li>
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
            <div class="form-horizontal">
                <!-- EVOUCHER DETAILS -->
                <div class="row-fluid" id="hide3">
                    <div class="span12">
                        <div class="widget">
                            <div class="widget-title">
                                <h4>
                                    <i class="icon-filter"></i>&nbsp;Filter</h4>
                                <span class="tools"><a href="javascript:;" class="icon-chevron-down"></a></span>
                            </div>
                            <div id="errorDiv">
                            </div>
                            <div id="errorT" runat="server">
                            </div>
                            <div id="Div2">
                            </div>
                            <div class="widget-body">
                                <div class="span6">
                                    <div class="control-group">
                                        <label class="control-label">
                                            Company Name</label>
                                        <div class="controls input-icon">
                                            <div class="input-append">
                                                <asp:DropDownList ID="ddlcompany" runat="server" CssClass="span11">
                                                </asp:DropDownList>
                                            </div>
                                        </div>
                                    </div>
                                    <div class="control-group">
                                        <label class="control-label">
                                            Denomination
                                        </label>
                                        <div class="controls input-icon">
                                            <div class="input-append">
                                                <input type="text" id="txtdenomination" runat="server" value="0" class="span10" onkeyup="return enterNumeric(this);" />
                                            </div>
                                        </div>
                                    </div>
                                </div>
                                <div class="span6">
                                    <div class="control-group">
                                        <label class="control-label">
                                            Category</label>
                                        <div class="controls input-icon">
                                            <div class="input-append">
                                                <asp:DropDownList ID="ddlcategory" runat="server" CssClass="span11">
                                                </asp:DropDownList>
                                            </div>
                                        </div>
                                    </div>
                                    <p>
                                        <button class="btn btn-success" type="button" id="btn_update" onclick="javascrip:searchmerchant();"
                                            tabindex="10">
                                            <i class="icon-search"></i>&nbsp;Apply Filter</button>
                                    </p>
                                </div>
                                <br clear="all">
                            </div>
                        </div>
                    </div>
                    <!-- END EVOUCHER DETAILS -->
                </div>
                <!-- END FORM-->
                <!-- EVOUCHER LIST  -->
                <div class="row-fluid" id="txtgrid">
                    <div class="span12">
                        <div class="widget">
                            <div class="widget-title">
                                <h4>
                                    <i class="icon-list-ol"></i>Sell List
                                </h4>
                                <span class="tools"><a href="#" onclick="tableToExcel('example', 'Voucher Sell' , 'List Of Voucher Sell')"
                                    class="icon-download-alt element" data-original-title="Download" data-toggle="tooltip"
                                    data-placement="top"></a><a href="javascript:;" class="icon-print element" data-original-title="Print"
                                        onclick="callPrint();" data-toggle="tooltip" data-placement="top"></a><a href="javascript:;"
                                            class="icon-chevron-down"></a></span>
                            </div>
                            <div class="widget-body" id="printT">
                                <table class="table table-bordered table-hover" id="example">
                                    <thead>
                                        <tr style="background-color: #F0F0F0">
                                            <th>
                                                #
                                            </th>
                                            <th>
                                                Company Name
                                            </th>
                                            <th>
                                                Category
                                            </th>
                                            <th>
                                                Denomination
                                            </th>
                                            <th>
                                                Customer
                                            </th>
                                            <th>
                                                Reseller
                                            </th>
                                            <th>
                                                Total Sell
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
        <script type="text/javascript" src="../assets/bootstrap-datepicker/js/bootstrap-datepicker.js"></script>
        <script type="text/javascript" src="../assets/bootstrap-daterangepicker/date.js"></script>
        <script type="text/javascript" src="../assets/bootstrap-daterangepicker/daterangepicker.js"></script>
        <script src="../js/scripts.js"></script>
        <!-- END JAVASCRIPTS -->
    </div>
</asp:Content>
