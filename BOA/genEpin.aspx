<%@ Page Title="" Language="C#" MasterPageFile="~/BOA/adminDynamic.master" AutoEventWireup="true"
    CodeFile="genEpin.aspx.cs" Inherits="BOA_genEpin" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server">
    <!-- PAGE SPECIFIC SCRIPTS -->
    <link rel="stylesheet" type="text/css" href="../assets/gritter/css/jquery.gritter.css" />
    <link rel="stylesheet" type="text/css" href="../assets/uniform/css/uniform.default.css" />
    <link rel="stylesheet" type="text/css" href="../assets/chosen-bootstrap/chosen/chosen.css" />
    <link rel="stylesheet" href="../assets/data-tables/DT_bootstrap.css" />
    <!--- PAGE SPECIFIC SCRIPTS ENDS -->
    <!-- BEGIN JAVASCRIPTS -->
    <script type="text/javascript" src="../assets/uniform/jquery.uniform.min.js"></script>
    <script type="text/javascript" src="../assets/data-tables/jquery.dataTables.js"></script>
    <script type="text/javascript" src="../assets/data-tables/DT_bootstrap.js"></script>
    <script src="../js/scripts.js"></script>
    <!-- END JAVASCRIPTS -->
    <script>

        //---------------- Get data-------------------//
        jQuery(document).ready(function () {
            EvoucherCountDetails();
            getFreeEpin('0');
        });

        //________________________________________________Evoucher Cout Details _________________________________


        function EvoucherCountDetails() {
            $.ajax({
                type: "POST",
                url: "getData.asmx/CountEvoucherDetails",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: BuildLabel,
                error: function (xhr, status, error) {

                }

            });
        }
        function BuildLabel(msg) {
            $('#<%= lbl_totalevoucher.ClientID%>').html(msg.d.TotalGenerated);
            $('#<%= lbl_freeevoucher.ClientID%>').html(msg.d.Free);
            $('#<%= lbl_soldevoucher.ClientID%>').html(msg.d.Sold);
        }


        function getFreeEpin(s) {
            $.ajax({
                type: "POST",
                url: "getData.asmx/GetRawpin",
                //Pass the "Count" parameter, via JSON object.
                data: "{sePinID:'1', count:'" + s + "'}",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: BuildTable,
                error: function (xhr, status, error) {
                    alert(xhr.statusText);
                }

            });
        }

        function BuildTable(msg) {
            var table = '';
            var jsonData = msg.d;
            for (var iCount = 1; iCount <= jsonData.length; iCount++) {
                var row = '<tr>';
                row += '<td>' + iCount.toString() + '</td>';
                row += '<td>' + jsonData[iCount - 1].epinNumber + '</td>';
                row += '<td>' + jsonData[iCount - 1].epinCode + '</td>';
                row += '<td class="hidden-phone">' + jsonData[iCount - 1].gDate + '</td>';
                row += '</tr>';

                table += row;
            }

            $('#repMsg').html(table);
            $('#example').dataTable().val(table);
        }
        //----------VALIDATE FORM AND CALL ADD STUDENT FUNCTION------
        function insertEpin() {
            var valid = true;
            var popupMessage = "";
            var noOfEpin = $("#<%=txtEpin.ClientID%>").val();
            if (noOfEpin == "") {
                popupMessage = "" + '<%=  MSG.Show("Generate_Epin") %>' + "";
                valid = false;
            }
            else { valid = true; }

            if (parseInt(noOfEpin) < "1" || parseInt(noOfEpin) > "100") {
                popupMessage = "" + '<%=  MSG.Show("Valid_EpinNo") %>' + "";
                valid = false;
            }
            else { valid = true; }

            if (valid == false) {
                $('#errorDiv').html(popupMessage);
                $('#errorDiv').addClass("alert alert-error");
                $('#errorDiv').show();
                return false;
            }
            else {
                $('#errorDiv').hide();
            }
            if (AddEpin()) {
                return true;
            }
            else {
                return false;
            }
            return true;
        }
        function AddEpin() {

            $("#btSubmit").attr("disabled", "disabled");
            var AnnText = $("#<%=txtEpin.ClientID%>").val();

            $.ajax({
                type: "POST",
                contentType: "application/json; charset=utf-8",
                url: "getData.asmx/AddEpin",
                data: "{ Quantity: '" + AnnText + "'}",
                dataType: "json",
                success: AnnSuccess,
                failure: AnnFailed
            });
            function AnnSuccess(insertResult) {
                var AnnID = insertResult.d;
                if (AnnID != "") {
                    getFreeEpin(AnnText);
                    EvoucherCountDetails();
                }
                else {
                    $('#errorDiv').html("" + '<%=  MSG.Show("Technical_Error") %>' + "");
                    $('#errorDiv').addClass("alert alert-error");
                    $('#errorDiv').show();
                    $("#btSubmit").removeAttr("disabled");
                    window.location.reload();
                }
                return true;
            }
            function AnnFailed(result) {
                popup("Error : " + result);
                $("#btSubmit").removeAttr("disabled");
                return false;
            }
        }
    </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">
    <div id="main-content">
        <!-- BEGIN PAGE CONTAINER-->
        <div class="container-fluid">
            <!-- BEGIN PAGE HEADER-->
            <div class="row-fluid">
                <div class="span12">
                    <h3 class="page-title">
                        Generate e-Pin <small></small>
                    </h3>
                    <ul class="breadcrumb">
                        <li><a href="Default.aspx"><i class="icon-home"></i></a><span class="divider">&nbsp;</span></li>
                        <li><a href="#">KYC Manager</a> <span class="divider">&nbsp;</span></li>
                        <li><a href="genEpin.aspx">Generate KYC Pin</a><span class="divider-last">&nbsp;</span></li>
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
            <form action="#" class="form-horizontal">
            <div class="row-fluid">
                <div class="span12">
                    <div class="widget">
                        <div class="widget-title">
                            <div class="span4 widget-title">
                                <h4 align="center">
                                    <i class="icon-random"></i>Total KYC-Pin Generated :
                                    <asp:Label ID="lbl_totalevoucher" runat="server" Text=""></asp:Label>
                                </h4>
                            </div>
                            <div class="span4 widget-title">
                                <h4>
                                    <i class=" icon-tint"></i>Transferred KYC-Pin :
                                    <asp:Label ID="lbl_soldevoucher" runat="server" Text=""></asp:Label>
                                </h4>
                            </div>
                            <div class="span4 widget-title">
                                <h4>
                                    <i class="icon-ok-circle"></i>Available KYC-Pin :
                                    <asp:Label ID="lbl_freeevoucher" runat="server" Text=""></asp:Label>
                                </h4>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
            <!-- PAYMENT DETAILS -->
            <div class="row-fluid">
                <div class="span12">
                    <div class="widget">
                        <div class="widget-title">
                            <h4>
                                <i class="icon-credit-card"></i>Generate KYC-Pin</h4>
                            <span class="tools"><a href="javascript:;" class="icon-chevron-down"></a></span>
                        </div>
                        <div class="widget-body">
                            <div class="span12">
                                <div id="errorDiv">
                                </div>
                                <div class="control-group">
                                    <label class="control-label span3">
                                        Enter No. Between 1 to 100</label>
                                    <div class="controls">
                                        <div class="input-append">
                                            <input type="text" class="span10 " id="txtEpin" runat="server" name="txtEpin">
                                            <button class="btn btn-success" type="button" id="btSubmit" onclick="return insertEpin();">
                                                <i class="icon-cogs"></i><span class="hidden-phone">&nbsp;Generate</span></button>
                                        </div>
                                    </div>
                                </div>
                            </div>
                            <br clear="all">
                        </div>
                    </div>
                </div>
            </div>
            <!-- END PAYMENT DETAILS -->
            </form>
            <!-- END FORM-->
            <!-- EVOUCHER LIST  -->
            <div class="row-fluid">
                <div class="span12">
                    <div class="widget">
                        <div class="widget-title">
                            <h4>
                                KYC-Pin List
                            </h4>
                            <span class="tools"><a href="javascript:;" class="icon-chevron-down"></a>
                                <!--<a href="javascript:;" class="icon-remove"></a>-->
                            </span>
                        </div>
                        <div class="widget-body">
                            <table class="table table-bordered table-hover" id="example">
                                <thead>
                                    <tr style="background-color: #F0F0F0">
                                        <th width="5%">
                                            #
                                        </th>
                                        <th width="32%">
                                            KYC-Pin Number
                                        </th>
                                        <th width="33%">
                                            KYC-Pin Code
                                        </th>
                                        <th width="30%" class="hidden-phone">
                                            Date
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
</asp:Content>
