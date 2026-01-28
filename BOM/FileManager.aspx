<%@ Page Title="" Language="C#" MasterPageFile="~/BOM/newMaster.master" AutoEventWireup="true" CodeFile="FileManager.aspx.cs" Inherits="BOM_FileManager" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
    <script>

        $(document).ready(function () {
            getfiles();

        });
        //___________________________________________ Get All Files ____________________________________________________
        function getfiles() {

            $.ajax({
                type: "POST",
                url: "../BOA/getData.asmx/GetFiles",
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
            var table = $('#example').DataTable({
                autoFill: false
            });
            //table.autoFill().disable();

            var table = '';
            var jsonData = msg.d;
            for (var iCount = 0; iCount < jsonData.length; iCount++) {
                var row = '<tr>';
                row += '<td>' + (iCount + 1) + '</td>';
                //row += '<td> <a target="_blank" href="../Uploads/' + jsonData[iCount].url + '">' + jsonData[iCount].name + '</a></td>';
                if (jsonData[iCount].extURL === "True")
                    row += '<td> <a target="_blank" href="' + jsonData[iCount].url + '">' + jsonData[iCount].name + '</a></td>';
                else
                    row += '<td> <a target="_blank" href="../Uploads/' + jsonData[iCount].url + '">' + jsonData[iCount].name + '</a></td>';
                row += '<td class="hidden-phone">' + jsonData[iCount].title + '</td>';
                row += '<td>' + jsonData[iCount].date + '</td>';
				//              row += '<td>  <a href="#!"    onclick="return UpdateFiles(' + jsonData[iCount].id + ');" style="text-decoration:none;"><i class="icon-remove"></i><span class="hidden-phone"> Delete</span> </a></td>';
                row += '</tr>';
                table += row;
            }
            $('#repMsg').html(table);
			// $('#example').dataTable().val(table);

            
        }

    </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <input type="hidden" autocomplete="false" />
    <div class="app-content content">
        <div class="content-wrapper">
            <div class="content-header row">
                <div class="content-header-left col-md-6 col-12 mb-2 breadcrumb-new">
                    <h3 class="content-header-title mb-0 d-inline-block">Promotional Materials</h3>
                    <div class="row breadcrumbs-top d-inline-block">
                        <div class="breadcrumb-wrapper col-12">
                            <ol class="breadcrumb">
                                <li class="breadcrumb-item"><a href="#">Home</a></li>
                                <li class="breadcrumb-item active">Promotional Materials</li>
                            </ol>
                        </div>
                        </div>
                    </div>
                </div>
             <div class="content-body">
                 <div class="row match-height">
                     <div class="col-sm-12">
                 <div class="card">
                <div class="card-header">
					<h4 class="card-title" id="basic-layout-form"><i class="ft-user"></i>Promotional Materials</h4>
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


                     <div class="card-content collapse show">
					<div class="card-body card-bodyother pt-0">


                    <div id="message_div2" class="widget-body">
                            <div class="table-responsive">
                        <table class="table table-striped table-bordered table-advance table-hover" id="example11">
                                        <thead>
                                        <tr>
                                          	<th>#</th>
                                            <th><i class="icon-file"></i> File Name</th>
                                            <th class="hidden-phone"><i class="icon-edit"></i> File Description</th>
                                            <th><i class="icon-tags"></i> Date</th>
                                            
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
            </div>
        </div>

      <script type="text/javascript">

          $(window).load(function () {
              $('.is-shown25').addClass('active');
              $('.nav-item').removeClass('active');
          });

</script>
</asp:Content>
<asp:Content ID="Content3" ContentPlaceHolderID="ContentPlaceHolder2" Runat="Server">
</asp:Content>

