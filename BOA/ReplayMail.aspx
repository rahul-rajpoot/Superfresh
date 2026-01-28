<%@ Page Title="" Language="C#" MasterPageFile="~/BOA/adminDynamic.master" AutoEventWireup="true" CodeFile="ReplayMail.aspx.cs" Inherits="BOM_ComposeMail" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
  <link href="../assets/bootstrap/css/bootstrap.min.css" rel="stylesheet" />
   <link href="../assets/bootstrap/css/bootstrap-responsive.min.css" rel="stylesheet" />
   <link href="../assets/font-awesome/css/font-awesome.css" rel="stylesheet" />
   <link href="../css/style.css" rel="stylesheet" />
   <link href="../css/style_responsive.css" rel="stylesheet" />
   <link href="../css/style_default.css" rel="stylesheet" id="style_color" />
   <link href="../assets/bootstrap/css/bootstrap-fileupload.css" rel="stylesheet" />


   <link href="../assets/fancybox/source/jquery.fancybox.css" rel="stylesheet" />
   <link rel="stylesheet" type="text/css" href="../assets/uniform/css/uniform.default.css" />
    <link rel="stylesheet" type="text/css" href="../assets/jquery-tags-input/jquery.tagsinput.css" />
   
   <!-- PAGE SPECIFIC SCRIPTS -->
   <link rel="stylesheet" type="text/css" href="../assets/bootstrap-wysihtml5/bootstrap-wysihtml5.css" />
   <link rel="stylesheet" href="../assets/data-tables/DT_bootstrap.css" />
 
  
   <!-- PAGE SPECIFIC SCRIPTS ENDS -->




   <script>

       //______________________________ Document Ready ___________________________
       var Regno = 0;
       var RequestedID = "0";
       $(document).ready(function () {
           Regno = 0;
           // Query String Values Get
           params = getParams();
           RequestedID = unescape(params["msgid"]);
           // Call Get Details Funcation
        
           // Hide Query String 
           var uri = window.location.toString();
           if (uri.indexOf("?") > 0) {
               var clean_uri = uri.substring(0, uri.indexOf("?"));
               window.history.replaceState({}, document.title, clean_uri);
           }
           // End
           $('#senderloginid').val(RequestedID);
       });

      


       //________________________________________________Query String  _________________________________

       function getParams() {
           var idx = document.URL.indexOf('?');
           var params = new Array();
           if (idx != -1) {
               var pairs = document.URL.substring(idx + 1, document.URL.length).split('&');
               for (var i = 0; i < pairs.length; i++) {
                   nameVal = pairs[i].split('=');
                   params[nameVal[0]] = nameVal[1];
               }
           }
           else {
               window.location.assign("mailbox.aspx")
           }

           return params;
       }

       //______________________________ Administrator || Member radio Button Click ______________________
       var QueryType = "None";
       function Administrator() {
           QueryType = "Administrator";
           $('#tags_1_tagsinput').hide();
           $('#Admini_to').show();
           $('#Admini_to').removeClass('hidden');
           $('#memberDiv_select').hide();
           $('#memberDiv_select').addClass('hidden');
            $('#AdminDiv_Select').show();
            $('#AdminDiv_Select').removeClass('hidden');
       }
       function Member() {
           QueryType = "None";
           $('#tags_1_tagsinput').show();
           $('#Admini_to').hide();
           $('#AdminDiv_Select').hide();
           $('#Admini_to').addClass('hidden');
           $('#memberDiv_select').show();
           $('#memberDiv_select').removeClass('hidden');
       }
       //________________________________ Send Mail Click_____________________________________
       function SendMail() {
           var mail_details = {};
           var type = "";
           var to = RequestedID;
           mail_details.to = to;
           var message = $('#text_message').val();
           mail_details.message = message;
            
           var subject = $('#text_Subject').val();
           if (subject.length <= 0) {
               mail_details.subject = "Subject Empty";
           }
           else {
               mail_details.subject = subject;
           }
           var message_Type = $('#Message_Type').val();
           mail_details.messagetype = message_Type;
           var sendAll = document.getElementById("send_all_chk");
           if (sendAll.checked == true) {
               if (QueryType == "None") {
                   mail_details.QuertType = "ALLMember";
               }
               else {
                   mail_details.QuertType = "Administrator";
               }
           }
           else {
               if (QueryType == "Administrator") {
                   mail_details.QuertType = "Administrator";
               }
               else {
                   mail_details.QuertType = "Multiple";
               }
            }

            mail_details.fromRegno = 0;
            $.ajax({
                type: "POST",
                url: "../BOM/Getdata_member.asmx/SendMessage",
                data: "{ msgparam:" + JSON.stringify(mail_details) + " }",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: SavdetailsSuccess,
                error: function (xhr, status, error) {
                    $('html, body').animate({ scrollTop: 0 }, '0.2');
                    $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button>Sorry, There are techinical error please try again. !!");
                    $('#errorDiv').removeClass().addClass("alert alert-error");
                    $('#errorDiv').show();
                }

            });

        }
        function Send() {
        
        }
        function SavdetailsSuccess(output) {
            $("#Sendbtn").attr("disabled", "disabled"); 
            var jsonData = output.d;
            $('html, body').animate({ scrollTop: 0 }, '0.2');
            $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button><strong>Success </strong>, Message send successfully.");
            $('#errorDiv').removeClass().addClass("alert alert-success");
            $('#errorDiv').show();
        }

        function backtoinbox() {
            var url = "mailbox.aspx";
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
                     <small>Compose Your Message</small>
                  </h3>
                   <ul class="breadcrumb">
                       <li><a href="Default.aspx"><i class="icon-home"></i></a><span class="divider">&nbsp;</span></li>
                       <li><a href="#">Message Center</a><span class="divider">&nbsp;</span></li>
                       <li><a href="ComposeMail.aspx">Compose Message</a><span class="divider-last">&nbsp;</span></li>
                       <li class="pull-right search-wrap">
                                <form class="hidden-phone" action="memberSearch.aspx" method="get">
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
            <div id="errorDiv"> </div>
            <!-- ANNOUNCEMENT EDITOR -->
            <div class="row-fluid">
                <div class="span12 sortable">
                    <!-- BEGIN SAMPLE FORMPORTLET-->
                    <div class="widget">
                        <div class="widget-title">
                            <h4><i class="icon-pencil"></i>Compose Message</h4>
                                        <span class="tools">
                                        <a href="javascript:;" class="icon-chevron-down"></a>
                                        <a href="javascript:;" class="icon-remove"></a>
                                        </span>
                        </div>
                        <div class="widget-body form">
                            <!-- BEGIN FORM-->
                            <div   class="form-horizontal">
                            <div class="control-group">
                                    <label class="control-label">&nbsp;</label>
                                    <div class="controls">
                                        <label class="radio span2 hidden">
                                            <input type="radio" name="optionsRadios1" onclick="Administrator();" value="Administrator" />
                                            Administrator
                                        </label>
                                        <label class="radio span3 hidden">
                                            <input type="radio" name="optionsRadios1" onclick="Member();" value="Member" checked />
                                            Member
                                        </label>
                                       
                                    </div>
                                </div>
                               

                                 <div class="control-group hidden">
                              <label class="control-label">To:</label>
                              <div class="controls">
                              <span class="tag"><span> &nbsp;&nbsp;</span><a href="#" title="Removing tag">x</a></span>
                                 <input id="tags_1" type="text" class="m-wra tags span6 hidden"   />
                                 <div id="Admini_to" class="tagsinput hidden " style="width: auto; height: 100px;"><span class="tag"><span id="senderid"> &nbsp;&nbsp;</span><a href="#" title="Removing tag">x</a></span><div id="tags_1_addTag"><input id="tags_1_tag" value="" data-default="Add a userid" style="color: rgb(102, 102, 102); width: 80px;"></div><div class="tags_clear"></div></div>
                              </div>
                           </div>

                                 <div class="control-group">
                                    <label class="control-label">To:</label>
                                    <div class="controls">
                                        <input type="text" placeholder="Subject" id="senderloginid"  disabled="disabled" class="m-wra tags span6  "  />
                                       
                                    </div>
                                </div>
                                
                               
                              
                                <div class="control-group">
                                    <label class="control-label">Subject:</label>
                                    <div class="controls">
                                        <input type="text" placeholder="Subject" id="text_Subject"  class="span4"  />
                                       
                                    </div>
                                </div>
                                
                                
                                
                                
                                <div class="control-group">
                                    <label class="control-label">Message Type:</label>
                                    <div class="controls">
                                        <select class="input-large m-wrap span4" id="Message_Type" tabindex="1">
                                            <option value="Other">Other</option>
                                            <option value="Greeting">Greeting</option>
                                            <option value="Meeting">Meeting</option>
                                            <option value="Withdrwal">Withdrwal</option>
                                            <option value="Joining">Joining</option>
                                            
                                        </select>
                                    </div>
                                </div>
                                 <div class="control-group">
                              <label class="control-label">Message:</label>
                              <div class="controls">
                                 <textarea class="span12 wysihtml5" id="text_message" rows="6"></textarea>
                              </div>
                           </div>

                             <div class="control-group" style="display:none;">
                                    <label class="control-label">Attachment:</label>
                                    <div class="controls span3">
                                        <a href="#myModal3" role="button" class="btn btn-block " data-toggle="modal">Upload File</a>
                                    </div>
                                </div>
 <div id="myModal3" class="modal hide fade" tabindex="-1" role="dialog" aria-labelledby="myModalLabel3" aria-hidden="true" style="display:none;">
                                        <div class="modal-header">
                                            <button type="button" class="close" data-dismiss="modal" aria-hidden="true">×</button>
                                            <h3 id="myModalLabel3">File Uploasd Here</h3>
                                        </div>
                                        <div class="modal-body">
                                              
                                    
                                 

                                     <iframe id="uploadFrame" frameborder="0"  height="380px" width="500px"  scrolling="no" src="fileAttachmentst.aspx">
                                                        </iframe>
                                        </div>
                                        <div class="modal-footer">
                                            <button class="btn" data-dismiss="modal" aria-hidden="true">Close</button>
                                            <button data-dismiss="modal" class="btn btn-primary">Confirm</button>
                                        </div>
                                    </div>

                                
                                <div class="control-group" id="memberDiv_select">
                                    <label class="control-label">&nbsp;</label>
                                    <div class="controls">
                                    <div class="span1">
                                    <p> Send To :  </p>
                                    </div>
                                        <label class="checkbox">
                                            <input type="checkbox" value="" id="send_all_chk" /> All Member
                                          &nbsp;&nbsp;&nbsp;  <a href="#"  onclick="window.open('group.aspx', 'abookgroup', 'status=yes,width=550,height=370,resizable=yes,scrollbars=yes')" > Select Group </a>
                                        </label>
                                    </div>
                                </div>
                               
                               <div class="control-group hidden" id="AdminDiv_Select">
                                    <label class="control-label">&nbsp;</label>
                                    <div class="controls">
                                    <div class="span1">
                                    <p> Receipt </p>
                                    </div>
                                   
                                        <label class="checkbox">
                                        
                                            <input type="checkbox" value="" /> On Read
                                        </label>
                                        <label class="checkbox">
                                            <input type="checkbox" value="" /> On Delievery
                                        </label>
                                     
                                    </div>
                                </div>
                              
                            
                                <div class="form-actions">
                                    <button type="button" onclick="SendMail();"  id="Sendbtn" class="btn btn-success"><i class="icon-ok"></i> Send</button>
                                    <button type="button" class="btn btn-danger"><i class=" icon-remove"></i> Cancel</button>
                                     <button type="button" class="btn" onclick="backtoinbox();"><i class="icon-caret-left"></i> Back to Inbox</button>
                                </div>
                            </div>
                            <!-- END FORM-->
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
 <%--  <script>
       jQuery(document).ready(function () {
           // initiate layout and plugins
           App.init();
       });
   </script>--%>
   <!-- END JAVASCRIPTS -->   
</asp:Content>

