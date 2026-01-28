<%@ Page Title="" Language="C#" MasterPageFile="~/BOM/CustomerMaster.master" AutoEventWireup="true"
    CodeFile="voucher_status.aspx.cs" Inherits="BOA_voucher_status" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server">
    <script src="../Controler%20JS/voucher_status.js" type="text/javascript"></script>
    <script>
        //_____________________________________
        function EpinValidate() {
            EcodeValidate();
            var epinnumber = $("#<%=txt_evoucherno.ClientID %>").val();

            $.ajax({
                type: "POST",
                url: "../BOA/getData.asmx/Epinvalidornot",
                data: "{ epinnumber:'" + epinnumber + "' }",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: EpinnumberSuccess2,
                error: function (xhr, status, error) {
                    alert(error);
                }

            });
        }
        function EpinnumberSuccess2(Result) {

            var jsonData = Result.d;
            switch (Result.d) {
                case "true":
                    $('#div_border_Epin').removeClass().addClass("control-group success");
                    $('#span_id_Epin').removeClass().addClass("input-success tooltips");
                    $('#icon_id_Epin').removeClass().addClass("icon-ok");
                    return false;
                    break;
                case "false":
                    $('#div_border_Epin').removeClass().addClass("control-group error");
                    $('#span_id_Epin').removeClass().addClass("input-error tooltips");
                    $('#icon_id_Epin').removeClass().addClass("icon-exclamation-sign");
                    return false;
                    break;
            }
        }

        function EcodeValidate() {

            var epinnumber = document.getElementById('<%= txt_evoucherno.ClientID%>').value;
            $.ajax({
                type: "POST",
                url: "../BOA/getData.asmx/EcodevalidornotCaerds",
                data: "{ EpinNumbers:'" + epinnumber + "'}",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: EvouchercodeStatus,
                error: function (xhr, status, error) {
                    alert(error);
                }

            });
        }
        function EvouchercodeStatus(Result) {

            var jsonData = Result.d;
            switch (Result.d) {
                case "true":
                    $('#div_border_Epin2').removeClass().addClass("control-group success");
                    $('#span_id_Epin2').removeClass().addClass("input-success tooltips");
                    $('#icon_id_Epin2').removeClass().addClass("icon-ok");
                    return false;
                    break;
                case "false":
                    $('#div_border_Epin2').removeClass().addClass("control-group error");
                    $('#span_id_Epin2').removeClass().addClass("input-error tooltips");
                    $('#icon_id_Epin2').removeClass().addClass("icon-exclamation-sign");
                    return false;
                    break;
            }

        }

        //_______________________________________

        function GetEvoucherDetails() {
            $.ajax({
                type: "POST",
                url: "../BOA/getData.asmx/GetThecardStatus",
                data: "{IdeCardNo:'" + $("#<%=txt_evoucherno.ClientID %>").val() + "'}",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: SuccessfuVal,
                error: function (xhr, status, error) {
                }
            });
        }

        function SuccessfuVal(msg) {

            var jsonData = msg.d;
            if (jsonData.length > 0) {

                $(DivVisibles).show();

                $("#<%=hf_EpinId.ClientID %>").val();
                $("#<%=hf_SEPinId.ClientID %>").val();
                $("#<%=hf_regno.ClientID %>").val();
                $("#<%=hf_RefRegNo.ClientID %>").val();

                $('#lbl_eno').html(jsonData[0].EpinNumber);
                $('#lbl_gendate').html(jsonData[0].GDate);
                $('#lbl_status').html(jsonData[0].eActive);
                $('#lblallotCardNo').html(jsonData[0].SEName);
                $('#lblAllotmember').html(jsonData[0].RefFName);
                $('#lblAllotedOn').html(jsonData[0].SEDate);
                $('#lblAchivedBy').html(jsonData[0].randomid);
                $('#lblAchieverName').html(jsonData[0].CuName);
                $('#lblachivedon').html(jsonData[0].ActivatedOn);
                $('#lblLinkTo').html(jsonData[0].LinkRandoid);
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
                    <ul class="breadcrumb">
                        <li><a href="Default.aspx"><i class="icon-home"></i></a><span class="divider">&nbsp;</span>
                        </li>
                        <li><a href="#">Card Manager</a><span class="divider">&nbsp;</span></li>
                        <li><a href="voucher_status.aspx">Card Status</a><span class="divider-last">&nbsp;</span></li>
                    </ul>
                    <!-- END PAGE TITLE & BREADCRUMB-->
                </div>
            </div>
            <!-- END PAGE HEADER-->
            <!--Enter Evoucher -->
            <div class="row-fluid">
                <div class="span12">
                    <div class="widget">
                        <div class="widget-title">
                            <h4>
                                <i class="icon-money"></i>Check Card Status</h4>
                            <span class="tools"><a href="javascript:;" class="icon-chevron-down"></a></span>
                        </div>
                        <div id="errorDiv">
                        </div>
                        <div id="errorT" runat="server">
                        </div>
                        <div class="widget-body">
                            <div class="form-horizontal">
                                <div class="span6">
                                    <div id="div_border_Epin" class="control-group">
                                        <label class="control-label">
                                            Idea Card No.</label>
                                        <div class="controls input-icon">
                                            <input type="text" class="span10" id="txt_evoucherno" onkeyup="EpinValidate();" runat="server"
                                                data-placement="right" data-original-title="Enter Epin number" />
                                            <span id="span_id_Epin" data-original-title="please write a valid Epin">
                                                <!--Tooltip-->
                                                <i id="icon_id_Epin"></i></span>
                                        </div>
                                    </div>
                                </div>
                                <div class="span6" style="display: none;">
                                    <div id="div_border_Epin2" class="control-group">
                                        <label class="control-label">
                                            Card Code</label>
                                        <div class="controls input-icon">
                                            <input type="text" class="span10" id="txt_evouchercode" onkeyup="EcodeValidate();"
                                                runat="server" data-placement="right" data-original-title="Enter Epin Code" />
                                            <asp:HiddenField ID="hf_EpinId" runat="server" Value="0" />
                                            <asp:HiddenField ID="hf_SEPinId" runat="server" Value="0" />
                                            <asp:HiddenField ID="hf_regno" runat="server" Value="0" />
                                            <asp:HiddenField ID="hf_RefRegNo" runat="server" Value="0" />
                                            <span id="span_id_Epin2" data-original-title="please write a valid Epin">
                                                <!--Tooltip-->
                                                <i id="icon_id_Epin2"></i></span>
                                        </div>
                                    </div>
                                </div>
                                <br clear="all">
                                <p align="center" id="progressbar">
                                </p>
                                <p align="center">
                                    <button class="btn btn-success" type="button" id="SearchBtn" onclick="GetEvoucherDetails()">
                                        <i class="icon-ok icon-white"></i>Submit</button>
                                    <button class="btn btn-danger" onclick="javascript:cancel();">
                                        <i class="icon-ban-circle icon-white"></i>Cancel</button>
                                </p>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
            <!-- END Enter Evoucher -->
            <!-- Evoucher Status CONTENT -->
            <div class="row-fluid">
                <div class="span12">
                    <div class="widget" id="DivVisibles" style="display: none;">
                        <div class="widget-title">
                            <h4>
                                <i class="icon-bookmark"></i>Card Details :</h4>
                            <span class="tools"><a href="javascript:;" id="EvoucherDetails" class="icon-chevron-up">
                            </a></span>
                        </div>
                        <div class="widget-body">
                            <table class="table table-striped table-bordered table-advance table-hover">
                                <thead>
                                    <tr>
                                        <th colspan="4">
                                            <i class="icon-question-sign"></i>Card Status
                                        </th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <tr>
                                        <td width="15%">
                                            <strong>Idea Card No.</strong>
                                        </td>
                                        <td width="35%">
                                            <label class="control-label" id="lbl_eno">
                                            </label>
                                        </td>
                                        <td width="15%">
                                            <strong>Generated On</strong>
                                        </td>
                                        <td width="35%">
                                            <label class="control-label" id="lbl_gendate">
                                            </label>
                                        </td>
                                    </tr>
                                    <tr>
                                        <td width="15%">
                                            <strong>Status</strong>
                                        </td>
                                        <td width="35%">
                                            <label class="control-label" id="lbl_status">
                                            </label>
                                        </td>
                                        <td width="15%">
                                        </td>
                                        <td width="35%">
                                        </td>
                                    </tr>
                                </tbody>
                            </table>
                            <br>
                            <table class="table table-striped table-bordered table-advance table-hover">
                                <thead>
                                    <tr>
                                        <th colspan="4">
                                            <i class="icon-tag"></i>Alloted Card
                                        </th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <tr>
                                        <td width="15%">
                                            <strong>Idea Card No.</strong>
                                        </td>
                                        <td width="35%">
                                            <label class="control-label" id="lblallotCardNo">
                                            </label>
                                        </td>
                                        <td width="15%">
                                            <strong>Name</strong>
                                        </td>
                                        <td width="35%">
                                            <label class="control-label" id="lblAllotmember">
                                            </label>
                                        </td>
                                    </tr>
                                    <tr>
                                        <td width="15%">
                                            <strong>Alloted On</strong>
                                        </td>
                                        <td colspan="3">
                                            <label class="control-label" id="lblAllotedOn">
                                            </label>
                                        </td>
                                    </tr>
                                    <tr>
                                        <td width="15%">
                                            <strong>Activated By</strong>
                                        </td>
                                        <td>
                                            <label class="control-label" id="lblAchivedBy">
                                            </label>
                                        </td>
                                        <td>
                                            <strong>Cust. Name</strong>
                                        </td>
                                        <td>
                                            <label class="control-label" id="lblAchieverName">
                                            </label>
                                        </td>
                                    </tr>
                                    <tr>
                                        <td width="15%">
                                            <strong>Activated On</strong>
                                        </td>
                                        <td>
                                            <label class="control-label" id="lblachivedon">
                                            </label>
                                        </td>
                                        <td>
                                        </td>
                                        <td>
                                        </td>
                                    </tr>
                                    <tr>
                                        <td width="15%">
                                            <strong>Linked To</strong>
                                        </td>
                                        <td>
                                            <label class="control-label" id="lblLinkTo">
                                            </label>
                                        </td>
                                        <td>
                                        </td>
                                        <td>
                                        </td>
                                    </tr>
                                </tbody>
                            </table>
                            <br />
                            <p align="center" style="display: none;">
                                <asp:CheckBox ID="CheckBox1" runat="server" Text="If you want block checked it." />
                                <button class="btn btn-success" type="button" id="btnBlock" onclick="BlockStatus();">
                                    <i class="icon-ok icon-white"></i>Block</button>
                            </p>
                        </div>
                    </div>
                </div>
            </div>
            <!-- END Evoucher Status CONTENT -->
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
    <script src="../assets/bootstrap-inputmask/bootstrap-inputmask.min.js" type="text/javascript"></script>
    <!-- END JAVASCRIPTS -->
</asp:Content>
