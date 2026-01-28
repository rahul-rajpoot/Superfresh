<%@ Page Title="" Language="C#" MasterPageFile="~/BOA/adminDynamic.master" AutoEventWireup="true"
    CodeFile="ManageFNHProduct.aspx.cs" Inherits="BOA_ManageFNHProduct" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server">
    <link rel="stylesheet" type="text/css" href="../assets/uniform/css/uniform.default.css" />
    <script>

        // FNH Means that F-featured, N-New, H-Hot

        $(document).ready(function () {
            $('#errorDiv').hide();
            getCategory();
            FilterList();
        });

        function getCategory() {
            $.ajax({
                type: "POST",
                url: "getData.asmx/GetCategory_All",
                data: "{}",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: BuildCategoryDropDownList,
                error: function (xhr, status, error) {

                }

            });
        }
        function BuildCategoryDropDownList(result) {
            var JoinCtr = 0;
            var RechargeCtr = 0;
            var table = '<option  value="0" >  -Select Category-  </option>';
            var jsonData = result.d;
            for (var iCount = 0; iCount < jsonData.length; iCount++) {
                table += '<option value=' + jsonData[iCount].categoryid + '>' + jsonData[iCount].catname + '</option>';
            }
            $('#ddlsearchCategory').html(table);

        }

        function getProduct(categoryid) {
            var _Category = {};
            _Category.categoryid = categoryid;
            $.ajax({
                type: "POST",
                url: "getData.asmx/Getproductddl",
                data: "{category:" + JSON.stringify(_Category) + " }",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: BuildProductDropDownList,
                error: function (xhr, status, error) {

                }

            });
        }
        function BuildProductDropDownList(result) {
            var JoinCtr = 0;
            var RechargeCtr = 0;
            var table = '<option  value="0" >  -Select Product-  </option>';
            var jsonData = result.d;
            for (var iCount = 0; iCount < jsonData.length; iCount++) {
                table += '<option value=' + jsonData[iCount].pid + '>' + jsonData[iCount].pName + '</option>';
            }
            $('#ddlsearchProduct').html(table);

        }

        function FilterList() {

            $.ajax({
                type: "POST",
                url: "getData.asmx/GetFNHProductsList",
                data: "{}",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: BindFNHProductsList,
                error: function (xhr, status, error) {
                }
            });
        }
        function BindFNHProductsList(msg) {

            var table = '';
            var jsonData = msg.d;
            for (var iCount = 0; iCount < jsonData.length; iCount++) {
                var row = '<tr>';
                row += '<td>' + (iCount + 1) + '</td>';
                row += '<td>' + jsonData[iCount].ProductName + '</td>';
                if (parseInt(jsonData[iCount].FeturedProduct) > 0) {
                    row += '<td><input type="checkBox" name="check_listFP" id="check_listFP" onclick="check(this,1,' + jsonData[iCount].PID + ')" checked  value=' + jsonData[iCount].FeturedProduct + '></td>';
                }
                else {
                    row += '<td><input type="checkBox"  name="check_listFP" id="check_listFP" onclick="check(this,1,' + jsonData[iCount].PID + ')"  value=' + jsonData[iCount].FeturedProduct + '></td>';
                }

                if (parseInt(jsonData[iCount].hotproduct) > 0) {
                    row += '<td><input type="checkBox" name="check_listHP" id="check_listHP" onclick="check(this,2,' + jsonData[iCount].PID + ')" checked  value=' + jsonData[iCount].hotproduct + '></td>';
                }
                else {
                    row += '<td><input type="checkBox"  name="check_listHP" id="check_listHP" onclick="check(this,2,' + jsonData[iCount].PID + ')"  value=' + jsonData[iCount].hotproduct + '></td>';
                }

                if (parseInt(jsonData[iCount].newproduct) > 0) {
                    row += '<td><input type="checkBox" name="check_listNP" id="check_listNP" onclick="check(this,3,' + jsonData[iCount].PID + ')" checked  value=' + jsonData[iCount].newproduct + '></td>';
                }
                else {
                    row += '<td><input type="checkBox"  name="check_listNP" id="check_listNP" onclick="check(this,3,' + jsonData[iCount].PID + ')"  value=' + jsonData[iCount].newproduct + '></td>';
                }
                row += '</tr>';
                table += row;
            }
            $('#repMsg').html(table);
            $('#example').dataTable().val(table);
        }

        function check(checkbox, type, PID) {

            if (checkbox.checked) {
                alert("Are you sure. you want to show this on website.");
                var check = 1;
                $.ajax({
                    type: "POST",
                    url: "getData.asmx/UpdateFNHProductList",
                    data: "{type:'" + type + "',check:'" + check + "', PID:'" + PID + "'}",
                    contentType: "application/json; charset=utf-8",
                    dataType: "json",
                    success: UpdateCategroyList,
                    error: function (xhr, status, error) {
                    }
                });
            }
            else {
                alert("Are you sure. you want to hide this from website.");
                var check = 0;
                $.ajax({
                    type: "POST",
                    url: "getData.asmx/UpdateFNHProductList",
                    data: "{type:'" + type + "',check:'" + check + "', PID:'" + PID + "'}",
                    contentType: "application/json; charset=utf-8",
                    dataType: "json",
                    success: UpdateCategroyList,
                    error: function (xhr, status, error) {
                    }
                });
            }
        }

        function UpdateCategroyList(msg) {
            var jsonData = msg.d;

            if (jsonData > 0) {
                $('html, body').animate({ scrollTop: 0 }, '0.2');
                $('#errorDiv').show();
                $('#errorDiv').removeClass().addClass('alert alert-success');
                $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Success , </strong>Process done.");

            }
            else {
                $('html, body').animate({ scrollTop: 0 }, '0.2');
                $('#errorDiv').show();
                $('#errorDiv').removeClass().addClass('alert alert-error');
                $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Error , </strong>There are some technical error. Please Try Again.");
            }

        }

        function UpdateCategroydisplayList(msg) {
            var jsonData = msg.d;

            if (jsonData > 0) {
                $('html, body').animate({ scrollTop: 0 }, '0.2');
                $('#errorDiv').show();
                $('#errorDiv').removeClass().addClass('alert alert-success');
                $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Success , </strong>Process done.");

            }
            else {
                $('html, body').animate({ scrollTop: 0 }, '0.2');
                $('#errorDiv').show();
                $('#errorDiv').removeClass().addClass('alert alert-error');
                $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Error , </strong>There are some technical error. Please Try Again.");
            }

        }

        function CheckedAlll(chk) {
            for (i = 0; i < chk.length; i++)
                chk[i].checked = true;
        }
    </script>
    <script>
        function SearchSpacifyField() {
            var Catid = $('#ddlsearchCategory').val();
            var PID = $('#ddlsearchProduct').val();

            $.ajax({
                type: "POST",
                url: "getdata.asmx/getsearchedFNHList",
                data: "{catid:'" + Catid + "',pid:'" + PID + "'}",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: BindFNHProductsList,
                error: function (xhr, status, error) {
                }
            });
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
                    <!-- BEGIN THEME CUSTOMIZER-->
                    <!-- END THEME CUSTOMIZER-->
                    <h3 class="page-title">
                        Manage Product Group <small></small>
                    </h3>
                    <ul class="breadcrumb">
                        <li><a href="Default.aspx"><i class="icon-home"></i></a><span class="divider">&nbsp;</span></li>
                        <li><a href="#">Category Manager</a> <span class="divider">&nbsp;</span></li>
                        <li><a href="">Manage Product Group</a><span class="divider-last">&nbsp;</span></li>
                        <li class="pull-right search-wrap">
                            <form class="hidden-phone" action="MemberSearch.aspx" method="get">
                            <div class="search-input-area">
                                <input id="Quick_member_Serch" class="search-query" type="text" placeholder="Quick Member Search">
                                <i class="icon-search" id="btn_QuickMemberSearch"></i>
                            </div>
                            </form>
                        </li>
                    </ul>
                </div>
            </div>
            <!-- END PAGE HEADER-->
            <!-- BEGIN PAGE CONTENT-->
            <!-- BEGIN FORM-->
            <div class="form-horizontal">
                <div class="row-fluid">
                    <div class="span12">
                        <div class="widget">
                            <div class="widget-title">
                                <h4>
                                    <i class="icon-credit-card"></i>Filter Category</h4>
                                <span class="tools"><a href="javascript:;" class="icon-chevron-down"></a></span>
                            </div>
                            <div id="errorDiv" visible="false" class="alert alert-error">
                                <button data-dismiss="alert" class="close">
                                    ×</button>
                                <asp:Label ID="lblmsg" runat="server"></asp:Label>
                            </div>
                            <br clear="all">
                            <div class="widget-body" id="Div3">
                                <div class="widget-body  form-horizontal">
                                    <div class="span3">
                                        <div class="control-group">
                                            <label class="control-label" style="width: 70px">
                                                Category</label>
                                            <div style="width: 400px">
                                                <select class="span5" id="ddlsearchCategory" onchange="getProduct(this.value);" tabindex="1">
                                                </select>
                                            </div>
                                        </div>
                                    </div>
                                    <div class="span3">
                                        <div id="div5" class="control-group">
                                            <label class="control-label" style="width: 70px">
                                                Product</label>
                                            <div style="width: 400px">
                                                <select class="span5" id="ddlsearchProduct">
                                                </select>
                                            </div>
                                        </div>
                                    </div>
                                    <div class="span2 center" align="center">
                                        <button class="btn btn-success" type="button" id="Button1" onclick="javascript:SearchSpacifyField();"
                                            tabindex="10">
                                            <i class=" icon-search icon-white"></i>Search</button>
                                    </div>
                                    <div id="progressdiv" class="span6" style="text-align: center;">
                                    </div>
                                </div>
                                <br clear="all">
                                <p align="center" id="p1">
                                </p>
                                <p align="center">
                                </p>
                            </div>
                        </div>
                    </div>
                </div>
                <!-- END EVOUCHER DETAILS -->
            </div>
            <!-- END FORM-->
            <!-- EVOUCHER LIST  -->
            <div class="row-fluid" id="grid">
                <div class="span12">
                    <div class="widget">
                        <div class="widget-title">
                            <h4>
                                <i class="icon-list-ol"></i>Products List
                            </h4>
                            <span class="tools"><a href="javascript:;" class="icon-download-alt element" data-original-title="Download"
                                data-toggle="tooltip" data-placement="top"></a><a href="javascript:;" class="icon-print element"
                                    data-original-title="Print" onclick="callPrint();" data-toggle="tooltip" data-placement="top">
                                </a><a href="javascript:;" class="icon-chevron-down"></a></span>
                        </div>
                        <div class="widget-body" id="printT">
                            <form name="Activate" class="form-horizontal">
                            <table class="table table-bordered table-hover" id="example">
                                <thead>
                                    <tr style="background-color: #F0F0F0;">
                                        <th>
                                            #
                                        </th>
                                        <th style="width: 60%;">
                                            Product Name
                                        </th>
                                        <th style="width: 15%;">
                                            <label id="lblFP">
                                                Featured Product</label>
                                        </th>
                                        <th style="width: 10%;">
                                            <label id="lblHOt">
                                                HOT Product</label>
                                        </th>
                                        <th style="width: 10%;">
                                            <label id="lblNP">
                                                New Product
                                            </label>
                                        </th>
                                    </tr>
                                </thead>
                                <tbody id="repMsg">
                                </tbody>
                            </table>
                            </form>
                        </div>
                    </div>
                </div>
            </div>
            <!-- END EVOUCHER LIST -->
            <!-- END PAGE CONTENT-->
        </div>
        <!-- END PAGE CONTAINER-->
    </div>
     <script type="text/javascript" src="../assets/data-tables/jquery.dataTables.js"></script>
     <script type="text/javascript" src="../assets/data-tables/DT_bootstrap.js"></script>
     <script type="text/javascript" src="../assets/uniform/jquery.uniform.min.js"></script>
     <script type="text/javascript" src="../assets/fancybox/source/jquery.fancybox.pack.js"></script>
     <script src="../js/uplodify/jquery.uploadify.js" type="text/javascript"></script>
    <link rel="stylesheet" href="../assets/data-tables/DT_bootstrap.css" />
    <link href="../assets/fancybox/source/jquery.fancybox.css" rel="stylesheet">
    <script src="../assets/chosen-bootstrap/chosen/chosen.jquery.min.js" type="text/javascript"></script>
    <link rel="stylesheet" type="text/css" href="../assets/chosen-bootstrap/chosen/chosen.css" />
    <link rel="stylesheet" type="text/css" href="../assets/uniform/css/uniform.default.css" />
     <script src="../js/scripts.js"></script>
</asp:Content>
