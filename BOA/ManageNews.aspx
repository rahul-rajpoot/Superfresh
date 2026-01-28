<%@ Page Title="" Language="C#" MasterPageFile="~/BOA/adminDynamic.master" AutoEventWireup="true" CodeFile="ManageNews.aspx.cs" Inherits="BOA_ManageNews" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">


   <!-- PAGE SPECIFIC SCRIPTS -->
   <link rel="stylesheet" type="text/css" href="../assets/bootstrap-wysihtml5/bootstrap-wysihtml5.css" />
   <link rel="stylesheet" href="../assets/data-tables/DT_bootstrap.css" />
   <script type="text/javascript" src="../assets/bootstrap-wysihtml5/wysihtml5-0.3.0.js"></script> 
   <script type="text/javascript" src="../assets/bootstrap-wysihtml5/bootstrap-wysihtml5.js"></script>
   <script src="../assets/fancybox/source/jquery.fancybox.pack.js"></script>
   <!-- PAGE SPECIFIC SCRIPTS ENDS -->

   <script>

//_____________________________________Document ready _____________________________
       jQuery(document).ready(function () {
           getallNews();
       });
//_____________________________________Get All News _______________________________
       function getallNews() {
           $.ajax({
               type: "POST",
               url: "getData.asmx/GetNews",
               //Pass the "Count" parameter, via JSON object.
               data: "{annID:''}",
               contentType: "application/json; charset=utf-8",
               dataType: "json",
               success: BuildTable,
               error: function (xhr, status, error) {
                   alert(xhr.statusText);
               }

           });
       }

       function BuildTable(msg) {
           var table = '';
           var jsonData = msg.d;
           for (var iCount = 0; iCount < jsonData.length; iCount++) {
               var row = '<tr>';

               row += '<td><input type="checkBox"> </td>';
               row += '<td>' + jsonData[iCount].Message + '</td>';
               row += '<td class="hidden-phone">' + jsonData[iCount].msgDate + '</td>';
               row += '<td><a href="#!" onclick="return editNews(' + jsonData[iCount].msgID + ');" style="text-decoration:none;"><i class="icon-pencil"></i><span class="hidden-phone"> Edit</span> </a> | <a href="#!" onclick="return deleteNews(' + jsonData[iCount].msgID + ');" style="text-decoration:none;"><i class="icon-remove"></i><span class="hidden-phone"> Delete</span> </a></td>';
               row += '</tr>';

               table += row;
           }

           $('#repMsg').html(table);
       }

//___________________________________________Edit_______________________________________________

       function editNews(msgID) {
           getAnnouncementByID(msgID);
           $("#<%=hfID.ClientID%>").val(msgID);
       }

       function getAnnouncementByID(msgID) {
           $.ajax({
               type: "POST",
               url: "getData.asmx/GetNews",
               data: "{annID:'" + msgID + "'}",
               contentType: "application/json; charset=utf-8",
               dataType: "json",
               success: getAnnouncementByIDSuccess,
               error: function (xhr, status, error) {
                    //alert(xhr.statusText);
                   alert(status);
                   return false;
               }

           });
       }
       function getAnnouncementByIDSuccess(msg) {
           var jsonData = msg.d;
           if (jsonData.length > 0) {
               $("#<%=hfID.ClientID%>").val(jsonData[0].msgID);
               $("#<%=txtArea1.ClientID%>").val(jsonData[0].Message);
               alert('News Id '+$("#<%=hfID.ClientID%>").val());
               return true;
           }
           else {
               alert('Not Found');
               return false;
           }
       }
