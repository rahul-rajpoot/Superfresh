<%@ Page Title="" Language="C#" MasterPageFile="~/BOA/adminDynamic.master" AutoEventWireup="true"
    CodeFile="ActivationDetails.aspx.cs" Inherits="BOM_ActivationDetails" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server">
    <!-- PAGE SPECIFIC SCRIPTS -->
    <link href="../assets/fancybox/source/jquery.fancybox.css" rel="stylesheet" />
    <link rel="stylesheet" type="text/css" href="../assets/gritter/css/jquery.gritter.css" />
    <link rel="stylesheet" type="text/css" href="../assets/uniform/css/uniform.default.css" />
    <link rel="stylesheet" type="text/css" href="../assets/chosen-bootstrap/chosen/chosen.css" />
    <link rel="stylesheet" type="text/css" href="../assets/bootstrap-datepicker/css/datepicker.css" />
    <link rel="stylesheet" href="../assets/data-tables/DT_bootstrap.css" />
    <script type="text/javascript" src="../assets/chosen-bootstrap/chosen/chosen.jquery.min.js"></script>
    <script type="text/javascript" src="../assets/uniform/jquery.uniform.min.js"></script>
    <script type="text/javascript" src="../assets/data-tables/jquery.dataTables.js"></script>
    <script type="text/javascript" src="../assets/data-tables/DT_bootstrap.js"></script>
    <script type="text/javascript" src="../assets/bootstrap-datepicker/js/bootstrap-datepicker.js"></script>
    <script type="text/javascript" src="../assets/bootstrap-daterangepicker/date.js"></script>
    <script type="text/javascript" src="../assets/bootstrap-daterangepicker/daterangepicker.js"></script>
    <script type="text/javascript" src="../js/scripts.js"></script>
    <!--- PAGE SPECIFIC SCRIPTS ENDS -->
    <script type="text/javascript">
        var mloginid = '<%=  Session["loginid"] %>';

        var CurrencyCode = '<%= Session["A_CurrencyCode"] %>';
        var CurrencyRate = '<%= Session["A_CurrencyRate"] %>';
        var CurrencySymbol = '<%= Session["A_CurrencySymbol"] %>';

        //---------------- Get data-------------------//
        jQuery(document).ready(function () {

            getActDetails();
            getdispatanddeliverydetails();
            //  getActivationRequestlist1('');

        });

        // --------------------getActivation---------------------

        function getActDetails() {

            $.ajax({
                type: "POST",
                url: "getdata.asmx/getActivationDetils",

                //Pass the "Count" parameter, via JSON object.
                data: "{Loginid:'" + mloginid + "'}",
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
                var lblInoiceNo = document.getElementById("lblInoiceNo");
                lblInoiceNo.innerHTML = (jsonData[0].invoiceno);
                $("#<%=txtUserName.ClientID%>").val(jsonData[0].Loginid);
                $("#<%=lblSponsor.ClientID%>").val(jsonData[0].sponsername);
                $("#<%=lblkit.ClientID%>").val(jsonData[0].kitcode);
                $("#<%=lblStatus.ClientID%>").val(jsonData[0].Active);
            
                $("#<%=lblDOA.ClientID%>").val(jsonData[0].DOA);
                $("#<%=lblPackage.ClientID%>").val(jsonData[0].kitcode);
                $("#<%=lblKitprice.ClientID%>").val((parseFloat(jsonData[0].kitPrice) * parseFloat(CurrencyRate)).toFixed(2));
                $("#<%=txtproduct.ClientID%>").val(jsonData[0].kitproduct);
                $("#<%=txtdesc.ClientID%>").val(jsonData[0].kitDesc);
                $("#<%=lblkitpv.ClientID%>").val((parseFloat(jsonData[0].kitPV) * parseFloat(CurrencyRate)).toFixed(2));
                $("#<%=selPayMode.ClientID%>").val(jsonData[0].MOP);
                $("#<%=txtorderdate.ClientID%>").val(jsonData[0].Reqdate);
                $("#<%=txtDate.ClientID%>").val(jsonData[0].DOA);
                $("#<%=txtRef.ClientID%>").val(jsonData[0].RefNo)
                $("#<%=txtBank.ClientID%>").val(jsonData[0].BankName);
                $('#errorDiv').hide();
            }
            else {
                var lblInoiceNo = document.getElementById("lblInoiceNo");
                lblInoiceNo.innerHTML = ("");
                $("#<%=txtUserName.ClientID%>").val("");
                $("#<%=lblSponsor.ClientID%>").val("");
                $("#<%=lblkit.ClientID%>").val("");
                $("#<%=lblStatus.ClientID%>").val("");
             
                $("#<%=lblDOA.ClientID%>").val("");
                $("#<%=selPayMode.ClientID%>").val("");
                $('#errorDiv').html("" + '<%=  MSG.Show("Invalid_UserId") %>' + "");
                $('#errorDiv').addClass("alert alert-error");
                $('#errorDiv').show();

            }
        }
        ////////////// End getActivation ///////////////


        // --------------------getdispatanddeliverydetails---------------------

        function getdispatanddeliverydetails() {

            $.ajax({
                type: "POST",
                url: "getdata.asmx/getdispatanddeliverydetails",

                //Pass the "Count" parameter, via JSON object.
                data: "{Loginid:'" + mloginid + "'}",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: bindDDDetail,
                error: function (xhr, status, error) {
                    $('#errorDiv').html("" + '<%=  MSG.Show("Invalid_UserId") %>' + "");
                    $('#errorDiv').addClass("alert alert-error");
                    $('#errorDiv').show();
                }

            });
        }
        function bindDDDetail(msg) {
            var jsonData = msg.d;
            if (jsonData.length > 0) {
                var txtInvoice = document.getElementById("txtInvoice");
                var invoicehreft = document.getElementById("invoicehreft");
                if (jsonData[0].Dispatchdate == "N/A") {
                    txtInvoice.innerHTML = (jsonData[0].Dispatchdate);
                    invoicehreft.href = "#";
                }
                else {
                    txtInvoice.innerHTML = (jsonData[0].Dispatchdate + '/' + jsonData[0].invoiceno);
                    invoicehreft.target = "_blank";
                    invoicehreft.href = "MemberInvoice.aspx?Invoice";
                }
              
                $("#<%=txtdispatchdate.ClientID%>").val(jsonData[0].Dispatchdate);
                $("#<%=txtcouriername.ClientID%>").val(jsonData[0].CarierName)
                $("#<%=txtdipatchdesc.ClientID%>").val(jsonData[0].DispatchedRemark);
                $("#<%=txtdeliverydesc.ClientID%>").val(jsonData[0].DeliveryRemark);
                $("#<%=txtinvoicedate.ClientID%>").val(jsonData[0].Dispatchdate);
                $("#<%=txtdispatchmode.ClientID%>").val(jsonData[0].CarierMode);
                $("#<%=txtawbno.ClientID%>").val(jsonData[0].CarierAWB);
                $("#<%=txtdeliverydate.ClientID%>").val(jsonData[0].Deliverydate);


                $('#errorDiv').hide();
            }
            else {
                $("#<%=txtUserName.ClientID%>").val("");

                var txtInvoice = document.getElementById("txtInvoice");
                txtInvoice.innerHTML = ("N/A");
                $("#<%=txtdispatchdate.ClientID%>").val("");
                $("#<%=txtcouriername.ClientID%>").val("");
                $("#<%=txtdipatchdesc.ClientID%>").val("");
                $("#<%=txtdeliverydesc.ClientID%>").val("");
                $("#<%=txtinvoicedate.ClientID%>").val("");
                $("#<%=txtdispatchmode.ClientID%>").val("");
                $("#<%=txtawbno.ClientID%>").val("");
                $("#<%=txtdeliverydate.ClientID%>").val("");

                $('#errorDiv').html("" + '<%=  MSG.Show("No_Record") %>' + "");
                $('#errorDiv').addClass("alert alert-error");
                $('#errorDiv').show();

            }
        }
        ////////////// End getdispatanddeliverydetails ///////////////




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
                        Activation Details <small></small>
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
                                            <div class="input-icon">
                                                <input type="text" id="txtUserName" class="span10" runat="server" readonly="true" />
                                            </div>
                                        </div>
                                    </div>
                                    <div class="control-group">
                                        <label class="control-label">
                                            Sponsor Name</label>
                                        <div class="controls">
                                            <input type="text" id="lblSponsor" runat="server" class="span10" readonly="true" />
                                        </div>
                                    </div>
                                </div>
                                <div class="span6">
                                    <div class="control-group">
                                        <label class="control-label">
                                            Activation Package</label>
                                        <div class="controls">
                                            <input type="text" id="lblkit" runat="server" class="span10" readonly="true" />
                                        </div>
                                    </div>
                                    <div class="control-group">
                                        <label class="control-label">
                                            Status</label>
                                        <div class="controls">
                                            <input type="text" id="lblStatus" runat="server" class="span10" readonly="true" />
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
                                <i class="icon-credit-card"></i>Purchase Package Details</h4>
                            <span class="tools"><a href="javascript:;" class="icon-chevron-down"></a></span>
                        </div>
                        <div class="widget-body">
                            <div action="#" class="form-horizontal">
                                <div class="span6">
                                    <div class="control-group">
                                        <label class="control-label">
                                            Order No.
                                        </label>
                                        <div class="controls">
                                            <a href="MemberInvoice.aspx?Sale" target="_blank">
                                             <label class="control-label" title="Sale Order" id="lblInoiceNo">
                                                </label>
                                               <%-- <input type="text" id="lblInoiceNo" runat="server" class="span10" title="Order Invoice" readonly="true" />--%></a>
                                        </div>
                                    </div>
                                    <div class="control-group">
                                        <label class="control-label">
                                            Pakackage Name</label>
                                        <div class="controls">
                                            <input type="text" id="lblPackage" runat="server" class="span10" readonly="true" />
                                        </div>
                                    </div>
                                    <div class="control-group">
                                        <label class="control-label">
                                            Price</label>
                                        <div class="controls">
                                            <div class="input-prepend input-append span10">
                                                <span class="add-on">
                                                    <%= Session["A_CurrencySymbol"]%></span>
                                                <input type="text" id="lblKitprice" runat="server" class="span10" readonly="true" />
                                            </div>
                                        </div>
                                    </div>
                                    <div class="control-group">
                                        <label class="control-label">
                                            Product</label>
                                        <div class="controls">
                                            <div class="input-prepend input-append span10">
                                                <textarea type="text" id="txtproduct" runat="server" class="span10" readonly="true"></textarea>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                                <div class="span6">
                                    <div class="control-group">
                                        <label class="control-label">
                                            Order Date
                                        </label>
                                        <div class="controls">
                                            <input type="text" id="txtorderdate" runat="server" class="span10" readonly="true" />
                                        </div>
                                    </div>
                                    <div class="control-group">
                                        <label class="control-label">
                                            DOA</label>
                                        <div class="controls">
                                            <input type="text" id="lblDOA" runat="server" class="span10" readonly="true" />
                                        </div>
                                    </div>
                                    <div class="control-group">
                                        <label class="control-label">
                                            Package PV</label>
                                        <div class="controls">
                                            <div class="input-prepend input-append span10">
                                                <input type="text" id="lblkitpv" runat="server" class="span10" readonly="true" />
                                            </div>
                                        </div>
                                    </div>
                                    <div class="control-group">
                                        <label class="control-label">
                                            Description</label>
                                        <div class="controls">
                                            <div class="input-prepend input-append span10">
                                                <textarea type="text" id="txtdesc" runat="server" class="span10" readonly="true"></textarea>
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
                                            <%--<select class="span8 chosen" tabindex="-1" id="selPayMode" runat="server">
                                                <option disabled="disabled">-Select Mode--</option>
                                                <option value="E-Pin">Voucher Pin</option>
                                                <option value="Cash">Cash</option>
                                                <option value="Cheque">Cheque</option>
                                                <option value="CreditCard">Credit Card</option>
                                                <option value="BankTransfer">Bank Transfer</option>
                                            </select>--%>
                                            <input type="text" id="selPayMode" runat="server" class="span10" readonly="true" />
                                        </div>
                                    </div>
                                    <div id="Refdetails" class="control-group">
                                        <label class="control-label">
                                            Refference No.</label>
                                        <div class="controls">
                                            <input type="text" id="txtRef" runat="server" class="span10" readonly="true" />
                                        </div>
                                    </div>
                                </div>
                                <div id="payments" class="span6">
                                    <div class="control-group">
                                        <label class="control-label">
                                            Payment Date</label>
                                        <div class="controls">
                                            <input type="text" id="txtDate" runat="server" class="m-ctrl-medium date-picker span10"
                                                readonly="true" />
                                        </div>
                                    </div>
                                    <div id="bankdetails" class="control-group">
                                        <label class="control-label">
                                            Bank Details</label>
                                        <div class="controls">
                                            <input type="text" id="txtBank" runat="server" class="span10" readonly="true" />
                                        </div>
                                    </div>
                                </div>
                                <br clear="all">
                            </div>
                        </div>
                    </div>
                </div>
            </div>
            <!-- END PAYMENT DETAILS -->
            <!--- Start Dispatched -->
            <div class="row-fluid">
                <div class="span12">
                    <!-- BEGIN SAMPLE FORM widget-->
                    <div class="widget">
                        <div class="widget-title">
                            <h4>
                                <i class="icon-credit-card"></i>Dispatch Details</h4>
                            <span class="tools"><a href="javascript:;" class="icon-chevron-down"></a></span>
                        </div>
                        <div class="widget-body">
                            <div action="#" class="form-horizontal">
                                <div class="span6">
                                    <div class="control-group">
                                        <label class="control-label">
                                            Invoice No.
                                        </label>
                                        <div class="controls">
                                            <a id="invoicehreft">
                                              <label class="control-label" title="Order Invoice" id="txtInvoice">
                                                </label>
                                                <%--<input type="text" id="txtInvoice" runat="server" class="span10" value="N/A" readonly="true" />--%></a>
                                        </div>
                                    </div>
                                    <div class="control-group">
                                        <label class="control-label">
                                            Dispatch Date</label>
                                        <div class="controls">
                                            <input type="text" id="txtdispatchdate" runat="server" class="span10" value="N/A"
                                                readonly="true" />
                                        </div>
                                    </div>
                                    <div class="control-group">
                                        <label class="control-label">
                                            Courier Name</label>
                                        <div class="controls">
                                            <div class="input-prepend input-append span10">
                                                <input type="text" id="txtcouriername" runat="server" class="span10" value="N/A"
                                                    readonly="true" />
                                            </div>
                                        </div>
                                    </div>
                                    <div class="control-group">
                                        <label class="control-label">
                                            Description</label>
                                        <div class="controls">
                                            <div class="input-prepend input-append span10">
                                                <textarea type="text" id="txtdipatchdesc" runat="server" class="span10" value="N/A"
                                                    readonly="true"></textarea>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                                <div class="span6">
                                    <div class="control-group">
                                        <label class="control-label">
                                            Invoice Date
                                        </label>
                                        <div class="controls">
                                            <input type="text" id="txtinvoicedate" runat="server" class="span10" value="N/A"
                                                readonly="true" />
                                        </div>
                                    </div>
                                    <div class="control-group">
                                        <label class="control-label">
                                            Dispatch Mode</label>
                                        <div class="controls">
                                            <input type="text" id="txtdispatchmode" runat="server" class="span10" value="N/A"
                                                readonly="true" />
                                        </div>
                                    </div>
                                    <div class="control-group">
                                        <label class="control-label">
                                            AWB No.</label>
                                        <div class="controls">
                                            <div class="input-prepend input-append span10">
                                                <input type="text" id="txtawbno" runat="server" class="span10" value="N/A" readonly="true" />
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
            <!--- End Dispatched -->
            <!-- Start Delivery -->
            <div class="row-fluid">
                <div class="span12">
                    <!-- BEGIN SAMPLE FORM widget-->
                    <div class="widget">
                        <div class="widget-title">
                            <h4>
                                <i class="icon-credit-card"></i>Delivery Details</h4>
                            <span class="tools"><a href="javascript:;" class="icon-chevron-down"></a></span>
                        </div>
                        <div class="widget-body">
                            <div action="#" class="form-horizontal">
                                <div class="span6">
                                    <div class="control-group">
                                        <label class="control-label">
                                            Delivery Date
                                        </label>
                                        <div class="controls">
                                            <input type="text" id="txtdeliverydate" runat="server" class="span10" value="N/A"
                                                readonly="true" /></div>
                                    </div>
                                    <div class="control-group">
                                        <label class="control-label">
                                            Recieved By</label>
                                        <div class="controls">
                                            <input type="text" id="txtrecievedby" runat="server" class="span10" value="N/A" readonly="true" />
                                        </div>
                                    </div>
                                </div>
                                <div class="span6">
                                    <div class="control-group">
                                        <label class="control-label">
                                            Delivery Status
                                        </label>
                                        <div class="controls">
                                            <input type="text" id="txtdeliverystatus" runat="server" class="span10" value="N/A"
                                                readonly="true" />
                                        </div>
                                    </div>
                                    <div class="control-group">
                                        <label class="control-label">
                                            Delivery Description</label>
                                        <div class="controls">
                                            <textarea type="text" id="txtdeliverydesc" runat="server" class="span10" value="N/A"
                                                readonly="true"></textarea>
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
            <!-- End Delivery -->
            <!-- END FORM-->
            <!-- END PAGE CONTENT-->
        </div>
        <!-- END PAGE CONTAINER-->
        <asp:HiddenField ID="hfKitCode" runat="server" />
    </div>
</asp:Content>
