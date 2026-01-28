<%@ Page Title="" Language="C#" MasterPageFile="~/BOA/adminDynamic.master" AutoEventWireup="true"
    CodeFile="KitProduct.aspx.cs" Inherits="BOA_KitProduct" %>

<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="ajax" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server">
    <link href="../assets/fancybox/source/jquery.fancybox.css" rel="stylesheet" />
    <link rel="stylesheet" type="text/css" href="../assets/gritter/css/jquery.gritter.css" />
    <link rel="stylesheet" type="text/css" href="../assets/uniform/css/uniform.default.css" />
    <link rel="stylesheet" type="text/css" href="../assets/chosen-bootstrap/chosen/chosen.css" />
    <link rel="stylesheet" type="text/css" href="../assets/bootstrap-datepicker/css/datepicker.css" />
    <link rel="stylesheet" href="../assets/data-tables/DT_bootstrap.css" />
    <script type="text/javascript" src="../assets/bootstrap-datepicker/js/bootstrap-datepicker.js"></script>
    <script type="text/javascript" src="../assets/bootstrap-daterangepicker/date.js"></script>
    <script type="text/javascript" src="../assets/bootstrap-daterangepicker/daterangepicker.js"></script>
    <script type="text/javascript" src="../assets/bootstrap-timepicker/js/bootstrap-timepicker.js"></script>
    <script type="text/javascript">
        $(document).ready(function () {
            var kid = GetParameterValues('kid');
            getkitcode(kid);
            function GetParameterValues(param) {
                var url = window.location.href.slice(window.location.href.indexOf('?') + 1).split('&');
                for (var i = 0; i < url.length; i++) {
                    var urlparam = url[i].split('=');
                    if (urlparam[0] == param) {
                        return urlparam[1];
                    }
                }
            }
        });
        function getkitcode(kid) {
            $.ajax({
                type: "POST",
                url: "getdata.asmx/getkitcode",
                data: "{kid:'" + kid + "'}",
                contentType: "application/json; Charset=utf-8",
                dataType: "json",
                success: BuildTablekit,
                error: function (xhr, status, error) {

                }
            });
        }
        function BuildTablekit(msg) {
          
            var jsondata = msg.d;
         
            $("#<%=kitcode.ClientID %>").val(msg.d);
        }
        //Fill Category

        function getcategory() {
            
                var j = ($('#<%=ddlcatalog.ClientID%>').val());

                $.ajax({
                    type: "POST",
                    url: "getData.asmx/getcategoryddl",
                    data: "{id:'" + j + "'}",
                    contentType: "application/json; charset=utf-8",
                    dataType: "json",
                    success: BuildTable,
                    error: function (xhr, status, error) {
                    }

                });
        }
        function BuildTable(msg) {
            var JoinCtr = 0;
            var RechargeCtr = 0;
            var table = '<option  value="0" >--Select Category--</option>';
            var jsonData = msg.d;
            for (var iCount = 0; iCount < jsonData.length; iCount++) {
                alert("Hello");
                table += '<option value=' + jsonData[iCount].categoryid + '>' + jsonData[iCount].categoryname + '</option>';
            }
            $('#sel1').html(table);
        }


        //bind subcategory
        function getsubcategory() {

//            var j = ($('#<%=sel1.ClientID%>').val());

            $.ajax({
                type: "POST",
                url: "getData.asmx/getsubcategoryddl",
                data: "{id:'" + 36 + "'}",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: BuildTablesubcat,
                error: function (xhr, status, error) {
                }

            });
        }
        function BuildTablesubcat(msg) {
            var JoinCtr = 0;
            var RechargeCtr = 0;
            var table = '<option  value="0" >--Select Subcategory Category--</option>';
            var jsonData = msg.d;
            for (var iCount = 0; iCount < jsonData.length; iCount++) {

                table += '<option value=' + jsonData[iCount].categoryid + '>' + jsonData[iCount].categoryname + '</option>';
            }
            $('#sel1').html(table);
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
                        Add Kit Product <small></small>
                    </h3>
                    <ul class="breadcrumb">
                        <li><a href="Default.aspx"><i class="icon-home"></i></a><span class="divider">&nbsp;</span></li>
                        <li><a href="#">Master</a> <span class="divider">&nbsp;</span></li>
                        <li><a href="ManageKit.aspx">Manage Kit</a><span class="divider-last">&nbsp;</span></li>
                        <li><a href="#">Add Kit Product</a><span class="divider-last">&nbsp;</span></li>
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
            <!-- Manage Kit -->
            <div class="row-fluid">
                <div class="span12">
                    <div class="widget">
                        <div class="widget-title">
                            <h4>
                                <i class="icon-user"></i>Add Kit Product</h4>
                            <span class="tools"><a href="javascript:;" class="icon-chevron-down"></a></span>
                        </div>
                        <div id="errorDiv">
                        </div>
                        <div id="errorT" runat="server">
                        </div>
                        <div class="widget-body">
                            <div action="#" class="form-horizontal">
                                <div class="span6">
                                    <div id="divkitcode" class="control-group">
                                        <!--Border Color-->
                                        <label class="control-label">
                                            Kit Code</label>
                                        <div class="controls">
                                            <!--Icon put within Textbox-->
                                            <input type="text" class="span9" runat="server" id="kitcode" disabled="disabled" />
                                            <span id="spankitcode">
                                                <!--Tooltip-->
                                                <i id="ikitcode"></i>
                                                <!--Icon-->
                                            </span>
                                        </div>
                                    </div>
                                    <div id="divCatalog" class="control-group">
                                        <!--Border Color-->
                                        <label class="control-label">
                                            Catalog</label>
                                        <div class="controls">
                                            <!--Icon put within Textbox-->
                                            <asp:DropDownList ID="ddlcatalog" runat="server" CssClass="span9 tooltips" data-placement="right"
                                                data-original-title="Select Catalog"  onchange="return getcategory();">
                                            </asp:DropDownList>
                                            <ajax:CascadingDropDown ID="CascadingDropDown4" runat="server" TargetControlID="ddlcatalog"
                                                PromptText="  Select Catalog  " Category="Catalog" LoadingText="Loading Catalog...."
                                                EmptyText="Not Found" ServiceMethod="ddlCatalogServices">
                                            </ajax:CascadingDropDown>
                                        </div>
                                    </div>
                                    <div id="divCategory" class="control-group">
                                        <!--Border Color-->
                                        <label class="control-label">
                                            Select Category</label>
                                        <div class="controls">
                                            <!--Icon put within Textbox-->
                                                <select data-placeholder="-- Select Category --" class="span9" tabindex="-1" id="sel1" runat="server"  onchange="return getsubcategory();" >
                                                 </select>
                                          <%--  <asp:DropDownList ID="ddlcategory" runat="server" CssClass="span4 tooltips" data-placement="right"
                                                data-original-title="Select Category" Width="312px">
                                            </asp:DropDownList>--%>
                                        </div>
                                    </div>
                                    <div id="divsubcategory" class="control-group">
                                        <!--Border Color-->
                                        <label class="control-label">
                                            Select Sub Category</label>
                                        <div class="controls">
                                            <!--Icon put within Textbox-->
                                               <select data-placeholder="-- Select Sub Category --" class="span9" runat="server" tabindex="2" id="ddlsubcategory" onchange="return getsubcategory();">
                                        </select>
                                            
                                        </div>
                                    </div>
                                    <div id="divprodcode" class="control-group">
                                        <!--Border Color-->
                                        <label class="control-label">
                                            Select Product Code</label>
                                        <div class="controls">
                                            <!--Icon put within Textbox-->
                                            <asp:DropDownList ID="ddlproductcode" runat="server" CssClass="span9 tooltips" data-placement="right"
                                                data-original-title="Select Product Code" >
                                            </asp:DropDownList>
                                        </div>
                                    </div>
                                </div>
                                <div class="span6">
                                    <div id="divprodname" class="control-group">
                                        <!--Border Color-->
                                        <label class="control-label">
                                            Enter Product Name</label>
                                        <div class="controls">
                                            <!--Icon put within Textbox-->
                                            <asp:TextBox ID="txtpname" onkeyup="RepasswordP();" CssClass="span8 tooltips" runat="server"
                                                data-placement="right" data-original-title=" Enter Product Name"></asp:TextBox>
                                            <span id="spanprodname" data-original-title="Enter Product Name">
                                                <!--Tooltip-->
                                                <i id="iprodname"></i>
                                                <!--Icon-->
                                            </span>
                                        </div>
                                    </div>
                                    <div id="div1" class="control-group">
                                        <!--Border Color-->
                                        <label class="control-label">
                                            Enter Product Size</label>
                                        <div class="controls">
                                            <!--Icon put within Textbox-->
                                            <asp:TextBox ID="txtpsize" onkeyup="RepasswordP();" CssClass="span8 tooltips" runat="server"
                                                data-placement="right" data-original-title=" Enter Product Size"></asp:TextBox>
                                            <span id="span1" data-original-title="Enter Product Size">
                                                <!--Tooltip-->
                                                <i id="i1"></i>
                                                <!--Icon-->
                                            </span>
                                        </div>
                                    </div>
                                    <div id="div2" class="control-group">
                                        <!--Border Color-->
                                        <label class="control-label">
                                            Enter Product Color</label>
                                        <div class="controls">
                                            <!--Icon put within Textbox-->
                                            <asp:TextBox ID="txtprodcolor" onkeyup="RepasswordP();" CssClass="span8 tooltips"
                                                runat="server" data-placement="right" data-original-title=" Enter Product Color"></asp:TextBox>
                                            <span id="span2" data-original-title="Enter Product Color">
                                                <!--Tooltip-->
                                                <i id="i2"></i>
                                                <!--Icon-->
                                            </span>
                                        </div>
                                    </div>
                                    <div id="div3" class="control-group">
                                        <!--Border Color-->
                                        <label class="control-label">
                                            Enter Product Quantity</label>
                                        <div class="controls">
                                            <!--Icon put within Textbox-->
                                            <asp:TextBox ID="txtprodquantity" CssClass="span8 tooltips" runat="server" data-placement="right"
                                                data-original-title=" Enter Product Quantity"></asp:TextBox>
                                            <span id="span3" data-original-title="Enter Product Quantity">
                                                <!--Tooltip-->
                                                <i id="i3"></i>
                                                <!--Icon-->
                                            </span>
                                        </div>
                                    </div>
                                    <div id="div4" class="control-group">
                                        <!--Border Color-->
                                        <label class="control-label">
                                            Active</label>
                                        <div class="controls">
                                            <!--Icon put within Textbox-->
                                            <asp:CheckBox ID="chkactive" runat="server" Checked="true" />
                                            <span id="span4" data-original-title="Activate Now">
                                                <!--Tooltip-->
                                                <i id="i4"></i>
                                                <!--Icon-->
                                            </span>
                                        </div>
                                    </div>
                                </div>
                                <br clear="all">
                                <br clear="all">
                                <p align="center">
                                    <button class="btn btn-success" type="button" id="btSubmit" runat="server">
                                        <i class="icon-ok icon-white"></i>Submit</button>
                                    <button class="btn btn-danger" runat="server" id="btCancel">
                                        <i class="icon-ban-circle icon-white"></i>Cancel</button>
                                </p>
                            </div>
                        </div>
                    </div>
                    <!-- END SAMPLE FORM widget-->
                </div>
            </div>
            <!-- Manage Kit -->
            <!-- END PAGE CONTENT-->
        </div>
        <!-- END PAGE CONTAINER-->
        <asp:HiddenField ID="hfKitCode" runat="server" />
    </div>
    </div>
</asp:Content>
