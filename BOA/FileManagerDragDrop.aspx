<%@ Page Title=""  Language="C#" MasterPageFile="~/BOA/adminDynamic.master"  AutoEventWireup="true" CodeFile="FileManagerDragDrop.aspx.cs" Inherits="BOA_FileManager" %>


<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
    <!-- PAGE SPECIFIC SCRIPTS -->
   <link href="../assets/bootstrap/css/bootstrap-fileupload.css" rel="stylesheet" />
    <script src="../js/jquery-1.7.2.min.js" type="text/javascript"></script>
    <script src="../js/modernizr-2.5.3.js" type="text/javascript"></script>
   <!-- PAGE SPECIFIC SCRIPTS ENDS -->

   
    <script type="text/javascript">

        var selectedFiles;
        //___________________________________Delete File _________________________

        function UpdateFiles(id) {
            deleteFileByID(id);

        }
        function deleteFileByID(id) {
            $.ajax({
                type: "POST",
                url: "getData.asmx/UpdateFiles",
                data: "{id:" + id + "}",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: deleteSucess,
                error: deletefail

            });
        }
        function deleteSucess(msg) {
           
            var jsonData = msg.d;
            $('#errorDiv').html("File(s) Deleted successfully!");
            $('#errorDiv').addClass("alert alert-success");
            $('#errorDiv').show();
            getfiles();
        }
                           function deletefail(msg) {
                            var jsonData = msg.d;
                              $('#errorDiv').html("There was error deleteing files!");
                                $('#errorDiv').addClass("alert alert-error");
                                $('#errorDiv').show();
                            return false;
                        }

