<%@ Page Title="" Language="C#" MasterPageFile="~/BOA/AdminMaster.master" AutoEventWireup="true" CodeFile="VendorList.aspx.cs" Inherits="BOA_VendorList" %>
<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="cc1" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
    <script type="text/javascript">
        jQuery(document).ready(function () {
            $('#vdCreate').hide();
            getVendorList();
        });

        function showIT() {
            $('#vdCreate').show();
            $("#btn_update").hide();
            $("#btn_add").show();
        }
        function getVendorList() {
            $.ajax({
                type: "POST",
                url: "getData.asmx/GetVendordetails",
                data: "{vid:'0'}",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: BindVendor,
                error: function (xhr, status, error) {
                    alert(error);
                }
            });

        }
        function BindVendor(msg) {
            var table = '';
            var jsonData = msg.d;
            //$('#example').dataTable().fnDestroy();
            for (var iCount = 0; iCount < jsonData.length; iCount++) {
                var row = '<tr>';
                row += '<td>' + (iCount + 1) + '</td>';
                row += '<td>' + jsonData[iCount].vCode + '</td>';
                row += '<td>' + jsonData[iCount].vname + '</td>';
                row += '<td>' + jsonData[iCount].cPerson + '</td>';
                row += '<td>' + jsonData[iCount].mobile + '</td>';
                row += '<td>' + jsonData[iCount].email + '</td>';
                row += '<td>' + jsonData[iCount].address + '</td>';
                row += '<td>' + jsonData[iCount].stateName + '</td>';
                row += '<td>' + jsonData[iCount].city + '</td>';
                row += '<td>' + jsonData[iCount].pincode + '</td>';
                row += '<td>' + jsonData[iCount].gst + '</td>';
                row += '<td> <span class="label label-' + jsonData[iCount].Activeclass + '">' + jsonData[iCount].status + '</span></td>';
                row += '<td><a href="#!" onclick="return Edit(' + jsonData[iCount].vid + ');" style="text-decoration:none;"><i class="icon-pencil"></i><span class="hidden-phone"> Edit</span> </a> </td>';
                row += '</tr>';
                table += row;
            }
            $('#repMsg').html(table);
            $('#progressdiv').html("");
            $('#example').dataTable({ "lengthMenu": [[10, 25, 50, -1], [10, 25, 50, "All"]] }).val(table);
        }

        function AddProduct() {
            if (ValidateForm() == true) {
                var vendordetails = {};
                vendordetails.Querytype = "Insert";
                vendordetails.vCode = $("#<%=txtVC.ClientID%>").val();
                    vendordetails.vName = $("#<%=txtVName.ClientID%>").val();
                    vendordetails.cPerson = $("#<%=txtCP.ClientID%>").val();
                    vendordetails.address = $("#<%=txtAddress.ClientID%>").val();
                    vendordetails.sid = $("#<%=ddlState.ClientID%>").val();
                vendordetails.city = $("#<%=txtCity.ClientID%>").val();
                vendordetails.pincode = $("#<%=txtPincode.ClientID%>").val();
                vendordetails.mobile = $("#<%=txtMobile.ClientID%>").val();
                vendordetails.email = $("#<%=txtEL.ClientID%>").val();
                    vendordetails.gst = $("#<%=txtGST.ClientID%>").val();
                    vendordetails.vid = BrandID;
                    var isChecked = $('#StatusCheckbox:checked').val() ? 1 : 0;
                    vendordetails.status = isChecked;
                    $.ajax({
                        type: "POST",
                        url: "getData.asmx/ManageVendor",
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
            
            if (result == 1) {
                $('html, body').animate({ scrollTop: 0 }, '0.2');
                $('#errorDiv').show();
                $('#errorDiv').removeClass().addClass('alert alert-success');
                $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Success, </strong>Vendor details inserted");
                getVendorList();
            }
            if (result == 2) {
                $('html, body').animate({ scrollTop: 0 }, '0.2');
                $('#errorDiv').show();
                $('#errorDiv').removeClass().addClass('alert alert-warning');
                $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Error, </strong>Vendor code already in use");
                getVendorList();
            }
            else {
                $('html, body').animate({ scrollTop: 0 }, '0.2');
                $('#errorDiv').show();
                $('#errorDiv').removeClass().addClass('alert alert-danger ');
                $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Failed, </strong>Vendor details not added");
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
                url: "getData.asmx/GetVendordetails",
                data: "{vid:'" + brandid +"'}",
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
        //brandid brandname active description images
        function BindProductTextBox(productResult) {

            $("#btn_update").show();
            $("#btn_add").hide();
            $('#errorDiv').hide();
            var jsonData = productResult.d;

            $("#<%=txtVC.ClientID%>").val(jsonData[0].vCode);
            $("#<%=txtVName.ClientID%>").val(jsonData[0].vname);
            $("#<%=txtCP.ClientID%>").val(jsonData[0].cPerson);
            $("#<%=txtAddress.ClientID%>").val(jsonData[0].address);
            $("#<%=ddlState.ClientID%>").val(jsonData[0].sid);
            $("#<%=txtCity.ClientID%>").val(jsonData[0].city);
            $("#<%=txtPincode.ClientID%>").val(jsonData[0].pincode);
            $("#<%=txtMobile.ClientID%>").val(jsonData[0].mobile);
            $("#<%=txtEL.ClientID%>").val(jsonData[0].email);
            $("#<%=txtGST.ClientID%>").val(jsonData[0].gst);

            if (jsonData[0].status == "Active") {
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
            //           

        }
        //_______________________________UpdateProduct ____________________________
        function updateProduct() {
            if (ValidateForm() == true)
            {
                var vendordetails = {};
                vendordetails.Querytype = "update";
                vendordetails.vCode = $("#<%=txtVC.ClientID%>").val();
                vendordetails.vName = $("#<%=txtVName.ClientID%>").val();
                vendordetails.cPerson = $("#<%=txtCP.ClientID%>").val();
                vendordetails.address = $("#<%=txtAddress.ClientID%>").val();
                vendordetails.sid = $("#<%=ddlState.ClientID%>").val();
                vendordetails.city = $("#<%=txtCity.ClientID%>").val();
                vendordetails.pincode = $("#<%=txtPincode.ClientID%>").val();
                vendordetails.mobile = $("#<%=txtMobile.ClientID%>").val();
                vendordetails.email = $("#<%=txtEL.ClientID%>").val();
                vendordetails.gst = $("#<%=txtGST.ClientID%>").val();
                vendordetails.vid = BrandID;
                var isChecked = $('#StatusCheckbox:checked').val() ? 1 : 0;
                vendordetails.status = isChecked;
                $.ajax({
                    type: "POST",
                    url: "getData.asmx/ManageVendor",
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
            if (result ==1) {
                $('html, body').animate({ scrollTop: 0 }, '0.2');
                $('#errorDiv').show();
                $('#errorDiv').removeClass().addClass('alert alert-success');
                $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Success, </strong>Vendor details updated");
                getVendorList();
            }
            if (result == 2) {
                $('html, body').animate({ scrollTop: 0 }, '0.2');
                $('#errorDiv').show();
                $('#errorDiv').removeClass().addClass('alert alert-warning');
                $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Error, </strong>Vendor code already in use");
                getVendorList();
            }
            else {
                $('html, body').animate({ scrollTop: 0 }, '0.2');
                $('#errorDiv').show();
                $('#errorDiv').removeClass().addClass('alert alert-danger ');
                $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Failed, </strong>Vendor details not updated");
            }
        }

        function ValidateForm() {

            var errorText = "";
            var vCode = $("#<%=txtVC.ClientID%>").val();
            var vName = $("#<%=txtVName.ClientID%>").val();
            var vCP = $("#<%=txtCP.ClientID%>").val();
            var vAddress = $("#<%=txtAddress.ClientID%>").val();
            var vSid = $("#<%=ddlState.ClientID%>").val();
            var vCity = $("#<%=txtCity.ClientID%>").val();
            var vPin = $("#<%=txtPincode.ClientID%>").val();
            var vMobile = $("#<%=txtMobile.ClientID%>").val();
            var vEmail = $("#<%=txtEL.ClientID%>").val();
            var vGST = $("#<%=txtGST.ClientID%>").val();
            var isActive = "";
            var isChecked = $('#StatusCheckbox:checked').val() ? true : false;
            if (isChecked == true)
                isActive = 1;
            else
                isActive = 0;

            if (vCode == '') {
                errorText += '&nbsp;<strong>*</strong>Enter vendor code</br>';
                $("#<%=txtVC.ClientID%>").focus();
            }
            if (vName == '') {
                errorText += '&nbsp;<strong>*</strong>Enter vendor name</br>';
                $("#<%=txtVName.ClientID%>").focus();
            }
            if (vCP == '') {
                errorText += '&nbsp;<strong>*</strong>Enter contact person name</br>';
                $("#<%=txtVC.ClientID%>").focus();
            }
            if (vAddress == '') {
                errorText += '&nbsp;<strong>*</strong>Enter Address</br>';
                $("#<%=txtAddress.ClientID%>").focus();
            }
            if (vSid == '') {
                errorText += '&nbsp;<strong>*</strong>Select state</br>';
                $("#<%=ddlState.ClientID%>").focus();
            }
            if (vCity == '') {
                errorText += '&nbsp;<strong>*</strong>Enter City</br>';
                $("#<%=txtCity.ClientID%>").focus();
            }
            if (vPin == '') {
                errorText += '&nbsp;<strong>*</strong>Enter Pincode</br>';
                $("#<%=txtPincode.ClientID%>").focus();
            }
            if (vMobile == '') {
                errorText += '&nbsp;<strong>*</strong>Enter Mobile No</br>';
                $("#<%=txtMobile.ClientID%>").focus();
            }
            if (vEmail == '') {
                errorText += '&nbsp;<strong>*</strong>Enter Email ID</br>';
                $("#<%=txtEL.ClientID%>").focus();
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
    </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <asp:ScriptManager ID="ScriptManager1" runat="server"></asp:ScriptManager>
    <div class="main-content">
        <div class="breadcrumbs">
            <ul>
                <li><a href="Default.aspx" title="">Home</a></li>
                <li><a href="#/" title="">Store Manager</a></li>
                <li><a href="#/" title="">Vendor Manager</a></li>
            </ul>
        </div>
        <div class="heading-sec">
            <div class="row">
                <div class="col-md-4 column">
                    <div class="heading-profile">
                        <h2>Vendor Manager</h2>
                        <span>Manage vendors</span>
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
      
                        <div class="inbox-sec" id="vdCreate">
                            <div class="row">

                                <div class="col-sm-12">
                                    <div class="inbox-lists">
                                        <div class="inbox-action mainheading">
       
                                        <h4>
                                            <i class="fa fa-search-plus"></i>Vendor</h4>
                                    </div>
                                    <div id="errorDiv"></div>
                                    <div class="mesages-lists">
									<div id="searchDir" class="stepsForm sf-theme-red">
									<div class=" ng-pristine ng-valid" action="#">

                                    <div class="row">
                                            <div class="col-sm-6">
                                                <label>
                                                    Vendor Code:<span style="color: Red;">*</span>
                                                </label>
                                                <div class="sf_columns">
                                                    <asp:TextBox ID="txtVC" runat="server" CssClass="form-control"></asp:TextBox>
                                                </div>
                                            </div>                                      
                                            <div class="col-sm-6">
                                                <label>
                                                    Name:<span style="color: Red;">*</span>
                                                </label>
                                                <div class="sf_columns">
                                                    <asp:TextBox ID="txtVName" runat="server" CssClass="form-control"></asp:TextBox>
                                                </div>
                                            </div>
                                            <div class="col-sm-6">
                                                <label>
                                                    Contact Person:<span style="color: Red;">*</span></label>
                                                <div class="sf_columns input-icon">
                                                    <asp:TextBox ID="txtCP" runat="server" CssClass="form-control"></asp:TextBox>
                                                </div>
                                            </div>

                                           <div class="col-sm-6">
                                                <label>
                                                    Address:<span style="color: Red;">*</span></label>
                                                <div class="sf_columns input-icon">
                                                    <asp:TextBox ID="txtAddress" runat="server" CssClass="form-control"></asp:TextBox>
                                                </div>
                                            </div>

                                      
                                            <div class="col-sm-6">
                                                <label>
                                                    STATE</label>
                                                <div class="sf_columns input-icon">
                                                    <asp:DropDownList ID="ddlState" runat="server" CssClass="form-control"></asp:DropDownList>
                                                </div>
                                            </div>
                                
                                            <div class="col-sm-6">
                                                <label>
                                                    City</label>
                                                <div class="sf_columns input-icon">
                                                    <asp:TextBox ID="txtCity" runat="server" CssClass="form-control"></asp:TextBox>
                                                </div>
                                            </div>
                                  
                                            <div class="col-sm-6">
                                                <label>
                                                    Pincode<span style="color: Red">*</span></label>
                                                <div class="sf_columns input-icon">
                                                    <asp:TextBox ID="txtPincode" runat="server" CssClass="form-control"></asp:TextBox>
                                                </div>
                                            </div>
                           
                                            <div class="col-sm-6">
                                                <label>
                                                    Mobile:<span style="color: Red;">*</span></label>
                                                <div class="sf_columns input-icon">
                                                    <asp:TextBox ID="txtMobile" runat="server" CssClass="form-control"></asp:TextBox>
                                                </div>
                                            </div>
                                 
                                            <div class="col-sm-6">
                                                <label>
                                                 Email<span style="color: Red;">*</span></label>
                                                <div class="sf_columns input-icon">
                                                    <asp:TextBox ID="txtEL" AutoCompleteType="None" runat="server" CssClass="form-control"></asp:TextBox>
                                                </div>
                                            </div>
                                            <div class="col-sm-6">
                                                <label>
                                                 GSTIN No</label>
                                                <div class="sf_columns input-icon">
                                                    <asp:TextBox ID="txtGST" AutoCompleteType="None" runat="server" CssClass="form-control"></asp:TextBox>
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


                    <div class="inbox-sec">
                            <div class="row">

                                <div class="col-sm-12">
                                    <div class="inbox-lists">
                                        <div class="inbox-action mainheading">
                                            <div class="row">
                                                <div class="col-md-6">
                                                    <h4><i class="fa fa-user"></i>Vendor List</h4>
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
                                                        <table class="table table-bordered table-hover" id="example">
                                    <thead>
                                        <tr style="background-color: #F0F0F0">
                                            <th>
                                                #
                                            </th>
                                            <th>
                                                Code
                                            </th>
                                            <th>
                                           Name
                                            </th>
                                            <th>
                                               Contact Person
                                            </th>
                                             <th>
                                               Mobile
                                            </th>
                                            <th>
                                                Email
                                            </th>
                                            <th class="hidden-phone">
                                               Address
                                            </th>
                                            <th class="hidden-phone">
                                                State
                                            </th>
                                            <th class="hidden-phone">
                                                City
                                            </th>
                                            <th class="hidden-phone">
                                                Pincode
                                            </th>
                                            <th class="hidden-phone">
                                                GSTIN 
                                            </th>
                                            <th>
                                             Status
                                            </th>
                                            <th>
                                             Edit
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
               

</asp:Content>

