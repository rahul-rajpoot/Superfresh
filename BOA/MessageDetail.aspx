 <%@ Page Title="" Language="C#" MasterPageFile="~/BOA/adminDynamic.master" AutoEventWireup="true" CodeFile="MessageDetail.aspx.cs" Inherits="BOM_MessageDetail" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
 
   <!-- PAGE SPECIFIC SCRIPTS -->
   <link rel="stylesheet" type="text/css" href="../assets/bootstrap-wysihtml5/bootstrap-wysihtml5.css" />
   <link rel="stylesheet" href="../assets/data-tables/DT_bootstrap.css" />
  
   <!-- PAGE SPECIFIC SCRIPTS ENDS -->
   
   <script>
       $(document).ready(function () {
           /*  
           ========================= Start =============================
           this code use for Active Vertical menu 
           */
           $('.has-sub li a').each(function () {
               var _pagename = 'Mailbox.aspx';
               $('a[href="' + _pagename + '"]').parent('li').parent('ul').parent('li').removeClass().addClass('has-sub active');
               $('a[href="' + _pagename + '"]').parent('li').addClass('active');
           });
           /*
           ========================= End =============================
           */
       })
   </script>
   <script>
       function Reply() {
           var url = "ReplayMail.aspx?msgid=" + $("#<%=HiddenFieldMsgID.ClientID%>").val();
           $(location).attr('href', url);
   }
   function RepvlyAll() {
       var url = "mailbox.aspx";
       $(location).attr('href', url);
   }
   function Forward() {
       var url = "ComposeMail.aspx";
       $(location).attr('href', url);
   }
   function ForwardAsAttachments() {
       var url = "ComposeMail.aspx";
       $(location).attr('href', url);
   }
   </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">

    <!-- BEGIN PAGE -->  
      <div id="main-content">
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
                  <h3 class="page-title">
                   Message Center
                     <small>View Message</small>
                  </h3>
                   <ul class="breadcrumb">
                       <li><a href="dashboard.html"><i class="icon-home"></i></a><span class="divider">&nbsp;</span></li>
                       <li><a href="">Message Center</a><span class="divider">&nbsp;</span></li>
                       <li><a href="news.html">View Message</a><span class="divider-last">&nbsp;</span></li>
                       <li class="pull-right search-wrap">
                                <form class="hidden-phone">
                                	<div class="search-input-area">
                                        <input id=" " class="search-query" type="text" placeholder="Quick Member Search">
                                        <i class="icon-search"></i>
                                    </div>
                                </form>
                       </li>
                   </ul>
               </div>
            </div>
            <!-- END PAGE HEADER-->
            <!-- BEGIN PAGE CONTENT-->
        
          
             
            <!-- ANNOUNCEMENT EDITOR -->
            <div class="row-fluid">
                <div class="span12 sortable">
                    <!-- BEGIN SAMPLE FORMPORTLET-->
                    <div class="widget">
                        <div class="widget-title">
                            <h4><i class="icon-envelope-alt"></i>View Message</h4>
                                        <span class="tools">
                                        <a href="javascript:;" class="icon-chevron-down"></a>
                                        <a href="javascript:;" class="icon-remove"></a>
                                        </span>
                        </div>
                        
                        <div class="widget-body form">
                        <p class="span11"> 
                              <button class="btn btn-mini" type="button"  onclick="Reply()"><i class=" icon-share-alt"></i> Reply</button>
                            <asp:HiddenField ID="HiddenFieldMsgID" runat="server" />
                              <button class="btn btn-mini hidden" type="button" onclick="Forward()"><i class=" icon-signin"></i> Forward</button>
                              <button class="btn btn-mini " type="button" onclick="RepvlyAll()"><i class=" icon-inbox"></i> Inbox</button>
                              <button class="btn btn-mini hidden"  type="button"  onclick="ForwardAsAttachments()"><i class=" icon-external-link"></i> Forward As Attachment</button>
                              <button class="btn btn-mini hidden"><i class=" icon-calendar"></i> Message List</button>
                              <button class="btn btn-mini hidden"><i class="  icon-check"></i> Unread</button>
                              <button class="btn btn-mini hidden"><i class=" icon-trash"></i> Delete</button>
                             
                             <div class="btn-group ">
 
           
                              <%--   <button ID="Button1" type="button" runat="server" onserverclick="Pre_button" class="btn btn-mini btn-primary element" data-placement="bottom" data-toggle="tooltip" data-original-title="Previous Message" ><i class=" icon-chevron-left"></i> </button> 
                                 <button ID="Button2" type="button" runat="server" onserverclick="Next_button" class="btn btn-mini btn-primary element" data-placement="bottom" data-toggle="tooltip" data-original-title="Next Message" ><i class=" icon-chevron-right"></i> </button>
