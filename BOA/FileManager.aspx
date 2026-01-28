<%@ Page language="c#" AutoEventWireUp="false" Codebehind="FileManager.aspx.cs" MasterPageFile="~/BOA/AdminMaster.master" Inherits="FileUpload.WebForm1" Src="FileManager.aspx.cs" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
 
    <!-- PAGE SPECIFIC SCRIPTS -->
   <link href="../assets/bootstrap/css/bootstrap-fileupload.css" rel="stylesheet" />
    <script src="../js/jquery-1.7.2.min.js" type="text/javascript"></script>
    <script src="../js/modernizr-2.5.3.js" type="text/javascript"></script>
   <!-- PAGE SPECIFIC SCRIPTS ENDS -->

       <!-- Load javascripts at bottom, this will reduce page load time -->
   <script src="../js/jquery-1.8.3.min.js"></script>
   <script src="../assets/bootstrap/js/bootstrap.min.js"></script>
   <script src="../js/jquery.blockui.js"></script>
   
    <!-- PAGE SPECIFIC SCRIPTS -->
	<script type="text/javascript" src="../assets/bootstrap/js/bootstrap-fileupload.js"></script>
	<!-- PAGE SPECIFIC SCRIPTS ENDS -->


 
    <script>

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
            $('#errorDiv').html("" + '<%=  MSG.Show("Delete_Files") %>' + "");
            $('#errorDiv').addClass("alert alert-success");
            $('#errorDiv').show();
            getfiles();
        }
        function deletefail(msg) {
            var jsonData = msg.d;
            $('#errorDiv').html("" + '<%=  MSG.Show("Delete_Files") %>' + "");
            $('#errorDiv').addClass("alert alert-error");
            $('#errorDiv').show();
            return false;
        }


        // ___________________________________________Document ready ________________________________________________

        $(document).ready(function () {
            getfiles();

        });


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
            //var table = $('#example').DataTable({
            //    autoFill: false
            //});
            //table.autoFill().disable();
            var table = '';
            var jsonData = msg.d;
            for (var iCount = 0; iCount < jsonData.length; iCount++) {
                var row = '<tr>';
                row += '<td>' + (iCount + 1) + '</td>';
                if (jsonData[iCount].extURL==="True")
                    row += '<td> <a target="_blank" href="' + jsonData[iCount].url + '">' + jsonData[iCount].name + '</a></td>';
                else
                    row += '<td> <a target="_blank" href="../Uploads/' + jsonData[iCount].url + '">' + jsonData[iCount].name + '</a></td>';
                row += '<td class="hidden-phone">' + jsonData[iCount].title + '</td>';
                row += '<td>' + jsonData[iCount].date + '</td>';
                row += '<td>  <a href="#!"    onclick="return UpdateFiles(' + jsonData[iCount].id + ');" style="text-decoration:none;"><i class="icon-remove"></i><span class="hidden-phone"> Delete</span> </a></td>';
                row += '</tr>';
                table += row;
            }
            $('#repMsg').html(table);
            //$('#example').dataTable().val(table);
           

        }

        function checkIT() {
            if ($("#<%=ch.ClientID%>").prop('checked') == true) {
                $("#<%=txtUrls.ClientID%>").removeAttr("disabled");
                
            }
            else {
                $("#<%=txtUrls.ClientID%>").val('');
                $("#<%=txtUrls.ClientID%>").attr("disabled", "disabled");    
            }
        }

    </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
     
    <div class="main-content">
        <div class="breadcrumbs">
            <ul>
                <li><a href="Default.aspx" title="">Home</a></li>
                <li><a href="#/" title="">Content Manager</a></li>
                <li><a href="#/" title="">Upload files</a></li>
            </ul>
        </div>
        <div class="heading-sec">
            <div class="row">
                <div class="col-md-4 column">
                    <div class="heading-profile">
                        <h2>Upload Files</h2>
                        <span>Manage your promotional content</span>
                    </div>
                </div>
                <div class="col-md-8 column hidden">
                    <div class="top-bar-chart">
                        <div class="quick-report">
                            <div class="quick-report-infos">
                                <p>Total Business</p>
                                <h3>$21,561.21</h3>
                            </div>
                            <span class="bar2">5,7,4,6,9,10,13,6,5,4,7,6,5,3</span>
                        </div>
                        <div class="quick-report">
                            <div class="quick-report-infos">
                                <p>Amount Distributed</p>
                                <h3>17,561</h3>
                            </div>
                            <span class="bar">2,3,7,4,6,9,5,4,3,4,6,4,2</span>
                        </div>
                    </div>
                    <!-- Top Bar Chart -->
                </div>
            </div>
        </div>
        <!-- Top Bar Chart -->

        <div class="panel-content ng-scope">

            <div id="main-content">
            <!-- UPLOADER CONTENT -->
            <div class="row">
                    <div class="col-md-12">
                        <div class="inbox-sec">
                            <div class="row">
                                <div class="col-sm-12">
                                    <div class="inbox-lists">
                                        <div class="inbox-action mainheading">
                                            <h4><i class="icon-money"></i>File Upload</h4>
                                            <span class="tools">
                                                <a href="javascript:;" class="icon-chevron-up"></a>
                                            </span>
                                        </div>

                                        <div id="errorDiv"></div>
                                    
                                        <div class="mesages-lists">
                                            <div id="searchDir" class="stepsForm sf-theme-red">
                                                <div class="row">
                                                    <div class="col-md-6">
                                                        <div class="control-group">                                                        
                                                                <label class="control-label">File Name</label>
                                                                  <div class="controls">
                                                                     <asp:TextBox type="text" runat="server" id="txtname" class="span4  tooltips" data-trigger="hover" data-original-title="Write the name of file that is being uploaded" />                       
                                                                  </div>
                                                         </div>
                                                    </div>
                                                    <div class="col-md-6">
                                                        <div class="control-group">
                                                              <label class="control-label">File description</label>
                                                              <div class="controls">
                                                                  <asp:TextBox type="text" runat="server" id="txttitle" class="span6  tooltips" data-trigger="hover" data-original-title="Write a desrciption about the file that is being uploaded"  />                       
                                                              </div>
                              
                                                           </div>
                                                    </div>
                                                </div>
                                                
                                                <div class="row">
                                                    <div class="col-md-6">                           
                                                        <div class="control-group">
                                                            <label class="control-label">Upload File</label>
                                                            <div class="controls">
                                                                <input id="filMyFile"  type="file" runat="server" class="default" />
                                                                <div class="fileupload fileupload-new" data-provides="fileupload">
                                                                    <div class="input-append">
                                                                        <div class="uneditable-input">
                                                                            <i class="icon-file fileupload-exists"></i>
                                                                            <span class="fileupload-preview"></span>
                                                                        </div>
                                                               <span class="btn btn-file">
                                                               <span class="fileupload-new">Select file</span>
                                                               <span class="fileupload-exists">Change</span>
                                                                
                                                               </span>
                                                                        <a href="#" class="btn fileupload-exists" data-dismiss="fileupload">Remove</a>
                                                                    </div>
                                                                </div>
                                         
                                                            </div>
                                                        </div>                                     
                                                    </div>
                                                    <div class="col-md-6">
                                                        <div class="control-group">
                                                            <label class="control-label">
                                                                <input type="checkbox" id="ch" name="ch" runat="server" onchange="checkIT();" value=" External Video Url" checked="checked" style="width:15%; height:20px;" /> External Video Url
                                                               </label>
                                                                <div class="controls">                           
                                                                        <asp:TextBox id="txtUrls" runat="server" CssClass="form-control"></asp:TextBox>
                                                                        <span>External url with http:// or https://</span>                                                                        
                                                                </div>
                                                         </div>
                                                    </div>
                                                    </div>
                                               
                                                 <div class="row">
                                                    <div class="col-md-6">                           
                                                        <div class="control-group">
                                                            <label class="control-label">&nbsp;</label><div class="controls">
                                                            <asp:button id="cmdSend" runat="server" CssClass="btn btn-success" Text="Upload Selected Files"/>                  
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
                     </div>
                </div>
            
		    <!-- UPLOADER CONTENT -->
            <div class="row">
                    <div class="col-md-12">
                        <div class="inbox-sec">
                            <div class="row">
                                <div class="col-sm-12">
                                    <div class="inbox-lists">
                                        <div class="inbox-action mainheading">
                                            <h4><i class="icon-money"></i>Uploaded File List</h4>
                                            <span class="tools">
                                                <a href="javascript:;" class="icon-chevron-up"></a>
                                            </span>
                                        </div>
                                        <div class="mesages-lists">

                                        <div class="slimScrollDiv" style="position: relative; overflow: hidden; width: 100%;">
                                            <div class="row">
                                                <div class="col-sm-12">
                                                    <div class="table-d">
                                                        <div class="table-responsive">

                                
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
                                        <tbody id="repMsg" >
                                        </tbody>
                                    </table>
                                
                                                            </div>
                                                        </div>
                                                    </div>
                                                </div>
                                            </div>
                            </div>
                </div>
            </div>
            <!-- END UPLOADER CONTENT --> 
                </div>

        </div>

   </div>
     
</asp:Content>
 