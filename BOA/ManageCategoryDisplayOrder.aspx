<%@ Page Title="" Language="C#" MasterPageFile="~/BOA/AdminMaster.master" AutoEventWireup="true"
    CodeFile="ManageCategoryDisplayOrder.aspx.cs" Inherits="BOA_ManageCategoryDisplayOrder" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server">
   <%-- <link rel="stylesheet" type="text/css" href="../assets/uniform/css/uniform.default.css" />--%>
    <script>
        var type = 1;
        jQuery(document).ready(function () {
            $('#errorDiv').hide();
            $("#<%= Radio_Home.ClientID%>").attr("checked", "checked");
            document.getElementById('lblname').innerHTML = "OnHome";
            FilterList();
        });

        function OnHOME() {
            $('#errorDiv').hide();
            var OnHome = $("#<%= Radio_Home.ClientID%>").val();
            document.getElementById('lblname').innerHTML = "OnHome";
            type = OnHome;
            $.ajax({
                type: "POST",
                url: "getData.asmx/ManageCategoryDisplayOrder",
                data: "{type:'" + type + "'}",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: BindCategroyList,
                error: function (xhr, status, error) {
                }
            });
        }
        function OnMenu() {
            $('#errorDiv').hide();
            var OnMenu = $("#<%= Radio_Menu.ClientID%>").val();
            document.getElementById('lblname').innerHTML = "OnMenu";
            type = OnMenu;
            $.ajax({
                type: "POST",
                url: "getData.asmx/ManageCategoryDisplayOrder",
                data: "{type:'" + type + "'}",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: BindCategroyList,
                error: function (xhr, status, error) {
                }
            });
        }
        function FilterList() {

            $.ajax({
                type: "POST",
                url: "getData.asmx/ManageCategoryDisplayOrder",
                data: "{type:'" + type + "'}",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: BindCategroyList,
                error: function (xhr, status, error) {
                }
            });
        }
        function BindCategroyList(msg) {

            var table = '';
            var jsonData = msg.d;
            var DisabledText = ''
            for (var iCount = 0; iCount < jsonData.length; iCount++) {
                DisabledText = parseFloat(jsonData[iCount].ReleaseAmt) <= 0 ? "" : "";
                var row = '<tr>';
                row += '<td>' + (iCount + 1) + '</td>';
                row += '<td>' + jsonData[iCount].categoryname + '</td>';
                if (parseInt(jsonData[iCount].onhome) > 0) {
                    row += '<td style="display:none;"><input type="checkBox" name="check_list" id="check_list" onclick="checkAddress(this,' + jsonData[iCount].categoryID + ')" checked  value=' + jsonData[iCount].categoryID + '></td>';
                }
                else {
                    row += '<td style="display:none;"><input type="checkBox"  name="check_list" onclick="checkAddress(this,' + jsonData[iCount].categoryID + ')"  value=' + jsonData[iCount].categoryID + '></td>';
                }
                row += '<td class="hidden-phone" style="width:25%;"><input type="text" id="displayorder' + jsonData[iCount].categoryID + '" onchange="ChageTextBox(' + jsonData[iCount].categoryID + ')" class="span4" ' + DisabledText + 'name="Amount" value=' + jsonData[iCount].DisplayOrder + '></td>';
                row += '</tr>';
                table += row;
            }
            $('#repMsg').html(table);
            $('#example').dataTable().val(table);
        }
        function ChageTextBox(CatID) {
            var displayorder = $('#displayorder' + CatID + '').val();
             if (type == "1") {
                 if (displayorder > 9) {                  
                    $('html, body').animate({ scrollTop: 0 }, '0.2');
                    $('#errorDiv').show();
                    $('#errorDiv').removeClass().addClass('alert alert-info');
                    $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Warning , </strong>When you select OnHome Then you can not enter more than 9.");
                    return;
                }
                else {
                    $('html, body').animate({ scrollTop: 0 }, '0.2');
                    $('#errorDiv').hide();
                }
            }
            if (type == "2") {
                if (displayorder > 10) {
                    $('html, body').animate({ scrollTop: 0 }, '0.2');
                    $('#errorDiv').show();
                    $('#errorDiv').removeClass().addClass('alert alert-info');
                    $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Warning , </strong>When you select OnMenu Then you can not enter more than 10.");
                    return;
                }
                else {
                    $('html, body').animate({ scrollTop: 0 }, '0.2');
                    $('#errorDiv').hide();
                }
            }
           
            $.ajax({
                type: "POST",
                url: "getData.asmx/UpdateCategorydisplayorder",
                data: "{type:'" + type + "',displayorder:'" + displayorder + "', catID:'" + CatID + "'}",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: UpdateCategroydisplayList,
                error: function (xhr, status, error) {
                }
            });
        }
        function checkAddress(checkbox, CatID) {

            if (checkbox.checked) {
                alert("Are you sure. you want to show this on website.");
                var check = 1;
                $.ajax({
                    type: "POST",
                    url: "getData.asmx/UpdateCategory",
                    data: "{type:'" + type + "',check:'" + check + "', catID:'" + CatID + "'}",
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
                    url: "getData.asmx/UpdateCategory",
                    data: "{type:'" + type + "',check:'" + check + "', catID:'" + CatID + "'}",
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
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">
    <!-- BEGIN PAGE -->
    <div class="main-content">
        <!-- BEGIN PAGE CONTAINER-->
        <div class="container-fluid">
            <!-- BEGIN PAGE HEADER-->
            <div class="row-fluid">
                <div class="span12">
                    <!-- BEGIN THEME CUSTOMIZER-->
                    <!-- END THEME CUSTOMIZER-->
                    <h3 class="page-title">
                        Manage Category Display Order <small></small>
                    </h3>
                    <ul class="breadcrumb">
                        <li><a href="Default.aspx"><i class="icon-home"></i></a><span class="divider">&nbsp;</span></li>
                        <li><a href="#">Category Manager</a> <span class="divider">&nbsp;</span></li>
                        <li><a href="">Manage Category Display Order</a><span class="divider-last">&nbsp;</span></li>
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
                            <div class="widget-body">
                                <div>
                                    <div class="control-group">
                                        <div class="span6">
                                            <label class="control-label">
                                                Please Choose :</label>
                                            <div class="controls">
                                                <label class="radio">
                                                    <div class="radio" id="Div1">
                                                        <span class="checked">
                                                            <input onclick="OnHOME();" runat="server" id="Radio_Home" type="radio" name="optionsRadios1"
                                                                value="1" checked="" /></span></div>
                                                    On Home
                                                </label>
                                                <label class="radio">
                                                    <div class="radio" id="Div2">
                                                        <span class="checked">
                                                            <input onclick="OnMenu();" runat="server" id="Radio_Menu" type="radio" name="optionsRadios1"
                                                                value="2" /></span></div>
                                                    On Menu
                                                </label>
                                            </div>
                                        </div>
                                        <div class="span6">
                                            <div>
                                                <div>
                                                    <button type="button" id="btnlist" onclick="return FilterList();" class="btn btn-success">
                                                        <i class="icon-list"></i>Search</button>
                                                </div>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                                <div class="clearfix">
                                </div>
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
                                <i class="icon-list-ol"></i>Category List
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
                                    <tr style="background-color: #F0F0F0; ">
                                        <th>
                                            #
                                        </th>
                                        <th style="width: 80%;">
                                            Category Name
                                        </th>
                                        <th style="width: 5%; display:none;">
                                           <label id="lbl1"></label>
                                        </th>
                                        <th style="width: 25%;">
                                           <label id="lblname"> </label>  Priority
                                           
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
<%--    <script type="text/javascript" src="../assets/chosen-bootstrap/chosen/chosen.jquery.min.js"></script>
    <script type="text/javascript" src="../assets/uniform/jquery.uniform.min.js"></script>
    <script type="text/javascript" src="../assets/bootstrap-datepicker/js/bootstrap-datepicker.js"></script>
    <script type="text/javascript" src="../assets/bootstrap-daterangepicker/date.js"></script>
    <script type="text/javascript" src="../assets/bootstrap-daterangepicker/daterangepicker.js"></script>
    <script src="../js/scripts.js"></script>--%>
</asp:Content>
