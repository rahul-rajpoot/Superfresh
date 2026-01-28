<%@ Page Title="" Language="C#" MasterPageFile="~/BOA/AdminMaster.master" AutoEventWireup="true" CodeFile="ManageBank.aspx.cs" Inherits="BOA_ManageBank" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server">
    <script src="../js/jquery-1.8.2.min.js"></script>
    <script type="text/javascript">
        $(document).ready(function () {
            $("#btn_update").hide();
            $("#btn_add").show();
            $('#ManageProductBox').addClass('DisplayNone');
            $('#fileuploadDiv').addClass('DisplayNone');
            GetProduct();
            $('#address').hide();
            $('#ifsccode').hide();
            $('#branch').hide();
            $('#account').hide();
            $('#bankcheck').change(function () {

                if (this.checked) {
                    $('#address').show();
                    $('#ifsccode').show();
                    $('#branch').show();
                    $('#account').show();
                }
                else {
                    $('#address').hide();
                    $('#ifsccode').hide();
                    $('#branch').hide();
                    $('#account').hide();
                }
            });

        });
        var newstype = '1';
        // add new bank
        function ProductmangeBox() {

            $('#address').hide();
            $('#ifsccode').hide();
            $('#branch').hide();
            $('#account').hide();

            $("#btn_add").show();
            //$('#ManageProductBox').removeClass('DisplayNone');
            $("#btn_update").hide();
            //$("#btn_add").show();
            return false;
        }


        //____________________   Bind BAnk Details ____________________


        function GetProduct() {

            var bankid = 0;
            $.ajax({
                type: "POST",
                url: "PayoutPayment.asmx/GetBankdetails",
                data: "{bankid:'" + bankid + "',cid:'0',comBank:'0'}",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: BindProductList,
                error: function (xhr, status, error) {
                    $('html, body').animate({ scrollTop: 0 }, '0.2');
                    $('#errorDiv').show();
                    $('#errorDiv').removeClass().addClass('alert alert-danger ');
                    $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Error, </strong>There are some technical error. Please Try Again.");
                }

            });
        }
        function BindProductList(result) {
            var table = '';
            var jsonData = result.d;
            $('#example').dataTable().fnDestroy(table);
            for (var iCount = 0; iCount < jsonData.length; iCount++) {
                var row = '<tr>';
                row += '<td>' + (iCount + 1) + '</td>';
                row += '<td>' + jsonData[iCount].catalogname + ' </td>';
                row += '<td>' + jsonData[iCount].catStatus + ' </td>';

                row += '<td> ' + jsonData[iCount].Activeclass + '</td>';
                row += '<td><a style="text-decoration:none;" href="Javascript:;" onclick="return Edit(' + jsonData[iCount].catalogid + ');" >Edit</a> |  <a style="text-decoration:none;" href="#myModalBank" data-toggle="modal" onclick="return DelBank(' + jsonData[iCount].catalogid + ');" >Delete</a></td>';
                
                row += '</tr>';
                table += row;
            }
            $('#RepMsg').html(table);
            $('#example').dataTable().val(table);
        }

        //____________ Delete Bank Details ______
        var BankID = 0;
        function DelBank(bankid) {
            BankID = bankid;
        }
        function Delete() {
                    $.ajax({
                    type: "POST",
                    url: "PayoutPayment.asmx/Deletebank",
                    data: "{bank_id:'" + BankID + "'}",
                    contentType: "application/json; charset=utf-8",
                    dataType: "json",
                    success: ProductDeleteMsg,
                    error: function (xhr, status, error) {
                        $('html, body').animate({ scrollTop: 0 }, '0.2');
                        $('#errorDiv').show();
                        $('#errorDiv').removeClass().addClass('alert alert-danger ');
                        $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Error, </strong>There are some technical error. Please Try Again.");
                    }
                });

        }
        function ProductDeleteMsg(successmsg) {
            $("#btn_add").attr("disabled", "disabled");
            var result = successmsg.d;
            if (result > 0) {
                $('html, body').animate({ scrollTop: 0 }, '0.2');
                $('#errorDiv').show();
                $('#errorDiv').removeClass().addClass('alert alert-success');
                $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Success, </strong>Bank successfully deleted.");
                $("#btn_add").attr("disabled", "disabled");
                GetProduct();

            }
            else {
                $('html, body').animate({ scrollTop: 0 }, '0.2');
                $('#errorDiv').show();
                $('#errorDiv').removeClass().addClass('alert alert-danger ');
                $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Failed, </strong>Bank Details Not Updated.");
            }
        }


        //______________________ Edit Bank details______
        
        function Edit(bankid) {


            $('#ManageProductBox').removeClass('DisplayNone');
            $('html, body').animate({ scrollTop: 0 }, '0.2');
            $("#btn_update").removeAttr("disabled");

            //$('#div1 :input').attr('disabled', true);
            // productID = productid;
            $.ajax({
                type: "POST",
                url: "PayoutPayment.asmx/GetBankdetails",
                data: "{bankid:'" + bankid + "'}",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: BindProductTextBox,
                error: function (xhr, status, error) {
                    $('html, body').animate({ scrollTop: 0 }, '0.2');
                    $('#errorDiv').show();
                    $('#errorDiv').removeClass().addClass('alert alert-danger ');
                    $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Error , </strong>There are some technical error. Please Try Again.");
                }
            });
        }
        function BindProductTextBox(productResult) {

            $("#btn_update").show();

            $("#<%=btn_add.ClientID%>").hide();
            $('#errorDiv').hide();

            var jsonData = productResult.d;
            $("#<%=Ddl_Category.ClientID%>").val(jsonData[0].catalogname);



            if (jsonData[0].Activeclass == "Active") {

                $('#uniform-StatusCheckbox1').addClass("focus");
                $("#StatusCheckbox1").parent("span").removeClass().addClass("checked");
                $("#StatusCheckbox1").attr('checked', 'checked');
                $("#StatusCheckbox").parent("span").removeClass();
                
            }
            else {

                $('#uniform-StatusCheckbox').addClass("focus");
                $("#StatusCheckbox1").removeAttr('checked')
                $("#StatusCheckbox1").parent("span").removeClass();
                $("#StatusCheckbox").attr('checked', 'checked');
                $("#StatusCheckbox").parent("span").removeClass().addClass("checked");
            }

            if (jsonData[0].catStatus == "Yes") {
                $('#uniform-bankcheck').addClass("focus");
                $("#bankcheck").parent("span").removeClass().addClass("checked");
                $("#bankcheck").attr('checked', 'checked');

                $('#address').removeClass('DisplayNone');
                $('#ifsccode').removeClass('DisplayNone');
                $('#branch').removeClass('DisplayNone');
                $('#account').removeClass('DisplayNone');
                $('#address').show();
                $('#ifsccode').show();
                $('#branch').show();
                $('#account').show();
            }
            else {
                $('#uniform-bankcheck').removeClass("focus");
                $("#bankcheck").parent("span").removeClass();
                $("#bankcheck").removeAttr('checked')
                $('#address').addClass('DisplayNone');
                $('#ifsccode').addClass('DisplayNone');
                $('#branch').addClass('DisplayNone');
                $('#account').addClass('DisplayNone');

                $('#address').hide();
                $('#ifsccode').hide();
                $('#branch').hide();
                $('#account').hide();
            }

            $("#<%=txtbranchname.ClientID%>").val(jsonData[0].ertualcbrplrp);

            $("#<%=hf_value.ClientID%>").val(jsonData[0].vtype);
            $("#<%=txtcode.ClientID%>").val(jsonData[0].Icon);

            $("#<%=txtaccountno.ClientID%>").val(jsonData[0].catimage);

            $("#<%=txtaddress.ClientID%>").val(jsonData[0].changestatus);

        }

        //____________________________ Bank Name Check ______________
        function productCode() {

            var bankname = $("#<%=Ddl_Category.ClientID%>").val();

            $.ajax({
                type: "POST",
                url: "PayoutPayment.asmx/checkbankname",
                data: "{bankname:'" + bankname + "'}",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: statusPcodeResult1,
                error: function (xhr, status, error) {
                    $('html, body').animate({ scrollTop: 0 }, '0.2');
                    $('#errorDiv').show();
                    $('#errorDiv').removeClass().addClass('alert alert-danger ');
                    $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Error , </strong>There are some technical error. Please Try Again.");
                }
            });

        }

        function statusPcodeResult1(result) {
            var jsonResult = result.d;
            if (jsonResult <= 0) {

                $('#div_border_bcode').removeClass().addClass("control-group success");
                $('#span_id_bcode').removeClass().addClass("input-success tooltips");
                $('#icon_id_bcode').removeClass().addClass("icon-ok");
                $("#<%= btn_add.ClientID%>").removeAttr("disabled", "disabled");
                return true;
            }
            else {
                $('#div_border_bcode').removeClass().addClass("control-group error");
                $('#span_id_bcode').removeClass().addClass("input-error tooltips");
                $('#icon_id_bcode').removeClass().addClass("icon-exclamation-sign");

                $("#<%= btn_add.ClientID%>").attr("disabled", "disabled");
                alert("Duplicate Bank Name !!");
                return false;
            }

        }
        // _________________________ Validate Form _____________

        function ValidateForm() {
            var errorText = "";
            var Bankname = "";
            var productQuantity = 0;
            Bankname = $("#<%=Ddl_Category.ClientID%>").val();

            var isChecked = $('#StatusCheckbox:checked').val() ? true : false;
            var sChecked = $('#bankcheck:checked').val() ? true : false;


            if (Bankname == '') {
                errorText += '&nbsp;<strong>* </strong> Enter the Bank Name </br>';
                $("#<%=Ddl_Category.ClientID%>").focus();
            }

            if (errorText != '') {
                $('html, body').animate({ scrollTop: 0 }, '0.2');
                $('#errorDiv').show();
                $('#errorDiv').removeClass().addClass('alert alert-danger ');
                $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Required,</strong> Some field empty...<br/>" + errorText);
                return false;
            }
            else {
                $('#errorDiv').removeClass();
                $('#errorDiv').html('');
                $('#errorDiv').hide();
                return true;
            }
        }

        //__________________________________AddProduct_________________________   

            function AddProduct() {

                if (ValidateForm() == true) {

                    var query = "Insert";

                    var bankname = $("#<%=Ddl_Category.ClientID%>").val();

                    var branchname = $("#<%=txtbranchname.ClientID%>").val();

                    var ifcs = $("#<%=txtcode.ClientID%>").val();

                    var accountno = $("#<%=txtaccountno.ClientID%>").val();

                    var address = $("#<%=txtaddress.ClientID%>").val();

                    var status = $('#StatusCheckbox').attr('checked') ? true : false;

                    var compankChecked = $('#bankcheck:checked').val() ? true : false;

                    var bank_id = 0;
                    var cid = $("#<%=hfCountry.ClientID%>").val();

                    $.ajax({
                        type: "POST",
                        url: "PayoutPayment.asmx/Addnewbank",
                        data: "{bankname:'" + bankname + "',branchname:'" + branchname + "',ifcs:'" + ifcs + "',accountno:'" + accountno + "',address:'" + address + "',status:'" + status + "',compankChecked:'" + compankChecked + "',query:'" + query + "', bank_id:'" + bank_id + "', cid:'"+ cid +"'}",
                        contentType: "application/json; charset=utf-8",
                        dataType: "json",
                        success: ProductAddSuccessMsg,
                        error: function (xhr, status, error) {
                            $('html, body').animate({ scrollTop: 0 }, '0.2');
                            $('#errorDiv').show();
                            $('#errorDiv').removeClass().addClass('alert alert-danger ');
                            $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Error , </strong>There are some technical error. Please Try Again.");
                        }
                    });
                }
                else {

                }
            }

        function ProductAddSuccessMsg(successmsg) {


            $("#btn_add").attr("disabled", "disabled");
            var result = successmsg.d;
            if (result > 0) {

                $('html, body').animate({ scrollTop: 0 }, '0.2');
                $('#errorDiv').show();
                $('#errorDiv').removeClass().addClass('alert alert-success');
                $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Success, </strong>Bank Added Successfully.");
                $("#btn_add").attr("disabled", "disabled");
                GetProduct();

            }
            else {
                $('html, body').animate({ scrollTop: 0 }, '0.2');
                $('#errorDiv').show();
                $('#errorDiv').removeClass().addClass('alert alert-danger ');
                $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Failed, </strong>Bank Not Added.");
            }
        }



        //__________________________________Update bank_________________________   
        
        function updateProduct() {

            if (ValidateForm() == true) {

                var query = "update";

                var bankname = $("#<%=Ddl_Category.ClientID%>").val();
                var branchname = $("#<%=txtbranchname.ClientID%>").val();
                var bank_id = $("#<%=hf_value.ClientID%>").val();

                var ifcs = $("#<%=txtcode.ClientID%>").val();

                var accountno = $("#<%=txtaccountno.ClientID%>").val();

                var address = $("#<%=txtaddress.ClientID%>").val();

                var status = $('#StatusCheckbox1').attr('checked') ? true : false;

                var compankChecked = $('#bankcheck:checked').val() ? true : false;

                
                $.ajax({
                    type: "POST",
                    url: "PayoutPayment.asmx/Addnewbank",
                    data: "{bankname:'" + bankname + "',branchname:'" + branchname + "',ifcs:'" + ifcs + "',accountno:'" + accountno + "',address:'" + address + "',status:'" + status + "',compankChecked:'" + compankChecked + "',query:'" + query + "', bank_id:'" + bank_id + "'}",
                    contentType: "application/json; charset=utf-8",
                    dataType: "json",
                    success: ProductAddSuccessMsg1,
                    error: function (xhr, status, error) {
                        $('html, body').animate({ scrollTop: 0 }, '0.2');
                        $('#errorDiv').show();
                        $('#errorDiv').removeClass().addClass('alert alert-danger ');
                        $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Error, </strong>There are some technical error. Please Try Again.");
                    }
                });
            }
            else {

            }
        }

        function ProductAddSuccessMsg1(successmsg) {


            $("#btn_add").attr("disabled", "disabled");
            var result = successmsg.d;
            if (result > 0) {

                $('html, body').animate({ scrollTop: 0 }, '0.2');
                $('#errorDiv').show();
                $('#errorDiv').removeClass().addClass('alert alert-success');
                $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Success, </strong>Bank successfully updated.");
                $("#btn_add").attr("disabled", "disabled");
                GetProduct();

            }
            else {
                $('html, body').animate({ scrollTop: 0 }, '0.2');
                $('#errorDiv').show();
                $('#errorDiv').removeClass().addClass('alert alert-danger ');
                $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Failed, </strong>Bank Details Not Updated.");
            }
        }

        //__________________________________Print_________________
        function callPrint() {
            w = window.open("printwelcome.htm?name=Bank list", "", "location=0,status=1,scrollbars=1,width=1000,height=650");
            w.moveTo(0, 0);
        }

        function excel() {

            tableToExcel('example', ' Bank List', concat);

        }

    </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">
    <div class="main-content">
        <div class="breadcrumbs">
            <ul>
                <li><a href="Default.aspx" title="">Dashboard</a></li>
                <li><a href="#" title="">Settings</a></li>
                <li><a href="#" title="">Manage Bank</a></li>
            </ul>
        </div>
        <div class="heading-sec">
            <div class="row">
                <div class="col-md-4 column">
                    <div class="heading-profile">
                        <h2>Manage Bank</h2>
                        <span>Manage your Bank</span>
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
            <div class="row">
                <div id="errorDiv">
                </div>
                <div id="errorT" runat="server">
                </div>
                <div class="col-md-12">
                    <div class="inbox-sec">
                        <div class="row">

                            <div class="col-sm-12">
                                <div class="inbox-lists">
                                    <div class="inbox-action mainheading">
                                        <h4><i class="fa fa-filter"></i>Manage Bank</h4>
                                    </div>
                                    <div id="ManageProductBox" class="mesages-lists">
                                        <div id="searchDir" class="stepsForm sf-theme-red">
                                            <form class=" ng-pristine ng-valid" action="#">
                                                <div class="row">
                                                    <div class=" col-sm-6">
                                                        <div class="form-group mb-15">
                                                            <label class="control-label">
                                                                Bank Name</label>
                                                            <div class="controls input-icon">
                                                                <input type="text" id="Ddl_Category" runat="server" name="name" placeholder="Bank Name" />
                                                            </div>

                                                        </div>

                                                    </div>

                                                    <div class="col-sm-6">
                                                        <div class="form-group mb-15">
                                                            <label class="control-label">
                                                                Status</label>
                                                            <div class="sf-radio">
                                                                <label>
                                                                    <input type="radio" id="StatusCheckbox1" name="gender" data-required="true" /><span></span> Active</label>
                                                                <label>
                                                                    <input type="radio" id="StatusCheckbox" name="gender" data-required="true" /><span></span> Deactivate</label>
                                                            </div>

                                                        </div>
                                                    </div>
                                                    <div class="col-sm-8">
                                                        <div class="form-group mb-15">
                                                            <label class="control-label">
                                                                Company Bank</label>
                                                            <div class="control-label" style="text-align: left;width: 25px;">                                                                  
                                                                <input type="checkbox" id="bankcheck" />
                                                            </div>
                                                        </div>
                                                    </div>
                                                    <div class="col-sm-4"></div>
                                                    <div class="col-sm-6">
                                                        <div class="form-group mb-15">
                                                            <div id="branch" class="control-group">
                                                                <label class="control-label">
                                                                    Beneficiary Name</label>
                                                                <div class="controls input-icon">
                                                                    <input type="text" class="span8" runat="server" id="txtbranchname" tabindex="1" />
                                                                    <asp:HiddenField ID="hf_value" runat="server" />
                                                                    <span id="span1" data-original-title="Enter Valid Company Name" class="tooltips">
                                                                        <i id="i1"></i>
                                                                </div>
                                                            </div>

                                                        </div>
                                                    </div>
                                                    
                                                    <div class="col-sm-6">

                                                        <div class="form-group mb-15">

                                                            <div id="ifsccode" class="control-group">
                                                                <label class="control-label">
                                                                    SWIFT/BIC</label>
                                                                <div class="controls input-icon">
                                                                    <input type="text" class="span8" runat="server" id="txtcode" tabindex="1" />
                                                                    <span id="span2" data-original-title="Enter Valid Company Name" class="tooltips">
                                                                        <i id="i2"></i>
                                                                </div>
                                                            </div>
                                                        </div>
                                                    </div>

                                                    <div id="address" class="col-sm-6">
                                                        <div class="form-group mb-15">
                                                            <label class="control-label">
                                                                Description</label>
                                                            <div class="controls input-icon">
                                                                <input type="text" class="span8" runat="server" id="txtaddress" tabindex="1" />
                                                                <span id="span4" data-original-title="Enter Valid Company Name" class="tooltips">
                                                                    <i id="i4"></i>
                                                            </div>
                                                        </div>
                                                    </div>

                                                    <div id="div3" class="col-sm-6" style="display: none">
                                                        <div class="form-group mb-15">
                                                            <label class="control-label">
                                                                Upload Excel File
                                                            </label>
                                                            <div class="controls">

                                                                <asp:FileUpload ID="FileUpload3" runat="server" />
                                                                <%-- <input type="file" name="Image" id="filename" />--%>
                                                                <%--  <div style="margin:0px" id="uploadeimage" class="controls input-icon">--%>
                                                            </div>
                                                        </div>
                                                    </div>

                                                    <div id="account" class="col-sm-6">
                                                        <div class="form-group mb-15">
                                                            <label class="control-label">
                                                                IBAN</label>
                                                            <div class="controls input-icon">
                                                                <input type="text" class="span8" runat="server" id="txtaccountno" tabindex="1" />
                                                                <span id="span3" data-original-title="Enter Valid Company Name" class="tooltips">
                                                                    <i id="i3"></i>
                                                            </div>
                                                        </div>
                                                    </div>

                                                </div>



                                                <div class="text-center textbuttondiv">
                                                    <button type="button" id="btn_add" runat="server" onclick="javascrip:AddProduct();" class="btn  sky-skin  sml-btn ">Submit</button>
                                                    <button class="btn btn-info" type="button" id="btn_update" onclick="javascrip:updateProduct();" tabindex="10"><i class="icon-refresh icon-white"></i>Update</button>

                                                    <button type="reset" onclick="Reset();" class="btn  red-skin  sml-btn ">Reset</button>
                                                </div>
                                            </form>
                                        </div>

                                    </div>
                                </div>
                                <!-- Inbox lists -->
                            </div>
                        </div>
                    </div>
                </div>
            </div>



            <div class="row">
                <div class="col-md-12">
                    <div class="inbox-sec">
                        <div class="row">

                            <div class="col-sm-12">
                                <div class="inbox-lists">
                                    <div class="inbox-action mainheading">
                                        <div class="row">
                                            <div class="col-sm-6">

                                                <h4><i class="fa fa-list"></i>Bank List</h4>
                                            </div>
                                            <div class="col-sm-6">
                                                <div class="d-rightbuttonadd">
                                                    <button type="button" id="Button3" onclick="return ProductmangeBox();" class="btn purple-skin"><i class="fa fa-plus"></i>Add New</button>
                                                </div>
                                            </div>
                                        </div>
                                    </div>

                                    <div class="mesages-lists">

                                        <div class="slimScrollDiv" style="position: relative; overflow: hidden; width: 100%;">
                                            <ul class="message-list message-list2" style="overflow: hidden; width: 100%;">
                                                <div class="row">
                                                </div>

                                                <div class="row">
                                                    <div class="col-sm-12">
                                                        <div class="table-d">
                                                            <div class="table-responsive">
                                                                <table id="example" class="table table-striped table-bordered" style="width: 100%">
                                                                    <thead>
                                                                        <tr role="row">
                                                                            <th># </th>
                                                                            <th style="text-align: center;">Bank Name  </th>
                                                                            <th style="">Compnay Bank </th>
                                                                            <th style="">Status </th>
                                                                            <th style="">Options </th>

                                                                        </tr>
                                                                    </thead>
                                                                    <tbody id="RepMsg">
                                                                    </tbody>









                                                                </table>
                                                            </div>
                                                        </div>
                                                    </div>


                                                </div>










                                            </ul>
                                        </div>
                                    </div>
                                </div>
                                <!-- Inbox lists -->
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
        <asp:HiddenField ID="hfCountry" runat="server" />

    </div>
        <div id="myModalBank" class="modal fade" tabindex="-1" role="dialog" aria-labelledby="myModalBank"
                        aria-hidden="true">
                        <div class="modal-dialog">
                        <div class="modal-content">
                        <div class="modal-header">
                            <button type="button" class="close" data-dismiss="modal" aria-hidden="true">
                                ×</button>
                            <h3 id="myModalLabel2">Delete Bank</h3>
                        </div>
                        <div class="modal-body">
                            <p>
                                Are you sure you want to delete this bank?
                            </p>
                        </div>
                        <div class="modal-footer">
                            <button data-dismiss="modal" class="btn btn-primary" onclick="Delete();">
                                Yes</button>
                            <button type="button" class="btn btn-primary" data-dismiss="modal" aria-hidden="true">
                                NO</button>
                        </div>
                            </div>
                            </div>
                    </div>

</asp:Content>

