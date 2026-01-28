<%@ Page Title="" Language="C#" MasterPageFile="~/BOA/adminDynamic.master" AutoEventWireup="true"
    CodeFile="ActivationDetails1.aspx.cs" Inherits="BOM_ActivationDetails1" %>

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
        var regno = '<%= Session["MaxReg"] %>';
        //---------------- Get data-------------------//
        jQuery(document).ready(function () {
           
            getActDetails1();
           
            getActDetails2();
    

        });

        // --------------------getActivation-------------------------------------------------------------------------------------------

        function getActDetails1() {

            $.ajax({
                type: "POST",
                url: "../BOM/Getdata_member.asmx/getActivationDetils1",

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
               
                $("#<%=txtUserName.ClientID%>").val(jsonData[0].Loginid);
                $("#<%=lblSponsor.ClientID%>").val(jsonData[0].sponsername);
                $("#<%=lblkit.ClientID%>").val(jsonData[0].kitcode);
                $("#<%=lblStatus.ClientID%>").val(jsonData[0].Active);
                $("#<%=lblPackage.ClientID%>").val(jsonData[0].kitcode);
                $("#<%=lblDOR.ClientID%>").val(jsonData[0].DOR);
                $("#<%=txtpin.ClientID%>").val(jsonData[0].pin);
                $("#<%=txtDesc.ClientID%>").val(jsonData[0].description);
                $('#errorDiv').hide();
            }
            else {
              
                $("#<%=txtUserName.ClientID%>").val("");
                $("#<%=lblSponsor.ClientID%>").val("");
                $("#<%=lblkit.ClientID%>").val("");
                $("#<%=lblStatus.ClientID%>").val("");
                $("#<%=lblPackage.ClientID%>").val("");
                $("#<%=lblDOR.ClientID%>").val("");
                $("#<%=txtpin.ClientID%>").val("");
                $("#<%=txtDesc.ClientID%>").val("");

                $('#errorDiv').html("" + '<%=  MSG.Show("Invalid_UserId") %>' + "");
                $('#errorDiv').addClass("alert alert-error");
                $('#errorDiv').show();

            }
        }

        // --------------------getActivation2-------------------------------------------------------------------------------------------

        function getActDetails2() {

            $.ajax({
                type: "POST",
                url: "../BOM/Getdata_member.asmx/getActivationDetils2",

                //Pass the "Count" parameter, via JSON object.
                data: "{Loginid:'" + mloginid + "'}",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: bindDetail1,
                error: function (xhr, status, error) {
                    $('#errorDiv').html("" + '<%=  MSG.Show("Invalid_UserId") %>' + "");
                    $('#errorDiv').addClass("alert alert-error");
                    $('#errorDiv').show();
                }

            });
        }
        function bindDetail1(msg) {
            var jsonData = msg.d;
            if (jsonData.length > 0) {

                $("#<%=txtPName.ClientID%>").val(jsonData[0].kitcode1);
                $("#<%=txtPrice.ClientID%>").val((parseFloat(jsonData[0].kitprice1) * parseFloat(CurrencyRate)).toFixed(2));
                $("#<%=txtOdate.ClientID%>").val(jsonData[0].Reqdate1);
                $("#<%=txtProduct.ClientID%>").val(jsonData[0].kitproducts1);
                $("#<%=txtPpv.ClientID%>").val((parseFloat(jsonData[0].kitpv1) * parseFloat(CurrencyRate)).toFixed(2));
                $("#<%=txtpDesc.ClientID%>").val(jsonData[0].description1);
                $('#errorDiv').hide();
            }
            else {
                $("#<%=txtPName.ClientID%>").val("");
                $("#<%=txtPrice.ClientID%>").val("");
                $("#<%=txtOdate.ClientID%>").val("");
                $("#<%=txtProduct.ClientID%>").val("");
                $("#<%=txtPpv.ClientID%>").val("");
                $("#<%=txtpDesc.ClientID%>").val("");

                $('#errorDiv').html("" + '<%=  MSG.Show("Invalid_UserId") %>' + "");
                $('#errorDiv').addClass("alert alert-error");
                $('#errorDiv').show();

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
                                            Package Name</label>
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
            <!-- EVOUCHER DETAILS -->
            <div class="row-fluid">
                <div class="span12">
                    <!-- BEGIN SAMPLE FORM widget-->
                    <div class="widget">
                        <div class="widget-title">
                            <h4>
                                <i class="icon-credit-card"></i>KYC Registration</h4>
                            <span class="tools"><a href="javascript:;" class="icon-chevron-down"></a></span>
                        </div>
                        <div class="widget-body">
                            <div action="#" class="form-horizontal">
                                <div class="span6">
                                    <div class="control-group">
                                        <label class="control-label">
                                            Registration Kit</label>
                                        <div class="controls">
                                            <input type="text" id="lblPackage" runat="server" class="span10" readonly="true" />
                                        </div>
                                    </div>
                                    <div class="control-group">
                                        <label class="control-label">
                                            DOR</label>
                                        <div class="controls">
                                            <input type="text" id="lblDOR" runat="server" class="span10" readonly="true" />
                                        </div>
                                    </div>
                                </div>
                                <div class="span6">
                                    <div class="control-group">
                                        <label class="control-label">
                                            Pin</label>
                                        <div class="controls">
                                            <input type="text" id="txtpin" runat="server" class="span10" readonly="true" />
                                        </div>
                                    </div>
                                    <div class="control-group">
                                        <label class="control-label">
                                            Description</label>
                                        <div class="controls">
                                            <textarea type="text" class="span10 " rows="2" runat="server" id="txtDesc" disabled="disabled" ></textarea>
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
            <div class="row-fluid">
                <div class="span12">
                    <!-- BEGIN SAMPLE FORM widget-->
                    <div class="widget">
                        <div class="widget-title">
                            <h4>
                                <i class="icon-credit-card"></i>Purchase Product Details</h4>
                            <span class="tools"><a href="javascript:;" class="icon-chevron-down"></a></span>
                        </div>
                        <div class="widget-body">
                            <div action="#" class="form-horizontal">
                                <div class="span6">
                                    <div class="control-group">
                                     <label class="control-label">
                                            Order No.</label>
                                        <div class="controls">
                                         
                                            <a href="#" target="_blank">
                                             <label class="control-label" title="Order Invoice"  id="lblInoiceNo">
                                               Pending </label>
                                               <%-- <input type="text" id="lblInoiceNo" runat="server" class="span10" title="Order Invoice" readonly="true" />--%></a>
                                        </div>
                                    </div>
                                    <div class="control-group">
                                        <label class="control-label">
                                            Pakackage Name</label>
                                        <div class="controls">
                                            <input type="text" id="txtPName" runat="server" class="span10" readonly="true" />
                                        </div>
                                    </div>
                                    <div class="control-group">
                                        <label class="control-label">
                                            Price</label>
                                        <div class="controls">
                                            <div class="input-prepend input-append span10">
                                                <span class="add-on">
                                                    <%= Session["A_CurrencySymbol"]%></span>
                                                <input type="text" class="span11" runat="server" id="txtPrice" disabled="disabled" />
                                            </div>
                                        </div>
                                    </div>
                                    <div class="control-group">
                                        <label class="control-label">
                                            Product</label>
                                        <div class="controls">
                                            <input type="text" id="txtProduct" runat="server" class="span10" readonly="true" />
                                        </div>
                                    </div>
                                </div>
                                <div class="span6">
                                    <div class="control-group">
                                        <label class="control-label">
                                            Request Date</label>
                                        <div class="controls">
                                            <input type="text" id="txtOdate" runat="server" class="span10" readonly="true" />
                                        </div>
                                    </div>
                                    <div class="control-group">
                                        <label class="control-label">
                                            DOA</label>
                                        <div class="controls">
                                            <input type="text" id="Text4" value="N/A" runat="server" class="span10" readonly="true" />
                                        </div>
                                    </div>
                                    <div class="control-group">
                                        <label class="control-label">
                                            Package PV</label>
                                        <div class="controls">
                                            <div class="input-prepend input-append span10">
                                                <input type="text" class="span11" runat="server" id="txtPpv" disabled="disabled" />
                                            </div>
                                        </div>
                                    </div>
                                    <div class="control-group">
                                        <label class="control-label">
                                            Description</label>
                                        <div class="controls">
                                            <textarea type="text" class="span10 " rows="2" runat="server" id="txtpDesc" disabled="disabled" ></textarea>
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
        </div>
        <!-- END PAGE CONTAINER-->
        <asp:HiddenField ID="hfKitCode" runat="server" />
    </div>
</asp:Content>
