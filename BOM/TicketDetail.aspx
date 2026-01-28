<%@ Page Title="" Language="C#" MasterPageFile="~/BOM/newMaster.master" AutoEventWireup="true" CodeFile="TicketDetail.aspx.cs" Inherits="BOM_TicketDetail" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
        <script>
        function goBack()
        {
            window.location.href = "SupportTickets.aspx";
        }
        function reply()
        {
            window.location = "SupportTickets.aspx?=";
        }
    </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">

     <div class="app-content content">
        <div class="content-wrapper">

            <div class="content-header row">
                <div class="content-header-left col-md-6 col-12 mb-2 breadcrumb-new">
                    <h3 class="content-header-title mb-0 d-inline-block">Ticket Details</h3>
                    <div class="row breadcrumbs-top d-inline-block">
                        <div class="breadcrumb-wrapper col-12">
                            <ol class="breadcrumb">
                                <li class="breadcrumb-item"><a href="#">Support Center</a></li>
                                <li class="breadcrumb-item active">Ticket Details</li>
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
                                <h4 class="card-title"><i class="ft-file-minus "></i> Ticket Details</h4>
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
           
            
            <!-- ANNOUNCEMENT EDITOR -->
            <div class="row-fluid">
                <div class="span12 sortable">
                    <!-- BEGIN SAMPLE FORMPORTLET-->
                    <div class="widget">
                     
                        
                        <div class="widget-body form">
                        <p class="col-md-12 p-0">
                            
                            <asp:Button ID="btReplt" runat="server" class="btn btn-mini btn-info" Text="Reply" OnClick="btReplt_Click" />
                              <button class="btn btn-mini btn-danger" runat="server" onserverclick="Unnamed_ServerClick" ><i class=" fa fa-calendar"></i> Message List</button>
                        </p> 
                           <div class="well">
                               <div class="row">
                                   <div class="col-sm-6">
                                       <table class="table table-bordered">
                                           
                                           <tr>
                                        <th>Ticket No</th>
                                        <td><asp:Label ID="lblMsgID" runat="server"></asp:Label></td>
                                                    </tr>
                                           <tr>
                                        <th>Subject</th>
                                        <td><asp:Label ID="lblMsgSub" runat="server"></asp:Label></td>
                                       </tr>
                                           <tr>
                                        <th>Status</th>
                                        <td><asp:Label ID="lblStatus" runat="server"></asp:Label></td>
                                                </tr>
                                           <tr>
                                        <th>Priority</th>
                                        <td><asp:Label ID="lblPriority" runat="server"></asp:Label></td>
                                            </tr>
                                   </table>           
                                   </div>
                                   <div class="col-sm-6">
                                       <table class="table table-bordered">
                                       <tr>
                                        <th>Username</th>
                                        <td><asp:Label ID="lblFullName" runat="server"></asp:Label></td>
                                           </tr>
                                           <tr>
                                        <th>EmailID</th>
                                        <td><asp:Label ID="lblEmail" runat="server"></asp:Label></td>
                                               </tr>
                                           <tr>
                                        <th>Contact</th>
                                        <td><asp:Label ID="lblContact" runat="server"></asp:Label></td>
                                            </tr>
                                               </table>
                                   </div>
                               </div>
                                                               
                            </div>  
                            <div class="row">                                            
                               <asp:Repeater ID="MessageRepeater" runat="server">
                               
                               <ItemTemplate>
                                    
                                   <div class="col-sm-6">
                                       
                                        <table class="table table-bordered">
                                           <tr>
                                        <th style="width: 45%;">Date</th>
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



    <style>
        .well {
    border-top: 1px solid #e3ebf3;
    border-bottom: 1px solid #e3ebf3;
    padding-top: 15px;
    margin-bottom: 25px;
    width: 100%;
}
    </style>
</asp:Content>
<asp:Content ID="Content3" ContentPlaceHolderID="ContentPlaceHolder2" Runat="Server">
</asp:Content>

