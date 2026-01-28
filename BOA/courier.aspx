<%@ Page Title="" Language="C#" MasterPageFile="~/BOA/AdminMaster.master" AutoEventWireup="true" CodeFile="courier.aspx.cs" Inherits="BOA_courier" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">

    <script type="text/javascript" src="http://ajax.googleapis.com/ajax/libs/jqueryui/1.8.1/jquery-ui.min.js"></script>
    <script>
        //   brandid brandname active description images
        function ProductmangeBox() {

            $('#ManageProductBox').removeClass('DisplayNone');
            $("#btn_update").hide();
            $("#btn_add").show();
            $("#<%=Ddl_Category.ClientID%>").val('');
            $("#<%=txtdescriptionCourier.ClientID%>").val('');
            getmaxid(0);
            return false;
        }

        //________________________ Document Ready
        $(document).ready(function () {

            GetProduct(0);
            $("#btn_update").hide();
            $("#btn_add").show();
            $('#ManageProductBox').addClass('DisplayNone');
            $('#fileuploadDiv').addClass('DisplayNone');

        });

        //____________________   Bind Product Details ____________________
        function GetProduct(productid) {
            var _ProductParam = 0;
            //      _ProductParam.Productid = '0';
            $.ajax({
                type: "POST",
                url: "getData.asmx/GetCouriertype",
                data: "{did: '" + _ProductParam + "'}",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: courierlist,
                error: function (xhr, status, error) {
                    $('html, body').animate({ scrollTop: 0 }, '0.2');
                    $('#errorDiv').show();
                    $('#errorDiv').removeClass().addClass('alert alert-danger ');
                    $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Error, </strong>There are some technical error. Please Try Again.");
                }

            });
        }
        //////   brandid brandname active description images
        function BindProductList(result) {
           var table = '';
            var jsonData = result.d;
            for (var iCount = 0; iCount < jsonData.length; iCount++) {
                var row = '<tr>';
                row += '<td>' + (iCount + 1) + '</td>';
                row += '<td>' + jsonData[iCount].couriername + '</td>';
                row += '<td>' + jsonData[iCount].description + '</td>';
                // row += '<td class="hidden-phone"><img src=' + jsonData[iCount].images + ' width="30%"></td>';
                row += '<td> <span class="label label-' + jsonData[iCount].Activeclass + '">' + jsonData[iCount].active + '</span></td>';
               row += '<td><a href="#!" onclick="return Edit(' + jsonData[iCount].courierid + ');" style="text-decoration:none;"><i class="icon-pencil"></i><span class="hidden-phone"> Edit</span> </a> | <a href="#"  onclick="return ChangeStatus(' + jsonData[iCount].courierid + ');" style="text-decoration:none;"><i class="' + jsonData[iCount].Icon + '"></i><span class="hidden-phone"> ' + jsonData[iCount].changestatus + '</span> </a> | <a title="Delete"  class="" href="#!" onclick="return deleteCourierByID(' + jsonData[iCount].courierid + ');" style="text-decoration:none;">  <i class="fa fa-trash-o"></i>Delete</a></td>';
               row += '</tr>';
                table += row;
            }
            $('#RepMsg').html(table);
           $('#example').dataTable().val(table);
        }

        function deleteAnnouncement(courierid) {

            UpdateStatusproductid = courierid;
        }
        //______________________________ Edit  ____________________
        var CourierID = 0;
        function Edit(courierid) {
            // proaddcess(brandid);
            $('#ManageProductBox').removeClass('DisplayNone');
            $('html, body').animate({ scrollTop: 0 }, '0.2');
            $("#btn_update").removeAttr("disabled");
            CourierID = courierid;

            $.ajax({
                type: "POST",
                url: "getData.asmx/GetCouriertype",
                data: "{did:'" + courierid + "'}",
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
       

        //____________________________ ChangeStatus ________________
        var UpdateStatusproductid = 0;
        function ChangeStatus(courierid) {
            UpdateStatusproductid = courierid;
            UpdateConfirmation();
        }
        function UpdateConfirmation() {
            var Product = {};
            Product.QueryType = "ChangeStatus";
            Product.courierid = UpdateStatusproductid;
            Product.couriername = "";
            Product.description = "";
            

            $.ajax({
                type: "POST",
                url: "getData.asmx/ManageCourier",
                data: "{did <= 0" + JSON.stringify(Product) + " }",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: ChangeStatusSuccessMsg,
                error: function (xhr, status, error) {
                    $('html, body').animate({ scrollTop: 0 }, '0.2');
                    $('#errorDiv').show();
                    $('#errorDiv').removeClass().addClass('alert alert-danger ');
                    $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Error, </strong>There are some technical error. Please Try Again.");
                }

            });
        }
        function ChangeStatusSuccessMsg(succRes) {
            var result = succRes.d;
            if (result > 0) {
                $('html, body').animate({ scrollTop: 0 }, '0.2');
                $('#errorDiv').show();
                $('#errorDiv').removeClass().addClass('alert alert-success');
                $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Success, </strong>" + '<%=  MSG.Show("CourierUpdateSuccessMsg") %>' + "");
                GetProduct(0);
            }
            else {
                $('html, body').animate({ scrollTop: 0 }, '0.2');
                $('#errorDiv').show();
                $('#errorDiv').removeClass().addClass('alert alert-danger ');
                $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Failed, </strong>" + '<%=  MSG.Show("CourierstatusfailMsg") %>' + "");
            }
        }
        //__________________________________AddProduct_________________________   

        function AddProduct() {
            if (ValidateForm() == true) {

                var Product = {};
                Product.Querytype = "Insert";
                Product.couriername = $("#<%=Ddl_Category.ClientID%>").val();
                Product.description = $("#<%=txtdescriptionCourier.ClientID%>").val();


               

                var isChecked = $('#StatusCheckbox:checked').val() ? true : false;
                Product.Active = isChecked;

                $.ajax({

                    type: "POST",
                    url: "getData.asmx/ManageCourier",
                    data: "{proParam:" + JSON.stringify(Product) + " }",
                    contentType: "application/json; charset=utf-8",
                    dataType: "json",

                    success: ProductAddSuccessMsg,

                    error: function (xhr, status, error) {

                        $("#btn_add").removeAttr("disabled");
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
        // ,BrandSuccessMsg,BrandUpdateSuccessMsg
        function ProductAddSuccessMsg(successmsg) {
            $("#btn_add").attr("disabled", "disabled");
            var result = successmsg.d;
            if (result > 0) {
                if (result == 2) {
                    $('html, body').animate({ scrollTop: 0 }, '0.2');
                    $('#errorDiv').show();
                    $('#errorDiv').removeClass().addClass('alert alert-danger ');
                    $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Success, </strong>" + '<%=  MSG.Show("CourierDuplicateMsg") %>' + "");

                }
                if (result == 1) {
                    $('html, body').animate({ scrollTop: 0 }, '0.2');
                    $('#errorDiv').show();
                    $('#errorDiv').removeClass().addClass('alert alert-success');
                    $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Success, </strong>" + '<%=  MSG.Show("CourierstatusfailMsg") %>' + "");



                    GetProduct(0);
                }
                if (result != 1 && result != 2) {
                    $('html, body').animate({ scrollTop: 0 }, '0.2');
                    $('#errorDiv').show();
                    $('#errorDiv').removeClass().addClass('alert alert-danger ');
                    $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>There are some technical error. Please Try Again. </strong>");



                }
            }
            else {
                $('html, body').animate({ scrollTop: 0 }, '0.2');
                $('#errorDiv').show();
                $('#errorDiv').removeClass().addClass('alert alert-danger ');
                $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Failed, </strong>" + '<%=  MSG.Show("CourierFailMsg") %>' + "");
            }
        }
        //_______________________________UpdateProduct ____________________________
        function updateProduct() {
            if (ValidateForm() == true) {

                var Product = {};
                Product.Querytype = "update";
                Product.couriername = $("#<%=Ddl_Category.ClientID%>").val();
                Product.description = $("#<%=txtdescriptionCourier.ClientID%>").val();
                Product.courierid = CourierID;
                
                var isChecked = $('#StatusCheckbox:checked').val() ? true : false;


                Product.Active = isChecked;

                $.ajax({
                    type: "POST",
                    url: "getData.asmx/ManageCourier",
                    data: "{proParam:" + JSON.stringify(Product) + " }",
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
            else {

            }
        }
        function ProductUpdateSuccessMsg(successmsg) {
            $("#btn_update").attr("disabled", "disabled");
            var result = successmsg.d;
            if (result > 0) {
                $('html, body').animate({ scrollTop: 0 }, '0.2');
                $('#errorDiv').show();
                $('#errorDiv').removeClass().addClass('alert alert-success');
                $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Success, </strong>" + '<%=  MSG.Show("CourierUpdateSuccessMsg") %>' + "");
                GetProduct(0);
            }
            else {
                $('html, body').animate({ scrollTop: 0 }, '0.2');
                $('#errorDiv').show();
                $('#errorDiv').removeClass().addClass('alert alert-danger ');
                $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Failed, </strong>" + '<%=  MSG.Show("CourierUpdatefailMsg") %>' + "");
            }
        }

        function deleteCourierByID(msgID) {
            $.ajax({
                type: "POST",
                url: "getData.asmx/DeleteCourier",
                data: "{BrandID:" + msgID + "}",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: deleteSucess2,
                error: function (xhr, status, error) {
                    alert(xhr.statusText);
                    return false;
                }

            });
        }

        function deleteSucess2(msg) {
            var jsonData = msg.d;
            $('html, body').animate({ scrollTop: 0 }, '0.2');
            $("#errorDiv").removeClass().addClass('alert alert-success');
            $("#errorDiv").html("<button data-dismiss='alert' class='close'>×</button> <strong>Success, </strong>Courier deleted Successfully.");
            GetProduct(0);
            return false;
        }


        // _________________________ Validate Form _____________

        function ValidateForm() {

            var errorText = "";
            var category = 0;
            var productQuantity = 0;
            category = $("#<%=Ddl_Category.ClientID%>").val();

            var isChecked = $('#StatusCheckbox:checked').val() ? true : false;


            if (category == '') {
                errorText += '&nbsp;<strong>* </strong>' + '<%=  MSG.Show("CouriernameMsg") %>' + ' </br>';
                $("#<%=Ddl_Category.ClientID%>").focus();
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

        //____________________ Enter only Numeric_______________________

        var specialKeys = new Array();
        specialKeys.push(8); //Backspace
        function IsNumeric(e) {
            var keyCode = e.which ? e.which : e.keyCode
            var ret = ((keyCode >= 48 && keyCode <= 57) || specialKeys.indexOf(keyCode) != -1);
            document.getElementById("span_id_ifsccode").style.display = ret ? "none" : "inline";
            return ret;
        }
        //_____________________ Reset Button _______

        function Reset() {
            window.location = "Catagory.aspx";
        }
        //_______________________________________________ Print _________________________________________


        function callPrint() {
            w = window.open("printwelcome.htm?name=Product Category List", "", "location=0,status=1,scrollbars=1,width=1000,height=650");
            w.moveTo(0, 0);
        }

        function btn_add_onclick() {

        }



    </script>


</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
       <div class="main-content">
        <div class="breadcrumbs">
            <ul>
                <li><a href="Default.aspx" title="">Home</a></li>
                <li><a href="#" title="">Shop</a></li>
                <li><a href="#" title="">Manage Courier</a></li>
            </ul>
        </div>
        <div class="heading-sec">
            <div class="row">
                <div class="col-md-4 column">
                    <div class="heading-profile">
                        <h2>Manage Courier</h2>
                        <span>Manage your Courier</span>
                    </div>
                </div>
                <div class="col-md-8 column hidden">
                    <div class="top-bar-chart">
                        <div class="quick-report">
                            <div class="quick-report-infos">
                                <p>Total Courier</p>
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
        <div id="errorDiv">
        </div>
        <div id="errorT" runat="server">
        </div>

        <div class="panel-content ng-scope">
            <div class="row">
                <div class="col-md-12">
                    <div class="inbox-sec">
                        <div class="row">

                            <div class="col-sm-12">
                                <div class="inbox-lists">
                                    <div class="inbox-action mainheading">
                                        <h4><i class="fa fa-filter"></i>Manage Courier</h4>
                                    </div>
                                    <div class="mesages-lists">
                                        <div id="searchDir" class="stepsForm sf-theme-red">
                                            <form class=" ng-pristine ng-valid" action="#">
                                                <div class="row">
                                                    <div class=" col-sm-6">
                                                        <div class="sf_columns">
                                                            <input type="text" id="Ddl_Category" runat="server" name="name" placeholder="Courier Name">
                                                        </div>
                                                    </div>
                                                    <div class=" col-sm-6">
                                                        <div class="sf_columns">
                                                            <textarea placeholder="Description" runat="server" id="txtdescriptionCourier" rows="1" name="address"></textarea>
                                                        </div>
                                                    </div>
                                                    <div class=" col-sm-4">
                                                        <div class="sf-radio">
                                                            Select Status :  
			                                <label>
                                                <input type="radio" id="StatusCheckbox" name="Status" checked="checked" data-required="true"><span></span> Active</label>
                                                            <label>
                                                                <input type="radio" name="Status" id="StatusCheckbox1" data-required="true"><span></span> Inactive</label>
                                                        </div>
                                                    </div>

                                                </div>




                                                <div class="text-center textbuttondiv">
                                                    <button type="button" id="btn_add" onclick="javascrip:AddProduct();" class="btn  sky-skin  sml-btn ">Submit</button>
                                                    <asp:HiddenField ID="hdfiextention" runat="server" />
                                                    <button class="btn btn-info" type="button" id="btn_update" onclick="javascrip:updateProduct();" tabindex="10">
                                                        <i class="icon-refresh icon-white"></i>Update</button>
                                                    <button type="reset" class="btn  red-skin  sml-btn ">Reset</button>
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

                                            <h4><i class="fa fa-list"></i>Courier List</h4>
                                        </div>
                                        <div class="col-sm-6">
                                            <div class="d-rightbuttonadd">
                                                <button type="button" onclick="return ProductmangeBox();" id="Button3" class="btn purple-skin"><i class="fa fa-plus"></i>Add New</button>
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
                                                                            <th style="text-align: center;">Courier Name  </th>
                                                                            <th style="">Description</th>
                                                                            <th style="">Status  </th>
                                                                            <th style="">Option </th>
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


    </div>

</asp:Content>

