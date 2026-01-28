<%@ Page Title="" Language="C#" MasterPageFile="~/BOA/adminDynamic.master" AutoEventWireup="true"
    ValidateRequest="false" EnableEventValidation="false" CodeFile="Comtaxheadreltn.aspx.cs"
    Inherits="BOA_ManageState" %>

<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="ajax" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server">
    <script src="../js/uplodify/jquery.uploadify.js" type="text/javascript"></script>
    <link rel="stylesheet" href="../assets/data-tables/DT_bootstrap.css" />
    <link href="../assets/fancybox/source/jquery.fancybox.css" rel="stylesheet">
    <script src="../assets/chosen-bootstrap/chosen/chosen.jquery.min.js" type="text/javascript"></script>
    <link rel="stylesheet" type="text/css" href="../assets/chosen-bootstrap/chosen/chosen.css" />
    <link rel="stylesheet" type="text/css" href="../assets/uniform/css/uniform.default.css" />
    <style>
        .DisplayNone
        {
            display: none;
        }
    </style>
    <script>


        function ProductmangeBox() {

            $('#ManageProductBox').removeClass('DisplayNone');
            $("#btn_update").hide();
            $("#btn_add").show();
            return false;
        }

        //________________________ Document Ready
        $(document).ready(function () {
            $('#progressdiv').html('<img src="../img/progress_loading.GIF" />');
            setTimeout(function () {


                getallstate(0);
            }, 200);
            var prm = Sys.WebForms.PageRequestManager.getInstance();

            prm.add_endRequest(function ()
            {
                // re-bind your jQuery events here
                getallstate(0);
            });

            $("#btn_update").hide();
            $("#btn_add").show();
            $('#ManageProductBox').addClass('DisplayNone');
            $('#fileuploadDiv').addClass('DisplayNone');

        });
        //*****************Bind main Table************************************//
        function getallstate(CID) {
         
            $.ajax({
                type: "POST",
                url: "getSellerData.asmx/Getcommoditytaxrelation",
                //Pass the "Count" parameter, via JSON object.
                data: "{CID:'0'}",

                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: BuildTable,
                error: function (xhr, status, error) {

                    $('html, body').animate({ scrollTop: 0 }, '0.2');
                    $('#errorDiv').show();
                    $('#errorDiv').removeClass().addClass('alert alert-error');
                    $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Error , </strong>There are some technical error. Please Try Again.");
                }

            });
        }

        function BuildTable(msg) {

            var table = '';
            var jsonData = msg.d;
            for (var iCount = 0; iCount < jsonData.length; iCount++) {

                var row = '<tr>';

                row += '<td>' + (iCount + 1) + '</td>';
                row += '<td>' + jsonData[iCount].texdesc + ' </td>';
                row += '<td>' + jsonData[iCount].taxname + '</td>';
                row += '<td> <span class="label label-' + jsonData[iCount].Activeclass + '">' + jsonData[iCount].comactive + '</span></td>';
                row += '<td> <a href="#myModal2" data-toggle="modal" onclick="return ChangeStatus(' + jsonData[iCount].ptcid + ');" style="text-decoration:none;"><i class="' + jsonData[iCount].statusIcon + '"></i><span class="hidden-phone"> ' + jsonData[iCount].statusText + '</span> </a></td>';
                row += '</tr>';

                table += row;

            }

            $('#RepMsg').html(table);
            $('#example').dataTable().val(table);
            $('#progressdiv').html("");
        }

        //********************Bind Tax Table****************************************//
        //        function getallstate(comid) {

        //            $.ajax({
        //                type: "POST",
        //                url: "getSellerData.asmx/Get_taxforbind",
        //                //Pass the "Count" parameter, via JSON object.
        //                data: "{CID:'" + CID + "'}",

        //                contentType: "application/json; charset=utf-8",
        //                dataType: "json",
        //                success: BuildTable,
        //                error: function (xhr, status, error) {

        //                    $('html, body').animate({ scrollTop: 0 }, '0.2');
        //                    $('#errorDiv').show();
        //                    $('#errorDiv').removeClass().addClass('alert alert-error');
        //                    $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Error , </strong>There are some technical error. Please Try Again.");
        //                }

        //            });
        //        }

        //        function BuildTable(msg) {

        //            var table = '';
        //            var jsonData = msg.d;
        //            for (var iCount = 0; iCount < jsonData.length; iCount++) {

        //                var row = '<tr>';

        //                row += '<td>' + (iCount + 1) + '</td>';
        //                row += '<td>' + jsonData[iCount].texdesc + ' </td>';
        //                row += '<td>' + jsonData[iCount].taxname + '</td>';
        //                row += '<td> <span class="label label-' + jsonData[iCount].Activeclass + '">' + jsonData[iCount].comactive + '</span></td>';
        //                row += '<td> <a href="#myModal2" data-toggle="modal" onclick="return ChangeStatus(' + jsonData[iCount].ptcid + ');" style="text-decoration:none;"><i class="' + jsonData[iCount].statusIcon + '"></i><span class="hidden-phone"> ' + jsonData[iCount].statusText + '</span> </a></td>';
        //                row += '</tr>';

        //                table += row;

        //            }

        //            $('#RepMsg').html(table);
        //            $('#example').dataTable().val(table);
        //            $('#progressdiv').html("");
        //        }



        //__________________________________AddState_________________________   

        //        function AddProduct() {

        //            if (ValidateForm() == true) {
        //                var Product = {};
        //                Product.SID = "0";
        //                Product.Querytype = "Insert";
        //                Product.comname = $("#<%=ddlcountry.ClientID%>").val();

        //                //var isChecked = $('#StatusCheckbox:checked').val() ? true : false;
        //                Product.Active = isChecked;


        //                $.ajax({
        //                    type: "POST",
        //                    url: "getSellerData.asmx/Insert_commodity",
        //                    data: "{proParam:" + JSON.stringify(Product) + " }",
        //                    contentType: "application/json; charset=utf-8",
        //                    dataType: "json",
        //                    success: stateSucessInsert,
        //                    error: function (xhr, status, error) {
        //                        $("#btn_add").removeAttr("disabled");
        //                        $('html, body').animate({ scrollTop: 0 }, '0.2');
        //                        $('#errorDiv').show();
        //                        $('#errorDiv').removeClass().addClass('alert alert-error');
        //                        $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Error , </strong>There are some technical error. Please Try Again.");
        //                    }

        //                });
        //            }
        //            else {

        //            }

        //        }

        //        function stateSucessInsert(statesuccessmsg) {
        //            //     alert("Insert in Sucess Message");
        //            $("#btn_add").attr("disabled", "disabled");
        //            var resultss = statesuccessmsg.d;
        //            if (resultss > 0) {
        //                $('html, body').animate({ scrollTop: 0 }, '0.2');
        //                $('#errorDiv').show();
        //                $('#errorDiv').removeClass().addClass('alert alert-success');
        //                $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Success , </strong>Commodity Added Successfully.");
        //                // alert(resultss);
        //                getallstate(0);
        //            }
        //            else {
        //                // alert("mithkk");
        //                //   alert(resultss);
        //                $('html, body').animate({ scrollTop: 0 }, '0.2');
        //                $('#errorDiv').show();
        //                $('#errorDiv').removeClass().addClass('alert alert-error');
        //                $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Failed , </strong>Commodity Not Added Successfully.");
        //            }
        //        }



        //______________________________ Edit  ____________________

        //        var productID = 0;
        //        function Edit(CID) {
        //            //alert("dsfdhfjh");
        //            $('#ManageProductBox').removeClass('DisplayNone');
        //            $('html, body').animate({ scrollTop: 0 }, '0.2');
        //            $("#btn_update").removeAttr("disabled");
        //            productID = CID;
        //            $.ajax({
        //                type: "POST",
        //                url: "getSellerData.asmx/GetcommodityList",
        //                data: "{CID:'" + CID + "'}",
        //                contentType: "application/json; charset=utf-8",
        //                dataType: "json",
        //                success: BindProductTextBox,
        //                error: function (xhr, status, error) {

        //                    $('html, body').animate({ scrollTop: 0 }, '0.2');
        //                    $('#errorDiv').show();
        //                    $('#errorDiv').removeClass().addClass('alert alert-error');
        //                    $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Error , </strong>There are some technical error. Please Try Again.");
        //                }

        //            });
        //        }

        //        function BindProductTextBox(productResult) {
        //            // alert("hello");
        //            $("#btn_update").show();
        //            $("#btn_add").hide();
        //            $('#errorDiv').hide();
        //            var jsonData = productResult.d;
        //            $("#<%=ddlcountry.ClientID%>").val(jsonData[0].comname);



        //            StatusCheckbox1

        //            if (jsonData[0].Active == "Active") {
        //                $('#uniform-StatusCheckbox').addClass("focus");
        //                $("#StatusCheckbox").parent("span").removeClass().addClass("checked");
        //                $("#StatusCheckbox").attr('checked', 'checked');
        //                $('#uniform-StatusCheckbox1').removeClass("focus");
        //                $("#StatusCheckbox1").parent("span").removeClass();
        //                $("#StatusCheckbox1").removeAttr('checked')
        //            }
        //            else {
        //                $('#uniform-StatusCheckbox1').addClass("focus");
        //                $("#StatusCheckbox1").parent("span").removeClass().addClass("checked");
        //                $("#StatusCheckbox1").attr('checked', 'checked');
        //                $('#uniform-StatusCheckbox').removeClass("focus");
        //                $("#StatusCheckbox").parent("span").removeClass();
        //                $("#StatusCheckbox").removeAttr('checked')
        //            }


        //        }



        //        //_______________________________UpdateState ____________________________

        //        function updateProduct() {
        //            if (ValidateForm() == true) {
        //                var Product = {};
        //                Product.Querytype = "update";
        //                Product.comid = productID;
        //                Product.comname = $("#<%=ddlcountry.ClientID%>").val();


        //                $.ajax({
        //                    type: "POST",
        //                    url: "getSellerData.asmx/Insert_commodity",
        //                    data: "{proParam:" + JSON.stringify(Product) + " }",
        //                    contentType: "application/json; charset=utf-8",
        //                    dataType: "json",
        //                    success: ProductUpdateSuccessMsg,
        //                    error: function (xhr, status, error) {
        //                        $("#btn_update").removeAttr("disabled");
        //                        $('html, body').animate({ scrollTop: 0 }, '0.2');
        //                        $('#errorDiv').show();
        //                        $('#errorDiv').removeClass().addClass('alert alert-error');
        //                        $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Error , </strong>Update are some technical error. Please Try Again.");
        //                    }

        //                });
        //            }
        //            else {

        //            }
        //        }
        //        function ProductUpdateSuccessMsg(successmsg2) {
        //            $("#btn_update").attr("disabled", "disabled");
        //            var result = successmsg2.d;
        //            if (result > 0) {
        //                $('html, body').animate({ scrollTop: 0 }, '0.2');
        //                $('#errorDiv').show();
        //                $('#errorDiv').removeClass().addClass('alert alert-success');
        //                $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Success , </strong>Commodity Updated Successfully.");
        //                getallstate(0);

        //            }
        //            else {
        //                $('html, body').animate({ scrollTop: 0 }, '0.2');
        //                $('#errorDiv').show();
        //                $('#errorDiv').removeClass().addClass('alert alert-error');
        //                $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Failed , </strong>Commodity Not Updated Successfully.");
        //            }
        //        }








        //        //____________________________ ChangeStatus ________________
        var UpdateStatusproductid = 0;
        function ChangeStatus(SID) {

            UpdateStatusproductid = SID;
        }
        function UpdateConfirmation() {

            var Product = {};
            Product.QueryType = "ChangeStatus";
            Product.ptcid = UpdateStatusproductid;

            $.ajax({
                type: "POST",
                url: "getSellerData.asmx/Insert_Getcommoditytaxrelation",
                data: "{proParam:" + JSON.stringify(Product) + " }",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: ChangeStatusSuccessMsg,
                error: function (xhr, status, error) {
                    $('html, body').animate({ scrollTop: 0 }, '0.2');
                    $('#errorDiv').show();
                    $('#errorDiv').removeClass().addClass('alert alert-error');
                    $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Error , </strong>There are some technical error. Please Try Again.");
                }

            });
        }
        function ChangeStatusSuccessMsg(succRes) {
            var result = succRes.d;
            if (result > 0) {
                $('html, body').animate({ scrollTop: 0 }, '0.2');
                $('#errorDiv').show();
                $('#errorDiv').removeClass().addClass('alert alert-success');
                $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Success , </strong>Commodity status change successfully.");
                getallstate(0);
            }
            else {
                $('html, body').animate({ scrollTop: 0 }, '0.2');
                $('#errorDiv').show();
                $('#errorDiv').removeClass().addClass('alert alert-error');
                $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Failed , </strong>Commodity status not changed.");
            }
        }








        // _________________________ Validate Form _____________

        function ValidateForm() {

            var errorText = "";
            var country = "";

            var country = $("#<%=ddlcountry.ClientID%>").val();

            if (country == '') {
                errorText += '&nbsp;<strong>* </strong> Select the Commodity Name</br>';
                $("#<%=ddlcountry.ClientID%>").focus();

            }


            var count = 0;
            var repeater = document.getElementById("example1");
            var checkBoxes = repeater.getElementsByTagName("input");
            for (var i = 0; i < checkBoxes.length; i++) {
                if (checkBoxes[i].type == "checkbox" && checkBoxes[i].checked) {
                    count++;
                }


            }
            if (count == 0) {
                errorText += '&nbsp;<strong>* </strong> Select Atleast One Tax Name</br>';

            }


            if (errorText != '') {
                $('html, body').animate({ scrollTop: 0 }, '0.2');
                $('#errorDiv').show();
                $('#errorDiv').removeClass().addClass('alert alert-error');
                $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Required ,</strong> Some field empty...<br/>" + errorText);
                return false;
            }
            else {
                $('#errorDiv').removeClass();
                $('#errorDiv').html('');
                $('#errorDiv').hide();
                return true;
            }

        }

        // ************  Duplicate Commodity Check

        function CheckusernameaAvailbilty(statename) {
            var loginid = statename;
            var countryID = $("#<%=ddlcountry.ClientID%>").val();

            $.ajax({
                type: "POST",
                url: "getSellerData.asmx/StateCheck",
                data: "{ username:'" + loginid + "' , countryID:'" + countryID + "' }",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: Successfun,
                error: function (xhr, status, error) {
                    alert(xhr);
                }

            });
        }
        function Successfun(Result) {

            var jsonData = Result.d;

            switch (Result.d) {
                case "true":
                    $('#div_border').removeClass().addClass("control-group success");
                    $('#span_id').removeClass("input-error tooltips input-warning tooltips").addClass("input-success tooltips");
                    $('#icon_id').removeClass("icon-warning-sign icon-exclamation-sign").addClass("icon-ok");
                    return false;
                    break;
                case "false":
                    $('#div_border').removeClass().addClass("control-group error");
                    $('#span_id').removeClass("input-warning tooltips input-success tooltips").addClass("input-error tooltips");
                    $('#icon_id').removeClass("icon-warning-sign icon-ok").addClass("icon-exclamation-sign");
                    return false;
                    break;
            }

        }






        //_____________________ Reset Button _______

        function Reset() {
            window.location = "ComTaxHeadReltn.aspx";
        }
        //_______________________________________________ Print _________________________________________


        function callPrint() {
            w = window.open("printwelcome.htm?name=Commodity Tax List", "", "location=0,status=1,scrollbars=1,width=1000,height=650");
            w.moveTo(0, 0);
        }

     
      
    </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">
