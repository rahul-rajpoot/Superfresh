<%@ Page Title="" Language="C#" MasterPageFile="~/BOA/AdminMaster.master" AutoEventWireup="true" CodeFile="GstMasters.aspx.cs" Inherits="BOA_GstMasters" %>

<%@ Register Assembly="Moxiecode.TinyMCE" Namespace="Moxiecode.TinyMCE.Web" TagPrefix="tinymce" %>
<%@ Register TagPrefix="cc" Namespace="Winthusiasm.HtmlEditor" Assembly="Winthusiasm.HtmlEditor" %>
<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="cc1" %>
<%@ Register Assembly="System.Web, Version=4.0.0.0, Culture=neutral, PublicKeyToken=b03f5f7f11d50a3a"
    Namespace="System.Web.UI" TagPrefix="cc2" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server">
    <script type="text/javascript">

        $(document).ready(function () {
            $('#vdCreate').hide();
            getallstate(0);
            $('#progressdiv').html('<img src="../img/progress_loading.GIF" />');
            setTimeout(function () {
                getallstate(0);
            }, 10);
        });
        function showIT() {
            $('#vdCreate').show();
            $("#btn_update").hide();
            $("#btn_add").show();
        }
        function getallstate(CID) {

            $.ajax({
                type: "POST",
                url: "getSellerData.asmx/gstcommodityList",
                //Pass the "Count" parameter, via JSON object.
                data: "{CID:'0'}",

                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: BuildTable,
                error: function (xhr, status, error) {
                    //alert("ok");
                    $('html, body').animate({ scrollTop: 0 }, '0.2');
                    $('#errorDiv').show();
                    $('#errorDiv').removeClass().addClass('alert alert-error');
                    $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Error, </strong>There are some technical error. Please Try Again.");
                }

            });
        }
        function BuildTable(msg) {
            $('#example').dataTable().fnDestroy();
            var table = '';
            var jsonData = msg.d;
            for (var iCount = 0; iCount < jsonData.length; iCount++) {
                var row = '<tr>';

                row += '<td>' + (iCount + 1) + '</td>';
                row += '<td>' + jsonData[iCount].comdesc + ' </td>';
                //row += '<td>' + jsonData[iCount].comname + ' </td>';
                row += '<td>' + jsonData[iCount].slabrate + '</td>';
                row += '<td>' + jsonData[iCount].CGST + '</td>';
                row += '<td> <span class="label label-' + jsonData[iCount].Activeclass + '">' + jsonData[iCount].comactive + '</span></td>';
                row += '<td><a href="#!" onclick="return Edit(' + jsonData[iCount].comid + ');" style="text-decoration:none;"><i class="icon-pencil"></i><span class="hidden-phone"> Edit</span> </a> </td>';
                table += row;

            }

            $('#RepMsg').html(table);
            
            $('#example').dataTable().val(table);
            $('#progressdiv').html("");
        }

        function AddProduct() {
            if (ValidateForm() == true) {
                var vendordetails = {};
                vendordetails.Querytype = "Insert";
                vendordetails.vCode = $("#<%=txtHSN.ClientID%>").val();
                vendordetails.vName = $("#<%=txtCName.ClientID%>").val();
                vendordetails.gst = $("#<%=txtGSTRate.ClientID%>").val();
                vendordetails.vid = BrandID;
                var isChecked = $('#StatusCheckbox:checked').val() ? 1 : 0;
                vendordetails.status = isChecked;
                $.ajax({
                    type: "POST",
                    url: "getSellerData.asmx/ManageGST",
                    data: "{proParam:" + JSON.stringify(vendordetails) + " }",
                    contentType: "application/json; charset=utf-8",
                    dataType: "json",
                    success: ProductInsertSuccessMsg,
                    error: function (xhr, status, error) {
                        $("#btn_update").removeAttr("disabled");
                        $('html, body').animate({ scrollTop: 0 }, '0.2');
                        $('#errorDiv').show();
                        $('#errorDiv').removeClass().addClass('alert alert-danger ');
                        $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Error, </strong>There are some technical error. Please Try Again.");
                    }
                });
            }
        }
        function ProductInsertSuccessMsg(successmsg) {
            $("#btn_update").attr("disabled", "disabled");
            var result = successmsg.d;

            if (result == '1') {
                $('html, body').animate({ scrollTop: 0 }, '0.2');
                $('#errorDiv').show();
                $('#errorDiv').removeClass().addClass('alert alert-success');
                $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Success, </strong>GST details inserted");
                getallstate(0);
            }
            if (result == '2') {
                $('html, body').animate({ scrollTop: 0 }, '0.2');
                $('#errorDiv').show();
                $('#errorDiv').removeClass().addClass('alert alert-warning');
                $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Error, </strong>GST code already in use");
                
            }
            else {
                $('html, body').animate({ scrollTop: 0 }, '0.2');
                $('#errorDiv').show();
                $('#errorDiv').removeClass().addClass('alert alert-danger ');
                $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Failed, </strong>GST details not added");
            }
        }

        var BrandID = 0;
        function Edit(brandid) {
            // proaddcess(brandid);
            $('#vdCreate').show();
            $('html, body').animate({ scrollTop: 0 }, '0.2');
            $("#btn_update").removeAttr("disabled");
            BrandID = brandid;
            $.ajax({
                type: "POST",
                url: "getSellerData.asmx/gstcommodityList",
                data: "{CID:'" + brandid + "'}",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: BindProductTextBox,
                error: function (xhr, status, error) {
                    $('html, body').animate({ scrollTop: 0 }, '0.2');
                    $('#errorDiv').show();
                    $('#errorDiv').removeClass().addClass('alert alert-danger ');
                    $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Error, </strong>There are some technical error. Please Try Again.");
                }

            });
        }
        function BindProductTextBox(productResult) {

            $("#btn_update").show();
            $("#btn_add").hide();
            $('#errorDiv').hide();
            var jsonData = productResult.d;

            $("#<%=txtHSN.ClientID%>").val(jsonData[0].comdesc);
            $("#<%=txtCName.ClientID%>").val(jsonData[0].slabrate);
            $("#<%=txtGSTRate.ClientID%>").val(jsonData[0].CGST);
            if (jsonData[0].comactive == "Active") {
                 $('#uniform-StatusCheckbox').addClass("focus");
                 $("#StatusCheckbox").parent("span").removeClass().addClass("checked");
                 $("#StatusCheckbox").attr('checked', 'checked');
                 $('#uniform-StatusCheckbox1').removeClass("focus");
                 $("#StatusCheckbox1").parent("span").removeClass();
                 $("#StatusCheckbox1").removeAttr('checked')
             }
             else {
                 $('#uniform-StatusCheckbox1').addClass("focus");
                 $("#StatusCheckbox1").parent("span").removeClass().addClass("checked");
                 $("#StatusCheckbox1").attr('checked', 'checked');
                 $('#uniform-StatusCheckbox').removeClass("focus");
                 $("#StatusCheckbox").parent("span").removeClass();
                 $("#StatusCheckbox").removeAttr('checked')
             }
        }

        function updateProduct() {
            if (ValidateForm() == true) {
                var vendordetails = {};
                vendordetails.Querytype = "update";
                vendordetails.vCode = $("#<%=txtHSN.ClientID%>").val();
                vendordetails.vName = $("#<%=txtCName.ClientID%>").val();
                vendordetails.gst = $("#<%=txtGSTRate.ClientID%>").val();
                vendordetails.vid = BrandID;
                var isChecked = $('#StatusCheckbox:checked').val() ? 1 : 0;
                vendordetails.status = isChecked;

                $.ajax({
                    type: "POST",
                    url: "getSellerData.asmx/ManageGST",
                    data: "{proParam:" + JSON.stringify(vendordetails) + " }",
                    contentType: "application/json; charset=utf-8",
                    dataType: "json",
                    success: ProductUpdateSuccessMsg,
                    error: function (xhr, status, error) {
                        $("#btn_update").removeAttr("disabled");
                        $('html, body').animate({ scrollTop: 0 }, '0.2');
                        $('#errorDiv').show();
                        $('#errorDiv').removeClass().addClass('alert alert-danger ');
                        $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Error, </strong>There are some technical error. Please Try Again.");
                    }
                });
            }
        }
        function ProductUpdateSuccessMsg(successmsg) {
            $("#btn_update").attr("disabled", "disabled");
            var result = successmsg.d;
            
            if (result === 1) {
                $('html, body').animate({ scrollTop: 0 }, '0.2');
                $('#errorDiv').show();
                $('#errorDiv').removeClass().addClass('alert alert-success');
                $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Success, </strong>GST details updated");
                getallstate(0);
            }
            if (result === 2) {
                $('html, body').animate({ scrollTop: 0 }, '0.2');
                $('#errorDiv').show();
                $('#errorDiv').removeClass().addClass('alert alert-warning');
                $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Error, </strong>GST code already in use");
                
            }
            else {
                $('html, body').animate({ scrollTop: 0 }, '0.2');
                $('#errorDiv').show();
                $('#errorDiv').removeClass().addClass('alert alert-danger ');
                $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Failed, </strong>GST details not updated");
            }
        }

        function ValidateForm() {

            var errorText = "";
            var vCode = $("#<%=txtHSN.ClientID%>").val();
            var vName = $("#<%=txtCName.ClientID%>").val();
            var vGST = $("#<%=txtGSTRate.ClientID%>").val();
            var isActive = "";
            var isChecked = $('#StatusCheckbox:checked').val() ? true : false;
            if (isChecked == true)
                isActive = 1;
            else
                isActive = 0;

            if (vCode == '') {
                errorText += '&nbsp;<strong>*</strong>Enter HSN code</br>';
                $("#<%=txtHSN.ClientID%>").focus();
            }
            if (vName == '') {
                errorText += '&nbsp;<strong>*</strong>Enter commodity name</br>';
                $("#<%=txtCName.ClientID%>").focus();
            }
            if (vGST == '') {
                errorText += '&nbsp;<strong>*</strong>Enter GST Rate</br>';
                $("#<%=txtGSTRate.ClientID%>").focus();
            }
            if (errorText != '') {
                $('html, body').animate({ scrollTop: 0 }, '0.2');
                $('#errorDiv').show();
                $('#errorDiv').removeClass().addClass('alert alert-danger ');
                $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Required, </strong> Some field empty...<br/>" + errorText);
                return false;
            }
            else {
                $('#errorDiv').removeClass();
                $('#errorDiv').html('');
                $('#errorDiv').hide();

                return true;
            }
        }
        var specialKeys = new Array();
        specialKeys.push(8); //Backspace
        function IsNumeric(e) {
            var keyCode = e.which ? e.which : e.keyCode
            var ret = ((keyCode >= 48 && keyCode <= 57) || specialKeys.indexOf(keyCode) != -1);
            document.getElementById("span_id_ifsccode").style.display = ret ? "none" : "inline";
            return ret;
        }


        function callPrint() {
            w = window.open("printwelcome.htm?name=State List", "", "location=0,status=1,scrollbars=1,width=1000,height=650");
            w.moveTo(0, 0);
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
                        <h2>Manage GST Rates</h2>
                        <span>Manage your GST Rates</span>
                    </div>
                </div>
                <div class="col-md-8 column hidden">
                    <div class="top-bar-chart">
                        <div class="quick-report">
                            <div class="quick-report-infos">
                                <p>Total Business</p>
                                <h3><%= Session["A_CurrencySymbol"]%>
                                    <asp:Label ID="lblTotalAmount" runat="server" Text="XXXXX"></asp:Label></h3>

                            </div>
                            <span class="bar2">5,7,4,6,9,10,13,6,5,4,7,6,5,3</span>
                        </div>
                        <div class="quick-report">
                            <div class="quick-report-infos">
                                <p>Amount Distributed</p>
                                <h3><%= Session["A_CurrencySymbol"]%>
                                    <asp:Label ID="lblAmountDistributed" runat="server" Text="XXXXX"></asp:Label></h3>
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

                <div id="errorT" runat="server"></div>
                <div id="error_Div2" runat="server"></div>
                <div id="error_bal"></div>

                 <div class="inbox-sec" id="vdCreate">
                            <div class="row">

                                <div class="col-sm-12">
                                    <div class="inbox-lists">
                                        <div class="inbox-action mainheading">
       
                                        <h4>
                                            <i class="fa fa-search-plus"></i>GST Commodity</h4>
                                    </div>
                                    <div id="errorDiv"></div>
                                    <div class="mesages-lists">
									<div id="searchDir" class="stepsForm sf-theme-red">
									<div class=" ng-pristine ng-valid" action="#">

                                    <div class="row">
                                            <div class="col-sm-6">
                                                <label>
                                                    HSN Code:<span style="color: Red;">*</span>
                                                </label>
                                                <div class="sf_columns">
                                                    <asp:TextBox ID="txtHSN" runat="server" CssClass="form-control"></asp:TextBox>
                                                </div>
                                            </div>                                      
                                            <div class="col-sm-6">
                                                <label>
                                                   Commodity Name:<span style="color: Red;">*</span>
                                                </label>
                                                <div class="sf_columns">
                                                    <asp:TextBox ID="txtCName" runat="server" CssClass="form-control"></asp:TextBox>
                                                </div>
                                            </div>
                                            <div class="col-sm-6">
                                                <label>
                                                    GST Rate:<span style="color: Red;">*</span></label>
                                                <div class="sf_columns input-icon">
                                                    <asp:TextBox ID="txtGSTRate" runat="server" CssClass="form-control"></asp:TextBox>
                                                </div>
                                            </div>

                                            <div class="col-sm-6">
                                                    <label>
                                                        <input type="radio" id="StatusCheckbox" name="Status" checked="checked" data-required="true"/> Active
                                                    </label>
                                                    <label>
                                                        <input type="radio" name="Status" id="StatusCheckbox1" data-required="true"/> Inactive
                                                    </label>
                                            </div>

                                            <div class="col-sm-12 text-center">
                                                 <button type="button" id="btn_add" onclick="javascrip:AddProduct();" class="btn  sky-skin  sml-btn ">Submit</button>
                                                <button class="btn btn-info" type="button" id="btn_update" onclick="javascrip:updateProduct();">
                                                    <i class="icon-refresh icon-white"></i>Update</button>
                                            </div>
                                    </div>
                                        </div>
                                        </div>
                                </div>
                                </div>
                            </div>
                        </div>
                    </div> 




                <!-- Deposit In Account CONTENT -->
                <div class="row">
                    <div class="col-md-12">
                        <div class="inbox-sec">
                            <div class="row">

                                <div class="col-sm-12">
                                    <div class="inbox-lists">
                                        <div class="inbox-action mainheading">
                                            <div class="row">
                                                <div class="col-sm-6">
                                                    <h4>
                                                        <i class="fa fa-list"></i> Commodity List
                                                    </h4>
                                                </div>
                                                <div class="col-md-6 text-right">
                                                    <button type="button" id="btnlistvoucher" onclick="return showIT();" class="btn btn-success">
                                                        <i class="fa fa-search"></i>Add New
                                                    </button>
                                                </div>
                                            </div>
                                        </div>
                                        <div class="mesages-lists">

                                            <div class="slimScrollDiv" style="position: relative; overflow: hidden; width: 100%;">
                                                <div class="row">
                                                    <div class="col-sm-12">
                                                        <div class="table-d">
                                                            <div class="table-responsive" id="printT">


                                                                <div id="progressdiv" class="span12">
                                                                </div>

                                                                <table class="table table-striped table-hover table-bordered" id="example">
                                                                    <thead>
                                                                        <tr style="background-color: #F0F0F0">
                                                                            <th>#
                                                                            </th>
                                                                            <th>HSN Code
                                                                            </th>
                                                                            <%--<th>HSN Code
                                                                            </th>--%>
                                                                            <th>Commodity Name
                                                                            </th>
                                                                            <th>GST Rate
                                                                            </th>
                                                                            <th>Status
                                                                            </th>
                                                                            <th>Edit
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