// ___________________________________________Document ready ________________________________________________
        $(document).ready(function () {
            getfiles();
            if (!Modernizr.draganddrop) {
                alert("This browser doesn't support File API and Drag & Drop features of HTML5!");
                return;
            }


//___________________________________________ Get All Files ____________________________________________________
            function getfiles() {

                $.ajax({
                    type: "POST",
                    url: "getData.asmx/GetFiles",
                    //Pass the "Count" parameter, via JSON object.
                    data: "{docid:''}",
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
                    row += '<td>' + (iCount + 1) + '</td>';
                    row += '<td>' + jsonData[iCount].name + '</td>';
                    row += '<td class="hidden-phone">' + jsonData[iCount].title + '</td>';
                    row += '<td>' + jsonData[iCount].date + '</td>';
                    row += '<td>  <a href="#!" onclick="return UpdateFiles(' + jsonData[iCount].id + ');" style="text-decoration:none;"><i class="icon-remove"></i><span class="hidden-phone"> Delete</span> </a></td>';
                    row += '</tr>';
                    table += row;
                }
                $('#repMsg').html(table);
                $('#example').dataTable().val(table);
            }

    

//____________________________________ Upload Files _________________________________________________________

            var box;
            box = document.getElementById("box");
            box.addEventListener("dragenter", OnDragEnter, false);
            box.addEventListener("dragover", OnDragOver, false);
            box.addEventListener("drop", OnDrop, false);

            $("#upload").click(function () {
                var data = new FormData();
                for (var i = 0; i < selectedFiles.length; i++) {
                    data.append(selectedFiles[i].name, selectedFiles[i]);
                }
                $.ajax({
                    type: "POST",
                    url: "../FileHandler.ashx",
                    contentType: false,
                    processData: false,
                    data: data,
                    success: function (result) {
                        $('#errorDiv').html("File(s) uploaded successfully!");
                        $('#errorDiv').addClass("alert alert-success");
                        $('#errorDiv').show();
                    },
                    error: function () {
                        //alert("There was error uploading files!");
                        $('#errorDiv').html("There was error uploading files!");
                        $('#errorDiv').addClass("alert alert-error");
                        $('#errorDiv').show();
                    }
                });
            });

        });
      

        function OnDragEnter(e) {
            e.stopPropagation();
            e.preventDefault();
        }

        function OnDragOver(e) {
            e.stopPropagation();
            e.preventDefault();
        }
//____________________________________Upload Files In Database ____________________________
        function OnDrop(e) {
            e.stopPropagation();
            e.preventDefault();
            selectedFiles = e.dataTransfer.files;
            $("#umsg").text(selectedFiles.length + " file(s) selected for uploading !");
               for (var i = 0; i < selectedFiles.length; i++) {
      
                $.ajax({
                    type: "POST",
                    url: "getData.asmx/uploadFiles",
                    data: "{docname:'file"+i+"', docsize:'1', doctitle:'My File"+i+"' }",
                    contentType: "application/json; charset=utf-8",
                    dataType: "json",
                    success: showSuccess,
                    error: DocFailed

                });
           
         
               
            }
        }
        function showSuccess(insertResult) {
            $('#errorDiv').html(selectedFiles.length+" File(s) uploaded successfully!");
            $('#errorDiv').addClass("alert alert-success");
            $('#errorDiv').show();
        }
        function DocFailed(result) {
            $('#errorDiv').html("There was error uploading files!");
            $('#errorDiv').addClass("alert alert-error");
            $('#errorDiv').show();
          }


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
                  <!-- BEGIN PAGE TITLE & BREADCRUMB-->
                   <h3 class="page-title">
                     File Manager
					<small>Upload your files.</small>
                  </h3>
                   <ul class="breadcrumb">
                       <li><a href="Default.aspx"><i class="icon-home"></i></a><span class="divider">&nbsp;</span></li>
                       <li><a href="">Masters</a><span class="divider">&nbsp;</span></li>
                       <li><a href="FileManager.aspx">File Manager</a><span class="divider-last">&nbsp;</span></li>
                       <li class="pull-right search-wrap">
                                 <form class="hidden-phone" action="pageSearch.aspx" method="get">
                                	<div class="search-input-area">
                                        <input id=" " class="search-query" type="text" placeholder="Quick Member Search">
                                        <i class="icon-search"></i>
                                    </div>
                                </form>
                       </li>
                   </ul>
                   <!-- END PAGE TITLE & BREADCRUMB-->
               </div>
            </div>
            <!-- END PAGE HEADER-->

            <!-- UPLOADER CONTENT -->
            <div class="row-fluid">
               <div class="span12">
                    <!-- BEGIN widget-->
                    <div class="widget">
                        <div class="widget-title">
                            <h4><i class="icon-reorder"></i>File Upload</h4>
                          <span class="tools">
                           <a href="javascript:;" class="icon-chevron-down"></a>
                          </span>
                        </div>
                         <div id="errorDiv"></div>
                      <div id="errorT" runat="server"></div>
                        <div class="widget-body form">
                            <!-- BEGIN FORM-->
                            <form action="#" class="form-horizontal">
                            <div class="control-group">
                              <label class="control-label">File Name</label>
                              <div class="controls">
                                 <input type="text" class="span4  tooltips" data-trigger="hover" data-original-title="Write the name of file that is being uploaded" />                       
                              </div>
                           </div>
                           
                            <div class="control-group">
                              <label class="control-label">File description</label>
                              <div class="controls">
                                 <input type="text" class="span6  tooltips" data-trigger="hover" data-original-title="Write a desrciption about the file that is being uploaded" />                       
                              </div>
                           </div>
                           
                            <div class="control-group">
                            <label class="control-label">Upload File</label>
                                    <div class="controls">
                                        <div class="fileupload fileupload-new" data-provides="fileupload">
                                            <div class="input-append">
                                                <div class="uneditable-input">
                                                    <i class="icon-file fileupload-exists"></i>
                                                    <span class="fileupload-preview"></span>
                                                </div>
                                       <span class="btn btn-file">
                                       <span class="fileupload-new">Select file</span>
                                       <span class="fileupload-exists">Change</span>
                                       <input type="file" class="default" />
                                       </span>
                                                <a href="#" class="btn fileupload-exists" data-dismiss="fileupload">Remove</a>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                                
                            </form>
                            <!-- END FORM-->
                        </div>
                    </div>
                    <!-- END widget-->
                </div>
            </div>
             <div class="row-fluid">
               <div class="span12">
                    <!-- BEGIN Drag and Drop widget-->
                    <div class="widget">
                        <div class="widget-title">
                            <h4><i class="icon-reorder"></i>File Upload Drag -Drop</h4>
                          <span class="tools">
                           <a href="javascript:;" class="icon-chevron-down"></a>
                          </span>
                        </div>
                        <div class="widget-body form">
                            <!-- BEGIN FORM-->
                            <form  action="#" class="form-horizontal">
                            <div class="control-group">
                                <div id="box" class="control-label" style="background: url(../img/dragfileupload.png) no-repeat left top; width: 30%; height: 50px;">
                                </div>
                                <div class="controls">
                                <button id="upload" type="submit" class="btn btn-success">
                                        <i class="icon-list"></i>Upload Selected Files</button> 
                                      
                                    <div id="umsg">
                                    </div>
                                </div>
               -            </div>
                         </form>
                            <!-- END FORM-->
                        </div>
                    </div>
                    <!-- END Drag and Drop widget-->
                </div>
            </div>
            <!-- END UPLOADER CONTENT --> 

		    <!-- UPLOADER CONTENT -->
            <div class="row-fluid">
			<div class="span12">
                            <div class="widget">
                                <div class="widget-title">
                                    <h4><i class="icon-external-link"></i> Uploaded Files</h4>
                                        <span class="tools"><a href="javascript:;" class="icon-chevron-down"></a></span>
                                </div>
                                <div class="widget-body">
                                    <table class="table table-striped table-bordered table-advance table-hover" id="example">
                                        <thead>
                                        <tr>
                                          	<th>#</th>
                                            <th><i class="icon-file"></i> File Name</th>
                                            <th class="hidden-phone"><i class="icon-edit"></i> File Description</th>
                                            <th><i class="icon-tags"></i> Date</th>
                                            <th>&nbsp;</th>
                                          </tr>
                                        </thead>
                                          <tbody id="repMsg">
                                    </tbody>
                                    </table>
                                    <div class="space7"></div>
                                  
                              </div>
                            </div>
                </div>
            </div>
            <!-- END UPLOADER CONTENT --> 
              <!-- END NEWS CONTENT --> 
             <asp:HiddenField ID="hfID" runat="server" />     
            <!-- END PAGE CONTENT-->   

         </div>
         <!-- END PAGE CONTAINER-->
         
      </div>
</asp:Content>

