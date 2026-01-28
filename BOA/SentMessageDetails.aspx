<%@ Page Title="" Language="C#" MasterPageFile="~/BOA/AdminMaster.master" AutoEventWireup="true" CodeFile="SentMessageDetails.aspx.cs" Inherits="BOA_SentMessageDetails" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">

<script>
       $(document).ready(function () {
           /*  
           ========================= Start =============================
           this code use for Active Vertical menu 
           */
           $('.has-sub li a').each(function () {
               var _pagename = 'Sentmailbox.aspx';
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
           var url = "ComposeMail.aspx";
           $(location).attr('href', url);
   }
   function RepvlyAll() {
       var url = "ComposeMail.aspx";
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
<div class="main-content">
   <div class="breadcrumbs">
    <ul>
      <li><a href="#/" title="">Home</a></li>
      <li><a href="#/" title="">Dashboard</a></li>
    </ul>
  </div>
  <div class="heading-sec">
            <div class="row">
                <div class="col-md-4 column">
                    <div class="heading-profile">
                        <h2>Message Center</h2>
                        <span>View Message</span>
                    </div>
                </div>
                <div class="col-md-8 column">
                    <div class="top-bar-chart">
                        <div class="quick-report">
                            <div class="quick-report-infos">
                                <p>Total Business</p>
                                <h3><%= Session["A_CurrencySymbol"]%>
                                    <asp:Label ID="lblTotalAmount" runat="server" Text="XXXXX"></asp:Label></h3>
                            </div>
                            <span class="bar2">5,7,4,6,9,10,13,6,5,4,7,6,5,3</span>
                        </div>
                        <div class="quick-report">
                            <div class="quick-report-infos">
                                <p>Amount Distributed</p>
                                <h3><%= Session["A_CurrencySymbol"]%>
                                    <asp:Label ID="lblAmountDistributed" runat="server" Text="XXXXX"></asp:Label></h3>

                            </div>
                            <span class="bar">2,3,7,4,6,9,5,4,3,4,6,4,2</span>
                        </div>
                    </div>
                    <!-- Top Bar Chart -->
                </div>
            </div>
        </div>
  <!-- Top Bar Chart -->
  
  
  <!-- Panel Content --> 
  
  <div class="panel-content ng-scope">
   <div id="main-content">
        


      	<div class="row">
		<div class="col-md-12" >
			<div class="inbox-sec">
				<div class="row">
					
					<div class="col-sm-12">
						<div class="inbox-lists">
                        <div class="inbox-action mainheading">
                            <h4><i class="fa fa-envelope-alt"></i> View Message</h4>
                        </div>
                        


                            <div class="mesages-lists">
								<div id="searchDir" class="stepsForm sf-theme-red">

                        <div class="ng-pristine ng-valid form">
                            <div class="row">
                        <p class="span11"> 
                              <button class="btn btn-warning" type="button"  onclick="Reply()"><i class=" icon-share-alt"></i> Reply</button>
                              <button class="btn btn-success" type="button" onclick="RepvlyAll()"><i class=" icon-share"></i> Reply All</button>
                              <button class="btn btn-danger" type="button" onclick="Forward()"><i class=" icon-signin"></i> Forward</button>
                              <button class="btn btn-info"  type="button"  onclick="ForwardAsAttachments()"><i class=" icon-external-link"></i> Forward As Attachment</button>
                              <button class="btn btn-mini hidden"><i class=" icon-calendar"></i> Message List</button>
                              <button class="btn btn-mini hidden"><i class="  icon-check"></i> Unread</button>
                              <button class="btn btn-mini hidden"><i class=" icon-trash"></i> Delete</button>
                             
                             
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
                                    </div>
                                </div>
                    </div>
                    <!-- END SAMPLE FORM PORTLET-->
                </div>
            </div>
 
  
         </div>
            </div>
            </div>
 
  
         </div>
       

</div>
  
  
</div>








</asp:Content>

