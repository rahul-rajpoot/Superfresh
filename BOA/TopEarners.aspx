<%@ Page Title="" Language="C#" MasterPageFile="~/BOA/AdminMaster.master" AutoEventWireup="true" CodeFile="TopEarners.aspx.cs" Inherits="BOA_TopEarners" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server">
    <script type="text/javascript">
        var postfix = 0;
        jQuery(document).ready(function () {

            postfix = document.getElementById("<%=hdfPayoutno.ClientID %>").value;

            //----------------- Get query string
            params = getParams();
            RequestedID = unescape(params["id"]);

            // Hide Query String
            var uri = window.location.toString();
            if (uri.indexOf("?") > 0) {
                var clean_uri = uri.substring(0, uri.indexOf("?"));
                window.history.replaceState({}, document.title, clean_uri);
            }

            $('#txtgrid').show();
            $('#progressdiv').html('<img src="../img/progress_loadings.GIF" />');
            setTimeout(function () {
                getPayoutIncome(RequestedID);
            }, 200);

        });
        //___________________ get query string
        function getParams() {
            var idx = document.URL.indexOf('?');
            var params = new Array();
            if (idx != -1) {
                var pairs = document.URL.substring(idx + 1, document.URL.length).split('&');
                for (var i = 0; i < pairs.length; i++) {
                    nameVal = pairs[i].split('=');
                    params[nameVal[0]] = nameVal[1];
                }
            }
            else {

                window.location.assign("getPayids.aspx?id=TE")
            }

            return params;
        }

        //_________________________Bind Grid_________________________
        function getPayoutIncome(payid) {
            $.ajax({
                type: "POST",
                url: "getData.asmx/getTopEarner",
                data: "{payid:'" + payid + "'}",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: BindActivetionRequest1,
                error: function (xhr, status, error) {

                }

            });
        }
        function BindActivetionRequest1(msg) {

            var table = '';
            var table1 = '';
            var jsonData = msg.d;
            //
            for (var iCount = 0; iCount < jsonData.length; iCount++) {
                var row = '<tr>';
                row += '<td >' + (iCount + 1) + '</td>';
                row += '<td>' + jsonData[iCount].Loginid + '</td>';
                row += '<td>' + jsonData[iCount].fullName + '</td>';
                row += '<td style="text-align:right;">' + jsonData[iCount].payid + '</td>';
                row += '<td style="text-align:right;">' + jsonData[iCount].totalincome + '</td>';
                row += '<td style="text-align:right;">' + jsonData[iCount].netpayble + '</td>';
                //                row += '<td><input type="checkBox" name="check_list2"  value=' + jsonData[iCount].Loginid + '></td>';
                row += '</tr>';
                table += row;
            }
            $('#repMsg').html(table);
            $('#example').dataTable().val(table);
            $('#progressdiv').html("");
            for (var iCount = 0; iCount < jsonData.length; iCount++) {
                var row1 = '<tr>';

                row1 += '<td>' + jsonData[iCount].fullName + '</td>';
                row1 += '<td>' + jsonData[iCount].Mobile + '</td>';
                row1 += '<td colspan="2"   style="text-align:right;">' + jsonData[iCount].totalincome + '</td>';

                row1 += '</tr>';
                table1 += row1;
            }
            $('#hidexeel').html(table1);
            $('#exampleTable').dataTable().val(table1);

        }

        function abcd() {

            tableToEx('exampleTable', 'SMS Export Payout' + postfix + '', '')
        }

        function callPrint() {
            w = window.open("printwelcome.htm?name=Payout Report", "", "location=0,status=1,scrollbars=1,width=1000,height=650");
            w.moveTo(0, 0);
        }
        function Reset() {

        }
        var tableToEx = (function () {
            var uri = 'data:application/vnd.ms-excel;base64,'
                , template = '<html xmlns:o="urn:schemas-microsoft-com:office:office" xmlns:x="urn:schemas-microsoft-com:office:excel" xmlns="http://www.w3.org/TR/REC-html40"><head><!--[if gte mso 9]><xml><x:ExcelWorkbook><x:ExcelWorksheets><x:ExcelWorksheet><x:Name>{worksheet}</x:Name><x:WorksheetOptions><x:DisplayGridlines /></x:WorksheetOptions></x:ExcelWorksheet></x:ExcelWorksheets></x:ExcelWorkbook></xml><![endif]--></head><body><table>{table}</table></body></html>'
                , base64 = function (s) { return window.btoa(unescape(encodeURIComponent(s))) }
                , format = function (s, c) {
                    return s.replace(/{(\w+)}/g, function (m, p) { return c[p]; })

                }

            return function (table, name, tableheader) {
                if (!table.nodeType) table = document.getElementById(table)
                var ctx = { worksheet: name || 'Worksheet', table: '<caption>' + tableheader + '</caption>' + table.innerHTML }
                window.location.href = uri + base64(format(template, ctx))
            }
        })()
    </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">
    <!-- Top Bar -->
    <header class="side-header light-skin opened-menu">
        <div class="admin-details">
            <span>
                <img src="images/resource/admin.jpg" alt="" /></span>
            <h3>John doe</h3>
            <i>Web CODER</i>
            <h5 class="admin-status online">Online</h5>
        </div>
        <div class="menu-scroll">
            <div class="side-menus">
                <span>MAIN LINKS</span>
                <nav>
                    <ul>
                        <li class=" menu-item-has-children active"><a href="#"><i class="la la-dashboard"></i><span class="menu-title">Dashboard</span></a></li>
                        <li class=" menu-item-has-children"><a href="#"><i class="la la-shopping-cart"></i><span class="menu-title">Shopping</span></a>
                            <ul>
                                <li><a href="#">Order Now</a> </li>
                                <li><a href="#">Purchased List</a> </li>
                                <li><a href="#">Delivery Report</a> </li>
                            </ul>
                        </li>
                        <li class=" menu-item-has-children"><a href="#"><i class="la la-user"></i><span class="menu-title">Profile Manager</span></a>
                            <ul>
                                <li><a href="#">Sponsor New </a></li>
                                <li><a href="#">View Profile </a></li>
                                <li><a href="#">Edit Profile</a></li>
                                <li><a href="#">Welcome Letter</a></li>
                            </ul>
                        </li>
                        <li class=" menu-item-has-children"><a href="#"><i class="la la-sitemap"></i><span class="menu-title">Genealogy</span></a>
                            <ul>
                                <li><a href="#">Personal Tree</a></li>
                                <li><a href="#">Sponsor List</a></li>
                                <li><a href="#">Total Team</a></li>
                            </ul>
                        </li>
                        <li class=" menu-item-has-children"><a href="#"><i class="la la-signal"></i><span class="menu-title">Board Report</span></a>
                            <ul>
                                <li><a href="#">Personal Board</a></li>
                            </ul>
                        </li>
                        <li class=" menu-item-has-children"><a href="#"><i class="la la-money"></i><span class="menu-title">Transaction History</span></a>
                            <ul>
                                <li><a href="#">Payout Request</a></li>
                                <li><a href="#">Transaction History</a></li>
                            </ul>
                        </li>
                        <li class=" menu-item-has-children"><a href="#"><i class="la la-google-wallet"></i><span class="menu-title">Wallet</span></a>
                            <ul>
                                <li><a href="#">E-wallet</a></li>
                                <li><a href="#">C-wallet</a></li>
                                <li><a href="#">Report</a></li>
                            </ul>
                        </li>
                        <li class=" menu-item-has-children"><a href="#"><i class="la la-envelope"></i><span class="menu-title">Message Center</span></a>
                            <ul>
                                <li><a href="#">Inbox</a></li>
                                <li><a href="#">Compose </a></li>
                                <li><a href="#">Sent </a></li>
                            </ul>
                        </li>
                        <li class=" menu-item-has-children"><a href="#"><i class="la la-phone"></i><span class="menu-title">Support Center</span></a></li>
                    </ul>
                </nav>
            </div>
        </div>
        <!-- Menu Scroll -->
    </header>

    VP

    <div class="main-content">
        <div class="breadcrumbs">
            <ul>
                <li><a href="#/" title="">Home</a></li>
                <li><a href="#/" title="">Dashboard</a></li>
            </ul>
        </div>
        <div class="heading-sec">
            <div class="row">
                <div class="col-md-4 column">
                    <div class="heading-profile">
                        <h2>Manage Brand</h2>
                        <span>Manage your Brand</span>
                    </div>
                </div>
                <div class="col-md-8 column">
                    <div class="top-bar-chart">
                        <div class="quick-report">
                            <div class="quick-report-infos">
                                <p>Total Business</p>
                                <h3>$21,561.21</h3>
                            </div>
                            <span class="bar2">5,7,4,6,9,10,13,6,5,4,7,6,5,3</span>
                        </div>
                        <div class="quick-report">
                            <div class="quick-report-infos">
                                <p>Amount Distributed</p>
                                <h3>17,561</h3>
                            </div>
                            <span class="bar">2,3,7,4,6,9,5,4,3,4,6,4,2</span>
                        </div>
                    </div>
                    <!-- Top Bar Chart -->
                </div>
            </div>
        </div>
        <!-- Top Bar Chart -->

        <!-- Panel Content -->

        <div class="panel-content ng-scope">
            <div id="main-content">
                <!-- BEGIN PAGE CONTAINER-->
                <div class="container-fluid">
                    <!-- BEGIN PAGE HEADER-->
                    <div class="row-fluid">
                        <div class="span12">
                            <h3 class="page-title">Top Earner Weekly <small></small>
                            </h3>
                            <ul class="breadcrumb">
                                <li><a href="Default.aspx"><i class="icon-home"></i></a><span class="divider">&nbsp;</span>
                                </li>
                                <li><a href="#">Payout Wise</a><span class="divider">&nbsp;</span></li>
                                <li><a href="#">Top Earner Weekly</a><span class="divider-last">&nbsp;</span></li>
                                <li class="pull-right search-wrap">
                                    <div class="search-input-area">
                                        <input id="Quick_member_Serch" class="search-query" placeholder="Quick Member Search"
                                            type="text">
                                        <i class="icon-search" id="btn_QuickMemberSearch"></i>
                                    </div>
                                </li>
                            </ul>
                        </div>
                    </div>
                    <!-- END PAGE HEADER-->
                    <!-- BEGIN PAGE CONTENT-->
                    <!-- BEGIN FORM-->
                    <div class="form-horizontal">
                        <!-- EVOUCHER DETAILS -->
                        <div class="row-fluid">
                            <div class="span12">
                                <div class="widget">
                                    <div class="widget-title">
                                        <h4>
                                            <i class="icon-edit"></i>Top Earner Weekly
                                        </h4>
                                        <span class="tools"><a href="javascript:;" id="A1" class="icon-chevron-down"></a>
                                        </span>
                                    </div>
                                    <div id="progressdiv">
                                    </div>
                                    <div class="widget-body" id="ManageProductBox" style="min-height: 50px">
                                        <div class="widget-body  form-horizontal">
                                            <div class="span12" style="vertical-align: top">
                                                <div id="div1" class="control-group" style="vertical-align: middle;">
                                                    <label class="control-label" style="vertical-align: top;">
                                                        Payout</label>
                                                    <div class="controls input-icon">
                                                        <asp:Label ID="lblPayout" runat="server"></asp:Label>
                                                        <asp:HiddenField runat="server" ID="hdfPayoutno" />
                                                    </div>
                                                    <br />
                                                </div>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                            </div>
                            <!-- END Enter Evoucher -->
                            <br clear="all">
                            <div id="error_Div2" runat="server">
                            </div>
                            <div id="error_bal">
                            </div>
                        </div>
                        <div class="row-fluid" id="txtgrid">
                            <div class="span12">
                                <div class="widget">
                                    <div class="widget-title">
                                        <h4>
                                            <i class="icon-list-ol"></i>Top Earner Report
                                        </h4>
                                        <span class="tools"><a href="javascript:;" class="icon-download-alt element" onclick="abcd();"
                                            id="asde" data-original-title="Download SMS Excel" data-toggle="tooltip" data-placement="top"></a><a href="javascript:;" class="icon-download-alt element" onclick="tableToExcel('example', ' Weekly Payout PayWise Report ' , '  Weekly Payout PayWise Report')"
                                                data-original-title="Download" data-toggle="tooltip" data-placement="top"></a><a
                                                    href="javascript:;" class="icon-print element" data-original-title="Print" onclick="callPrint();"
                                                    data-toggle="tooltip" data-placement="top"></a><a href="javascript:;" class="icon-chevron-down"></a>
                                            <!--<a href="javascript:;" class="icon-remove"></a>-->
                                        </span>
                                    </div>
                                    <div class="widget-body" style="overflow-x: scroll; overflow-y: hidden;" id="printT">
                                        <table class="table table-bordered table-hover" id="example">
                                            <thead>
                                                <tr style="background-color: #F0F0F0">
                                                    <th>#
                                                    </th>
                                                    <th>Username
                                                    </th>
                                                    <th class="hidden-phone">Name
                                                    </th>
                                                    <th class="hidden-phone">Payout
                                                    </th>
                                                    <th class="hidden-phone">Total Income
                                                    </th>
                                                    <th class="hidden-phone">Net Payble
                                                    </th>
                                                </tr>

                                            </thead>
                                            <tbody id="repMsg">
                                            </tbody>
                                        </table>
                                    </div>
                                    <table class="table table-bordered table-hover" style="display: none;" id="exampleTable">
                                        <thead>
                                            <tr style="background-color: #F0F0F0">
                                                <th>Name
                                                </th>
                                                <th>Mobile No
                                                </th>
                                                <th colspan="2">Total Income
                                                </th>
                                            </tr>
                                        </thead>
                                        <tbody id="hidexeel">
                                        </tbody>
                                    </table>
                                </div>
                            </div>
                        </div>
                    </div>
                    <!-- END PAGE CONTAINER-->
                </div>
                <!-- END JAVASCRIPTS -->
            </div>
        </div>
    </div>
</asp:Content>
