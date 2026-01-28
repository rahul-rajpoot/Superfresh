<%@ Page Title="" Language="C#" MasterPageFile="~/BOM/newMaster.master" EnableEventValidation="false" AutoEventWireup="true" CodeFile="SubmitTicket.aspx.cs" Inherits="BOM_newSubmitTicket" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server">
    <script>
        function clear() {
            $('#text_message').val('');
        }

        function goBack() {
            window.location = "SupportTickets.aspx";
        }
    </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">
    <div class="app-content content">
        <div class="content-wrapper">

            <div class="content-header row">
                <div class="content-header-left col-md-8 col-12 mb-2 breadcrumb-new">
                    <h3 class="content-header-title mb-0 d-inline-block">Submit New Ticket</h3>
                    <div class="row breadcrumbs-top d-inline-block">
                        <div class="breadcrumb-wrapper col-12">
                            <ol class="breadcrumb">
                                <li class="breadcrumb-item"><a href="#">Support Center</a></li>
                                <li class="breadcrumb-item active">Submit New Ticket</li>
                            </ol>
                        </div>
                    </div>
                </div>
            </div>
            <div class="content-header row"></div>
            <div class="content-body">
                <!-- eCommerce statistic -->
                <!-- Basic Horizontal Timeline -->
                <div class="row match-height">
                    <div class="col-xl-12 col-lg-12">
                        <div class="card">
                            <div class="card-header">
                                <h4 class="card-title"><i class="ft-file-minus "></i> Submit New Ticket</h4>
                                <a class="heading-elements-toggle"><i class="la la-ellipsis-v font-medium-3"></i></a>
                                <div class="heading-elements">
                                    <ul class="list-inline mb-0">
                                        <li><a data-action="collapse"><i class="ft-minus"></i></a></li>
                                        <li><a data-action="reload"><i class="ft-rotate-cw"></i></a></li>
                                        <li><a data-action="expand"><i class="ft-maximize"></i></a></li>
                                        <li><a data-action="close"><i class="ft-x"></i></a></li>
                                    </ul>
                                </div>
                            </div>
                            <div class="card-content collpase show">
                                <div class="card-body card-bodyother">


    <div id="main-content">
        <!-- BEGIN PAGE CONTAINER-->
        <div class="container-fluid">
            <div class="row-fluid">
                <div class="span12">
                  
                    <ul class="breadcrumb" style="display:none;">
                        <li><a href="Default.aspx"><i class="icon-home"></i></a><span class="divider">&nbsp;</span></li>
                        <li><a href="#">Home</a> <span class="divider">&nbsp;</span></li>
                        <li><a href="#">Support Center</a><span class="divider-last">&nbsp;</span></li>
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
            <div class="alert-info" style="font-size: 15px; padding: 10px; display: none;">Please read our <a style="text-decoration: underline" href="../faq.html" target="_blank">FAQ</a> section before submitting ticket. </div>
           
            <!-- BEGIN PAGE CONTENT-->
            <div id="errorDiv"></div>
            <!-- ANNOUNCEMENT EDITOR -->
            <div class="row-fluid">
                <div class="span12 sortable">
                    <!-- BEGIN SAMPLE FORMPORTLET-->
                    <div class="widget">
                        <div class="widget-title">
                            
                            <span class="tools">
                                <a href="javascript:;" class="icon-chevron-down"></a>
                                <a href="javascript:;" class="icon-remove"></a>
                            </span>
                        </div>
                        <div class="widget-body form">
                            <!-- BEGIN FORM-->
                            <div class="form-horizontal">
                                <div class="control-group">

                                    <asp:Label ID="Label1" runat="server" style="float: left;width: 100%;text-align: center;"></asp:Label>

                                </div>
                                <div class="form-group col-12 mb-2">
                                    <label class="w-100">Name:</label>
                                        <input type="text" placeholder="Name" id="text_Name" disabled="disabled" runat="server" class="form-control col-sm-4" />
                                    
                                </div>
                                <div class="form-group col-12 mb-2">
                                    <label class="w-100">Email:</label>
                                  
                                        <input type="text" placeholder="Email" id="text_Email" runat="server" disabled="disabled" class="form-control col-sm-4" />
                                   
                                </div>

                                <div class="form-group col-12 mb-2">
                                    <label class="w-100">Subject:</label>
                                    
                                        <input type="text" placeholder="Subject" maxlength="250" id="text_Subject" runat="server" class="form-control col-sm-4" />

                                </div>
                                <div class="form-group col-12 mb-2">
                                    <label class="w-100">Message:</label>
                                    
                                        <textarea class="form-control" id="text_message" runat="server" rows="6"></textarea>
                                    
                                </div>


                                <div class="form-actions center text-center">
                                    <button type="button" runat="server" onserverclick="SendMail" id="Sendbtn" class="btn btn-success"><i class="la la-check"></i> Send</button>
                                    <button type="reset" class="btn btn-danger"><i class=" fa fa-eraser" onclick="return clear();"></i> Clear</button>
                                    <button type="button" class="btn btn-danger" onclick="goBack();"><i class="  fa fa-caret-left"></i> Back to List</button>
                                    <br />
                                    <asp:Label ID="lblMsg" Style="display: none;" runat="server"></asp:Label>
                                </div>
                            </div>
                            <!-- END FORM-->
                        </div>
                    </div>
                    <!-- END SAMPLE FORM PORTLET-->
                </div>
            </div>


            <!-- ANNOUNCEMENT EDITOR END-->
        </div>
    </div>





                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>




</asp:Content>
<asp:Content ID="Content3" ContentPlaceHolderID="ContentPlaceHolder2" runat="Server">
</asp:Content>

