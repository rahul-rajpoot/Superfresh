<%@ Page Title="" Language="C#" MasterPageFile="~/BOA/AdminMaster.master" AutoEventWireup="true" CodeFile="replyTicket.aspx.cs" Inherits="User_replyTicket" ValidateRequest="false" EnableEventValidation="false" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server">
    <style>
        .go-top{
            float:right;
        }
    </style>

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
    <!-- BEGIN PAGE -->
    <div class="main-content">
        <div class="breadcrumbs">
            <ul>
                <li><a href="Default.aspx" title="">Home</a></li>
                <li><a href="#" title="">Support Center</a></li>
                <li><a href="#" title="">Announcements</a></li>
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
                    <h3 class="page-title">Support Center <small>Ticket Details.</small>
                    </h3>
           <%--         <ul class="breadcrumb">
                        <li><a href="#"><i class="icon-home"></i></a><span class="divider">&nbsp;</span>
                        </li>
                        <li><a href="#">Support Center</a><span class="divider-last">&nbsp;</span></li>
                    </ul>--%>
                    <!-- END PAGE TITLE & BREADCRUMB-->
                </div>
            </div>
            <!-- END PAGE HEADER-->


            <!-- BEGIN PAGE CONTENT-->
            <div id="errorDiv"></div>
            <!-- ANNOUNCEMENT EDITOR -->
               <div class="row">
		<div class="col-md-12" >
			<div class="inbox-sec">
				<div class="row">
					
					<div class="col-sm-12">
						<div class="inbox-lists">




                                <div class="inbox-action mainheading">
                                    <div class="row">
                                    <div class="col-sm-4">
                                        <h4><i class="icon-pencil"></i> Submit Reply</h4>
                                        </div>
                        
                            <span class="tools">
                                <a href="javascript:;" class="icon-chevron-down"></a>
                                <a href="javascript:;" class="icon-remove"></a>
                            </span>
                        </div>
                        <div class="mesages-lists">
                            <!-- BEGIN FORM-->
                            <div class="form-horizontal">
                                <div class="control-group">
                                   
                                        <asp:Label ID="Label1" runat="server"></asp:Label>
                                    
                                </div>
                                <div class="form-inline">
                                    <div class="row">
                                    <div class="col-md-2">
                                       
                                    <label class="control-label">Ticket No:</label></div>

                                    <div class="col-md-2">
                                          <div class="controls">
                                        <asp:Label ID="lblTicketNo" runat="server"></asp:Label></div>
                                    </div>
                                        </div></div>
                                       
                             
                                <div class="control-group">
                                 <div class="row">
                                    <div class="col-md-2">
                                       
                                    <label class="control-label">Submited On:</label></div>
                                     <div class="col-md-2">
                                    <div class="controls">
                                        <asp:Label ID="lblDate" runat="server"></asp:Label>
                                        </div>
                                    </div>
                                </div></div>
                                <div class="control-group">
                                      <div class="row">
                                    <div class="col-md-2">
                                    <label class="control-label">Priority:</label></div>
                                           <div class="col-md-2">
                                    <div class="controls">
                                        <asp:Label ID="lblPriority" runat="server"></asp:Label>
                                        </div>
                                    </div>
                                </div></div>
                                <div class="control-group">
                                        <div class="row">
                                    <div class="col-md-2">
                                    <label class="control-label">Subject:</label></div>
                                              <div class="col-md-2">
                                    <div class="controls">
                                        <asp:Label ID="lblSubject" runat="server"></asp:Label></div>

                                    </div>
                                </div></div>
                                <div class="control-group">
                                           <div class="row">
                                    <div class="col-md-2">
                                    <label class="control-label">Message:</label></div>
                                      <div class="col-md-10">
                                               <div class="controls">
                                        <textarea class="form-control " id="text_message" runat="server" rows="6"></textarea></div>
                                    </div>
                                </div></div>

                                  <div class="control-group">
                                      <div class="row">
                                    <div class="col-md-2">
                                    <label class="control-label">Closed:</label></div>
                                            <div class="col-md-2">
                                    <div class="controls" style="padding-top:5PX;">
                                       <asp:CheckBox ID="chkclosed" runat="server" /></div>
                                    </div>
                                </div></div>
                                <br />

                                <div class="form-actions">
                                    <button type="button" runat="server" onserverclick="SendMail" id="Sendbtn" class="btn btn-success"><i class="icon-ok"></i>Send</button>
                                    <button type="reset" class="btn btn-danger"><i class=" icon-remove" onclick="return clear()"></i>Clear</button>
                                    <button type="button" class="btn btn-danger" onclick="goBack();"><i class="  icon-caret-left"></i>Back to List</button>
                                    <br />
                                    <asp:Label ID="lblMsg" style="display:none;" runat="server"></asp:Label>
                                </div>
                                <br />
                            </div>
                            <!-- END FORM-->
                        </div>
                    </div>
                    <!-- END SAMPLE FORM PORTLET-->
                </div>
            </div>
                    <br />


            <!-- ANNOUNCEMENT EDITOR END-->

            <!-- ANNOUNCEMENT EDITOR -->
                 <div class="row">
		<div class="col-md-12" >
			<div class="inbox-sec">
				<div class="row">
					
					<div class="col-sm-12">
						<div class="inbox-lists">
                        <div class="inbox-action mainheading">
                            <h4><i class="icon-envelope-alt"></i>Ticket Details</h4>
                            <span class="tools">
                                <a href="javascript:;" class="icon-chevron-down"></a>
                            </span>
                        </div>

                        <div class="mesages-lists">
                            <asp:Repeater ID="MessageRepeater" runat="server">

                                <ItemTemplate>

                                    <div class="mesages-lists">
                                        <br />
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


                <!-- ANNOUNCEMENT EDITOR END-->
</asp:Content>

