<%@ Page Title="" Language="C#" MasterPageFile="~/BOM/CustomerMaster.master" AutoEventWireup="true" CodeFile="trPassword.aspx.cs" Inherits="BOM_trPassword" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
        <link rel="stylesheet" type="text/css" href="../assets/gritter/css/jquery.gritter.css" />
    <link rel="stylesheet" type="text/css" href="../assets/uniform/css/uniform.default.css" />
    <link rel="stylesheet" type="text/css" href="../assets/chosen-bootstrap/chosen/chosen.css" />
    <link rel="stylesheet" type="text/css" href="../assets/bootstrap-daterangepicker/daterangepicker.css" />
    <link rel="stylesheet" href="../assets/data-tables/DT_bootstrap.css" />

</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <div id="main-content">
        <!-- BEGIN PAGE CONTAINER-->
        <div class="container-fluid">
            <!-- BEGIN PAGE HEADER-->
            <div class="row-fluid">

                <div class="span12">
                    <h3 class="page-title">
                        Transaction Password <small></small>
                    </h3>
                       <ul class="breadcrumb">
                        <li><a href="Default.aspx"><i class="icon-home"></i></a><span class="divider">&nbsp;</span>
                        </li>
                        <li><a href="#">Transaction Password</a><span class="divider">&nbsp;</span></li>
                        <li><a href="#"><asp:Label ID="lblTrHead" runat="server"></asp:Label></a><span class="divider-last">&nbsp;</span></li>                        
                    </ul>
                </div>
            </div>
            <!-- END PAGE HEADER-->
            <!-- BEGIN PAGE CONTENT-->
            <!-- BEGIN FORM-->
            <div class="form-horizontal">
                <!-- EVOUCHER DETAILS -->
                <div class="row-fluid">
                    <div class="span12">
                        <div class="widget">
                            <div class="widget-title">
                                <h4>
                                    <i class="icon-edit"></i><asp:Label ID="lblSrHead" runat="server"></asp:Label></h4>
                                <span class="tools"><a href="javascript:;" id="A1" class="icon-chevron-down"></a>
                                </span>
                            </div>
                            <div class="widget-body" id="ManageProductBox" >
                                <div class="widget-body  form-horizontal" style="min-height:40px">
                                   <div class="span8">
                                        <div id="div1" class="control-group">
                                            <label class="span6" style="text-align:right" >
                                              Enter Transaction Password</label>
                                            <div class="controls" style="text-align:right">
                                                <asp:TextBox ID="txtTrPass" runat="server"></asp:TextBox>
                                            </div>
                                        </div>
                                    </div>
                                    <div class="span4">
                                        <div id="div_border_bcode" class="control-group">
                                            <button class="btn btn-success" runat="server" type="submit" id="btn_reset" onserverclick="cc_Click">
                                        Submit</button>
                                        </div>
                                    </div>
                                    <div class="span12 center" align="center">
                                    </div>
                                   
                                    <p align="center" id="progressbar">
                                    </p>
                                   
                                </div>
                            </div>
                        </div>
                        <div id="error_bal">
                    </div>
                    </div>
                    <!-- END Enter Evoucher -->
                    <br clear="all">
                    <div id="error_Div2" runat="server">
                    </div>
                    
                </div>
               
            </div>
            <!-- END PAGE CONTAINER-->
        </div>
        <script type="text/javascript" src="../assets/chosen-bootstrap/chosen/chosen.jquery.min.js"></script>
        <script type="text/javascript" src="../assets/uniform/jquery.uniform.min.js"></script>
        <script type="text/javascript" src="../assets/data-tables/jquery.dataTables.js"></script>
        <script type="text/javascript" src="../assets/data-tables/DT_bootstrap.js"></script>
        <script type="text/javascript" src="../assets/bootstrap-datepicker/js/bootstrap-datepicker.js"></script>
        <script type="text/javascript" src="../assets/bootstrap-daterangepicker/date.js"></script>
        <script type="text/javascript" src="../assets/bootstrap-daterangepicker/daterangepicker.js"></script>
        <script src="../js/scripts.js"></script>
        <!-- END JAVASCRIPTS -->
    </div>
</asp:Content>

