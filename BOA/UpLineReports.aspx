<%@ Page Title="" Language="C#" MasterPageFile="~/BOA/AdminMaster.master" AutoEventWireup="true" CodeFile="UpLineReports.aspx.cs" Inherits="BOA_UpLineReports" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server">
    <script>
        jQuery(document).ready(function () {
            Searchuser();

        });
        function getPendingdispatch(username) {

            $.ajax({
                type: "POST",
                url: "../BOA/getData.asmx/GetMemberUpline",
                data: "{username:'" + username + "' }",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: BindActivetionRequest,
                error: function (xhr, status, error) {

                }
            });
        }
        function BindActivetionRequest(msg) {

            var table = '';
            var jsonData = msg.d;
            $('#abcd').dataTable().fnDestroy();
            for (var iCount = 0; iCount < jsonData.length; iCount++) {

                var row = '<tr>';
                row += '<td>' + (iCount + 1) + '</td>';
                row += '<td class="hidden-phone">' + jsonData[iCount].Username + '</td>';
                row += '<td class="hidden-phone">' + jsonData[iCount].gp1 + '</td>';
                row += '<td> ' + jsonData[iCount].changestatus + '</td>';
                row += '<td> ' + jsonData[iCount].ppm5 + '</td>';
                row += '<td class="hidden-phone">' + jsonData[iCount].states + '</td>';
                row += '<td class="hidden-phone">' + jsonData[iCount].gp2 + '</td>';
                row += '</tr>';
                table += row;

            }
            $('#repMsg').html(table);
            $('#progressdiv').html("");
            $('#abcd').dataTable().val(table);
        }

        function Reset() {

        }

        function Searchuser() {
            $(".autosuggest1").autocomplete({
                source: function (request, response) {
                    $.ajax({
                        type: "POST",
                        contentType: "application/json; charset=utf-8",
                        url: "getdata.asmx/GetAutoCompleteuser",
                        data: "{'username':'" + $('#ctl00_ContentPlaceHolder1_txtUserName').val() + "'}",
                        dataType: "json",
                        success: function (data) {
                            response(data.d);
                        },
                        error: function (result) {

                        }
                    });
                }
            });
        }

        function FilterListProductOrder() {

            if ($('#ctl00_ContentPlaceHolder1_txtUserName').val() == "") {
                $('html, body').animate({ scrollTop: 0 }, '0.2');
                $('#errorDiv').show();
                $('#errorDiv').removeClass().addClass('alert alert-error');
                $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Warning , </strong>Please Enter User Name!!");
                return;
            }
            else {
                $('#errorDiv').hide();
            }

            var username = $('#ctl00_ContentPlaceHolder1_txtUserName').val();

            $('#progressdiv').html('<img src="../img/progress_loadings.GIF" />');
            setTimeout(function FilterListProductOrder() { getPendingdispatch(username) }, 100);
        }
        function callPrint() {
            w = window.open("printwelcome.htm?name=Team List", "", "location=0,status=1,scrollbars=1,width=1000,height=650");
            w.moveTo(0, 0);
        }

        function checkQD() {
            checkqd = $("input[type='checkbox'].messageCheckbox1:checked").val() ? 1 : 0;

        }

        function checkQDirector() {
            var desig = $('#ctl00_ContentPlaceHolder1_Select2').val();
            if (desig >= 7) {
                $('#spdirector').show();
                $('#chkspan').show();
                checkqd = 0;

            }
            else {
                checkqd = 0;

                $('#spdirector').hide();
                $('#chkspan').hide();
                $('#uniform-Checkbox1').removeClass("focus");
                $("#Checkbox1").parent("span").removeClass();
                $("#Checkbox1").removeAttr('checked')
                $('#uniform-ctl00_ContentPlaceHolder1_radio1').removeClass("focus");
                $("#ctl00_ContentPlaceHolder1_radio1").parent("span").removeClass();
                $("#ctl00_ContentPlaceHolder1_radio1").removeAttr('checked')
            }

        }
    </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">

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
                            <h3 class="page-title">Up-Line Member<small>View your Up-Line Member.</small>
                            </h3>
                            <ul class="breadcrumb">
                                <li><a href="Default.aspx"><i class="icon-home"></i></a><span class="divider">&nbsp;</span><a href="javascript:;">Report </a><span class="divider">&nbsp;</span><a href="teamlist.aspx">Up-Line Member</a><span class="divider-last">&nbsp;</span></li>
                                <li class="pull-right search-wrap">
                                    <form class="hidden-phone" action="MemberSearch.aspx" method="get">
                                        <div class="search-input-area">
                                            <input id="Quick_member_Serch" class="search-query" type="text" placeholder="Quick Customer Search">
                                            <i class="icon-search" id="btn_QuickMemberSearch"></i>
                                        </div>
                                    </form>
                                </li>
                            </ul>
                            <!-- END PAGE TITLE & BREADCRUMB-->
                        </div>
                    </div>
                    <%--<UserControl:Distributor ID="Distributroid1" runat="server" />--%>
                    <div id="errorDiv">
                    </div>
                    <!-- end:breadcrumb -->
                    <div class="row-fluid">
                        <div class="col-lg-12">
                            <div class="col-lg-3" style="font-size: 11px;">
                                <div class="widget">
                                    <div class="widget-title">
                                        <h4>
                                            <i class="icon-search"></i>Filter
                                        </h4>
                                        <span class="tools"><a href="javascript:;" class="icon-chevron-down"></a>
                                            <!--<a href="javascript:;" class="icon-remove"></a>-->
                                        </span>
                                    </div>
                                    <div class="widget-body">

                                        <div class="span6">
                                            <label class="control-label span4">
                                                User Name
                                            </label>
                                            <div class="form-group span6">
                                                <input type="text" id="txtUserName" class="autosuggest1 span12  classic-search" placeholder="Enter User Name" runat="server" />
                                                <span id="span_id_fname" class="input-warning "><i id="progressicon_text"></i></span>
                                            </div>
                                        </div>

                                        <div class="span3" style="margin-left: 0px; text-align: left">
                                            <button type="button" class="btn btn-danger" data-original-title="" title="" onclick="return FilterListProductOrder();">
                                                Apply Filter</button>
                                        </div>
                                        <div id="progressdiv" class="span3" style="margin-left: 0px; text-align: center">
                                        </div>
                                        <br clear="all" />
                                    </div>
                                </div>
                            </div>
                            <div class="col-lg-9" style="font-size: 11px;">
                                <div class="row-fluid">
                                    <div class="span12">
                                        <div class="widget">
                                            <div class="widget-title">
                                                <h4>
                                                    <i class="icon-list-ol"></i>Up-Line Member
                                                </h4>
                                                <span class="tools"><a href="javascript:;" onclick="tableToExcel('abcd', 'Teamlist' , 'List OF Team With Generation')" class="icon-download-alt element" data-original-title="Download" data-toggle="tooltip" data-placement="top"></a><a href="javascript:;" class="icon-print element" data-original-title="Print" onclick="callPrint();" data-toggle="tooltip" data-placement="top"></a><a href="javascript:;" class="icon-chevron-down"></a>
                                                    <!--<a href="javascript:;" class="icon-remove"></a>-->
                                                </span>
                                            </div>
                                            <div class="widget-body" id="printT">
                                                <table class="table table-bordered table-hover" id="abcd">
                                                    <thead>
                                                        <tr style="background-color: #F0F0F0">
                                                            <th>#
                                                            </th>
                                                            <th>User Name
                                                            </th>
                                                            <th>Name
                                                            </th>
                                                            <th>Designation
                                                            </th>
                                                            <th>DOA
                                                            </th>
                                                            <th>Sp. Name
                                                            </th>
                                                            <th>Line No.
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
</asp:Content>