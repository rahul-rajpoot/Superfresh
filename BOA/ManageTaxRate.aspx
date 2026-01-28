<%@ Page Title="" Language="C#" MasterPageFile="~/BOA/adminDynamic.master" AutoEventWireup="true"
    CodeFile="Managetaxrate.aspx.cs" Inherits="BOA_ManageState" %>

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
            document.getElementById("sel1").disabled = false;
            document.getElementById("sel2").disabled = false;
            $('#ManageProductBox').removeClass('DisplayNone');
            $('#div2').removeClass('DisplayNone');
            $('#divv').removeClass('DisplayNone');
            $('#uptax').addClass('DisplayNone');
            $("#btn_update").hide();
            $("#btn_add").show();
            return false;
        }

        //________________________ Document Ready
        $(document).ready(function () {
            getKit(0);
            getKit1(0);
            $('#progressdiv').html('<img src="../img/progress_loading.GIF" />');
            setTimeout(function () {


                getallstate(0);
            }, 200);
            $("#btn_update").hide();
            $("#btn_add").show();
            $('#ManageProductBox').addClass('DisplayNone');
            $('#uptax').addClass('DisplayNone');
            $('#Div2').addClass('DisplayNone');
            $('#fileuploadDiv').addClass('DisplayNone');

        });
        function getKit(s) {
            $.ajax({
                type: "POST",
                url: "getSellerData.asmx/Get_statelist",
                //Pass the "Count" parameter, via JSON object.
                data: "{kid:'" + s + "', kitType:'1'}",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: BuildTablex,
                error: function (xhr, status, error) {
                    alert(xhr.statusText);
                }

            });
        }
        function BuildTablex(msg) {
            var JoinCtr = 0;
            var RechargeCtr = 0;
            var table = '<option  value="0" >--Select State--</option>';
            var jsonData = msg.d;
            for (var iCount = 0; iCount < jsonData.length; iCount++) {
                table += '<option value=' + jsonData[iCount].kID + '>' + jsonData[iCount].kitDesc + '</option>';
            }
            $('#sel1').html(table);
        }
        //-----------------------------------------------------------------//
        function getKit1(s) {
            $.ajax({
                type: "POST",
                url: "getSellerData.asmx/Get_commodity_list",
                //Pass the "Count" parameter, via JSON object.
                data: "{kid:'" + s + "', kitType:'1'}",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: BuildTablex1,
                error: function (xhr, status, error) {
                    alert(xhr.statusText);
                }

            });
        }
        function BuildTablex1(msg) {
            var JoinCtr = 0;
            var RechargeCtr = 0;
            var table = '<option  value="0" >--Select Commodity--</option>';
            var jsonData = msg.d;
            for (var iCount = 0; iCount < jsonData.length; iCount++) {
                table += '<option value=' + jsonData[iCount].kID + '>' + jsonData[iCount].kitDesc + '</option>';
            }
            $('#sel2').html(table);

        }
        function Getcomoid() {
            var comid = $('#sel2').val();
            var stateid = $('#sel1').val();
            gettax_details(comid, stateid);
            $('#Div2').removeClass('DisplayNone');
        }

        //*******************************************************//
        function getallstate(CID) {

            $.ajax({
                type: "POST",
                url: "getSellerData.asmx/Get_TaxRate",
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
                row += '<td>' + jsonData[iCount].taxtype + ' </td>';
                row += '<td>' + jsonData[iCount].taxname + '</td>';
                row += '<td>' + jsonData[iCount].texdesc + '</td>';
                row += '<td>' + jsonData[iCount].rate + '</td>';
                row += '<td> <span class="label label-' + jsonData[iCount].Activeclass + '">' + jsonData[iCount].comactive + '</span></td>';
                row += '<td><a href="#!" onclick="return Edit(' + jsonData[iCount].trid + ');" style="text-decoration:none;"><i class="icon-pencil"></i><span class="hidden-phone"> Edit</span> </a> </td>';
                row += '</tr>';

                table += row;

            }

            $('#RepMsg').html(table);
            $('#example').dataTable().val(table);
            $('#progressdiv').html("");
        }
        //***********************Get Tax details****************************//
        //*******************************************************//
        function gettax_details(comid, stateid) {


            $.ajax({
                type: "POST",
                url: "getSellerData.asmx/Get_taxforbind",
                //Pass the "Count" parameter, via JSON object.
                data: "{comid:'" + comid + "',stateid:'" + stateid + "'}",

                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: BuildTablex5,
                error: function (xhr, status, error) {

                    $('html, body').animate({ scrollTop: 0 }, '0.2');
                    $('#errorDiv').show();
                    $('#errorDiv').removeClass().addClass('alert alert-error');
                    $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Error , </strong>There are some technical error. Please Try Again.");
                }

            });
        }
        var Maxlength;
        function BuildTablex5(msg) {

            var table = '';
            var jsonData = msg.d;
            for (var iCount = 0; iCount < jsonData.length; iCount++) {
                Maxlength = jsonData.length;
                var row = '<tr>';
                row += '<td class="hidden-phone" style="display: none"> <input style="width:100px" type="text" id="txtptcid' + iCount + '" value=' + jsonData[iCount].ptcid + '></td>';
                row += '<td>' + jsonData[iCount].taxname + ' </td>';
                row += '<td class="hidden-phone"> <input style="width:100px" type="text" id="txtqty' + iCount + '" value=' + jsonData[iCount].rate + '></td>';
                row += '</tr>';
                count = iCount;
                table += row;
            }

            $('#Tbody1').html(table);
            // $('#Table1').dataTable().val(table);
            // $('#progressdiv').html("");
        }

        function Add_tax_rate() {

            for (var i = 0; i < Maxlength; i++) {
                var ptcid = $('#txtptcid' + i + '').val();
                var taxrate = $('#txtqty' + i + '').val();
                AddProduct(ptcid, taxrate);
            }
        }




        // __________________________________AddState_________________________ //  

        function AddProduct(ptcid, taxrate) {
            if (ValidateForm() == true) {
              
                var Product = {};
              
                Product.Querytype = "Insert";
                Product.stateid = $('#sel1').val()
                Product.comid = $('#sel2').val()
                Product.ptcid = ptcid;
                Product.rate = taxrate;

                $.ajax({
                    type: "POST",
                    url: "getSellerData.asmx/Insert_Taxrate",
                    data: "{proParam:" + JSON.stringify(Product) + " }",
                    contentType: "application/json; charset=utf-8",
                    dataType: "json",
                    success: stateSucessInsert,
                    error: function (xhr, status, error) {
                        $("#btn_add").removeAttr("disabled");
                        $('html, body').animate({ scrollTop: 0 }, '0.2');
                        $('#errorDiv').show();
                        $('#errorDiv').removeClass().addClass('alert alert-error');
                        $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Error , </strong>There are some technical error. Please Try Again.");
                    }

                });
            }
            else {

            }
        }

        function stateSucessInsert(statesuccessmsg) {
            //     alert("Insert in Sucess Message");
            $("#btn_add").attr("disabled", "disabled");
            var resultss = statesuccessmsg.d;
            if (resultss > 0) {
                $('html, body').animate({ scrollTop: 0 }, '0.2');
                $('#errorDiv').show();
                $('#errorDiv').removeClass().addClass('alert alert-success');
                $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Success , </strong>Commodity Added Successfully.");
                // alert(resultss);
                // getallstate(0);
            }
            else {
                // alert("mithkk");
                //   alert(resultss);
                $('html, body').animate({ scrollTop: 0 }, '0.2');
                $('#errorDiv').show();
                $('#errorDiv').removeClass().addClass('alert alert-error');
                $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Failed , </strong>Commodity Not Added Successfully.");
            }
        }



        //______________________________ Edit  ____________________

        var productID = 0;
        function Edit(CID) {
            document.getElementById("sel1").disabled = true;
            document.getElementById("sel2").disabled = true;
            $('#ManageProductBox').removeClass('DisplayNone');
            //$('#divv').addClass('DisplayNone')
            $('#Div2').addClass('DisplayNone');
            $('#uptax').removeClass('DisplayNone');
            $('html, body').animate({ scrollTop: 0 }, '0.2');
            $("#btn_update").removeAttr("disabled");
         
            productID = CID;
            $.ajax({
                type: "POST",
                url: "getSellerData.asmx/Get_TaxRate",
                data: "{CID:'" + CID + "'}",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: BindProductTextBox,
                error: function (xhr, status, error) {

                    $('html, body').animate({ scrollTop: 0 }, '0.2');
                    $('#errorDiv').show();
                    $('#errorDiv').removeClass().addClass('alert alert-error');
                    $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Error , </strong>There are some technical error. Please Try Again.");
                }

            });
        }
        var taxptid = 0;
        function BindProductTextBox(productResult) {

            $("#btn_update").show();
            $("#btn_add").hide();
            $('#errorDiv').hide();
            var jsonData = productResult.d;
         
            $("#sel1").val(jsonData[0].sid);

            $("#sel2").val(jsonData[0].comid);
            $("#taxra").val(jsonData[0].rate);
            taxptid = jsonData[0].ptcid;
            filltax_head_details(jsonData[0].comid);


        }

        function filltax_head_details(comid) {
            $.ajax({
                type: "POST",
                url: "getSellerData.asmx/Get_taxhead_details",
                //Pass the "Count" parameter, via JSON object.
                data: "{comid:'" + comid + "'}",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: BuildTablex3,
                error: function (xhr, status, error) {
                    alert(xhr.statusText);
                }

            });
        }
        function BuildTablex3(msg) {
            var JoinCtr = 0;
            var RechargeCtr = 0;
            var table;
            var jsonData = msg.d;
            for (var iCount = 0; iCount < jsonData.length; iCount++) {
                table += '<option value=' + jsonData[iCount].kID + '>' + jsonData[iCount].kitDesc + '</option>';
            }
            $('#Taxhead').html(table);

           
            if (taxptid != 0)
            {
                $('#Taxhead').val(taxptid); 
            }
        }

        //        //_______________________________UpdateState ____________________________

        function updateProduct() {

            var Product = {};
            Product.Querytype = "update";
            Product.trid = productID;
            Product.stateid = $('#sel1').val()
            Product.comid = $('#sel2').val()
            Product.ptcid = $('#Taxhead').val()
            Product.rate = $('#taxra').val()



            $.ajax({
                type: "POST",
                url: "getSellerData.asmx/Insert_Taxrate",
                data: "{proParam:" + JSON.stringify(Product) + " }",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: ProductUpdateSuccessMsg,
                error: function (xhr, status, error) {
                    $("#btn_update").removeAttr("disabled");
                    $('html, body').animate({ scrollTop: 0 }, '0.2');
                    $('#errorDiv').show();
                    $('#errorDiv').removeClass().addClass('alert alert-error');
                    $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Error , </strong>Update are some technical error. Please Try Again.");
                }

            });

        }
        function ProductUpdateSuccessMsg(successmsg2) {
            $("#btn_update").attr("disabled", "disabled");
            var result = successmsg2.d;

         
            if (result > 0) {
                $('html, body').animate({ scrollTop: 0 }, '0.2');
                $('#errorDiv').show();
                $('#errorDiv').removeClass().addClass('alert alert-success');
                $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Success , </strong>Commodity Updated Successfully.");
                getallstate(0);

            }

           else if (result ==-1)
            {
                $('html, body').animate({ scrollTop: 0 }, '0.2');
                $('#errorDiv').show();
                $('#errorDiv').removeClass().addClass('alert alert-error');
                $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Failed , </strong>Commodity Already Exist.");

            }
            else {
                $('html, body').animate({ scrollTop: 0 }, '0.2');
                $('#errorDiv').show();
                $('#errorDiv').removeClass().addClass('alert alert-error');
                $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Failed , </strong>Commodity Not Updated Successfully.");
            }
        }








        //        //____________________________ ChangeStatus ________________
        //        var UpdateStatusproductid = 0;
        //        function ChangeStatus(SID) {
        //     
        //            UpdateStatusproductid = SID;
        //        }
        //        function UpdateConfirmation() {
        //            var Product = {};
        //            Product.QueryType = "ChangeStatus";
        //            Product.comid = UpdateStatusproductid;
        //        
        //            $.ajax({
        //                type: "POST",
        //                url: "getSellerData.asmx/Insert_commodity",
        //                data: "{proParam:" + JSON.stringify(Product) + " }",
        //                contentType: "application/json; charset=utf-8",
        //                dataType: "json",
        //                success: ChangeStatusSuccessMsg,
        //                error: function (xhr, status, error) {
        //                    $('html, body').animate({ scrollTop: 0 }, '0.2');
        //                    $('#errorDiv').show();
        //                    $('#errorDiv').removeClass().addClass('alert alert-error');
        //                    $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Error , </strong>There are some technical error. Please Try Again.");
        //                }

        //            });
        //        }
        //        function ChangeStatusSuccessMsg(succRes) {
        //            var result = succRes.d;
        //            if (result > 0) {
        //                $('html, body').animate({ scrollTop: 0 }, '0.2');
        //                $('#errorDiv').show();
        //                $('#errorDiv').removeClass().addClass('alert alert-success');
        //                $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Success , </strong>Commodity status change successfully.");
        //               // getallstate(0);
        //            }
        //            else {
        //                $('html, body').animate({ scrollTop: 0 }, '0.2');
        //                $('#errorDiv').show();
        //                $('#errorDiv').removeClass().addClass('alert alert-error');
        //                $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Failed , </strong>Commodity status not changed.");
        //            }
        //        }








        //        // _________________________ Validate Form _____________

        function ValidateForm() {
       
            var errorText = "";
            var country = "";
            var state = "";


            var country = $("#sel1").val();
            var state = $("#sel2").val();
          



            if (country == 0) {
                errorText += '&nbsp;<strong>* </strong> Please Select State Name</br>';

            }
            if (state == 0) {
                errorText += '&nbsp;<strong>* </strong> Please select Commodity Name</br>';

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

        //                // ************  Duplicate Commodity Check

        //                function CheckusernameaAvailbilty(statename) {
        //                    var loginid = statename;
        //                    var countryID = $("ddlcountry").val();
        //                 
        //                    $.ajax({
        //                        type: "POST",
        //                        url: "getSellerData.asmx/StateCheck",
        //                        data: "{ username:'" + loginid + "' , countryID:'" + countryID + "' }",
        //                        contentType: "application/json; charset=utf-8",
        //                        dataType: "json",
        //                        success: Successfun,
        //                        error: function (xhr, status, error) {
        //                            alert(xhr);
        //                        }

        //                    });
        //                }
        //                function Successfun(Result) {

        //                    var jsonData = Result.d;
        //                   
        //                    switch (Result.d) {
        //                        case "true":
        //                            $('#div_border').removeClass().addClass("control-group success");
        //                            $('#span_id').removeClass("input-error tooltips input-warning tooltips").addClass("input-success tooltips");
        //                            $('#icon_id').removeClass("icon-warning-sign icon-exclamation-sign").addClass("icon-ok");
        //                            return false;
        //                            break;
        //                        case "false":
        //                            $('#div_border').removeClass().addClass("control-group error");
        //                            $('#span_id').removeClass("input-warning tooltips input-success tooltips").addClass("input-error tooltips");
        //                            $('#icon_id').removeClass("icon-warning-sign icon-ok").addClass("icon-exclamation-sign");
        //                            return false;
        //                            break;
        //                    }

        //              }






        //_____________________ Reset Button _______

        function Reset() {
            window.location = "ManageTaxRate.aspx";
        }
        //_______________________________________________ Print _________________________________________


        function callPrint() {
            w = window.open("printwelcome.htm?name=Tax Rate List", "", "location=0,status=1,scrollbars=1,width=1000,height=650");
            w.moveTo(0, 0);
        }

        //____________________ Enter only Numeric_______________________

        var specialKeys = new Array();
        specialKeys.push(8); //Backspace
        function IsNumeric(e) {
            var keyCode = e.which ? e.which : e.keyCode
            var ret = ((keyCode >= 48 && keyCode <= 57) || specialKeys.indexOf(keyCode) != -1);
            document.getElementById("span2").style.display = ret ? "none" : "inline";
            return ret;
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
                    <h3 class="page-title">
                        Manage Tax Rate <small>Manage Tax Rate</small>
                    </h3>
                    <ul class="breadcrumb">
                        <li><a href="Default.aspx"><i class="icon-home"></i></a><span class="divider">&nbsp;</span>
                        </li>
                        <li><a href="#">Tax Manager</a><span class="divider">&nbsp;</span></li>
                        <li><a href="ManageTaxRate.aspx">Manage Tax Rate</a><span class="divider-last">&nbsp;</span></li>
                        <li class="pull-right search-wrap">
                        </li>
                    </ul>
                    <!-- END PAGE TITLE & BREADCRUMB-->
                </div>
            </div>
            <!-- END PAGE HEADER-->
            <!--Enter Evoucher -->
            <div id="errorDiv">
            </div>
            <div id="errorT" runat="server">
            </div>
            <div class="row-fluid">
                <div class="span12">
                    <div class="widget">
                        <div class="widget-title">
                            <h4>
                                <i class="icon-edit"></i>Manage Tax Rate</h4>
                            <span class="tools"><a href="javascript:;" id="A1" class="icon-chevron-down"></a>
                            </span>
                        </div>
                        <div class="widget-body" id="ManageProductBox">
                            <div class="widget-body  form-horizontal" id="divv">
                                <div class=" span12">
                                    <div class="span6">
                                        <div class="control-group">
                                            <label class="control-label" style="width: 110px">
                                                State Name</label>
                                            <div class="controls" style="margin-left: 120px">
                                                <select data-placeholder="-- Select --" class="span11" tabindex="-1" id="sel1">
                                                </select>
                                                <i id="i1"></i>
                                                <!--Icon-->
                                               
                                            </div>
                                        </div>
                                    </div>
                                    <div class=" span6">
                                        <div class="control-group">
                                            <label class="control-label" style="width: 110px">
                                                Commodity Name</label>
                                            <div class="controls" style="margin-left: 120px">
                                                <select data-placeholder="-- Select --" class="span11" tabindex="-1" id="sel2" onchange="return Getcomoid();">
                                                </select>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                            </div>
                            <div id="uptax" class="widget-body  form-horizontal">
                                <div class=" span12">
                                    <div class="span6">
                                        <div class="control-group">
                                            <label class="control-label" style="width: 110px">
                                                Tax Head</label>
                                            <div class="controls" style="margin-left: 120px">
                                                <select data-placeholder="-- Select --" class="span11" tabindex="-1" id="Taxhead">
                                                </select>
                                                <i id="i2"></i>
                                                <!--Icon-->
                                                
                                            </div>
                                        </div>
                                    </div>
                                    <div class=" span6">
                                        <div class="control-group">
                                            <label class="control-label" style="width: 110px">
                                                Tax Rate</label>
                                            <div class="controls" style="margin-left: 120px">
                                                <input type="text" class="span11" id="taxra" onkeypress="return IsNumeric(event);" />%
                                                <span id="span2" class="input-warning "><i id="progressicon_Payamt"></i></span>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                            </div>
                            <div id="Div2" class="widget-body">
                                <center>
                                    <table class="table table-striped table-hover table-bordered" id="Table1" style="width: 500px">
                                        <thead>
                                            <tr style="background-color: #F0F0F0">
                                                <th>
                                                    Tax Head
                                                </th>
                                                <th style="width: 300px; height: 10px">
                                                    Rate(%)
                                                </th>
                                            </tr>
                                        </thead>
                                        <tbody id="Tbody1">
                                        </tbody>
                                    </table>
                                </center>
                            </div>
                            <div class="span12 center" align="center">
                                <button class="btn btn-success" type="button" id="btn_add" onclick="javascrip:Add_tax_rate();"
                                    tabindex="10">
                                    <i class=" icon-plus icon-white"></i>Add Tax Rate</button>
                                <button class="btn btn-info" type="button" id="btn_update" onclick="javascrip:updateProduct();"
                                    tabindex="10">
                                    <i class="icon-refresh icon-white"></i>Update</button>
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
                                <i class="icon-list-ol"></i>Tax Rate List
                            </h4>
                            <span class="tools"><a href="#" onclick="tableToExcel('example', 'Tax Rate' , 'Tax Rate LIST')"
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
                                            State
                                        </th>
                                        <th>
                                            Tax Rate (%)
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
                        Change Tax Rate  Status</h3>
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
    </div>
    <!-- END PAGE -->
    <!-- END FOOTER -->
    <!-- BEGIN JAVASCRIPTS -->
    <!-- Load javascripts at bottom, this will reduce page load time -->
    <!-- PAGE SPECIFIC JS ENDS -->
    <script type="text/javascript" src="../assets/data-tables/jquery.dataTables.js"></script>
    <script type="text/javascript" src="../assets/data-tables/DT_bootstrap.js"></script>
    <script type="text/javascript" src="../assets/uniform/jquery.uniform.min.js"></script>
    <script type="text/javascript" src="../assets/fancybox/source/jquery.fancybox.pack.js"></script>
    <script src="../js/scripts.js"></script>
    <!-- END JAVASCRIPTS -->
  
</asp:Content>
