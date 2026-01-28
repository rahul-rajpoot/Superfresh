<%@ Page Title="" Language="C#" MasterPageFile="~/BOA/AdminMaster.master" AutoEventWireup="true" CodeFile="TicketDetail.aspx.cs" Inherits="User_TicketDetail" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
    <style>
        .go-top{
            float:right;
        }
        .well {
    min-height: 20px;
    padding: 19px;
    margin-bottom: 20px;
    background-color: #f5f5f5;
    border: 1px solid #e3e3e3;
    border-radius: 4px;
    margin: 18px 0px;
    -webkit-box-shadow: inset 0 1px 1px rgba(0,0,0,.05);
    box-shadow: inset 0 1px 1px rgba(0,0,0,.05);
}
    </style>
        <script>
        function goBack()
        {
            window.location = "SupportTickets.aspx";
        }
        function reply()
        {
            window.location = "SupportTickets.aspx?=";
        }
    </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <!-- BEGIN PAGE -->
    <div class="main-content">
        <div class="breadcrumbs">
            <ul>
                <li><a href="Default.aspx" title="">Home</a></li>
                <li><a href="#" title="">Support Center</a></li>
                <li><a href="#" title="">Ticket Details.</a></li>
            </ul>
        </div>
        <!-- BEGIN PAGE CONTAINER-->
        <div class="container-fluid">
            <!-- BEGIN PAGE HEADER-->
            <div class="row-fluid">
                <div class="span12">
                    <!-- BEGIN THEME CUSTOMIZER
                   <div id="theme-change" class="hidden-phone">
                       <i class="icon-cogs"></i>
                        <span class="settings">
                            <span class="text">Theme:</span>
                            <span class="colors">
                                <span class="color-default" data-style="default"></span>
                                <span class="color-gray" data-style="gray"></span>
                                <span class="color-purple" data-style="purple"></span>
                                <span class="color-navy-blue" data-style="navy-blue"></span>
                            </span>
                        </span>
                   </div>-->
                    <!-- END THEME CUSTOMIZER-->
                    <!-- BEGIN PAGE TITLE & BREADCRUMB-->
                    <h3 class="page-title">
                        Support Center <small>Ticket Details.</small>
                    </h3>
                    <%--<ul class="breadcrumb">
                        <li><a href="#"><i class="icon-home"></i></a><span class="divider">&nbsp;</span>
                        </li>
                        <li><a href="#">Support Center</a><span class="divider-last">&nbsp;</span></li>                        
                    </ul>--%>
                    <!-- END PAGE TITLE & BREADCRUMB-->
                </div>
            </div>
            <!-- END PAGE HEADER-->

                <!-- BEGIN PAGE CONTENT-->
            
            <!-- ANNOUNCEMENT EDITOR -->
            <div class="row-fluid">
                <div class="span12 sortable">
                    <!-- BEGIN SAMPLE FORMPORTLET-->
                    <div class="widget">                       
                        
                        <div class="container" >
                        <p class="widget">
                             <%-- <button class="btn btn-mini" onclick="reply()" ><i class=" icon-share-alt"></i> Reply</button>--%>
                            <asp:Button ID="btReplt" CssClass="btn btn-success" runat="server" Text="Reply" OnClick="btReplt_Click" />
                            <asp:Button ID="btReplt1" CssClass="btn btn-danger" runat="server" Text="Message List" OnClick="btReplt_Click1" />
                              <%--<asp:Button ID="btReplt1" runat="server" class="btn btn-danger" onclick="btReplt_Click1">Message List</asp:Button>--%>
                        </p>
                        <br /> 
                            <br />  
                           <div class="well" style="height:120px;">
                               <div class="col-md-12">
                                   <div class="row">
                                   <div class="col-md-6">
                                       <dl class="dl-horizontal">
                                        <dt>Ticket No:</dt>
                                        <dd><asp:Label ID="lblMsgID" runat="server"></asp:Label></dd>
                                        <dt>Subject:</dt>
                                        <dd><asp:Label ID="lblMsgSub" runat="server"></asp:Label></dd>
                                  
                                        <dt>Status:</dt>
                                        <dd><asp:Label ID="lblStatus" runat="server"></asp:Label></dd>
                                        <dt>Priority:</dt>
                                        <dd><asp:Label ID="lblPriority" runat="server"></asp:Label></dd>
                                   </dl> 
                                   </div>
                               
                               <div class="col-md-6">
                                   <dl style="" class="dl-horizontal">
                                        <dt></dt>
                                        <dd></dd>
                                     
                                        <dt>Username:</dt>
                                        <dd><asp:Label ID="lblFullName" runat="server"></asp:Label></dd>
                                  
                                        <dt>EmailID:</dt>
                                        <dd><asp:Label ID="lblEmail" runat="server"></asp:Label></dd>
                                        <dt>Contact:</dt>
                                        <dd><asp:Label ID="lblContact" runat="server"></asp:Label></dd>
                                   </dl>
                               </div> 
                                                 </div>                             
                            </div> 
                               </div>                                             
                               <asp:Repeater ID="MessageRepeater" runat="server">
                               
                               <ItemTemplate>
                                
                                   <div class="well">
                                    <dl class="dl-horizontal"> 
                                        <dt>Date:</dt>
                                        <dd><%# Eval("replyDate")%></dd>
                                        <dt>Replied By:</dt>
                                        <dd><%# Eval("loginid")%></dd>
                                   
                                         <dt>Message:</dt>
                                    <dd>
                                        <%# Eval("reply")%></dd>
                                 </dl>
                                      
                                   </div>
                               </ItemTemplate>
                               
                               </asp:Repeater>
                          
                           
                         
                    </div>
                    <!-- END SAMPLE FORM PORTLET-->
                </div>
            </div>
                </div>


            <!-- ANNOUNCEMENT EDITOR END-->
            </div>
        </div>

</asp:Content>