<asp:ScriptManager runat="server"></asp:ScriptManager>

    <div id="main-content">
        <div class="container-fluid">
            <!-- BEGIN PAGE HEADER-->
            <div class="row-fluid">
                <div class="span12">
                    <h3 class="page-title">
                        Commodity Tax <small>Manage Commodity Tax</small>
                    </h3>
                    <ul class="breadcrumb">
                        <li><a href="Default.aspx"><i class="icon-home"></i></a><span class="divider">&nbsp;</span>
                        </li>
                        <li><a href="#">Tax Manager</a><span class="divider">&nbsp;</span></li>
                        <li><a href="ComTaxHeadReltn.aspx">Commodity Tax</a><span class="divider-last">&nbsp;</span></li>
                        <li class="pull-right search-wrap"></li>
                    </ul>
                    <!-- END PAGE TITLE & BREADCRUMB-->
                </div>
            </div>
            <asp:UpdatePanel ID="UpdatePanel1" runat="server">
                <ContentTemplate>
                    <div id="errorDiv">
                    </div>
                    <div id="errorT" runat="server">
                    </div>

                  
                    <div class="row-fluid">
                        <div class="span12">
                            <div class="widget">
                                <div class="widget-title">
                                    <h4>
                                        <i class="icon-edit"></i>Manage Commodity Tax</h4>
                                    <span class="tools"><a href="javascript:;" id="A1" class="icon-chevron-down"></a>
                                    </span>
                                </div>
                                <div class="widget-body" id="ManageProductBox">
                                    <div class="widget-body  form-horizontal">
                                        <div class="span12">
                                            <div class="span2">
                                            </div>
                                            <div class="span12">
                                                <div class="control-group">
                                                    <label class="control-label" style="width: 190px">
                                                        Commodity Name</label>
                                                    <div class="controls" style="margin-left:0px">
                                                        <asp:DropDownList ID="ddlcountry" runat="server" Width="593px" CssClass="span8 tooltips"
                                                            data-placement="right" data-original-title="Select Country">
                                                        </asp:DropDownList>
                                                        <ajax:CascadingDropDown ID="CascadingDropDown4" runat="server" TargetControlID="ddlcountry"
                                                            PromptText=" -Select Commodity-" Category="Country" LoadingText="Loading Commodity...."
                                                            ServiceMethod="ddlcountryServices">
                                                        </ajax:CascadingDropDown>
                                                        <span id="span1" data-original-title="Please enter Commodity Name">
                                                            <!--Tooltip-->
                                                            <i id="i1"></i>
                                                            <!--Icon-->
                                                        </span>
                                                    </div>
                                                </div>
                                            </div>
                                        </div>
                                        <div id="Div2" class="widget-body">
                                            <center>
                                                <asp:Repeater ID="rptproductcosize" runat="server">
                                                    <HeaderTemplate>
                                                        <table class="table table-striped table-hover table-bordered" style="width: 593px"
                                                            id="example1">
                                                            <thead>
                                                                <tr>
                                                                    <th style="width: 8%">
                                                                    </th>
                                                                    <th style="width: 40%">
                                                                        Tax
                                                                    </th>
                                                                    <th style="width: 20%">
                                                                        status
                                                                    </th>
                                                                </tr>
                                                            </thead>
                                                    </HeaderTemplate>
                                                    <ItemTemplate>
                                                        <tr>
                                                            <td style="width: 5%">
                                                                <asp:CheckBox ID="CheckBox1" runat="server" />
                                                            </td>
                                                            <td style="width: 30%">
                                                                <%# Eval("Class")%>
                                                                <asp:HiddenField ID="hf_ptcid" runat="server" Value='<%# Eval("PTCID") %>' />
                                                            </td>
                                                            <td style="width: 20">
                                                                <%# Eval("status")%>
                                                            </td>
                                                        </tr>
                                                    </ItemTemplate>
                                                    <FooterTemplate>
                                                        </tbody> </table>
                                                    </FooterTemplate>
                                                </asp:Repeater>
                                            </center>
                                        </div>
                                        <div class="span12 center" align="center">
                                            <asp:Button ID="btnsubmit" class="btn btn-success" runat="server" Text="Add Commodity"
                                                OnClientClick="if(!ValidateForm()) return false" OnClick="btnsubmit_Click" />
                                            <%-- <button class="btn btn-success" type="button" id="btn_add" onserverclick="btnsubmit_Click" onclick="javascrip:AddProduct();"
                                        tabindex="10">
                                        <i class=" icon-plus icon-white"></i>Add Commodity</button>--%>
                                            <%-- <button class="btn btn-info" type="button" id="btn_update" onclick="javascrip:updateProduct();"
                                                tabindex="10">
                                                <i class="icon-refresh icon-white"></i>Update</button>--%>
                                            <button class="btn btn-inverse" runat="server" type="reset" id="btn_reset" onclick="Reset();">
                                                <i class="icon-remove icon-white"></i>Reset</button>
                                        </div>
                                        <br clear="all">
                                        <p align="center" id="progressbar">
                                        </p>
                                        <p align="center">
                                        </p>
                                    </div>
                                </div>
                            </div>
                        </div>
              
            <!-- END Enter Evoucher -->
            <br clear="all">
            <div id="error_Div2" runat="server">
            </div>
            <div id="error_bal">
            </div>
            <!-- Deposit In Account CONTENT -->
            <div class="row-fluid">
                <div class="span12">
                    <div class="widget">
                        <div class="widget-title">
                            <h4>
                                <i class="icon-list-ol"></i>Commodity List
                            </h4>
                            <span class="tools"><a href="#" onclick="tableToExcel('example', 'Commodity' , 'Commodity Tax Head Relation LIST')"
                                class="icon-download-alt element" data-original-title="Download" data-toggle="tooltip"
                                data-placement="top"></a><a href="javascript:;" class="icon-print element" data-original-title="Print"
                                    onclick="callPrint();" data-toggle="tooltip" data-placement="top"></a><a href="javascript:;"
                                        class="icon-chevron-down"></a>
                                <!--<a href="javascript:;" class="icon-remove"></a>-->
                            </span>
                        </div>
                        <div class="widget-body" id="printT">
                            <div class="clearfix">
                                <div class="btn-group">
                                    <button id="Button3" onclick="return ProductmangeBox();" class="btn green">
                                        Add New <i class="icon-plus"></i>
                                    </button>
                                </div>
                            </div>
                            <div class="space15">
                            </div>
                            <table class="table table-striped table-hover table-bordered" id="example">
                                <thead>
                                    <tr style="background-color: #F0F0F0">
                                        <th>
                                            #
                                        </th>
                                        <th>
                                            Commodity Name
                                        </th>
                                        <th style="width: 300px; height: 10px">
                                            Tax Head
                                        </th>
                                        <th>
                                            Status
                                        </th>
                                        <th>
                                            Option
                                        </th>
                                    </tr>
                                </thead>
                                <tbody id="RepMsg">
                                </tbody>
                            </table>
                            <div id="progressdiv" class="span12" style="text-align: center;margin:0 auto">
                            </div>
                        </div>
                    </div>
                </div>
            </div>
            <div id="myModal2" class="modal hide fade" tabindex="-1" role="dialog" aria-labelledby="myModalLabel2"
                aria-hidden="true">
                <div class="modal-header">
                    <button type="button" class="close" data-dismiss="modal" aria-hidden="true">
                        ×</button>
                    <h3 id="myModalLabel2">
                        Change Commodity Status</h3>
                </div>
                <div class="modal-body">
                    <p>
                        Are you sure you want to change the status.</p>
                </div>
                <div class="modal-footer">
                    <button data-dismiss="modal" class="btn btn-primary" onclick="UpdateConfirmation();">
                        Yes</button>
                    <button type="button" class="btn btn-primary" data-dismiss="modal" aria-hidden="true">
                        NO</button>
                </div>
            </div>
            <!-- END Deposit In Account CONTENT -->
            <%--Success Div Begin--%>
            <%--  Success Div End--%>
        </div>
        <!-- END PAGE CONTAINER-->
          </ContentTemplate>
            </asp:UpdatePanel>
    </div>
    <script type="text/javascript" src="../assets/data-tables/jquery.dataTables.js"></script>
    <script type="text/javascript" src="../assets/data-tables/DT_bootstrap.js"></script>
    <script type="text/javascript" src="../assets/uniform/jquery.uniform.min.js"></script>
    <script type="text/javascript" src="../assets/fancybox/source/jquery.fancybox.pack.js"></script>
    <script src="../js/scripts.js"></script>
    <!-- END JAVASCRIPTS -->
    </div> 


</asp:Content>
