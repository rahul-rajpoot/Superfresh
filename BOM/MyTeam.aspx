<%@ Page Title="" Language="C#" MasterPageFile="~/BOM/DynamicMember.master" AutoEventWireup="true"
    CodeFile="MyTeam.aspx.cs" Inherits="BOM_MyTeam" %>

<%@ Register Src="~/BOM/UserControl/DistributorDetails.ascx" TagPrefix="UserControl"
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






        $(document).ready(function () {
            GetSponsorList();
        });

        //_______________________________________________Get All Sponsor List _________________________________________


        function GetSponsorList() {
            var vars = 0, hash;
            var username = 0;
            var FilterT = "";
            var hashes = window.location.href.slice(window.location.href.indexOf('?') + 1).split('&');
            for (var i = 0; i < hashes.length; i++) {
                hash = hashes[i].split('=');
                if (hash[1] != null || hash[1] > 0) {
                    username = hash[1];
                    FilterT = hash[1];
                }
                else {
                    username = '<%=  Session["MaxReg"] %>';
                    FilterT = '<%=  Session["MaxReg"] %>';
                }

            }

            $.ajax({
                type: "POST",
                url: "../BOA/getData.asmx/GetCustomerList",
                data: "{RegNo:'" + username + "',FilterT:'" + FilterT + "' }",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: BindSponsorList,
                error: function (xhr, status, error) {

                }

            });
        }
        function BindSponsorList(ResultData) {
            var table = '';
            var jsonData = ResultData.d;
            for (var iCount = 0; iCount < jsonData.length; iCount++) {
                var row = '<tr>';
                row += '<td>' + (iCount + 1) + '</td>';
                row += '<td>' + jsonData[iCount].CustcardNo + '</td>';
                row += '<td>' + jsonData[iCount].CustName + '</td>';
//                row += '<td>' + jsonData[iCount].CustDOJ + '</td>';
                row += '<td>' + jsonData[iCount].CustDOA + '</td>';
                row += '<td>' + jsonData[iCount].SponsorID + '</td>';
                row += '<td><a href="TeamList.aspx?Tid=' + jsonData[iCount].CustregNo + '" target="_parent" style="color:Red;">' + jsonData[iCount].NoOfCust + '</a></td>';
//                row += '<td><a href="TeamStatus.aspx?Id=' + jsonData[iCount].CustregNo + '" target="_parent" style="color:Red;">' + jsonData[iCount].NoOfCust + '</a></td>';
                row += '<td><a href="TeamBusiness.aspx?Tid=' + jsonData[iCount].CustregNo + '" target="_parent" style="color:Red;">' + jsonData[iCount].TBusines + '</a></td>';
                row += '</tr>';
                table += row;
            }



            $('#RepMsg').html(table);
            $('#example').dataTable().val(table);

        }


        //_______________________________________________ Cancel Button _____________________________

        function Cancel() {
            window.location.assign("Default.aspx");
        }

        function callPrint() {
            w = window.open("printwelcome.htm?name=Downline List", "", "location=0,status=1,scrollbars=1,width=1000,height=650");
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
                        Downline List <small>View Member Downline List</small>
                    </h3>
                    <ul class="breadcrumb">
                        <li><a href="Default.aspx"><i class="icon-home"></i></a><span class="divider">&nbsp;</span>
                        </li>
                        <li><a href="#">Network Manager</a><span class="divider">&nbsp;</span></li>
                        <li><a href="SponsorList.aspx">My Team</a><span class="divider-last">&nbsp;</span></li>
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
            <asp:Literal ID="Literal_1" runat="server"></asp:Literal>
            <!-- Member Details Status CONTENT -->
            <UserControl:Distributor ID="Distributroid1" runat="server" />
            <!-- END Member Details Status CONTENT -->
            <div class="row-fluid">
                <div class="span12">
                    <div class="widget" style="display: none;">
                        <div class="widget-title">
                            <h4>
                                <i class="icon-credit-card"></i>Team Status</h4>
                            <span class="tools"><a href="javascript:;" class="icon-chevron-down"></a></span>
                        </div>
                        <div id="Div1">
                        </div>
                        <div class="widget-body">
                            <div class="form-horizontal">
                                <div class="span6">
                                    <div class="control-group">
                                        <label class="control-label" style="padding-left: 80px;">
                                            Filter</label>
                                        <div class="controls">
                                            <asp:DropDownList ID="ddlcaption" class="span8" TabIndex="-1" runat="server">
                                            </asp:DropDownList>
                                        </div>
                                    </div>
                                </div>
                                <div class="span6">
                                    <div id="div1_pincode" class="control-group">
                                        <!--Border Color-->
                                        <label class="control-label">
                                            <button type="button" id="btnlistvoucher" runat="server" onclick="Search_btnClick();"
                                                class="btn">
                                                <i class="icon-refresh icon-white"></i>&nbsp; Search</button>
                                        </label>
                                        <div class="controls input-icon">
                                        </div>
                                    </div>
                                </div>
                                <br clear="all">
                            </div>
                        </div>
                        <script>
                            function Search_btnClick() {
                                $("#<%=btnlistvoucher.ClientID%>").html('');
                                $("#<%=btnlistvoucher.ClientID%>").html('<img src="../assets/pre-loader/transparent_preloader1.GIF" />  &nbsp; Please Wait...');
                            }
                        </script>
                        <br clear="all">
                    </div>
                </div>
            </div>
            <!-- Sponosor LIST  -->
            <div class="row-fluid">
                <div class="span12">
                    <div class="widget">
                        <div class="widget-title">
                            <h4>
                                <i class="icon-list-ol"></i>My Team
                            </h4>
                            <span class="tools"><a href="#" onclick="tableToExcel('example', 'Downline LIST' , 'All Downline LIST')"
                                class="icon-download-alt element" data-original-title="Download" data-toggle="tooltip"
                                data-placement="top"></a><a href="javascript:;" class="icon-print element" data-original-title="Print"
                                    onclick="callPrint();" data-toggle="tooltip" data-placement="top"></a><a href="javascript:;"
                                        class="icon-chevron-down"></a></span>
                        </div>
                        <div class="widget-body" id="printT">
                            <%--<table width="100%">
                                <tr>
                                    <td colspan="4" align="left">
                                        <a href="javascript:history.go(-1)" class="btn btn-success">Go Back </a>
                                    </td>
                                    <td colspan="3" align="right">
                                        <a href="javascript:history.go(1)" class="btn btn-success">Go Forward </a>
                                    </td>
                                </tr>
                            </table>--%>
                            <div class="space15 text-center" id="RepProgressBar" style="padding-bottom: 10px;">
                            </div>
                            <table class="table table-striped table-hover table-bordered" id="example">
                                <thead>
                                    <tr style="background-color: #F0F0F0">
                                        <th>
                                            #
                                        </th>
                                        <th>
                                            IdeaCard No.
                                        </th>
                                        <th>
                                            Name
                                        </th>
                                      <%--  <th>
                                            DOJ
                                        </th>--%>
                                        <th>
                                            DOA
                                        </th>
                                        <th>
                                            Sp. IdeaCard No
                                        </th>
                                        <th>
                                            No Of Team
                                        </th>
                                         <th>
                                            Business
                                        </th>
                                    </tr>
                                </thead>
                                <tbody id="RepMsg">
                                </tbody>
                            </table>
                        </div>
                    </div>
                </div>
            </div>
            <!-- END Sponsor LIST -->
            <div id="DisableDiv">
            </div>
            <%--Success Div Begin--%>
            <%--  Success Div End--%>
        </div>
        <!-- END PAGE CONTAINER-->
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
    </span></span></span>
</asp:Content>
