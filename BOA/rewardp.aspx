<%@ Page Title="" Language="C#" MasterPageFile="~/BOA/adminDynamic.master" AutoEventWireup="true"
    CodeFile="Rewardp.aspx.cs" Inherits="BOA_Rewardp" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server">
    <!-- PAGE SPECIFIC SCRIPTS -->
    <link rel="stylesheet" type="text/css" href="../assets/gritter/css/jquery.gritter.css" />
    <link rel="stylesheet" type="text/css" href="../assets/uniform/css/uniform.default.css" />
    <link rel="stylesheet" type="text/css" href="../assets/chosen-bootstrap/chosen/chosen.css" />
    <link rel="stylesheet" type="text/css" href="../assets/bootstrap-daterangepicker/daterangepicker.css" />
    <link rel="stylesheet" href="../assets/data-tables/DT_bootstrap.css" />
    <!--- PAGE SPECIFIC SCRIPTS ENDS -->
    <script type="text/javascript">
        jQuery(document).ready(function () {
            GetPayout();
            getRewardLevel();
        });
        //_______________________Bind Payout Dropdown____________________
        function GetPayout() {

            $.ajax({
                type: "POST",
                url: "getData.asmx/GetPayout",
                data: "",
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
            var table = '<Option Value="0">--Select Payout--</Option>';
            var jsondata = result.d;
            for (var icount = 0; icount < jsondata.length; icount++) {
                table += '<option value=' + jsondata[icount].payid + '>' + jsondata[icount].pay + '</option>';
            }
            $("#<%=Sel1.ClientID %>").html(table);
        }

        //----------------------------Get Reward level-------------------------
        function getRewardLevel() {
            $.ajax({
                type: "POST",
                url: "getdata.asmx/GetRewardlevel",
                data: "",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: BuildRewrdLevel,
                error: function (xhr, status, error) {
                    $('html, body').animate({ scrollTop: 0 }, '0.2');
                    $('#errorDiv').show();
                    $('#errorDiv').removeClass().addClass('alert alert-error');
                    $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Error , </strong>There are some technical error. Please Try Again.");
                }
            });
        }
        function BuildRewrdLevel(result) {
            var table = '<Option Value="0">-Select Reward Level-</Option>';
            var jsondata = result.d;
            for (var icount = 0; icount < jsondata.length; icount++) {
                table += '<option value=' + jsondata[icount].rlevel + '>' + jsondata[icount].rlevel + '</option>';
            }
            $("#<%=selreward.ClientID %>").html(table);
        }

        //__________________________Bind Grid for seelct grahak GrahakChan()_____________________________
       
        function getRewardReport() {
            $('#progressdiv').html('<img src="../img/progress_loading.GIF" />');
            setTimeout(function () {
                getPayout_RewardReport_Pay();
                $('#txtgrid').show();
            }, 200);
        }

        //_________________________Bind table_________________________
        function getPayout_RewardReport_Pay() {
            var payid = $("#<%= Sel1.ClientID %>").val();
            var rlevel = $("#<%= selreward.ClientID %>").val();
            $.ajax({
                type: "POST",
                url: "getData.asmx/Get_Rpt_Reward_Pay",
                data: "{payid:'" + payid + "',rlevel:'" + rlevel + "'}",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: BindActivetionRequest1,
                error: function (xhr, status, error) {
                    $('#progressdiv').html('');
                }

            });
        }
        function BindActivetionRequest1(msg) {
            var table = '';
            var jsonData = msg.d;
            for (var iCount = 0; iCount < jsonData.length; iCount++) {
                var row = '<tr>';
                row += '<td>' + (iCount + 1) + '</td>';
                row += '<td>' + jsonData[iCount].payid + '</td>';
                row += '<td>' + jsonData[iCount].uname + '</td>';
                row += '<td>' + jsonData[iCount].name + '</td>';
                row += '<td>' + jsonData[iCount].rlevel + '</td>';
                row += '<td>' + jsonData[iCount].left + '</td>';
                row += '<td>' + jsonData[iCount].right + '</td>';
                row += '<td>' + jsonData[iCount].rwdPoint + '</td>';
                row += '<td>' + jsonData[iCount].gift + '</td>';
                row += '<td><span class="label label-' + jsonData[iCount].colorclass + '">' + jsonData[iCount].status + '</span></td>';
                row += '</tr>';
                table += row;
            }
            $('#example').dataTable().fnDestroy();
            $('#repMsg').html(table);
            $('#example').dataTable().val(table);
            $('#progressdiv').html('');

        }

        function callPrint() {
            w = window.open("printwelcome.htm?name=Reward Report", "", "location=0,status=1,scrollbars=1,width=1000,height=650");
            w.moveTo(0, 0);
        }
        function Reset() {
            window.location = "rewardp.aspx";
        }
 
    </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">
    <div id="main-content">
        <div class="container-fluid">
            <div class="row-fluid">
                <div class="span12">
                    <h3 class="page-title">
                        Reward Report
                    </h3>
                </div>
            </div>
            <div class="form-horizontal">
                <div class="row-fluid">
                    <div class="span12">
                        <div class="widget">
                            <div class="widget-title">
                                <h4>
                                    <i class="icon-edit"></i>Reward Report</h4>
                                <span class="tools"><a href="javascript:;" id="A1" class="icon-chevron-down"></a>
                                </span>
                            </div>
                            <div class="widget-body" id="ManageProductBox">
                                <div class="widget-body  form-horizontal" style="min-height: 100px;">
                                    <div class="span6">
                                        <div class="control-group">
                                            <label class="control-label">
                                                Payout</label>
                                            <div class="controls input-icon">
                                                <select data-placeholder="-- Select Payout --" class="span10" tabindex="-1" id="Sel1"
                                                    runat="server">
                                                </select>
                                            </div>
                                        </div>
                                    </div>
                                    <div class="span6">
                                        <div id="div1" class="control-group">
                                            <label class="control-label">
                                                Reward Level
                                            </label>
                                            <div class="controls input-icon">
                                                <select data-placeholder="-- Select Rewar Level --" class="span10" tabindex="-1"
                                                    id="selreward" runat="server" onchange="Rewardchan();">
                                                </select>
                                            </div>
                                        </div>
                                        <div id="div_border_bcode" class="control-group">
                                            <button class="btn btn-success" runat="server" type="button" id="btnsubmit" onclick="getRewardReport();">
                                                <i class="icon-ok icon-white"></i>Search</button>&nbsp;&nbsp;
                                            <button class="btn btn-inverse" runat="server" type="reset" id="btn_reset" onclick="Reset();">
                                                <i class="icon-remove icon-white"></i>Reset</button>
                                        </div>
                                    </div>
                                    <div class="span12 center" align="center">
                                    </div>
                                    <p align="center" id="progressbar">
                                    </p>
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
                    <div id="progressdiv" align="center">
                    </div>
                </div>
                <div class="row-fluid" id="txtgrid">
                    <div class="span12">
                        <div class="widget">
                            <div class="widget-title">
                                <h4>
                                    <i class="icon-list-ol"></i>Reward Report
                                </h4>
                                <span class="tools"><a href="#" onclick="tableToExcel('example', 'Reward Report' , 'Reward REPORT ALL LIST')"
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
                                            <th style="width: 5%;">
                                                #
                                            </th>
                                            <th style="width: 10%;">
                                                Payout No.
                                            </th>
                                            <th style="width: 5%;">
                                                User Name
                                            </th>
                                            <th class="hidden-phone">
                                                Name
                                            </th>
                                            <th class="hidden-phone" style="width: 5%;">
                                                Reward Level
                                            </th>
                                            <th style="width: 5%;">
                                                Left
                                            </th>
                                            <th style="width: 5%;">
                                                Right
                                            </th>
                                            <th class="hidden-phone" style="width: 5%;">
                                                Reward Income
                                            </th>
                                            <th class="hidden-phone">
                                                Gift
                                            </th>
                                            <th class="hidden-phone" style="width: 10%;">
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
            </div>
        </div>
        <script type="text/javascript" src="../assets/data-tables/jquery.dataTables.js"></script>
        <script type="text/javascript" src="../assets/data-tables/DT_bootstrap.js"></script>
    </div>
</asp:Content>
