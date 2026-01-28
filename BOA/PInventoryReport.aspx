<%@ Page Title="" Language="C#" MasterPageFile="~/BOA/AdminMaster.master" AutoEventWireup="true" CodeFile="PInventoryReport.aspx.cs" Inherits="BOA_PInventoryReport" %>

<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="cc1" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server">
    <!-- PAGE SPECIFIC SCRIPTS -->
    <link rel="stylesheet" type="text/css" href="../assets/bootstrap-daterangepicker/daterangepicker.css" />

    <script src="d_newdhr/js/jquery-2.1.3.js"></script>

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

    <script>

        var type_value = "SoldButNotJoin";
        //________________________________________________Document Ready _________________________________
        var WH = 0, MSS = 0, DSP = 0, MSP = 0, NSP = 0;
        var StoreID = 0;
        jQuery(document).ready(function () {
            $('#progressdiv').html('<img src="../img/progress_loading.GIF" />');
            setTimeout(function () { GetInventory(); }, 200);

        });

        //_______________________________________________ Filter BRID, Product Name   Date on Inventory List Button _________________________________________

        function FilterListEvoucherf() {
            var calender = $('#form-date-range').text();
            var kid = $('#sel1').val();
            var loginid = "";
            var type_value = "";
            //if ($('#ddlNSP').val() == 0)
            //{
            //    $('html, body').animate({ scrollTop: 0 }, '0.2');
            //    $('#errorDiv').show();
            //    $('#errorDiv').removeClass().addClass('alert alert-error');
            //    $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Required , </strong>Select HWSP.. !!");
            //    return;
            //}
            $('#errorDiv').hide();
            GetInventory();
        }
        var parm = '';
        var statename = '';
        function GetInventory() {
            $('#example').dataTable().fnDestroy();
            var pname = "";

            //var calender = "";
            //var calender1 = "";
            var calender = "01/01/1990";// $('#ctl00_ContentPlaceHolder1_datepicker').val();
            var calender1 = "01/01/2020";// $('#ctl00_ContentPlaceHolder1_datepicker1').val();

            StoreID = "3";

            $.ajax({
                type: "POST",
                url: "getSellerData.asmx/GetInventory",
                data: "{Pname:'" + pname + "', DateFrom:'" + calender + "', DateTO:'" + calender1 + "',StoreID:'" + StoreID + "'}",
                //data: "{}",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: BindListInventory,
                error: function (xhr, status, error) {

                }

            });
        }
        function BindListInventory(msg) {

            var table = '';
            var jsonData = msg.d;
            $('#example').dataTable().fnDestroy();
            for (var iCount = 0; iCount < jsonData.length; iCount++) {
                var row = '<tr>';

                row += '<td>' + (iCount + 1) + '</td>';
                row += '<td  style="text-align:right;">' + jsonData[iCount].SKUNO + '</td>';
                row += '<td>' + jsonData[iCount].Pname + '</td>';
                row += '<td> ' + jsonData[iCount].StoreName + '</td>';
                // row += '<td class="hidden-phone" style="text-align:right;">' + jsonData[iCount].OpenQTY + '</td>';
                row += '<td  class="hidden-phone" style="text-align:right;">' + jsonData[iCount].InQTY + '</td>';
                row += '<td class="hidden-phone" style="text-align:right;">' + jsonData[iCount].OUTQTY + '</td>';
                row += '<td class="hidden-phone" style="text-align:right;">' + jsonData[iCount].OnOrder + '</td>';
                row += '<td  class="hidden-phone" > <a target="_blank" href="ProductIvnStatement.aspx?id=' + jsonData[iCount].pid + '&SP=' + StoreID + '">' + jsonData[iCount].StockQTY + '</a></td>';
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
            w = window.open("Print-Welcome?name=Inventory List", "", "location=0,status=1,scrollbars=1,width=1000,height=650");
            w.moveTo(0, 0);
        }
    </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">

    <!-- BEGIN PAGE -->
    <div class="main-content">
        <div class="breadcrumbs">
            <ul>
                <li><a href="Default.aspx" title="">Dashboard</a></li>
                <li><a href="#" title="">Store Manager</a></li>
                <li><a href="#" title="">Inventory Status</a></li>
            </ul>
        </div>
        <div class="heading-sec">
            <div class="row">
                <div class="col-md-4 column">
                    <div class="heading-profile">
                        <h2>Inventory Report</h2>
                        <span>Inventory List</span>
                    </div>
                </div>
                <div class="col-md-8 column">
                    <div class="top-bar-chart hidden">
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

        <div class="panel-content ng-scope">
            <div id="main-content">
                <!-- BEGIN PAGE CONTAINER-->
                <div class="contain">
                    <!-- BEGIN PAGE HEADER-->
                    <div class="row-fluid" style="display: none;">
                        <div class="span12">
                            <h3 class="page-title">Inventory Status
                            </h3>
                            <ul class="breadcrumb">
                                <li><a href="Dashboard"><i class="icon-home"></i></a><span class="divider">&nbsp;</span> </li>
                                <li>Inventory Report<span class="divider">&nbsp;</span></li>
                                <li>Inventory Status<span class="divider-last">&nbsp;</span></li>
                                <li class="pull-right search-wrap">
                                    <form class="hidden-phone" action="MemberSearch.aspx" method="get">
                                        <div class="search-input-area">
                                            <input id="Quick_member_Serch" class="search-query" type="text" placeholder="Quick Member Search">
                                            <i class="icon-search" id="btn_QuickMemberSearch"></i>
                                        </div>
                                    </form>
                                </li>
                            </ul>
                            <!-- END PAGE TITLE & BREADCRUMB-->
                        </div>
                    </div>

                    <!-- END FORM-->
                    <!-- EVOUCHER LIST  -->

                    <div class="row">
                        <div class="col-md-12">
                            <div class="inbox-sec">
                                <div class="row">

                                    <div class="col-sm-12">
                                        <div class="inbox-lists">

                                            <div class="inbox-action mainheading">

                                                <h4><i class="fa fa-list"></i>Inventory List</h4>
                                            </div>

                                            <div class="mesages-lists">

                                                <div class="slimScrollDiv" style="position: relative; overflow: hidden; width: 100%;">

                                                    <div class="rowa">
                                                        <div class="col-sm-12">
                                                            <div class="table-d">
                                                                <div class="widget-body" id="printT">
                                                                    <table class="table table-bordered table-hover" id="example">
                                                                        <thead>
                                                                            <tr style="background-color: #F0F0F0">
                                                                                <th style="width: 2%">#
                                                                                </th>
                                                                                <th style="width: 8%">SKU No.
                                                                                </th>
                                                                                <th style="width: 20%">Product Name
                                                                                </th>
                                                                                <th style="width: 18%">Store-Name
                                                                                </th>
                                                                                <%--<th class="hidden-phone" style="width: 10%">
                                            From Date
                                        </th>--%>
                                                                                <%-- <th class="hidden-phone" style="width: 10%">
                                            To Date
                                        </th>--%>
                                                                                <%--<th class="hidden-phone" style="width: 8%">Opening Qty.
                                                                                </th>--%>
                                                                                <th class="hidden-phone" style="width: 8%">In Qty.
                                                                                </th>
                                                                                <th class="hidden-phone" style="width: 8%">Out Qty.
                                                                                </th>
                                                                                <th class="hidden-phone" style="width: 8%">On Order Qty.
                                                                                </th>
                                                                                <th style="width: 8%">&nbsp;Current Qty.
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
                                            </div>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                    <!-- END EVOUCHER LIST -->
                    <!-- END PAGE CONTENT-->
                </div>
                <!-- END PAGE CONTAINER-->
            </div>
        </div>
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
</asp:Content>