--%>
                                 <a class="btn btn-primary element" id="PreButton" data-placement="bottom" runat="server" onserverclick="Pre_button" data-toggle="tooltip"   data-original-title="Previous Message" href="#"><i class=" icon-chevron-left"></i></a>
                                 <a class="btn btn-primary element" id="PreButtonView" visible="false" data-placement="bottom" runat="server"   data-toggle="tooltip"   data-original-title="Previous Message" href="#"><i class=" icon-chevron-left"></i></a>
                                   <a class="btn btn-primary element" id="NextButton"   data-placement="bottom" runat="server" onserverclick="Next_button"  data-toggle="tooltip"  data-original-title="Next Message" href="#"><i class=" icon-chevron-right"></i></a>
                                   <a class="btn btn-primary element" id="NextButtonView" visible="false" data-placement="bottom" runat="server"   data-toggle="tooltip"  data-original-title="Next Message" href="#"><i class=" icon-chevron-right"></i></a>
                       
                                    
                               </div>
                           </p>
                           
                           <div class="well">
                                              
                                    <dl class="dl-horizontal">
                                        <dt>Subject :</dt>
                                        <dd><asp:Label ID="lbl_subject" runat="server" ></asp:Label></dd>
                                        <dt>From :</dt>
                                        <dd>"<asp:Label ID="lbl_from_name" runat="server" ></asp:Label>" &lt;<asp:Label ID="lbl_fromuserid" runat="server" ></asp:Label>&gt;; </dd>
                                  
                                        <dt>Date :</dt>
                                        <dd><asp:Label ID="lbl_date" runat="server" Text="Sat, April 5, 2014 5:44 am" ></asp:Label></dd>
                                         <dt>To :</dt>
                                        <dd>"<asp:Label ID="lbl_to_name" runat="server" ></asp:Label>" &lt;<asp:Label ID="lbl_touserid" runat="server" ></asp:Label>&gt;; </dd>
                                       
                                    </dl>
                               
                                            </div>
                           
                         <div class="widget-body block">
                         <div id="Message_Div" runat="server">
                         
                         </div>
                        	 </div>
                           <div id="Attachments_Div" visible="false" runat="server" class="well">
                              
                               <asp:Repeater ID="AttachmentsRepeater" runat="server" onitemcommand="AttachmentsRepeater_ItemCommand">
                               <HeaderTemplate>
                               <table>
                               <thead>
                               <th colspan="4"  align="left" >Attachments Files :</th>
                                
                               </thead>
                               </HeaderTemplate>
                               <ItemTemplate>
                               <tbody>
                               <tr>
                               <td></td>
                               <td>
                                  <div class="span12">
                                   <p><i class="icon icon-paper-clip"> </i> <a href="#"><%# Eval("Name")%></a></p>
                                   </div>

                                   </td>
                                   <td>
                                   <p>   &nbsp;&nbsp;&nbsp; <%# Eval("size")%>.00 Bytes &nbsp;&nbsp;&nbsp;</p>
                                   </td>
                                   <td valign="top">
                                       <asp:HiddenField ID="urlHiddenField" runat="server" Value='<%# Eval("url")%>' />
                                       <asp:LinkButton   ID="LinkButton1" CommandName="Download" runat="server"><button class="btn btn-mini btn-primary" type="button"><i class="icon-download-alt icon-white"> </i>Download</button></asp:LinkButton>
                                   <%-- <a href="../<%# Eval("url")%>"><button class="btn btn-mini btn-primary" type="button"><i class="icon-download-alt icon-white"> </i>Download</button></a>--%>
                                    <a target="_blank"  href="../<%# Eval("url")%>"><button class="btn btn-mini btn-inverse" type="button"><i class=" icon-eye-open icon-white"> </i>View File</button></a> 
                               </td>
                               </tr>
                               </tbody>
                               </ItemTemplate>
                               <FooterTemplate>
                               <tfoot>
                               
                               </tfoot>
                               </table>
                               </FooterTemplate>
                               </asp:Repeater>
                                          
                              
                                            </div>
                        </div>
                    </div>
                    <!-- END SAMPLE FORM PORTLET-->
                </div>
            </div>
 

            <!-- ANNOUNCEMENT EDITOR END-->
            
            <!-- ANNOUNCEMENT CONTENT -->
            
            <!-- END ANNOUNCEMENT CONTENT --> 
            
            <!-- END PAGE CONTENT-->         
         </div>
         <!-- END PAGE CONTAINER-->
      </div>
      <!-- END PAGE -->  
        <!-- BEGIN JAVASCRIPTS -->    
   <!-- Load javascripts at bottom, this will reduce page load time -->
 
   <!-- ie8 fixes -->
   <!--[if lt IE 9]>
   <script src="js/excanvas.js"></script>
   <script src="js/respond.js"></script>
   <![endif]-->
   
   <!-- PAGE SPECIFIC JS -->
   <script type="text/javascript" src="../assets/bootstrap-wysihtml5/wysihtml5-0.3.0.js"></script> 
   <script type="text/javascript" src="../assets/bootstrap-wysihtml5/bootstrap-wysihtml5.js"></script>
   <script src="../assets/fancybox/source/jquery.fancybox.pack.js"></script>
    <script type="text/javascript" src="../assets/bootstrap/js/bootstrap-fileupload.js"></script>

   <!-- PAGE SPECIFIC JS ENDS -->
   
   <script type="text/javascript" src="../assets/uniform/jquery.uniform.min.js"></script>
 
 
   <script type="text/javascript" src="../assets/jquery-tags-input/jquery.tagsinput.min.js"></script>
  
   <script type="text/javascript" src="../assets/bootstrap-inputmask/bootstrap-inputmask.min.js"></script>
   
  
    <script src="../assets/jquery-tags-input/jquery.tagsinput.min.js"></script>
      <script src="../assets/ckeditor/ckeditor.js"></script>
        <script src="../js/scripts.js"></script>
 
   <!-- END JAVASCRIPTS -->   
</asp:Content>

