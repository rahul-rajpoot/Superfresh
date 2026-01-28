<%@ Page Title="" Language="C#" MasterPageFile="~/BOA/AdminMaster.master" AutoEventWireup="true" CodeFile="Gallery.aspx.cs" Inherits="BOA_Gallery" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
    <script src="https://ajax.googleapis.com/ajax/libs/jquery/3.3.1/jquery.min.js"></script>
     
    <script src="d_newdhr/js/bootstrap.min.js"></script>
     

<script>

        $(document).ready(function () {
            getallAnn();
        });

        function getallAnn() {
            $.ajax({
                type: "POST",
                url: "getData.asmx/Getgallery",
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
            $('#example').dataTable().fnDestroy();
            for (var iCount = 0; iCount < jsonData.length; iCount++) {
                var row = '<tr>';

                row += '<td style="text-align:center">' + (iCount + 1) + '</td>';
                row += '<td>' + jsonData[iCount].createdcategory + '</td>';
                row += '<td>' + jsonData[iCount].name + '</td>';
                //row += '<td>' + jsonData[iCount].Message + '</td>';
                row += '<td class="hidden-phone">' + jsonData[iCount].Date + '</td>';
                
                if (jsonData[iCount].display == "1") {
                    row += '<td><img src=' + jsonData[iCount].DisplaySide + ' style="width: 100px; height:100px;"/></td>';
                }
                else {
                  
                    row += '<td><iframe src="//www.youtube.com/embed/' + jsonData[iCount].Message + '" style="width: 100px; height:100px;" ></iframe></td>';
                }
                //row += '<td class="hidden-phone"><code>' + jsonData[iCount].DisplaySide + '</code></td>';
                //  row += '<td><a  class="" href="#!" onclick="return editAnnouncement(' + jsonData[iCount].msgID + ');" style="text-decoration:none;"> | <i class=" icon-remove-sign"></i><span class="hidden-phone"> edit</span> </a> </td>';
                row += '<td><a  class="" href="#!" onclick="return deletegallerynewsByID(' + jsonData[iCount].msgID + ');" style="text-decoration:none;"><i class=" icon-remove-sign"></i><span class="hidden-phone"> Delete</span> |</a> <a href="#!" onclick="return deletegallery(' + jsonData[iCount].msgID + ');" style="text-decoration:none;"><i class="' + jsonData[iCount].StsIcon + '"></i><span class="hidden-phone"> ' + jsonData[iCount].ChangeStatus + '</span> </a></td>';
                //row += '<td><img src="' + jsonData[iCount].images + '" /></td>';
                row += '</tr>';

                table += row;
            }

            $('#repMsg').html(table);
            $('#example').dataTable().val(table);
        }

        //_________________ Edit_______________//
        function editgallery(msgID) {
            getgalleryByID(msgID);


        }

        function getgalleryByID(msgID) {

            $.ajax({
                type: "POST",
                url: "getData.asmx/Getgallery",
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
        function getgalleryByIDSuccess(msg) {

            var jsonData = msg.d;




            $("#<%=txtcatname.ClientID%>").val(jsonData[0].Message);
            var aa = document.getElementById("ctl00_ContentPlaceHolder1_txtcatname");
            aa.value = "ctl00_ContentPlaceHolder1_txtcatname";

        }

        function deletegallery(msgID) {

            deletegalleryByID(msgID);
        }
        function deletegalleryByID(msgID) {
            $.ajax({
                type: "POST",
                url: "getData.asmx/Deletegallery",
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

        function deletegallerynewsByID(msgID) {
            $.ajax({
                type: "POST",
                url: "getData.asmx/Deletegallery_new",
                data: "{AnID:" + msgID + "}",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: deleteSucess2,
                error: function (xhr, status, error) {
                    alert(xhr.statusText);
                    //alert(status);
                    return false;
                }

            });
        }

        function deleteSucess2(msg) {
            var jsonData = msg.d;
            alert("Gallery deleted Successfully.");
            getallAnn();
            return false;
        }

        function deleteSucess(msg) {
            var jsonData = msg.d;
            $("#error").removeClass().addClass('alert alert-success');
            $("#error").html("<button data-dismiss='alert' class='close'>×</button> <strong>Success, </strong>Gallery Status Change Successfully.");
           // alert("Gallery Status Change Successfully.");
            getallAnn();
            return false;
        }

        //____________________________________________insert category__________________________

        function insertcategory() {

            var valid = true;
            var popupMessage = "";

            var Ann = $("#<%=txtcatname.ClientID%>").val();
             if (Ann == "") {
                 Ann = $("#<%=txtcatname.ClientID%>").val();
             }
             if (Ann == "") {
                 popupMessage += '<%=  MSG.Show("Blank_Announcement") %>';
                 //$("#<%=txtcatname.ClientID%>").addClass("rederrorHighlight");
                 valid = false;
             }



             if (valid == false) {
                 alert(popupMessage);
                 return false;
             }



             if (Addcategory()) {
                 return true;
             }
             else {
                 return false;
             }
             return true;
         }


         //----------INSERT UPDATE ANNOUNCEMENT----------------
         function Addcategory() {

             $("#btncategory").attr("disabled", "disabled");
             var categoryname = $("#<%=txtcatname.ClientID%>").val();

                      var checked_radio = $("[id*=radioCategoryUsedfor] input:checked");
                      var value = checked_radio.val();


                      $.ajax({
                          type: "POST",
                          contentType: "application/json; charset=utf-8",
                          url: "getData.asmx/Addcategory",
                          data: "{ AnID: '" + value + "',categoryname: '" + categoryname + "'  }",
                          dataType: "json",
                          success: AnnSuccess,
                          failure: AnnFailed
                      });
                      function AnnSuccess(insertResult) {
                          var AnnID = insertResult.d;
                          if (AnnID != "") {
                              $("#error").removeClass().addClass('alert alert-success');
                              $("#error").html("<button data-dismiss='alert' class='close'>×</button> <strong>Success, </strong>Category created successfully.");
                              //alert("Category created successfully");
                              //window.location.href = "Gallery.aspx";
                              getallAnn();
                          }
                          else {
                              $("#error").removeClass().addClass('alert alert-danger');
                              $("#error").html("<button data-dismiss='alert' class='close'>×</button> <strong>Success, </strong>There is some error so we are reloading this page and please try again..");
                             // alert("There is some error so we are reloading this page and please try again.");
                              $("#btSubmit").removeAttr("disabled");
                              window.location.reload();
                          }
                          return true;
                      }
                      function AnnFailed(result) {
                          alert("Error : " + result);
                          $("#btSubmit").removeAttr("disabled");
                          return false;
                      }
                  }

                  //_____________________________end________________________________________


                  //____________________________________________insert gallery__________________________

                  function insertgallery() { 
                      var valid = true;
                      var popupMessage = ""; 

                      if (valid == false) {
                          alert(popupMessage);
                          return false;
                      }



                      if (Addgallery()) {
                          return true;
                      }
                      else {
                          return false;
                      }
                      return true;
                  }


                  //----------INSERT UPDATE ANNOUNCEMENT----------------
                  function Addgallery() {
 
                      $("#btngallery").attr("disabled", "disabled");
                      var name = $("#<%=txtname.ClientID%>").val();
               var category = $("#<%=ddlcategory.ClientID%>").val();
               var url = $("#<%=txturl.ClientID%>").val();



               $.ajax({
                   type: "POST",
                   contentType: "application/json; charset=utf-8",
                   url: "getData.asmx/AddGallery",
                   data: "{ AnID: 0,category: '" + category + "',name: '" + name + "',url: '" + url + "'  }",
                   dataType: "json",
                   success: AnnSuccess,
                   failure: AnnFailed
               });
               function AnnSuccess(insertResult) {
                   var AnnID = insertResult.d;
                   if (AnnID != "") {
                       //window.location.href = "Success.aspx";
                       alert("Gallery created successfully");
                       getallAnn();
                   }
                   else {
                       alert("There is some error so we are reloading this page and please try again.");
                       $("#btSubmit").removeAttr("disabled");
                       window.location.reload();
                   }
                   return true;
               }
               function AnnFailed(result) {
                   alert("Error : " + result);
                   $("#btSubmit").removeAttr("disabled");
                   return false;
               }
           }




           //_____________________________end________________________________________
    </script>
    <script type="text/javascript">
        function showpreview(input) {

            if (input.files && input.files[0]) {

                var reader = new FileReader();
                reader.onload = function (e) {
                    //$("#<%=imagepath.ClientID%>").css('visibility', 'visible');
                    $("#<%=imagepath.ClientID%>").attr('src', e.target.result);
                }
                reader.readAsDataURL(input.files[0]);
            }

        }

    </script>
    <style>
        input[type="radio"], input[type="checkbox"] {
            margin: 0px 10px 0;
            margin-top: 1px \9;
            line-height: normal;
        }

        .unique1 tr td input {
            height: 30px;
        }

        img#ctl00_ContentPlaceHolder1_imagepath {
            top: -50px;
            position: relative;
            display: initial;
            margin-left: 227px;
            margin-bottom: -40px;
        }
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">

    <div class="main-content">
         <div class="breadcrumbs">
    <ul>
      <li><a href="Default.aspx" title="">Dashboard</a></li>
        <li><a href="#" title="">Masters</a></li>
      <li><a href="#" title="">Manage Gallery</a></li>
    </ul>
  </div>
  <div class="heading-sec">
    <div class="row">
      <div class="col-md-4 column">
        <div class="heading-profile">
          <h2>Gallery</h2>
          <span>Let your customer know it.</span> </div>
      </div>
      <div class="col-md-8 column hidden">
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
  <div id="error" runat="server" ></div>
  
  <!-- Panel Content --> 
  
  <div class="panel-content ng-scope">
       
        <!-- BEGIN HEADER -->

        <!-- END HEADER -->
        <!-- BEGIN CONTAINER -->

        <!-- BEGIN SIDEBAR -->

        <!-- END SIDEBAR -->
        <!-- BEGIN PAGE -->
        <div id="main-content">
                        <div class="row">
		<div class="col-md-12">
                        
                        <div class="inbox-sec">
				<div class="row">
					
					<div class="col-sm-12">
						<div class="inbox-lists">
                            <div class="inbox-action mainheading">
								<h4><i class="fa fa-photo"></i> Gallery Options</h4>
							</div>


                            <div class="mesages-lists">
								<div id="searchDir" class="stepsForm sf-theme-red">

                        <div class="blue" id="form_wizard_1">

                            <div class="widget-body form">
                                <div action="#" class="ng-pristine ng-valid">
                                    <div class="form-wizard">


                                        <div class="tab-content">
                                            <div class="tab-pane active" id="tab4" style="border-bottom: 1px solid #e8edf2;">

                                                <div class="row">
                                                     <div class=" col-sm-3 ">
                                                        <div class="sf-radio">
                                                            <label>Create Category:</label>
                                                            <label><asp:RadioButton ID="RadioButton1" GroupName="wallet1" AutoPostBack="true" OnCheckedChanged="RadioButton1_CheckedChanged" runat="server" /><span></span></label>
                                                            </div>
                                                         </div>
                                                    <div class=" col-sm-6">
                                                        <div class="sf-radio">
                                                            <label style=" position: relative; top: -8px;">Upload:</label>
                                                             <asp:RadioButtonList ID="RadioButton2" runat="server" AutoPostBack="true"   CssClass="mylistP" RepeatDirection="Horizontal" OnSelectedIndexChanged="RadioButton2_SelectedIndexChanged">
                                                               
                                                                        <asp:ListItem Value="1"> Videos</asp:ListItem>
                                                                        <asp:ListItem Value="2"> Image</asp:ListItem>
                                                                    </asp:RadioButtonList>
                                                            </div>
                                                        </div>
                                                    </div>





                                                <table style="font-size: 13px;" class="tablefulldh">
                                                   
                                                

                                                        <tr>
                                                            <td width="100%" colspan="3">
                                                                <div class="span5 text-left">
                                                                   

                                                                    <style type="text/css">
                                                                        .tablefulldh {
                                                                        width:100%;
                                                                        }
                                                                        .tab-pane .sf-radio {
                                                                        padding-top:0px;
                                                                        }
                                                                        table.mylistP input {
    width: 13px;
    display: block;
    float: left;
    border-style: none;
    display: inline-block;
    width: 18px;
    height: 18px;
    background-color: #fff;
    border: 1px solid #dbdbdb;
    text-align: center;
    vertical-align: top;
    -webkit-box-sizing: border-box;
    -moz-box-sizing: border-box;
    -ms-box-sizing: border-box;
    -o-box-sizing: border-box;
    box-sizing: border-box;
}
table#ctl00_ContentPlaceHolder1_radioCategoryUsedfor {
    width: 100%;
}
 table#ctl00_ContentPlaceHolder1_RadioButton2 {width: 50%;display: inline-table; }

                                                                        table.mylistP label {
                                                                            width: 20px;
                                                                            display: block;
                                                                            float: left;
                                                                        }

                                                                        table#ctl00_ContentPlaceHolder1_radioCategoryUsedfor label {
                                                                               width: 41px;
    display: block;
    float: left;
    margin-top: 5px;
}
                                                                    </style>
                                                                </div>
                                                                 
                                                            </td> 
                                                        </tr>
                                                        <tr> 
                                                            <td width="100%" colspan="3">



                                                                <div class="span2"></div>
                                                                <div class="span8 text-center">
                                                                    <div id="div2" visible="false" class="alert alert-danger alert-dismissable" runat="server">
                                                                    </div>
                                                                    <table id="tblinsert" runat="server" style="font-size: 13px; max-width: 98%; margin: auto" visible="false" class="table table-striped table-bordered table-advance table-hover unique1">
                                                                        <tbody>
                                                                            <tr >
                                                                                <td width="30%"><strong style="color: #000 !important;">Select Category</strong></td>
                                                                                <td width="35%" >
                                                                                    <asp:DropDownList ID="ddlcategory" runat="server">
                                                                                        <asp:ListItem>Select Category</asp:ListItem>
                                                                                    </asp:DropDownList>
                                                                                </td>
                                                                            </tr>


                                                                            <tr>
                                                                                <td width="30%"><strong style="color: #000 !important;">Name</strong></td>
                                                                                <td width="35%">
                                                                                    <asp:TextBox ID="txtname" runat="server"></asp:TextBox>
                                                                                </td>
                                                                            </tr>

                                                                            <tr>
                                                                                <td width="100%" colspan="2">

                                                                                    <div class="span6 text-right">
                                                                                    </div>





                                                                                </td>


                                                                            </tr>
                                                                            <tr>
                                                                                <td colspan="2">
                                                                                    <table id="tblimg" runat="server" style="font-size: 13px; max-width: 98%; margin: auto" visible="false" class="table table-striped table-bordered table-advance table-hover unique1">
                                                                                        <tbody>
                                                                                            <tr>
                                                                                                <td width="30%"><strong style="color: #000 !important;">Insert Images</strong></td>
                                                                                                <td width="35%">
                                                                                                    <asp:FileUpload ID="imageupload" runat="server" sty onchange="showpreview(this);" style="width:284px"/>
                                                                                                     <img id="imagepath" runat="server" src="" style="max-height: 78px;" />
                                                                                                   <%-- <asp:Image ID="profile_long_Image" AlternateText="No Image Found" Width="200px" Height="100px" runat="server" />

                                                                                                    <li><a role="button" data-toggle="modal" href="#myModal3"><i class="icon-paper-clip"></i>Select Image</a></li>--%>
                                                                                                </td>
                                                                                            </tr>


                                                                                        </tbody>
                                                                                    </table>

                                                                                </td>

                                                                            </tr>
                                                                            <tr>
                                                                                <td colspan="2">
                                                                                    <table id="tblurl" runat="server" style="font-size: 13px; max-width: 98%; margin: auto" visible="false" class="table table-striped table-bordered table-advance table-hover unique1">
                                                                                        <tbody>
                                                                                            <tr>
                                                                                                <td width="30%"><strong style="color: #000 !important;">Paste Video Url</strong></td>
                                                                                                <td width="35%">
                                                                                                    <asp:TextBox ID="txturl" runat="server"></asp:TextBox>
                                                                                                </td>
                                                                                            </tr>
                                                                                        </tbody>
                                                                                    </table>
                                                                                </td>
                                                                            </tr>
                                                                            <tr>
                                                                                <td width="30%" colspan="2">
                                                                                    <button id="btngallery" class="btn btn-success" runat="server" onserverclick="btngallery_ServerClick" style="margin: auto; display: block;">Submit</button>
                                                                                </td>

                                                                            </tr>
                                                                        </tbody>
                                                                    </table>
                                                                    <div id="div3" visible="false" class="alert alert-danger alert-dismissable" runat="server">
                                                                    </div>

                                                                    <div id="div4" visible="false" class="alert alert-danger alert-dismissable" runat="server">
                                                                    </div>
                                                                </div>
                                                                <div class="span2"></div>
                                                            </td>


                                                        </tr>

                                                </table>
                                                <br />
                                                <div id="div1" visible="false" class="alert alert-danger alert-dismissable" runat="server">
                                                </div>
                                                <table id="tblwallet" runat="server" style="font-size: 13px; max-width: 50%; margin: auto" visible="false" class="table table-striped table-bordered table-advance table-hover unique1">
                                                    <tbody>
                                                        <tr>
                                                            <td width="30%"><strong style="color: #000 !important;">Create Category Name</strong></td>
                                                            <td width="35%">
                                                                <asp:TextBox ID="txtcatname" runat="server"></asp:TextBox>
                                                            </td>
                                                        </tr>
                                                        <tr>
                                                            <td width="30%"><strong style="color: #000 !important;">Use For</strong></td>
                                                            <td width="35%">
                                                                <asp:RadioButtonList ID="radioCategoryUsedfor" runat="server" CssClass="mylist" RepeatDirection="Horizontal">
                                                                    <asp:ListItem Value="0" Selected="True">All</asp:ListItem>
                                                                    <asp:ListItem Value="1">Vedio</asp:ListItem>
                                                                    <asp:ListItem Value="2">Gallery</asp:ListItem>
                                                                </asp:RadioButtonList>
                                                                <style type="text/css">
                                                                    table.mylist input {
                                                                        width: 13px;
                                                                        display: block;
                                                                        float: left;
                                                                    }

                                                                    table.mylist label {
                                                                        width: 20px;
                                                                        display: block;
                                                                        float: left;
                                                                    }
                                                                </style>
                                                            </td>
                                                        </tr>
                                                        <tr>
                                                            <td width="30%" colspan="2">
                                                                <button id="btncategory" class="btn btn-success" runat="server" onclick="return insertcategory();" style="margin: auto; display: block;">Submit</button>
                                                            </td>

                                                        </tr>

                                                    </tbody>
                                                </table>
                                                <div id="myModal3" class="modal hide fade" tabindex="-1" role="dialog" aria-labelledby="myModalLabel2" aria-hidden="true">
                                                    <div class="modal-header">
                                                        <button type="button" class="close" data-dismiss="modal" aria-hidden="true">
                                                            ×</button>
                                                        <h4 id="H1">Change Image</h4>
                                                    </div>
                                                    <div class="modal-body">
                                                        <div id="ErrorDiv_Popup2">
                                                        </div>

                                                        <div class="form-horizontal">

                                                            <div id="div1_repassword2" class="control-group">
                                                                <!--Border Color-->
                                                                <label class="control-label">Select Image </label>
                                                                <div class="controls input-icon">
                                                                    <asp:FileUpload ID="FileUpload1" runat="server" />
                                                                    <span id="span1_repassword2" data-original-title="please write a valid Re-Password">
                                                                        <!--Tooltip-->
                                                                        <i id="i1_repassword2"></i>
                                                                        <!--Icon-->
                                                                    </span>
                                                                </div>
                                                            </div>
                                                        </div>

                                                    </div>

                                                    <div class="modal-footer">
                                                        <asp:Label ID="lblMessage" runat="server" ForeColor="Red"
                                                            EnableViewState="False"></asp:Label>

                                                        <asp:Button ID="button2" runat="server" Text="submit" class="btn btn-success" OnClick="button2_Click" />

                                                        <button class="btn btn-danger" data-dismiss="modal" runat="server" type="button" id="Button4"><i class="icon-ban-circle icon-white"></i>Cancel</button>
                                                    </div>
                                                </div>
                                            </div>
                                        </div>
                                        <div class="form-actions clearfix">
                                            <br clear="all">
                                        </div>
                                        <div id="div_msg" runat="server">
                                        </div>
                                        <div id="div_error" runat="server">
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>
                            
                        </div>
                                </div>
                        
                        
                        
                        </div><!-- Inbox lists -->
					</div>
				</div>
			</div>












             <div class="inbox-sec">
				<div class="row">
					
					<div class="col-sm-12">
						<div class="inbox-lists">
                                    
                                    <div class="inbox-action mainheading">
                                        <h4><i class="fa fa-list"></i> Gallery List</h4>
                                    </div>



                            <div class="mesages-lists">
								
								
                            
                            <div class="row">
                            <div class="col-sm-12">
                            <div class="table-d">
                            <div class="table-responsive">

                                        <table id="example" class="table table-striped table-hover table-bordered">
                                            <thead>
                                                <tr>
                                                    <th width="5%">#</th>
                                                    <th width="20%"> Category</th>
                                                    <th width="15%">Name</th>
                                                    <th width="15%" class="hidden-phone">Date</th>
                                                    <th width="15%" class="hidden-phone">Media</th>
                                                    <th width="">Update Status</th>
                                                   <%--<th width="25%" >Images</th>--%>
                                                </tr>
                                            </thead>
                                            <tbody id="repMsg">
                                            </tbody>
                                        </table>
                                    </div>
                                
                                </div>
                            </div>
                            </div>
                                    
                                    
									</div>


                                </div>
                            </div>
                        </div> </div>











                    </div>
                
</div>
	</div>

</div>
  
  
</div>


</asp:Content>

