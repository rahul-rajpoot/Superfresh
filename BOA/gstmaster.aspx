<%@ Page Title="" Language="C#" MasterPageFile="~/BOA/adminDynamic.master" AutoEventWireup="true"
    CodeFile="gstmaster.aspx.cs" Inherits="BOA_gstmaster" %>

<%-- CodeFile="Combomaster.aspx.cs" Inherits="BOA_ManageState"  %>--%>

<%@ Register Assembly="Moxiecode.TinyMCE" Namespace="Moxiecode.TinyMCE.Web" TagPrefix="tinymce" %>
<%@ Register TagPrefix="cc" Namespace="Winthusiasm.HtmlEditor" Assembly="Winthusiasm.HtmlEditor" %>
<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="cc1" %>
<%@ Register Assembly="System.Web, Version=4.0.0.0, Culture=neutral, PublicKeyToken=b03f5f7f11d50a3a"
    Namespace="System.Web.UI" TagPrefix="cc2" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server">

    <script src="../js/uplodify/jquery.uploadify.js" type="text/javascript"></script>
    <link rel="stylesheet" href="../assets/data-tables/DT_bootstrap.css" />
    <link href="../assets/fancybox/source/jquery.fancybox.css" rel="stylesheet" />
    <script src="../assets/chosen-bootstrap/chosen/chosen.jquery.min.js" type="text/javascript"></script>
    <link rel="stylesheet" type="text/css" href="../assets/chosen-bootstrap/chosen/chosen.css" />
    <link rel="stylesheet" type="text/css" href="../assets/uniform/css/uniform.default.css" />
    <link href="http://ajax.googleapis.com/ajax/libs/jqueryui/1.8.1/themes/base/jquery-ui.css"
        rel="stylesheet" type="text/css" />
    <%-- <script type="text/javascript" src="http://ajax.googleapis.com/ajax/libs/jquery/1.4.2/jquery.min.js"></script>  --%>
    <script type="text/javascript" src="http://ajax.googleapis.com/ajax/libs/jqueryui/1.8.1/jquery-ui.min.js"></script>
  

    <script type="text/javascript">

        $(document).ready(function () {

            getallstate(0);
            $('#progressdiv').html('<img src="../img/progress_loading.GIF" />');
            setTimeout(function () {
                getallstate(0);
            }, 10);
        });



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
                row += '<td>' + jsonData[iCount].comid + ' </td>';
                row += '<td>' + jsonData[iCount].comname + ' </td>';
                row += '<td>' + jsonData[iCount].slabrate + '</td>';
                row += '<td>' + jsonData[iCount].CGST + '</td>';
             
         
                row += '<td> <span class="label label-' + jsonData[iCount].Activeclass + '">' + jsonData[iCount].comactive + '</span></td>';

                table += row;

            }

            $('#RepMsg').html(table);
        
            $('#example').dataTable().val(table);
            $('#progressdiv').html("");
        }
        function callPrint() {
            w = window.open("printwelcome.htm?name=State List", "", "location=0,status=1,scrollbars=1,width=1000,height=650");
            w.moveTo(0, 0);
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
                    <h3 class="page-title">GST Master<small>Manage Commodity</small>
                    </h3>
                    <ul class="breadcrumb">
                        <li><a href="Default.aspx"><i class="icon-home"></i></a><span class="divider">&nbsp;</span>
                        </li>
                        <li><a href="#">Tax Manager</a><span class="divider">&nbsp;</span></li>
                        <li><a href="Commoditymaster.aspx">GST Master</a><span class="divider-last">&nbsp;</span>
                        </li>
                        <li class="pull-right search-wrap"></li>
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



<%--            <div class="row-fluid">
                <div class="span12">
                    <div class="widget">
                        <div class="widget-title">
                            <h4>
                                <i class="icon-edit"></i>Manage Commodity</h4>
                            <span class="tools"><a href="javascript:;" id="A1" class="icon-chevron-down"></a>
                            </span>
                        </div>

                    </div>
                </div>--%>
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
                                <span class="tools"><a href="javascript:;" class="icon-download-alt element" data-original-title="Download"
                                    data-toggle="tooltip" data-placement="top"></a><a href="javascript:;" class="icon-print element"
                                        data-original-title="Print" onclick="callPrint();" data-toggle="tooltip" data-placement="top">
                                    </a><a href="javascript:;" class="icon-chevron-down"></a>
                                    <!--<a href="javascript:;" class="icon-remove"></a>-->
                                </span>
                            </div>
                            <div class="widget-body" id="printT">
                                

                                 <div id="progressdiv" class="span12">
                                </div> 

                                <table class="table table-striped table-hover table-bordered" id="example">
                                    <thead>
                                        <tr style="background-color: #F0F0F0">
                                            <th>#
                                            </th>
                                            <th>HSN Code No 
                                            </th>
                                            <th>HSN Code
                                            </th>
                                            <th>Commodity Name
                                            </th>
                                            <th>GST Rate
                                            </th>
                                            <th>Status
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
    </span></span></span>

</asp:Content>

