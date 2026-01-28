<%@ Page Title="" Language="C#" MasterPageFile="~/BOM/newMaster.master" AutoEventWireup="true" CodeFile="ReplyTickets.aspx.cs" Inherits="BOM_newReplyTickets" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server">
    <script>
        function goBack() {
            window.location = 'SupportTickets.aspx';
            return false;
        }
        function clear() {
            $('#text_message').val('');
        }
    </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">


    <div class="app-content content">
        <div class="content-wrapper">

            <div class="content-header row">
                <div class="content-header-left col-md-6 col-12 mb-2 breadcrumb-new">
                    <h3 class="content-header-title mb-0 d-inline-block">Submit Reply</h3>
                    <div class="row breadcrumbs-top d-inline-block">
                        <div class="breadcrumb-wrapper col-12">
                            <ol class="breadcrumb">
                                <li class="breadcrumb-item"><a href="#">Support Center</a></li>
                                <li class="breadcrumb-item active">Submit Reply</li>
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
                                <h4 class="card-title"><i class="ft-file-minus "></i> Submit Reply</h4>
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
            <!-- BEGIN PAGE CONTENT-->
            <div id="errorDiv"></div>
            <!-- ANNOUNCEMENT EDITOR -->
            <div class="row-fluid">
                <div class="span12 sortable">
                    <!-- BEGIN SAMPLE FORMPORTLET-->
                    <div class="widget">
                       
                        <div class="widget-body form">
                            <!-- BEGIN FORM-->
                            <div class="form-horizontal">
                                <div class="control-group">

                                    <asp:Label ID="Label1" runat="server"></asp:Label>

                                </div>
                                <div class="form-group col-12 mb-2">
                                    <label class="w-100">Ticket No:</label>
                                        <asp:Label ID="lblTicketNo" runat="server"  disabled="disabled"  CssClass="form-control col-sm-4"></asp:Label>
                                
                                </div>
                                <div class="form-group col-12 mb-2">
                                    <label class="w-100">Submited On:</label>
                                        <asp:Label ID="lblDate" runat="server" disabled="disabled"  CssClass="form-control col-sm-4"></asp:Label>
                                   
                                </div>
                                <div class="form-group col-12 mb-2">
                                    <label class="w-100">Priority:</label>
                                    
                                        <asp:Label ID="lblPriority" runat="server" disabled="disabled"  CssClass="form-control col-sm-4"></asp:Label>

                                </div>
                                <div class="form-group col-12 mb-2">
                                    <label class="w-100">Subject:</label>
                                        <asp:Label ID="lblSubject" runat="server" disabled="disabled"  CssClass="form-control col-sm-4"></asp:Label>

                                </div>
                                <div class="form-group col-12 mb-2">
                                    <label class="w-100">Message:</label>
                                 
                                        <textarea id="text_message" runat="server" rows="6" class="form-control col-sm-12"></textarea>
                                 </div>


                                <div class="form-actions text-center center">
                                    <button type="button" runat="server" onserverclick="SendMail" id="Sendbtn" class="btn btn-success"><i class="fa fa-check"></i>Send</button>
                                    <button type="reset" class="btn btn-danger" onclick="return clear()"><i class=" fa fa-eraser"></i>Clear</button>
                                    <button type="button" class="btn btn-danger" onclick="return goBack();"><i class="  fa fa-caret-left"></i>Back to List</button>
                                    <br clear="all">
                                    <br />

                                </div>
                                <div class="span12">
                                    <asp:Label ID="lblMsg" runat="server" Style="display: none;"></asp:Label>
                                </div>
                            </div>
                            <!-- END FORM-->
                        </div>
                    </div>
                    <!-- END SAMPLE FORM PORTLET-->
                </div>
            </div>


            <!-- ANNOUNCEMENT EDITOR END-->

            <!-- ANNOUNCEMENT EDITOR -->
            
        </div>
    </div>














      </div>
                            </div>
                        </div>
                    </div>




                    <div class="col-xl-12 col-lg-12">
                        <div class="card">
                            <div class="card-header">
                                <h4 class="card-title"><i class="la la-ticket"></i> Ticket Details</h4>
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
                                    <div class="row-fluid">
                <div class="span12 sortable">
                    <!-- BEGIN SAMPLE FORMPORTLET-->
                    <div class="widget">
                        <div class="widget-title">
                            <h4><i class="icon-envelope-alt"></i></h4>
                            <span class="tools">
                                <a href="javascript:;" class="icon-chevron-down"></a>
                            </span>
                        </div>

                        <div class="widget-body form">
                            <div class="row">
                            <asp:Repeater ID="MessageRepeater" runat="server">

                                <ItemTemplate>
                                    <div class="col-sm-6">
                                        
                                                                            <table  class="table table-bordered">
                                        <tr>
                                            <th>Date</th>
                                            <td><%# Eval("replyDate")%></td>
                                            </tr>
                                        <tr>
                                            <th>Replied By</th>
                                            <td><%# Eval("loginid")%></td>
                                             </tr>
                                        <tr>
                                            <th>Message</th>
                                            <td><%# Eval("reply")%></td>
                                        </tr>

                                    </table>
                                
                                        
                                        </div>

                                        
                                        </ItemTemplate>

                            </asp:Repeater>
                                </div>


                        </div>
                        <!-- END SAMPLE FORM PORTLET-->
                    </div>
                </div>
            </div>

                                    </div></div></div></div>
                </div>
            </div>
        </div>
    </div>
    <!-- ANNOUNCEMENT EDITOR END-->


</asp:Content>
<asp:Content ID="Content3" ContentPlaceHolderID="ContentPlaceHolder2" runat="Server">
</asp:Content>

