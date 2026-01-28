<%@ Page Title="" Language="C#" MasterPageFile="~/BOA/AdminMaster.master" AutoEventWireup="true" CodeFile="newsevents.aspx.cs" Inherits="BOA_newsevents" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server">
    <script src="https://ajax.googleapis.com/ajax/libs/jquery/3.3.1/jquery.min.js"></script>
    <script>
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
            for (var iCount = 0; iCount < jsonData.length; iCount++) {
                var row = '<li class="unread masbox">';

                row += '<input class="select-message" type="checkbox">';
                row += '<div class="sender-name">' + jsonData[iCount].Message + '</div>';
                row += '<p style="font-size: 9px; display: inline-table; padding-left: 25px;">' + jsonData[iCount].msgDate + '</p>';

                row += '<div class="iconshow3"><a href=""><code>' + jsonData[iCount].DisplaySide + '</code></a>';
                row += ' <a title="Deactive"  onclick="return deleteAnnouncement(' + jsonData[iCount].msgID + ');" style="text-decoration:none;"><i class=" ""' + jsonData[iCount].StsIcon + '"></i><span class="hidden-phone"> ' + jsonData[iCount].ChangeStatus + '</span> </a>  <a title="Delete"  class="" href="#!" onclick="return deleteAnnouncementnewsByID(' + jsonData[iCount].msgID + ');" style="text-decoration:none;">  <i class="fa fa-trash-o"></i></a></div>';
                // row += '<td><a  class="" href="#!" onclick="return editAnnouncement(' + jsonData[iCount].DisplaySide + ');" style="text-decoration:none;"> | <i class=" icon-remove-sign"></i><span class="hidden-phone"> edit</span> </a> </td>';
                
                //<a ></a>

                row += '</li>';

                table += row;
            }

            $('#message-list').html(table);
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
            $("#<%=txtArea1.ClientID%>").val(jsonData[0].Message);
            var aa = document.getElementById("ctl00_ContentPlaceHolder1_txtArea1");
            aa.value = "ctl00_ContentPlaceHolder1_txtArea1";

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
            alert("Announcement deleted Successfully.");
            getallAnn();
            return false;
        }

        function deleteSucess(msg) {
            var jsonData = msg.d;
            alert("Announcement Status Change Successfully.");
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
                              //window.location.href = "Success.aspx";
                              alert("" + '<%=  MSG.Show("Add_Announcemnt") %>' + "");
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
    </script>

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
                <li><a href="#/" title="">Home</a></li>
                <li><a href="#/" title="">Dashboard</a></li>
            </ul>
        </div>
        <div class="heading-sec">
            <div class="row">
                <div class="col-md-4 column">
                    <div class="heading-profile">
                        <h2>News & Event </h2>
                        <span>Let your customer know it.</span>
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
            <div class="row">
                <div class="col-md-12">
                    <div class="inbox-sec">
                        <div class="row">

                            <div class="col-sm-12">
                                <div class="inbox-lists">
                                    <div class="inbox-action">
                                        <ul>
                                            <li>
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
                                        </ul>
                                    </div>
                                    <div class="mesages-lists">
                                        <div id="searchDir">
                                            <form class=" ng-pristine ng-valid" action="#">
                                                <textarea rows="3" id="txtArea1" runat="server" class="form-control"></textarea>
                                                <div class="text-right floatightbutton">
                                                    <button id="btSubmit" runat="server" onclick="return insertAnnouncement();" type="button" class="btns  sky-skin  sml-btn ">Submit</button>
                                                    <button type="reset" class="btns  red-skin  sml-btn ">Reset</button>
                                                </div>
                                            </form>
                                        </div>
                                        <div class="slimScrollDiv" style="position: relative; overflow: hidden; width: 100%; height: 300px;">
                                            <ul id="message-list" class="message-list" style="overflow: auto; width: auto; height: 300px;">
                                                
                                                
                                                

                                                <%--<li class="unread  masbox">
                                                    <input class="select-message" type="checkbox">
                                                    <h3 class="sender-name">Welcome to Alps Softech !</h3>
                                                    <a title="Delete"><i class="fa fa-trash-o"></i></a>
                                                    <a title="View"><i class="fa fa-eye"></i></a>
                                                    <a title="Deactive" class=""><i class="fa fa-check"></i></a>

                                                </li>--%>
                                                </ul>
                                        </div>
                                    </div>
                                </div>
                                <!-- Inbox lists -->
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>


    </div>
    <asp:HiddenField ID="hfID" runat="server" />
</asp:Content>

