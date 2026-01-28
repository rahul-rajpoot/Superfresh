<%@ Page Title="" Language="C#" MasterPageFile="~/BOA/adminDynamic.master" AutoEventWireup="true"
    CodeFile="Member_Reward.aspx.cs" Inherits="BOM_Member_Reward" %>

<%@ Register Src="~/BOA/UserControl/DistributorDetails.ascx" TagPrefix="UserControl"
    TagName="Distributor" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server">
    <!-- PAGE SPECIFIC SCRIPTS -->
    <link rel="stylesheet" href="../assets/data-tables/DT_bootstrap.css" />
    <!--- PAGE SPECIFIC SCRIPTS ENDS -->
    <link href="http://ajax.googleapis.com/ajax/libs/jqueryui/1.8.1/themes/base/jquery-ui.css"
        rel="stylesheet" type="text/css" />
    <%-- <script type="text/javascript" src="http://ajax.googleapis.com/ajax/libs/jquery/1.4.2/jquery.min.js"></script>  --%>
    <script type="text/javascript" src="http://ajax.googleapis.com/ajax/libs/jqueryui/1.8.1/jquery-ui.min.js"></script>
    <style>
        .DisplayNone
        {
            display: none;
        }
    </style>
    <script>
        var CurrencyCode = '<%= Session["CurrencyCode"] %>';
        var CurrencyRate = '<%= Session["CurrencyRate"] %>';
        var CurrencySymbol = '<%= Session["CurrencySymbol"] %>';
        //________________________________________________ Document ready _________________________________

        $(document).ready(function () {
            GetOReward();
        });

        //_______________________________________________Get Orange grahak Reward List _________________________________________
        function GetOReward() {
            var username = '<%=  Session["Mloginid"] %>';
            $.ajax({
                type: "POST",
                url: "getdata.asmx/RewardForOgrahak",
                data: "{loginid:'" + username + "'}",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: BindORewarda,
                error: function (xhr, status, error) {
                    alert(error);
                }
            });
        }

        function BindORewarda(ResultDataO) {
            var table = '';
            var jsonData = ResultDataO.d;

            for (var iCount = 0; iCount < jsonData.length; iCount++) {
                var row = '<tr>';
                row += '<td class="hidden-phone">' + jsonData[iCount].rlevelO + '</td>'; if (iCount > 0) {
                    row += '<td class="hidden-phone">+' + jsonData[iCount].targetpointO + '</td>';

                }
                else {
                    row += '<td class="hidden-phone">' + jsonData[iCount].targetpointO + '</td>';
                }
                row += '<td class="hidden-phone">' + jsonData[iCount].totaltargetpointO + '</td>';
                row += '<td class="hidden-phone">' + jsonData[iCount].RPleftO + '</td>';
                row += '<td class="hidden-phone">' + jsonData[iCount].RPrightO + '</td>';
                row += '<td class="hidden-phone">' + jsonData[iCount].RpachivedO + '</td>';
                row += '<td class="hidden-phone">' + jsonData[iCount].RpRemainingO + '</td>';
                // row += '<td class="hidden-phone">' + jsonData[iCount].RPtotalO + '</td>';
                //row += '<td class="hidden-phone">' + jsonData[iCount].RPdRemaininigO + '</td>';
                row += '<td class="hidden-phone">' + jsonData[iCount].RPgiftO + '</td>';
                row += '<td><span class="label label-' + jsonData[iCount].colorclass + '">' + jsonData[iCount].RPstatusO + '</span></td>';
                //                row += '<td>' + (jsonData[iCount].TotalIncome * '<%= Session["CurrencyRate"] %>').toFixed(2) + '</td>';
                //                row += '<td>' + (jsonData[iCount].TdsDeducted * '<%= Session["CurrencyRate"] %>').toFixed(2) + '</td>';
                row += '</tr>';
                table += row;
            }
            $('#repMsg').html(table);
            $('#example').dataTable().val(table);
            $('#DisableDiv').html("");
        }

        //_______________________________________________ Cancel Button _____________________________

        function Cancel() {
            window.location.assign("Default.aspx");
        }

        function callPrint() {
            w = window.open("printwelcome.htm?name=Reward List ", "", "location=0,status=1,scrollbars=1,width=1000,height=650");
            w.moveTo(0, 0);
        }

        function callPrint1() {
            w = window.open("printwelcome1.htm?name=Reward List", "", "location=0,status=1,scrollbars=1,width=1000,height=650");
            w.moveTo(0, 0);
        }

        function callPrint2() {
            w = window.open("printwelcome2.htm?name=Reward List", "", "location=0,status=1,scrollbars=1,width=1000,height=650");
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
                    <h3 class="page-title">
                        Reward and Award <small>View Reward and Award</small>
                    </h3>
                    <ul class="breadcrumb">
                        <li><a href="Default.aspx"><i class="icon-home"></i></a><span class="divider">&nbsp;</span>
                        </li>
                        <li><a href="#">Member Wise</a><span class="divider">&nbsp;</span></li>
                        <li><a href="member_reward.aspx">Reward and Award</a><span class="divider-last">&nbsp;</span></li>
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
            <!-- END PAGE HEADER-->
            <div id="errorDiv">
            </div>
            <!-- Member Details Status CONTENT -->
            <UserControl:Distributor ID="Distributroid1" runat="server" />
            <!-- END Member Details Status CONTENT -->
            <!-- Sponosor LIST  -->
            <div class="row-fluid">
                <div class="span12">
                    <div class="widget">
                        <div class="widget-title">
                            <h4>
                                <i class="icon-list-ol"></i>Member Reward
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
                                        <th rowspan="2" valign="middle" style="padding-left: 5px; width: 56px !important">
                                            Reward Level
                                        </th>
                                        <th align="center" colspan="6" style="text-align: center; padding-left: 25px;">
                                            Reward Point
                                        </th>
                                        <%-- <th align="center" valign="top" colspan="2" style="border-left: 1px solid white;
                                            text-align: center; width: 18%;">
                                            Duration(Days)
                                        </th>--%>
                                        <th align="center" rowspan="2" valign="middle">
                                            Gift
                                        </th>
                                        <th align="center" rowspan="2" valign="middle">
                                            Status
                                        </th>
                                    </tr>
                                    <tr style="background-color: #F0F0F0">
                                        <th align="right" style="padding-right: 2px;">
                                            Target RP
                                        </th>
                                        <th align="right" style="padding-right: 2px;">
                                            Target Total RP
                                        </th>
                                        <th align="right" style="padding-right: 2px;">
                                            LEFT
                                        </th>
                                        <th align="right" style="padding-right: 2px;">
                                            RIGHT
                                        </th>
                                        <th align="right" style="padding-right: 2px;">
                                            Achieved
                                        </th>
                                        <th align="right" style="padding-right: 2px;">
                                            Remaining
                                        </th>
                                        <%-- <th align="center" valign="top" style="width: 13%;">
                                            Total
                                        </th>
                                        <th align="center" valign="top" style="width: 13%;">
                                            Remaining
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
            <div id="DisableDiv">
            </div>
        </div>
    </div>
    <!-- END PAGE -->
    <!-- END FOOTER -->
    <!-- BEGIN JAVASCRIPTS -->
    <!-- Load javascripts at bottom, this will reduce page load time -->
    <!-- ie8 fixes -->
    <!--[if lt IE 9]>
   <script src="js/excanvas.js"></script>
   <script src="js/respond.js"></script>
   <![endif]-->
    <script type="text/javascript" src="../assets/data-tables/jquery.dataTables.js"></script>
    <script type="text/javascript" src="../assets/data-tables/DT_bootstrap.js"></script>
    <!-- END JAVASCRIPTS -->
</asp:Content>
