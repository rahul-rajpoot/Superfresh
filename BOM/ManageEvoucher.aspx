<%@ Page Title="" Language="C#" MasterPageFile="~/BOA/adminDynamic.master" AutoEventWireup="true"
    CodeFile="ManageEvoucher.aspx.cs" Inherits="BOA_Manageproduct" %>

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
            $("#btn_update").hide();
            $("#btn_add").show();
            return false;
        }
        //________________________ Document Ready
        $(document).ready(function () {
            GetProduct('0');
            $("#btn_update").hide();
            $("#btn_add").show();
            $('#ManageProductBox').addClass('DisplayNone');
            $('#fileuploadDiv').addClass('DisplayNone');

        });
        //____________________________ Pcode Check ______________

        function statusPcodeResult(result) {
            var jsonResult = result.d;
            if (jsonResult <= 0) {
                pcodebool = true;
                $('#div_border_bcode').removeClass().addClass("control-group success");
                $('#span_id_bcode').removeClass().addClass("input-success tooltips");
                $('#icon_id_bcode').removeClass().addClass("icon-ok");
                return true;
            }
            else {
                $('#div_border_bcode').removeClass().addClass("control-group error");
                $('#span_id_bcode').removeClass().addClass("input-error tooltips");
                $('#icon_id_bcode').removeClass().addClass("icon-exclamation-sign");
                return false;
            }
        }
        //______________________Bind Grid____________
        function GetProduct(productid) {
            var _ProductParam = 0;
            //      _ProductParam.Productid = '0';
            $.ajax({
                type: "POST",
                url: "getData.asmx/GetLotDetails",
                data: "{lotid:'" + _ProductParam + "'}",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: BindProductList,
                error: function (xhr, status, error) {
                    $('html, body').animate({ scrollTop: 0 }, '0.2');
                    $('#errorDiv').show();
                    $('#errorDiv').removeClass().addClass('alert alert-error');
                    $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Error , </strong>There are some technical error. Please Try Again.");
                }
            });
        }
        function BindProductList(result) {
            var table = '';
            var jsonData = result.d;
            for (var iCount = 0; iCount < jsonData.length; iCount++) {
                var row = '<tr>';
                row += '<td>' + (iCount + 1) + '</td>';
                row += '<td>' + jsonData[iCount].lotno + '</td>';
                row += '<td>' + jsonData[iCount].catalogname + '</td>';
                row += '<td class="hidden-phone">' + jsonData[iCount].category + '</td>';
                row += '<td class="hidden-phone"><a href="ListEvoucher.aspx?id=' + jsonData[iCount].lid + '">' + jsonData[iCount].noofrecord + '</td>';
                row += '<td>' + jsonData[iCount].lotconfirmdate + '</td>';
                row += '<td class="hidden-phone"> <span class="label label-' + jsonData[iCount].Activeclass + '">' + jsonData[iCount].active + '</span></td>';
                row += '<td><a href="#myModal2" data-toggle="modal" onclick="return ChangeStatus(' + jsonData[iCount].lid + ');" style="text-decoration:none;"><i class="' + jsonData[iCount].Icon + '"></i><span class="hidden-phone"> ' + jsonData[iCount].changestatus + '</span> </a></td>';
                row += '</tr>';
                table += row;
            }
            $('#RepMsg').html(table);
            $('#example').dataTable().val(table);
        }
        //____________________________ ChangeStatus ________________
        var UpdateStatusproductid = 0;
        function ChangeStatus(productid) {
            UpdateStatusproductid = productid;
        }
        function UpdateConfirmation() {
            var Product = {};
            Product.QueryType = "ChangeStatus";
            Product.cid = UpdateStatusproductid;
            $.ajax({
                type: "POST",
                url: "getData.asmx/ManageCatgory",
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
                $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Success , </strong>Lot status change successfully.");
                GetProduct(0);
            }
            else {
                $('html, body').animate({ scrollTop: 0 }, '0.2');
                $('#errorDiv').show();
                $('#errorDiv').removeClass().addClass('alert alert-error');
                $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Failed , </strong>Lot status not changed.");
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
            window.location = "CategoryManage.aspx";
        }
        //_______________________________________________ Print _________________________________________


        function callPrint() {
            w = window.open("printwelcome.htm?name=Product Category List", "", "location=0,status=1,scrollbars=1,width=1000,height=650");
            w.moveTo(0, 0);
        }

        function btn_update_onclick() {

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
                        Manage Evoucher <small>Manage your Evoucher</small>
                    </h3>
                    <ul class="breadcrumb">
                        <li><a href="Default.aspx"><i class="icon-home"></i></a><span class="divider">&nbsp;</span>
                        </li>
                        <li><a href="#">Evoucher Manager</a><span class="divider">&nbsp;</span></li>
                        <li><a href="CategoryManage.aspx">Manage Evoucher</a><span class="divider-last">&nbsp;</span></li>
                        <li class="pull-right search-wrap">
                            <form class="hidden-phone" action="MemberSearch.aspx" method="get">
                            <div class="search-input-area">
                                <input id="Quick_member_Serch" class="search-query" type="text" placeholder="Quick Member Search">
                                <i class="icon-search" id="btn_QuickMemberSearch"></i>
                            </div>
                            </form>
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
                                <i class="icon-edit"></i>Manage Evoucher</h4>
                            <span class="tools"><a href="javascript:;" id="A1" class="icon-chevron-down"></a>
                            </span>
                        </div>
                        <div class="widget-body" id="ManageProductBox" runat="server" visible="false">
                            <div class="widget-body  form-horizontal">
                                <div class="span6">
                                    <div id="div1" class="control-group">
                                        <label class="control-label">
                                            Company Name</label>
                                        <div class="controls input-icon">
                                            <i id="i6">
                                                <asp:DropDownList ID="ddlcatalog" AutoPostBack="true" runat="server" OnSelectedIndexChanged="ddlcatalog_SelectedIndexChanged">
                                                </asp:DropDownList>
                                            </i>
                                        </div>
                                    </div>
                                    <div id="div2" class="control-group">
                                        <label class="control-label">
                                            Company Profit (%)</label>
                                        <div class="controls input-icon">
                                            <asp:TextBox ID="txtprofit" CssClass="span8" Enabled="false" runat="server"></asp:TextBox>
                                            <span id="span1" data-original-title="Enter Valid Product Code" class="tooltips"><i
                                                id="i1"></i></span>
                                        </div>
                                    </div>
                                    <div id="div3" class="control-group">
                                        <label class="control-label">
                                            ME (%)</label>
                                        <div class="controls input-icon">
                                            <asp:TextBox ID="txtme" CssClass="span8" Enabled="false" runat="server"></asp:TextBox>
                                        </div>
                                    </div>
                                </div>
                                <div class="span6">
                                    <div id="div_border_bcode" class="control-group">
                                        <label class="control-label">
                                            Category
                                        </label>
                                        <div class="controls input-icon">
                                            <asp:DropDownList ID="ddlcategory" runat="server" AutoPostBack="true" OnSelectedIndexChanged="ddlcategory_SelectedIndexChanged">
                                            </asp:DropDownList>
                                        </div>
                                    </div>
                                    <div id="div4" class="control-group">
                                        <label class="control-label">
                                            Discount (%)</label>
                                        <div class="controls input-icon">
                                            <asp:TextBox ID="txtdiscount" CssClass="span8" Enabled="false" runat="server"></asp:TextBox>
                                        </div>
                                    </div>
                                    <div id="div5" class="control-group">
                                        <label class="control-label">
                                            Import Excel</label>
                                        <div class="controls input-icon">
                                            <span id="span18" class="tooltips"><i id="i16">
                                                <asp:FileUpload ID="FileUpload3" runat="server" />
                                            </i></span>
                                        </div>
                                    </div>
                                </div>
                                <div class="span12 center" align="center">
                                    <button id="ImageButton1" type="button" class="btn btn-primary" runat="server" onserverclick="btnadd_Click">
                                        <i class="icon-ok icon-white"></i>Submit</button>
                                    <%-- <button class="btn btn-success" type="button" id="btn_add" tabindex="10">
                                        <i ></i>Add Evoucher</button>--%>
                                    <button class="btn btn-info" type="button" id="btn_update" tabindex="10" onclick="return btn_update_onclick()">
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
                                    <i class="icon-list-ol"></i>List
                                </h4>
                                <span class="tools"><a href="javascript:;" class="icon-download-alt element" data-original-title="Download"
                                    data-toggle="tooltip" data-placement="top"></a><a href="javascript:;" class="icon-print element"
                                        data-original-title="Print" onclick="callPrint();" data-toggle="tooltip" data-placement="top">
                                    </a><a href="javascript:;" class="icon-chevron-down"></a>
                                    <!--<a href="javascript:;" class="icon-remove"></a>-->
                                </span>
                            </div>
                            <div class="widget-body" id="printT">
                                <div class="clearfix">
                                    <div class="btn-group">
                                        <asp:Button ID="Button3" runat="server" Text="Add New" class="btn green" OnClick="Button3_Click" />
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
                                                Lot No.
                                            </th>
                                            <th>
                                                Company Name
                                            </th>
                                            <th>
                                                Catgory Name
                                            </th>
                                            <th>
                                                No. Of Records
                                            </th>
                                            <th class="hidden-phone">
                                                Date
                                            </th>
                                            <th>
                                                Status
                                            </th>
                                            <th class="hidden-phone">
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
                <div id="myModal2" class="modal hide fade" tabindex="-1" role="dialog" aria-labelledby="myModalLabel2"
                    aria-hidden="true">
                    <div class="modal-header">
                        <button type="button" class="close" data-dismiss="modal" aria-hidden="true">
                            ×</button>
                        <h3 id="myModalLabel2">
                            Change Product Status</h3>
                    </div>
                    <div class="modal-body">
                        <p>
                            Are you sure you want to change the status.</p>
                    </div>
                    <div class="modal-footer">
                        <button data-dismiss="modal" class="btn btn-primary" onclick="UpdateConfirmation();">
                            OK</button>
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
    </div>
</asp:Content>
