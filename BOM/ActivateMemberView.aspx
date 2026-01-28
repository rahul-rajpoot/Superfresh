<%@ Page Title="" Language="C#" MasterPageFile="~/BOM/DynamicMember.master" AutoEventWireup="true"
    CodeFile="ActivateMemberView.aspx.cs" Inherits="BOA_ActivateM" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server">
    <!-- PAGE SPECIFIC SCRIPTS -->
    <link href="../assets/fancybox/source/jquery.fancybox.css" rel="stylesheet" />
    <link rel="stylesheet" type="text/css" href="../assets/gritter/css/jquery.gritter.css" />
    <link rel="stylesheet" type="text/css" href="../assets/uniform/css/uniform.default.css" />
    <link rel="stylesheet" type="text/css" href="../assets/chosen-bootstrap/chosen/chosen.css" />
    <link rel="stylesheet" type="text/css" href="../assets/bootstrap-datepicker/css/datepicker.css" />
    <link rel="stylesheet" href="../assets/data-tables/DT_bootstrap.css" />
    <script type="text/javascript" src="../assets/bootstrap-datepicker/js/bootstrap-datepicker.js"></script>
    <script type="text/javascript" src="../assets/bootstrap-daterangepicker/date.js"></script>
    <script type="text/javascript" src="../assets/bootstrap-daterangepicker/daterangepicker.js"></script>
    <script type="text/javascript" src="../assets/bootstrap-timepicker/js/bootstrap-timepicker.js"></script>
    <!--- PAGE SPECIFIC SCRIPTS ENDS -->
    <script type="text/javascript">
        var mloginid = '<%=  Session["Mloginid"] %>';
        var CurrencyCode = '<%= Session["CurrencyCode"] %>';
        var CurrencyRate = '<%= Session["CurrencyRate"] %>';
        var CurrencySymbol = '<%= Session["CurrencySymbol"] %>';
        //---------------- Get data-------------------//
        jQuery(document).ready(function () {

            getKit('0');
            getMem();

        });
        function getKit(s) {

            $.ajax({

                type: "POST",
                url: "Getdata_member.asmx/GetKit1",
                //Pass the "Count" parameter, via JSON object.
                data: "{kid:'" + s + "', kitType:'1'}",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: BuildTable,
                error: function (xhr, status, error) {
                    alert(xhr.statusText);
                }

            });
        }
        function BuildTable(msg) {

            var JoinCtr = 0;
            var RechargeCtr = 0;
            var table = '<option  value="0" >--Select Kit--</option>';
            var jsonData = msg.d;
            for (var iCount = 0; iCount < jsonData.length; iCount++) {

                if (jsonData[iCount].kitType == '1' && RechargeCtr == '0') {
                    RechargeCtr = RechargeCtr + 1;
                    table += '<optgroup label="----Recharge Kit----" />'
                }
                else {
                }
                table += '<option value=' + jsonData[iCount].kID + '>' + jsonData[iCount].kitCode + '</option>';
            }
            $('#sel1').html(table);

        }

        function getKitPrice() {

            $.ajax({
                type: "POST",
                url: "Getdata_member.asmx/GetKit",
                //Pass the "Count" parameter, via JSON object.
                data: "{kid:'" + $('#sel1').val() + "', kitType:'1'}",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: bindKitDetails,
                error: function (xhr, status, error) {
                    alert(xhr.statusText);
                }

            });
        }
        function bindKitDetails(msg) {
            var jsonData = msg.d;
            $("#<%=txtPrice.ClientID%>").val((parseFloat(jsonData[0].kitPrice) * parseFloat(CurrencyRate)).toFixed(2));
            $("#<%=txtkitbv.ClientID%>").val((parseFloat(jsonData[0].kitbv) * parseFloat(CurrencyRate)).toFixed(2));
            $("#<%=txtkitpv.ClientID%>").val((parseFloat(jsonData[0].kitPV) * parseFloat(CurrencyRate)).toFixed(2));
            $("#<%=txtdesc.ClientID%>").val(jsonData[0].kitDesc);
        }

        function getMem() {


            $.ajax({
                type: "POST",
                url: "Getdata_member.asmx/GetMem",

                //Pass the "Count" parameter, via JSON object.
                data: "{LoginID:'" + mloginid + "'}",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: bindDetail,
                error: function (xhr, status, error) {
                    $('#errorDiv').html("" + '<%=  MSG.Show("Invalid_UserId") %>' + "");
                    $('#errorDiv').addClass("alert alert-error");
                    $('#errorDiv').show();
                }

            });
        }
        function bindDetail(msg) {
            var jsonData = msg.d;
            if (jsonData.length > 0) {
                $("#<%=txtUserName.ClientID%>").val(jsonData[0].Loginid);
                $("#<%=txtName.ClientID%>").val(jsonData[0].fullName);
                $("#<%= txtcountry.ClientID %>").val(jsonData[0].oCountry);
                $("#<%= txtstate.ClientID %>").val(jsonData[0].oState);
                $("#<%= txtcity.ClientID %>").val(jsonData[0].oCity);
                $("#<%=txtAddress.ClientID%>").val(jsonData[0].address);
                $('#errorDiv').hide();
            }
            else {
                $("#<%=txtName.ClientID%>").val("");

                $("#<%=txtAddress.ClientID%>").val("");
                $('#errorDiv').html("" + '<%=  MSG.Show("Invalid_UserId") %>' + "");
                $('#errorDiv').addClass("alert alert-error");
                $('#errorDiv').show();
            }

        }


        function SellEpin() {

            var errorText = '';
            var uLogin = $("#<%=txtUserName.ClientID%>").val();

            var uName = $("#<%=txtName.ClientID%>").val();
            var uLoca = $("#<%=txtcity.ClientID%>").val();
            var uState = $("#<%=txtstate.ClientID%>").val();
            var uAdd = $("#<%=txtAddress.ClientID%>").val();
            var uKid = $("#sel1").val();
            var parm = document.getElementById("sel1");
            var kitcode_selected = parm.options[parm.selectedIndex].text;
            var payMode = $("#<%=selPayMode.ClientID%>").val();
            var payDate = $("#<%=txtDate.ClientID%>").val();
            var payNo = $("#<%=txtRef.ClientID%>").val();
            var payBank = $("#<%=txtBank.ClientID%>").val();

            if (uName == "") {
                errorText += "" + '<%=  MSG.Show("Valid_Name") %>' + "<br>";
            }
            if (uLoca == "") {
                errorText += "" + '<%=  MSG.Show("Fill_City") %>' + "<br>";
            }
            if (uState == "") {
                errorText += "" + '<%=  MSG.Show("Fill_State") %>' + "<br>";
            }
            if (uAdd == "") {
                errorText += "" + '<%=  MSG.Show("Valid_Address") %>' + "<br>";
            }
            if (uKid == "") {
                errorText += "" + '<%=  MSG.Show("Valid_KitCode") %>' + "<br>";
            }
            else {
                $("#<%=hfKitCode.ClientID%>").val(uKid);
            }
            if (kitcode_selected == "--Select Kit--") {
                errorText += "" + '<%=  MSG.Show("Valid_KitCode") %>' + "<br>";
            }

            if (payMode == "") {
                errorText += "" + '<%=  MSG.Show("Valid_PaymentMode") %>' + "<br>";
            }
            if (payDate == "") {
                errorText += "" + '<%=  MSG.Show("Valid_PaymentDate") %>' + "<br>";
            }
            if (payMode != "Cash") {
                if (payNo == "") {
                    errorText += "" + '<%=  MSG.Show("Valid_ReferrenceNo") %>' + "<br>";
                }
                if (payBank == "") {
                    errorText += "" + '<%=  MSG.Show("Valid_BankDetail") %>' + "<br>";
                }
            }

            if (errorText != '') {
                $('html, body').animate({ scrollTop: 0 }, '0.2');
                $('#errorDiv').html(errorText);
                $('#errorDiv').addClass("alert alert-error");
                $('#errorDiv').show();
                return false;
            }
            else {
                $('#errorDiv').hide();
            }

            //   ***************** Save Details In database
            $("#<%= btSubmit.ClientID%>").attr("disabled", "disabled");
            $.ajax({
                type: "POST",
                url: "Getdata_member.asmx/RequestActivation",
                data: "{sellBy:'1', reqID:'1', LoginID:'" + uLogin + "', Name:'" + uName + "', Location:'" + uLoca + "', State:'" + uState + "', Address:'" + uAdd + "', KCode:'" + kitcode_selected + "', Quantity:'1', payMode:'" + payMode + "', payDate:'" + payDate + "', payNo:'" + payNo + "', payBank:'" + payBank + "' }",

                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: showSuccess,
                error: function (xhr, status, error) {
                    $('html, body').animate({ scrollTop: 0 }, '0.2');
                    $('#errorDiv').html("" + '<%=  MSG.Show("Sold_Epin") %>' + "");
                    $('#errorDiv').addClass("<button data-dismiss='alert' class='close'>×</button> alert alert-success");
                    $('#errorDiv').show();
                }

            });
        }
        function showSuccess(msg) {
            $('html, body').animate({ scrollTop: 0 }, '0.2');
            $('#errorDiv').html("" + '<%=  MSG.Show("Sold_EVoucher") %>' + "");
            $('#errorDiv').removeClass().addClass("<button data-dismiss='alert' class='close'>×</button> alert alert-success");
            $('#errorDiv').show();

        }

        //_______________ Selected Payment Mode _____



        $(function () {


            $("#selPayMode").change(function () {
                if ($(this).val() == "E-Pin") {
                    $('#Refdetails').hide();
                    $('#bankdetails').hide();
                    $('#payments').hide();
                }
                else {
                    $('#Refdetails').show();
                    $('#bankdetails').show();
                    $('#payments').show();
                }
            });
        });


        $(document).ready(function changes() {
            var type = $("#<%=selPayMode.ClientID%>").val();
            if (type == "E-Pin") {
                $('#Refdetails').hide();
                $('#bankdetails').hide();
                $('#payments').hide();
                alert('Nganba Meetei');
            }
            if (type != "E-Pin") {
                $('#Refdetails').show();
                $('#bankdetails').show();
                $('#payments').show();
                alert('Nganba Meetei');
            }
        });


        //____________________ Enter only Numeric_______________________

        var specialKeys = new Array();
        specialKeys.push(8); //Backspace
        function IsNumeric(e) {
            var keyCode = e.which ? e.which : e.keyCode
            var ret = ((keyCode >= 48 && keyCode <= 57) || specialKeys.indexOf(keyCode) != -1);
            document.getElementById("span_id_ifsccode").style.display = ret ? "none" : "inline";
            return ret;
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
                        Activation <small></small>
                    </h3>
                </div>
            </div>
            <!-- END PAGE HEADER-->
            <!-- BEGIN PAGE CONTENT-->
            <!-- BEGIN FORM-->
            <!-- USER DETAILS -->
            <div class="row-fluid">
                <div class="span12">
                    <div class="widget">
                        <div class="widget-title">
                            <h4>
                                <i class="icon-user"></i>User details</h4>
                            <span class="tools"><a href="javascript:;" class="icon-chevron-down"></a></span>
                        </div>
                        <div id="errorDiv">
                            <button data-dismiss="alert" class="close">
                                ×</button>
                            <asp:Label ID="lblErrorText" runat="server" EnableViewState="false"></asp:Label>
                        </div>
                        <div id="errorT" runat="server">
                        </div>
                        <div class="widget-body">
                            <div action="#" class="form-horizontal">
                                <div class="span6">
                                    <div class="control-group">
                                        <label class="control-label">
                                            User Name</label>
                                        <div class="controls input-icon">
                                            <div class="input-append">
                                                <label id="txtUserName" class="span10" runat="server">
                                            </div>
                                        </div>
                                    </div>
                                    <div class="control-group">
                                        <label class="control-label">
                                            Address</label>
                                        <div class="controls">
                                            <label class="span10 " runat="server" id="txtAddress">
                                        </div>
                                    </div>
                                </div>
                                <div class="span6">
                                    <div class="control-group">
                                        <label class="control-label">
                                            Name</label>
                                        <div class="controls">
                                            <label  class="span10" runat="server" id="txtName" />
                                        </div>
                                    </div>
                                    <div class="control-group">
                                        <label class="control-label">
                                            Country</label>
                                        <div class="controls">
                                            <label class="span10" runat="server" id="txtcountry" />
                                        </div>
                                    </div>
                                    <div class="control-group">
                                        <label class="control-label">
                                            State</label>
                                        <div class="controls">
                                            <label class="span10" runat="server" id="txtstate" />
                                        </div>
                                    </div>
                                    <div class="control-group">
                                        <label class="control-label">
                                            City</label>
                                        <div class="controls">
                                            <label class="span10" runat="server" id="txtcity" />
                                        </div>
                                    </div>
                                </div>
                                <br clear="all">
                            </div>
                        </div>
                    </div>
                    <!-- END SAMPLE FORM widget-->
                </div>
            </div>
            <!-- END USER DETAILS -->
            <!-- EVOUCHER DETAILS -->
            <div class="row-fluid">
                <div class="span12">
                    <!-- BEGIN SAMPLE FORM widget-->
                    <div class="widget">
                        <div class="widget-title">
                            <h4>
                                <i class="icon-credit-card"></i>Package Details</h4>
                            <span class="tools"><a href="javascript:;" class="icon-chevron-down"></a></span>
                        </div>
                        <div class="widget-body">
                            <div action="#" class="form-horizontal">
                                <div class="span6">
                                    <div class="control-group">
                                        <label class="control-label">
                                            Kit
                                        </label>
                                        <div class="controls">
                                            <select class="span11" tabindex="-1" id="sel1" onchange="return getKitPrice();">
                                            </select>
                                        </div>
                                    </div>
                                    <div class="control-group">
                                        <label class="control-label">
                                            Description</label>
                                        <div class="controls">
                                            <textarea type="text" class="span10 " rows="4" runat="server" id="txtdesc"></textarea>
                                        </div>
                                    </div>
                                </div>
                                <div class="span6">
                                    <div class="control-group">
                                        <label class="control-label">
                                            Price</label>
                                        <div class="controls">
                                            <div class="input-prepend input-append span10">
                                                <span class="add-on">
                                                    <%= Session["CurrencySymbol"]%></span>
                                                <input type="text" class="span11" runat="server" id="txtPrice" disabled="disabled" />
                                            </div>
                                        </div>
                                    </div>
                                    <div class="control-group" style="display: none;">
                                        <label class="control-label">
                                            Kit BV</label>
                                        <div class="controls">
                                            <div class="input-prepend input-append span10">
                                                <input type="text" class="span11" runat="server" id="txtkitbv" disabled="disabled" />
                                            </div>
                                        </div>
                                    </div>
                                    <div class="control-group">
                                        <label class="control-label">
                                            Kit PV</label>
                                        <div class="controls">
                                            <div class="input-prepend input-append span10">
                                                <input type="text" class="span11" runat="server" id="txtkitpv" disabled="disabled" />
                                            </div>
                                        </div>
                                    </div>
                                </div>
                                <br clear="all">
                            </div>
                        </div>
                    </div>
                    <!-- END SAMPLE FORM widget-->
                </div>
            </div>
            <!-- PAYMENT DETAILS -->
            <div class="row-fluid">
                <div class="span12">
                    <div class="widget">
                        <div class="widget-title">
                            <h4>
                                <i class="icon-money"></i>Payment details</h4>
                            <span class="tools"><a href="javascript:;" class="icon-chevron-down"></a></span>
                        </div>
                        <div class="widget-body">
                            <div action="#" class="form-horizontal">
                                <div class="span6">
                                    <div class="control-group">
                                        <label class="control-label">
                                            Mode of Payment</label>
                                        <div class="controls">
                                            <select class="span8 chosen" tabindex="-1" id="selPayMode" runat="server"  onchange="return changes();">
                                                <option >-Select Mode--</option>
                                                <option value="E-Pin">Actvation Pin</option>
                                                <option value="Cheque">Cheque</option>
                                                <option value="BankTransfer">Bank Transfer</option>
                                            </select>
                                         
                                        </div>
                                    </div>
                                    <div id="Refdetails" runat="server" class="control-group">
                                        <label class="control-label">
                                            Refference Note</label>
                                        <div class="controls">
                                            <textarea class="span10 " rows="2" runat="server" id="txtRef"></textarea>
                                        </div>
                                    </div>
                                </div>
                                <div id="payments" runat="server" class="span6">
                                    <div class="control-group">
                                        <label class="control-label">
                                            Payment Date</label>
                                        <div class="controls">
                                            <input class="m-ctrl-medium date-picker span10" size="16" type="text" value="01-06-2013"
                                                id="txtDate" runat="server" />
                                        </div>
                                    </div>
                                    <div id="bankdetails" runat="server" class="control-group">
                                        <label class="control-label">
                                            Bank Details</label>
                                        <div class="controls">
                                            <textarea class="span10" rows="2" runat="server" id="txtBank"></textarea>
                                        </div>
                                    </div>
                                </div>
                                <br clear="all">
                                <p align="center">
                                    <button class="btn btn-success" type="button" id="btSubmit" runat="server" onclick="return SellEpin();">
                                        <i class="icon-ok icon-white"></i>Activate</button>
                                    <button class="btn btn-danger" runat="server" id="btCancel">
                                        <i class="icon-ban-circle icon-white"></i>Cancel</button>
                                </p>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
            <!-- END PAYMENT DETAILS -->
            <!-- END EVOUCHER DETAILS -->
            <!-- END FORM-->
            <!-- END PAGE CONTENT-->
        </div>
        <!-- END PAGE CONTAINER-->
        <asp:HiddenField ID="hfKitCode" runat="server" />
    </div>
    </label>
    </label>
    </label>
    </label>
    </label>
</label>
</asp:Content>
