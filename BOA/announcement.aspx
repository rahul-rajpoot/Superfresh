<%@ Page Title="" Language="C#" MasterPageFile="~/BOA/AdminMaster.master" AutoEventWireup="true" CodeFile="announcement.aspx.cs" Inherits="BOA_announcement" %>

<%@ Register Assembly="FreeTextBox" Namespace="FreeTextBoxControls" TagPrefix="FTB" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server">
    <script src="https://ajax.googleapis.com/ajax/libs/jquery/3.3.1/jquery.min.js"></script>
    
    <%--<script>
        var newstype = '0';
        //---------------- Get data-------------------//
        $(document).ready(function () {

            getallAnn();
        });
        function getallAnn() {
            $.ajax({
                type: "POST",
                url: "getData.asmx/GetAnnouncement",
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
            //for (var iCount = 0; iCount < jsonData.length; iCount++)
			//{
            //    var row = '<li class="unread masbox">';
            //    row += '<input class="select-message" type="checkbox">';
            //    row += '<div class="sender-name">' + jsonData[iCount].Message + '</div>';
            //    row += '<p style="font-size: 9px; display: inline-table; padding-left: 25px;">' + jsonData[iCount].msgDate + '</p>';
            //    row += '<div class="iconshow3"><a href=""><code>' + jsonData[iCount].DisplaySide + '</code></a>';
            //    row += ' <a title="Deactive"  onclick="return deleteAnnouncement(' + jsonData[iCount].msgID + ');" style="text-decoration:none;"><i class=" ""' + jsonData[iCount].StsIcon + '"></i><span class="hidden-phone"> ' + jsonData[iCount].ChangeStatus + '</span> </a>  <a title="Delete"  class="" href="#!" onclick="return deleteAnnouncementnewsByID(' + jsonData[iCount].msgID + ');" style="text-decoration:none;">  <i class="fa fa-trash-o"></i></a></div>';
                // row += '<td><a  class="" href="#!" onclick="return editAnnouncement(' + jsonData[iCount].DisplaySide + ');" style="text-decoration:none;"><i class=" icon-remove-sign"></i><span class="hidden-phone"> edit</span> </a> </td>';
                //<a ></a>
            //    row += '</li>';
            //    table += row;
           // }

				for (var iCount = 0; iCount < jsonData.length; iCount++) {
                var row = '<tr>';

                //row += '<td><input type="checkBox"> </td>';
				row += '<td>' + (iCount+1) + '</td>';
                row += '<td>' + jsonData[iCount].Message + '</td>';
                row += '<td class="hidden-phone">' + jsonData[iCount].msgDate + '</td>';
                    row += '<td> <a href=""><code>' + jsonData[iCount].DisplaySide + '</code></a> </td>';
                    row += '<td> <span class="label label-' + jsonData[iCount].smalltext + '">' + jsonData[iCount].msgType + '</span></td>';
                    row += '<td><a  class="" href="#!" onclick="return editAnnouncement(' + jsonData[iCount].msgID + ');" style="text-decoration:none;"><i class=" icon-remove-sign"></i><span class="hidden-phone"> edit</span> </a>|<a title="Deactive"  onclick="return deleteAnnouncement(' + jsonData[iCount].msgID + ');" style="text-decoration:none;"><i class="' + jsonData[iCount].StsIcon + '"></i><span class="hidden-phone"> ' + jsonData[iCount].ChangeStatus + '</span> </a> | <a title="Delete"  class="" href="#!" onclick="return deleteAnnouncementnewsByID(' + jsonData[iCount].msgID + ');" style="text-decoration:none;"> Delete <i class="fa fa-trash-o"></i></a></td>';
		         row += '</tr>';

                table += row;
            }
		   
		   
		   
		   
            $('#repMsg').html(table);
        }

        //_________________ Edit_______________//
        function editAnnouncement(msgID) {
           
            getAnnouncementByID(msgID);
            $("#<%=hfID.ClientID%>").val(msgID);

        }

        function getAnnouncementByID(msgID) {
           
            $.ajax({
                type: "POST",
                url: "getData.asmx/GetAnnouncement",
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
            $("#<%=hfID.ClientID%>").val(jsonData[0].msgID);
            //var doc = document.getElementById("ctl00_ContentPlaceHolder1_txtArea1_designEditorArea");
            //doc.val(jsonData[0].Message);
            var aa = $("#<%=txtArea1.ClientID%>").innerHTML(jsonData[0].Message);
            //var aa = document.getElementById("ctl00_ContentPlaceHolder1_txtArea1");
            //aa.value = "ctl00_ContentPlaceHolder1_txtArea1";
            alert(aa);

        }

        function deleteAnnouncement(msgID) {

            deleteAnnouncementByID(msgID);
        }
        function deleteAnnouncementByID(msgID) {
            $.ajax({
                type: "POST",
                url: "getData.asmx/DeleteAnnouncement",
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

        function deleteAnnouncementnewsByID(msgID) {
            $.ajax({
                type: "POST",
                url: "getData.asmx/DeleteAnnouncement_new",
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
            $("#errorDiv").removeClass().addClass('alert alert-success');
            $("#errorDiv").html("<button data-dismiss='alert' class='close'>×</button> <strong>Success, </strong>Announcement deleted Successfully.");
            getallAnn();
            return false;
        }

        function deleteSucess(msg) {
            var jsonData = msg.d;
            $("#errorDiv").removeClass().addClass('alert alert-success');
            $("#errorDiv").html("<button data-dismiss='alert' class='close'>×</button> <strong>Success, </strong>Announcement status changed successfully.");
            getallAnn();
            return false;
        }
        //_______________________________________________//

        //----------VALIDATE FORM AND CALL ADD STUDENT FUNCTION------
        function insertAnnouncement() {
            var valid = true;
            var popupMessage = "";

            var Ann = $("#<%=txtArea1.ClientID%>").val();
            if (Ann == "") {
                Ann = $("#<%=txtArea1.ClientID%>").val();
             }
             if (Ann == "") {
                 popupMessage += '<%=  MSG.Show("Blank_Announcement") %>';
                          //$("#<%=txtArea1.ClientID%>").addClass("rederrorHighlight");
                          valid = false;
                      }
                      if (valid == false) {
                          alert(popupMessage);
                          return false;
                      }
                      if (AddAnnouncement()) {
                          return true;
                      }
                      else {
                          return false;
                      }
                      return true;
                  }

                  //----------INSERT UPDATE ANNOUNCEMENT----------------
                  function AddAnnouncement() {
                      $("#btSubmit").attr("disabled", "disabled");
                      var AnnText = $("#<%=txtArea1.ClientID%>").val();

                      $.ajax({
                          type: "POST",
                          contentType: "application/json; charset=utf-8",
                          url: "getData.asmx/AddAnnouncement",
                          data: "{ AnID: 0,AnnText: '" + AnnText + "' , view:'" + newstype + "'}",
                          dataType: "json",
                          success: AnnSuccess,
                          failure: AnnFailed
                      });
                      function AnnSuccess(insertResult) {
                          var AnnID = insertResult.d;
                          if (AnnID != "") {
                                $("#errorDiv").removeClass().addClass('alert alert-success');
                                $("#errorDiv").html("<button data-dismiss='alert' class='close'>×</button> <strong>Success, </strong>Announcement added successfully.");
                                  getallAnn();
                              }
                              else {
                                  //  popup("There is some error so we are reloading this page and please try again.");
                                  $("#btSubmit").removeAttr("disabled");
                                  window.location.reload();
                              }
                              return true;
                          }
                          function AnnFailed(result) {
                              // popup("Error : " + result);
                              $("#btSubmit").removeAttr("disabled");
                              return false;
                          }
                      }

                      //______ End__________/
    </script>--%>
    <script>
       
        //---------------- Get data-------------------//
        jQuery(document).ready(function () {
            $('#example').dataTable();

        });
    </script>

    <style>
        table#ctl00_ContentPlaceHolder1_showon input
        {
            display: inline-table;
            /* left: 17px; */
            position: relative;
            right: -18px;
            top: -4px;
        }
        table#ctl00_ContentPlaceHolder1_showon label 
        {
            position: relative;
            display: inline;
               top: -5px;
    left: 15px;
    margin: 15px;
        }
        table#ctl00_ContentPlaceHolder1_showon
        {
            position: relative;
            display: inline;
        }

    </style>

    <script>
        function NewsTypFuncation(type) {
            newstype = type;
        }
    </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">
    <div class="main-content">
        <div class="breadcrumbs">
            <ul>
                <li><a href="Default.aspx" title="">Home</a></li>
                <li><a href="#" title="">Masters</a></li>
                <li><a href="#" title="">Announcements</a></li>
            </ul>
        </div>
        <div class="heading-sec">
            <div class="row">
                <div class="col-md-4 column">
                    <div class="heading-profile">
                        <h2>News & Announcements</h2>
                        <span>Let your customer know it.</span>
                    </div>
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


        <!-- Panel Content -->
        <div  id="errorDiv"></div>
        <div id="errorT" runat="server" visible="false">
                <asp:Label ID="lblmessage" runat="server"></asp:Label>
            </div>
        <div class="panel-content ng-scope">
            <div class="row">
                <div class="col-md-12">
                    <div class="inbox-sec">
                        <div class="row">

                            <div class="col-sm-12">
                                <div class="inbox-lists">
                                    <div class="inbox-action">
                                        <ul>
                                            <%--<li>
                                                <label>
                                                    <input onclick="NewsTypFuncation('0');" runat="server" id="Radio_Announcment" type="radio" name="select-all">
                                                    On Dashboard
                                                </label>
                                            </li>
                                            <li>
                                                <label>
                                                    <input onclick="NewsTypFuncation('1');" runat="server" id="Radio_News" type="radio" name="select-all">
                                                    On Visitor Page</label></li>
                                            <li>
                                                <label>
                                                    <input onclick="NewsTypFuncation('2');" runat="server" id="Radio_Both" type="radio" name="select-all">
                                                    Both</label></li>
                                            <li></li>--%>
                                            <asp:RadioButtonList ID="showon" runat="server" RepeatDirection="Horizontal">
                                                <asp:ListItem Value="0" Selected="True"> On Dashboard</asp:ListItem>
                                                <asp:ListItem Value="1">On Visitor Page</asp:ListItem>
                                                <asp:ListItem Value="2">Both</asp:ListItem>
                                            </asp:RadioButtonList>
                                        </ul>
                                    </div>
									
									
                                    <div class="mesages-lists">
                                        <div id="searchDir">
                                            <form class=" ng-pristine ng-valid" action="#">
                                                <%--<textarea rows="3" id="txtArea1" runat="server" class="form-control"></textarea>--%>
                                                <ftb:freetextbox id="txtArea1" width="1000px" runat="server"></ftb:freetextbox>
                                                <%--  <textarea class="form-control wysihtml5" rows="6" id="txtArea1" runat="server"></textarea>--%>
                                                <div class="text-right floatightbutton">
                                                    <asp:HiddenField ID="Conid" runat="server" />
                                    <button type="button" id="btSubmit" runat="server" class="btn btn-warning" onserverclick="btSubmit_ServerClick">
                                        <i class="icon-plus icon-white"></i>
                                        Submit</button>
                                    <button type="button" id="btUpdate" runat="server" class="btn btn-info" onserverclick="btUpdate_ServerClick">
                                        <i class="icon-plus icon-white"></i>
                                        Update</button>
                                                </div>
                                            </form>
                                        </div>
                                       <!-- <div class="slimScrollDiv" style="position: relative; overflow: hidden; width: 100%; height: 300px;">
                                            <ul id="message-list" class="message-list" style="overflow: auto; width: auto; height: 300px;">                                                                                         
         
                                                </ul>
                                        </div>-->
                                    </div>
                                </div>
                                <!-- Inbox lists -->
                            </div>
							
							 <!--*********************************************************************************************************************-->
							<div class="row">
								<div class="col-md-12">
									<div class="inbox-sec">
										<div class="row">

												<div class="col-sm-12">
										<div class="inbox-lists">
                             <div class="inbox-action mainheading">
                                <h4><i class="fa fa-list"></i> Announcement List</h4>
                            </div>
							
							<div class="mesages-lists">
							<div class="slimScrollDiv" style="position: relative; overflow: hidden; width: 100%;">
                                <ul class="message-list message-list2" style="overflow: hidden; width: 100%;">
							
							<div class="row">
                            <div class="col-sm-12">
                            <div class="table-d">
                            <div class="table-responsive">
							
							<%--<table class="table table-striped table-bordered dataTable no-footer">
                                    <thead>
                                    <tr>
									
                                        <th width="5%">#</th>
                                        <th width="25%">Message</th> 
                                        <th width="12%">Date</th>
                                        <th width="15%">Display</th>                                      
                                        <th width="15%" >Status</th>
                                        <th width="15%" >Option</th>
                                         
                                    </tr>
                                    </thead>
                                    <tbody id="repMsg">
                                    </tbody>
                                </table>--%>
                                 <asp:Repeater ID="repeter1" runat="server">
                                <HeaderTemplate>
                                    <table id="example" class="table  table-bordered">
                                        <thead>
                                            <tr>
                                                <th style="width: 5%">#
                                                </th>
                                                <th style="width: 50%">Message
                                                </th>
                                                <th style="width: 15%"> Date
                                                </th>
                                                <th style="width: 10%">Display
                                                </th>
                                                <th style="width: 10%">Status
                                                </th>
                                                <th align="center" style="width: 10%">Action
                                                </th>
                                            </tr>
                                        </thead>
                                </HeaderTemplate>
                                <ItemTemplate>
                                    <tr class="">
                                        <asp:HiddenField ID="id" runat="server" Value='<%# Eval("Newsid")%>' />
                                        <td >
                                            <%# Container.ItemIndex + 1%>
                                        </td>
                                        <td >
                                            <asp:Label ID="Label1" runat="server" Text='<%# Eval("News")%>'></asp:Label>
                                        </td>
                                        <td>
                                            <asp:Label ID="Label2" runat="server" Text='<%# Eval("newsdate")%>'></asp:Label>
                                        </td>
                                        <td >
                                            <%--<code '<%# Eval("DisplayView")%>'></code>--%>
                                            <a href=""><code> <%# Eval("DisplayView")%> </code></a> 
                                            <%--<img src='<%# Eval("DisplayView")%>' style="width: 100px" />--%>
                                        </td>
                                        <td >
                                            <asp:LinkButton ID="LinkButton1" Text=' <%# Eval("status")%>' CssClass="btn btn-success" runat="server" OnClick="Status" />
                                        </td>
                                        <td >
                                            <asp:LinkButton ID="lnkEdit" Text="Edit" runat="server" OnClick="lnkEdit_Click" />
                                        </td>
                                    </tr>
                                </ItemTemplate>
                                <FooterTemplate>
                                </table>
                                </FooterTemplate>
                            </asp:Repeater>
							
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
							
							
							
							<!--*********************************************************************************************************************-->
                        </div>
						
                    </div>
                </div>
            </div>
        </div>


    </div>
    <asp:HiddenField ID="hfID" runat="server" />
</asp:Content>