//___________________________________Delete News __________________________________________

       function deleteNews(msgID) {

           deleteAnnouncementByID(msgID);
       }
       function deleteAnnouncementByID(msgID) {
           $.ajax({
               type: "POST",
               url: "getData.asmx/DeleteNews",
               data: "{AnID:" + msgID + "}",
               contentType: "application/json; charset=utf-8",
               dataType: "json",
               success: deleteSucess,
               error: function (xhr, status, error) {
                   alert(xhr.statusText);
                   //alert(status);
                   return false;
               }

           });
       }
       function deleteSucess(msg) {
           var jsonData = msg.d;
           alert("" + '<%=  MSG.Show("Delete_News") %>' + "");
           getallNews();
           return false;
       }

       //___________________________________Validate Form(Input Text) ______________________________________

       function insertNews() {
           var valid = true;
           var popupMessage = "";

           var Ann = $("#<%=txtArea1.ClientID%>").val();
           if (Ann == "") {
               Ann = $("#<%=txtArea1.ClientID%>").val();
           }
           if (Ann == "") {
               popupMessage += "" + '<%=  MSG.Show("News_Blank") %>' + "  ";
               valid = false;
           }
           if (valid == false) {
               alert(popupMessage);
               return false;
           }
           if (AddNews()) {
               return true;
           }
           else {
               return false;
           }
           return true;
       }

       //_________________________________Insert & Update ____________________________________________

       function AddNews() {

           $("#btSubmit").attr("disabled", "disabled");
           var AnnText = $("#<%=txtArea1.ClientID%>").val();

           $.ajax({
               type: "POST",
               contentType: "application/json; charset=utf-8",
               url: "getData.asmx/AddNews",
               data: "{ NeID: 0,NewsText: '" + AnnText + "'}",
               dataType: "json",
               success: AnnSuccess,
               failure: AnnFailed
           });
           function AnnSuccess(insertResult) {
               getallNews();
               var AnnID = insertResult.d;
               if (AnnID != "") {
                   //window.location.href = "Success.aspx";
                   alert("" + '<%=  MSG.Show("Add_News") %>' + " ");
                
               }
               else {
                   popup("" + '<%=  MSG.Show("News_Blank") %>' + "");
                   $("#btSubmit").removeAttr("disabled");
                   window.location.reload();
               }
               return true;
           }
           function AnnFailed(result) {
               popup("Error : " + result);
               $("#btSubmit").removeAttr("disabled");
               return false;
           }
       }

       //______ End__________/
   </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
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
                     News Manager
                     <small>Add news</small>
                  </h3>
                   <ul class="breadcrumb">
                       <li><a href="Default.aspx"><i class="icon-home"></i></a><span class="divider">&nbsp;</span></li>
                       <li><a href="#">Masters</a><span class="divider">&nbsp;</span></li>
                       <li><a href="ManageNews.aspx">News</a><span class="divider-last">&nbsp;</span></li>
                     <li class="pull-right search-wrap">
                                <form class="hidden-phone" action="MemberSearch.aspx" method="get">
                                	<div class="search-input-area">
                                        <input  id="Quick_member_Serch" class="search-query" type="text" placeholder="Quick Member Search">
                                        <i class="icon-search"  id="btn_QuickMemberSearch" ></i>
                                    </div>
                                </form>
                            </li>
                   </ul>
               </div>
            </div>
            <!-- END PAGE HEADER-->
            <!-- BEGIN PAGE CONTENT-->
            
            <!-- NEWS EDITOR -->
            <div class="row-fluid">
               <div class="span12">
                  <!-- BEGIN  widget-->
                  <div class="widget">
                     <div class="widget-title">
                        <h4><i class="icon-edit"></i>Add News</h4>
                        <span class="tools">
                           <a href="javascript:;" class="icon-chevron-down"></a>
                           <a href="javascript:;" class="icon-remove"></a>
                        </span>
                     </div>
                     <div class="widget-body form">
                        <!-- BEGIN FORM-->
                        <form action="#" class="form-horizontal">
                           <div class="control-group">
                              <label class="control-label">News Editor</label>
                              <div class="controls">
                                 <textarea class="span12 wysihtml5" rows="6" id="txtArea1" runat="server" ></textarea>
                              </div>
                           </div>
                            <div class="form-actions">
                              <button type="submit" class="btn btn-success" id="btSubmit" onclick="return insertNews();" >Submit</button>
                              <button type="button" id="btCancel" runat="server" class="btn">Cancel</button>
                           </div>
                        </form>
                        <!-- END FORM-->
                     </div>
                  </div>
                  <!-- END EXTRAS widget-->
               </div>
            </div>
            <!-- NEWS EDITOR END-->
            
            <!-- NEWS CONTENT -->
            <div class="row-fluid">
               <div class="span12">
                  <div class="widget">
                                <div class="widget-title">
                                <h4><i class="icon-bullhorn"></i> Announcements</h4>
                                <span class="tools">
                           <a href="javascript:;" class="icon-chevron-down"></a>
                           <!--<a href="javascript:;" class="icon-remove"></a>-->
                           </span>
                            </div>
                    <div class="widget-body">
                                <table class="table table-condensed table-striped table-hover no-margin">
                                    <thead>
                                    <tr>
                                        <th width="5%">#</th>
                                        <th width="60%">Message</th>
                                        <th width="20%" class="hidden-phone">Date</th>
                                        <th width="20%" >&nbsp;</th>
                                    </tr>
                                    </thead>
                                     <tbody id="repMsg">
                                    </tbody>
                                </table>
                            </div>
                 </div>
               </div>
            </div>
            <!-- END NEWS CONTENT --> 
             <asp:HiddenField ID="hfID" runat="server" />     
            <!-- END PAGE CONTENT-->         
         </div>
         <!-- END PAGE CONTAINER-->
      </div>
</asp:Content>

