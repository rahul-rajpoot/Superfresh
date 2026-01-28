<%@ Page Title="" Language="C#" MasterPageFile="~/BOA/AdminMaster.master" AutoEventWireup="true" CodeFile="SponsorList.aspx.cs" Inherits="BOA_SponsorList" %>

<%@ Register Src="~/BOA/UserControl/DistributorDetails.ascx" TagPrefix="uc1" TagName="DistributorDetails" %>


<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server">
        <script src="https://ajax.googleapis.com/ajax/libs/jquery/3.3.1/jquery.min.js"></script>

    <script>
        //________________________________________________ Document ready _________________________________
        var CurrencyCode = '<%= Session["A_CurrencyCode"] %>';
        var CurrencyRate = '<%= Session["A_CurrencyRate"] %>';
        var CurrencySymbol = '<%= Session["A_CurrencySymbol"] %>';
        $(document).ready(function () {
            GetSponsorList('<%= Session["MloginiD"] %>');
        });

        function GetSponsorList(username) {

            $.ajax({
                type: "POST",
                url: "getData.asmx/GetSponsorList",
                data: "{loginid:'" + username + "' }",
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
            $('#example').dataTable().fnDestroy();
            for (var iCount = 0; iCount < jsonData.length; iCount++) {
                var row = '<tr>';
                row += '<td>' + (iCount + 1) + '</td>';
                row += '<td><a onclick="GetAnchorValue(this);"  href="ProfileView.aspx?id=' + jsonData[iCount].regNo +'"  >' + jsonData[iCount].Loginid + '</a>  <span class="hidden-desktop hidden-tablet"><br/>on ' + jsonData[iCount].regDate + '</span></td>';
                row += '<td class="hidden-phone">' + jsonData[iCount].fullName + '</td>';
                row += '<td>' + jsonData[iCount].kitcode + '</td>';
                row += '<td class="hidden-phone">' + jsonData[iCount].regDate + '</td>';
                row += '<td>' + jsonData[iCount].mobileNo + '</td>';
                //row += '<td>' + jsonData[iCount].BoardName + '</td>';
                row += '<td>' + jsonData[iCount].emailid + '</td>';
                row += '<td>' + jsonData[iCount].SponsorCount + '</td>';
                row += '<td><span class="badge ' + jsonData[iCount].colorclass + '">' + jsonData[iCount].statusconf + '</span></td>';
                row += '</tr>';
                table += row;
            }
            $('#repMsg').html(table);
            $('#example').dataTable().val(table);
            $('#DisableDiv').html("");
            // $('#progressicon_text').html("");

        }

        //_______________________________________________ Cancel Button _____________________________

        function Cancel() {
            window.location.assign("ADefault.aspx");
        }
    </script>
    <script>
        //_______________________________________________ Print _________________________________________

        function callPrint() {
            w = window.open("printwelcome.htm?Direct Introducer List", "", "location=0,status=1,scrollbars=1,width=1000,height=650");
            w.moveTo(0, 0);
        }
    </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">

    <div class="main-content">
        <div class="breadcrumbs">
            <ul>
                <li><a href="Default.aspx" title="">Home</a></li>
                <li><a href="#" title="">Network Manager</a></li>
                <li><a href="#" title="">Introducer List</a></li>
            </ul>
        </div>
        <div class="heading-sec">
            <div class="row">
                <div class="col-md-4 column">
                    <div class="heading-profile">
                        <h2>Network Manager</h2>
                       <small>Introducer List</small>
                    </div>
                </div>
                <div class="col-md-8 column hidden">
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


        <uc1:DistributorDetails runat="server" ID="DistributorDetails" />

        <div class="panel-content ng-scope">
             <div class="row">
                <div class="col-md-12">
                    <div class="inbox-sec">
                        <div class="row">
                            <div class="col-sm-12">
                                <div class="inbox-lists">

                                    <div class="inbox-action mainheading">
                                        <div class="row">
                                            <div class="col-sm-12">
                                                <h4><i class="fa fa-list"></i>Introducer List</h4>
                                            </div>                                       
                                        </div>
                                    </div>

                                    <div class="mesages-lists">

                                        <div class="slimScrollDiv" style="position: relative; overflow: hidden; width: 100%;">
                                            <div class="row"></div>

                                            <div class="row">
                                                <div class="col-sm-12">
                                                    <div class="table-d">
                                                        <div class="table-responsive">
                                                                <table class="table table-bordered table-hover" id="example" style="width: 100%;">
                                                                <thead>
                                                                    <tr style="background-color: #F0F0F0">
                                                                        <th>#
                                                                        </th>
                                                                        <th>User Name
                                                                        </th>
                                                                        <th >Name
                                                                        </th>
                                                                        <th>Package
                                                                        </th>

                                                                        <th class="hidden-phone">DOJ
                                                                        </th>
                                                                        <th>Mobile
                                                                        </th>
                  <%--                                                      <th>City
                                                                        </th>--%>
                                                                        <th>Email ID
                                                                        </th>
                                                                        <th>
                                                                          Directs
                                                                        </th>
                                                                        <th>Status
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
                                               
                                            <!-- END Introducer LIST -->
                                            <div id="DisableDiv">
                                            </div>
                    
                                        </div>
                                        <!-- END PAGE CONTAINER-->
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
             </div>
        </div>
    </div>    
</asp:Content>