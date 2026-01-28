<%@ Page Title="" Language="C#" MasterPageFile="~/BOM/DynamicMember.master" AutoEventWireup="true"
    CodeFile="ActivateM.aspx.cs" Inherits="BOA_ActivateM" %>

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
    <script src="../Controler%20JS/voucher_status.js" type="text/javascript"></script>
    <script src="../assets/bootstrap-inputmask/bootstrap-inputmask.min.js" type="text/javascript"></script>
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
            $('#pindiv').hide();
            $('#pincodediv').hide();
          
       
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
            var table = '<option  value="-1" >--Select Purchase--</option>';
            var jsonData = msg.d;
            for (var iCount = 0; iCount < jsonData.length; iCount++) {
                if (jsonData[iCount].kitType == '0' && JoinCtr == '0') {
                    JoinCtr = JoinCtr + 1;
                    table += '<optgroup label="---- KYC Kit ----" />'
                }
                if (jsonData[iCount].kitType == '1' && RechargeCtr == '0') {
                    RechargeCtr = RechargeCtr + 1;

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
            if (jsonData.length > 0) {
                $("#<%=txtPrice.ClientID%>").val((parseFloat(jsonData[0].kitPrice) * parseFloat(CurrencyRate)).toFixed(2));
                $("#<%=txtkitbv.ClientID%>").val((parseFloat(jsonData[0].kitbv) * parseFloat(CurrencyRate)).toFixed(2));
                $("#<%=txtkitpv.ClientID%>").val((parseFloat(jsonData[0].kitPV) * parseFloat(CurrencyRate)).toFixed(2));
                $("#<%=txtdesc.ClientID%>").val(jsonData[0].kitDesc);
                $("#<%=txtproduct.ClientID%>").val(jsonData[0].kitproduct);

                $("#<%=selPayMode.ClientID%>").val("-1");
             //   $("#<%=txtDate.ClientID%>").val("");
                $("#<%=txtRef.ClientID%>").val("");
                $("#<%=txtBank.ClientID%>").val("");
                $("#<%=txtpin.ClientID%>").val(""); ;
            }
            else {
                $("#<%=txtPrice.ClientID%>").val("");
                $("#<%=txtkitbv.ClientID%>").val("");
                $("#<%=txtkitpv.ClientID%>").val("");
                $("#<%=txtdesc.ClientID%>").val("");
                $("#<%=txtproduct.ClientID%>").val("");
            }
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
            var spin = $("#<%=txtpin.ClientID%>").val();
            var ecode = $("#<%=txt_evouchercode.ClientID%>").val();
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
            if (kitcode_selected == "--Select Pin Code--") {
                errorText += "" + '<%=  MSG.Show("Valid_KitCode") %>' + "<br>";
            }

            if (payMode == "") {
                errorText += "" + '<%=  MSG.Show("Valid_PaymentMode") %>' + "<br>";
            }
            if (payDate == "") {
                errorText += "" + '<%=  MSG.Show("Valid_PaymentDate") %>' + "<br>";
            }
            if (payMode != "E-Pin") {
                if (payNo == "") {
                    errorText += "" + '<%=  MSG.Show("Valid_ReferrenceNo") %>' + "<br>";
                }
                if (payBank == "") {
                    errorText += "" + '<%=  MSG.Show("Valid_BankDetail") %>' + "<br>";
                }
            }
            else {
                if (spin == "") {
                    errorText += "" + '<%=  MSG.Show("valid_Pin") %>' + "<br>";
                }
                if (ecode == "") {
                    errorText += "" + '<%=  MSG.Show("Valid_epincode") %>' + "<br>";
                }
                EpinValidate();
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
                data: "{sellBy:'1', reqID:'1', LoginID:'" + uLogin + "', Name:'" + uName + "', Location:'" + uLoca + "', State:'" + uState + "', Address:'" + uAdd + "', KCode:'" + kitcode_selected + "', Quantity:'1', payMode:'" + payMode + "', payDate:'" + payDate + "', payNo:'" + payNo + "', payBank:'" + payBank + "',pin:'" + spin + "' }",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: showSuccess,
                error: function (xhr, status, error) {
                    $('html, body').animate({ scrollTop: 0 }, '0.2');
                    if ($("#<%=txtpin.ClientID%>").val() != "") {
                        $('#errorDiv').html("" + '<%=  MSG.Show("Activated_success") %>' + "");
                        $('#errorDiv').addClass("<button data-dismiss='alert' class='close'>×</button> alert alert-success");
                        $('#errorDiv').show();
                    }
                    else {
                        $('#errorDiv').html("" + '<%=  MSG.Show("ActivateRequest") %>' + "");
                        $('#errorDiv').addClass("<button data-dismiss='alert' class='close'>×</button> alert alert-success");
                        $('#errorDiv').show();

                    }
                }

            });
        }
        function showSuccess(msg) {
            $('html, body').animate({ scrollTop: 0 }, '0.2');
            if ($("#<%=txtpin.ClientID%>").val() != "") {
                $('#errorDiv').html("" + '<%=  MSG.Show("Activated_success") %>' + "");
                $('#errorDiv').removeClass().addClass("<button data-dismiss='alert' class='close'>×</button> alert alert-success");
                $('#errorDiv').show();
            }
            else {
                $('#errorDiv').html("" + '<%=  MSG.Show("ActivateRequest") %>' + "");
                $('#errorDiv').removeClass().addClass("<button data-dismiss='alert' class='close'>×</button> alert alert-success");
                $('#errorDiv').show();
            }

        }

        //_______________ Selected Payment Mode _____

        function chan() {


            if ($("#<%=selPayMode.ClientID%>").val() == 'E-Pin') {

                $('#Refdetails').hide();
                $('#bankdetails').hide();
                $('#pindiv').show();
                $('#pincodediv').show();
                
            }

            else {
                $('#Refdetails').show();
                $('#bankdetails').show();
                $('#pindiv').hide();
                $('#pincodediv').hide();

            }
        }
        //------------------------------------Check Epin Number------------
        function EpinValidate() {
            EcodeValidate();
            var epinnumber = document.getElementById('<%= txtpin.ClientID%>').value
            //  var kid = document.getElementById('sel1');
            $.ajax({
                type: "POST",
                url: "Getdata_member.asmx/Epinvalidornot",
                data: "{ epinnumber:'" + epinnumber + "',kid:'" + $('#sel1').val() + "' }",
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
                    // $('#div_border_Epin').removeClass().addClass("control-group success");
                    $('#pindiv').removeClass().addClass("control-group success");
                    $('#span_id_Epin').removeClass().addClass("input-success tooltips");
                    $('#icon_id_Epin').removeClass().addClass("icon-ok");
                    return false;
                    break;
                case "false":
                    $('#pindiv').removeClass().addClass("control-group error");
                    $('#span_id_Epin').removeClass().addClass("input-error tooltips");
                    $('#icon_id_Epin').removeClass().addClass("icon-exclamation-sign");
                    return false;
                    break;
            }

        }
        function EcodeValidate() {
          
            var epinnumber = document.getElementById('<%= txtpin.ClientID%>').value
            //  var ecode = document.getElementById('<%= txt_evouchercode.ClientID%>').value
            var ecode = $("#<%=txt_evouchercode.ClientID%>").val();
           
            $.ajax({
                type: "POST",
                url: "Getdata_member.asmx/Ecodevalidornot",
                data: "{ epinnumber:'" + epinnumber + "' , epincode:'" + ecode + "'  }",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: EvouchercodeStatus1,
                error: function (xhr, status, error) {
                    alert(error);
                }

            });
        }
        function EvouchercodeStatus1(Result) {

            var jsonData = Result.d;
            switch (Result.d) {
                case "true":
                    $('#pincodediv').removeClass().addClass("control-group success");
                    $('#span_id_Epin_Code').removeClass().addClass("input-success tooltips");
                    $('#icon_id_Epin_Code').removeClass().addClass("icon-ok");
                    return false;
                    break;
                case "false":
                    $('#pincodediv').removeClass().addClass("control-group error");
                    $('#span_id_Epin_Code').removeClass().addClass("input-error tooltips");
                    $('#icon_id_Epin_Code').removeClass().addClass("icon-exclamation-sign");
                    return false;
                    break;
            }

        }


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
                                <i class="icon-user"></i>User Details</h4>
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
                                                <input type="text" id="txtUserName" class="span10" runat="server" readonly="true">
                                            </div>
                                        </div>
                                    </div>
                                    <div class="control-group">
                                        <label class="control-label">
                                            Address</label>
                                        <div class="controls">
                                            <textarea class="span10 " rows="4" runat="server" id="txtAddress"></textarea>
                                        </div>
                                    </div>
                                </div>
                                <div class="span6">
                                    <div class="control-group">
                                        <label class="control-label">
                                            Name</label>
                                        <div class="controls">
                                            <input type="text" class="span10" runat="server" id="txtName" />
                                        </div>
                                    </div>
                                    <div class="control-group">
                                        <label class="control-label">
                                            Country</label>
                                        <div class="controls">
                                            <input type="text" class="span10" runat="server" id="txtcountry" readonly="true" />
                                        </div>
                                    </div>
                                    <div class="control-group">
                                        <label class="control-label">
                                            State</label>
                                        <div class="controls">
                                            <input type="text" class="span10" runat="server" id="txtstate" readonly="true" />
                                        </div>
                                    </div>
                                    <div class="control-group">
                                        <label class="control-label">
                                            City</label>
                                        <div class="controls">
                                            <input type="text" class="span10" runat="server" id="txtcity" readonly="true" />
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
                                            Package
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
                                            Package BV</label>
                                        <div class="controls">
                                            <div class="input-prepend input-append span10">
                                                <input type="text" class="span11" runat="server" id="txtkitbv" disabled="disabled" />
                                            </div>
                                        </div>
                                    </div>
                                    <div class="control-group">
                                        <label class="control-label">
                                            Package PV</label>
                                        <div class="controls">
                                            <div class="input-prepend input-append span10">
                                                <input type="text" class="span11" runat="server" id="txtkitpv" disabled="disabled" />
                                            </div>
                                        </div>
                                    </div>
                                    <div class="control-group">
                                        <label class="control-label">
                                            Product</label>
                                        <div class="controls">
                                            <textarea type="text" class="span10 " rows="4" runat="server" id="txtproduct"></textarea>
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
            <div id="paymdiv" class="row-fluid">
                <div class="span12">
                    <div class="widget">
                        <div class="widget-title">
                            <h4>
                                <i class="icon-money"></i>Payment Details</h4>
                            <span class="tools"><a href="javascript:;" class="icon-chevron-down"></a></span>
                        </div>
                        <div class="widget-body">
                            <div action="#" class="form-horizontal">
                                <div class="span6">
                                    <div class="control-group">
                                        <label class="control-label">
                                            Mode of Payment</label>
                                        <div class="controls">
                                            <select class="span8 chosen" tabindex="-1" id="selPayMode" runat="server" onchange="chan();">
                                                <option value='-1'>--Select Mode--</option>
                                                <option value="E-Pin">e-Pin</option>
                                                <option value="Cheque">Cheque</option>
                                                <option value="BankTransfer">Bank Transfer</option>
                                            </select>
                                        </div>
                                    </div>
                                    <div id="Refdetails" class="control-group">
                                        <label class="control-label">
                                            Refference Note</label>
                                        <div class="controls">
                                            <textarea class="span10 " rows="2" runat="server" id="txtRef"></textarea>
                                        </div>
                                    </div>
                                    <div id="pindiv" class="control-group">
                                        <label class="control-label">
                                            Enter Pin</label>
                                        <div class="controls input-icon">
                                            <input type="text" class="span10" id="txtpin" onkeyup="EpinValidate();" runat="server"
                                                data-mask="999999999999999" data-placement="right" data-original-title="Enter Pin number"/>
                                            <span id="span_id_Epin" data-original-title="please write a valid Epin">
                                                <!--Tooltip-->
                                                <i id="icon_id_Epin"></i></span>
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
                                        <div id="bankdetails" class="control-group">
                                            <label class="control-label">
                                                Bank Details</label>
                                            <div class="controls">
                                                <textarea class="span10" rows="2" runat="server" id="txtBank"></textarea>
                                            </div>
                                        </div>
                                      <div id="pincodediv" class="control-group">
                                        <label class="control-label">
                                            Enter Code</label>
                                        <div class="controls input-icon">
                                            <input type="text" class="span10" id="txt_evouchercode" onkeyup="EcodeValidate();"
                                                runat="server" data-placement="right" data-original-title="Enter Pin Code" />
                                            <span id="span_id_Epin_Code" data-original-title="please write a valid Pin Code">
                                                <!--Tooltip-->
                                                <i id="icon_id_Epin_Code"></i>
                                                <!--Icon-->
                                            </span>
                                            <!--Tooltip-->
                                            <i id="i1"></i></span>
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
                                    <div id="progressdiv" class="span2">
                                    </div>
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
    </div>
</asp:Content>
