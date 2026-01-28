<%@ Page Title="" Language="C#" MasterPageFile="~/BOA/AdminMaster.master" AutoEventWireup="true" CodeFile="mailbox.aspx.cs" Inherits="BOA_mailboxes" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server">
<script src="d_newdhr/js/jquery-2.1.3.js"></script>
    <script>

        // _______________________ Global Variable ______________________

        var PageIndex = 1;
        var PageSize = 50;
        //______________________ Document Ready ____________________

        jQuery(document).ready(function () {
            $('#message_div').html('<img id="ProgressImg" src="../img/progress_loadingText.GIF" />');
            setTimeout(function () { GetAllMessage(1, PageSize); }, 200);

        });

        //_______________________ Message Box Bind ______________________

        function GetAllMessage(PageIndex_new, PageSize_new) {
            var _Message = {};
            _Message.PageIndex = PageIndex_new;
            _Message.PageSize = PageSize_new;
            _Message.Regno = '<%= Session["MaxReg"] %>';
              _Message.Loginid = $('#txtSearc_msg').val();
              $.ajax({
                  type: "POST",
                  url: "getdata.asmx/GetMails",
                  data: "{message:" + JSON.stringify(_Message) + " }",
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
                  row += '<td class="sf-check"><label><input type="checkBox" name="check_list2"  value=' + jsonData[iCount].msgID + '><span></span></label></td>';
                  row += '<td onclick="tablerowClick(' + jsonData[iCount].msgID + ')" class=" ' + jsonData[iCount].seen + '">' + jsonData[iCount].fromRegNo + '</td>';
                  row += '<td  onclick="tablerowClick(' + jsonData[iCount].msgID + ')">  <i class="icon ' + jsonData[iCount].Attachments + '"> </i> &nbsp;<strong>' + jsonData[iCount].msgSubject + '</strong>  <small class="info-fade hidden-phone">' + jsonData[iCount].smalltext + '</small></td>';
                  row += '<td onclick="tablerowClick(' + jsonData[iCount].msgID + ')" class="hidden-phone ' + jsonData[iCount].seen + '">' + jsonData[iCount].msgDate + '</td>';

                  row += '</tr>';

                  table += row;
              }
              if (jsonData.length <= 0) {
                  $('#message_table').hide();
                  $('html, body').animate({ scrollTop: 0 }, '0.2');
                  $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button><strong> Warning</strong>, No Record Found. !!");
                  $('#errorDiv').removeClass().addClass("alert alert-info");
              }
              else {

                  $('#message_table').show();
                  $('#errorDiv').html('');
                  $('#errorDiv').removeClass();
              }
              $('#repMsg').html(table);
              $('#message_div').html('');
          }


          function tablerowClick(msgid) {

              $(location).attr('href', 'MessageDetails.aspx?msgid=' + msgid * 875473534674);

          }

          //__________________________ Next _______________________________

          function Next() {
              PageIndex = PageIndex + 1;
              $('#message_div').html('<img id="ProgressImg" src="../img/progress_loadingText.GIF" />');
              setTimeout(function Next() { GetAllMessage(PageIndex, PageSize); }, 200);


          }
          //__________________________ Previous _______________________________

          function Previous() {
              PageIndex = PageIndex - 1;
              if (PageIndex <= 0) {

                  $('#message_div').html('<img id="ProgressImg" src="../img/progress_loadingText.GIF" />');
                  setTimeout(function Previous() { GetAllMessage(1, PageSize); }, 200);
              }
              $('#message_div').html('<img id="ProgressImg" src="../img/progress_loadingText.GIF" />');
              setTimeout(function Previous() { GetAllMessage(PageIndex, PageSize); }, 200);

          }
          //______________________Delete ______________________________


          var noofselectedMember2 = 0
          function Delete() {
              var regno = '';
              for (i = 0; i < document.Activate.check_list2.length; i++) {
                  if (document.Activate.check_list2[i].checked == true) {
                      regno += document.Activate.check_list2[i].value + ",";
                      noofselectedMember2 = noofselectedMember2 + 1;
                  }
              }
              if (noofselectedMember2 > 0) {
                  ActivateMember2(regno);
              }
              else {
                  $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> You have select  <strong>" + noofselectedMember2 + "</strong> Members please select at least one member. !!");
                  $('#errorDiv').removeClass().addClass("alert alert-info");
                  $('#errorDiv').show();
              }

          }
          function ActivateMember2(strregno) {
              $.ajax({
                  type: "POST",
                  url: "getdata.asmx/RemoveMessage",
                  data: "{ regnostr:'" + strregno + "',type:'Remove' }",
                  contentType: "application/json; charset=utf-8",
                  dataType: "json",
                  success: MemberDeactiveSuccess,
                  error: function (xhr, status, error) {

                      $('html, body').animate({ scrollTop: 0 }, '0.2');
                      $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button>Sorry, There are techinical error please try again. !!");
                      $('#errorDiv').addClass("alert alert-error");
                      $('#errorDiv').show();
                  }

              });
          }
          function MemberDeactiveSuccess(updatestatus) {
              var jsonData = updatestatus.d;
              switch (updatestatus.d) {
                  case "false":
                      $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> Failed, Message Not Deleted Successfully. !!");
                      $('#errorDiv').removeClass().addClass("alert alert-error");
                      $('#errorDiv').show();
                      break;
                  case "true":
                      $('#message_div').html('<img id="ProgressImg" src="../img/progress_loadingText.GIF" />');
                      setTimeout(function MemberDeactiveSuccess(updatestatus) { GetAllMessage(1, PageSize); }, 200);
                      $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> Success, <strong>" + noofselectedMember2 + "</strong> Message Deleted Successfully. !!");
                      $('#errorDiv').removeClass().addClass("alert alert-success");
                      $('#errorDiv').show();
                      break;
              }
          }
          //___________________ Checked Unchecked CheckBox _________________________

          function Check2(chk) {
              if (document.Activate.Check_ctr2.checked == true) {

                  for (i = 0; i < chk.length; i++)
                      chk[i].checked = true;
              } else {

                  for (i = 0; i < chk.length; i++)
                      chk[i].checked = false;
              }
          }
          //_______________________________Search ____________________________________

          function Search() {
              $('#message_div').html('<img id="ProgressImg" src="../img/progress_loadingText.GIF" />');
              setTimeout(function Search() { GetAllMessage(PageIndex, PageSize) }, 200);
          }
    </script>

</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">
    <div class="main-content">
        <div class="breadcrumbs">
            <ul>
              <li><a href="Default.aspx" title="">Dashboard</a></li>
                <li><a href="#" title="">Customer Support</a></li>
              <li><a href="#" title="">Inbox</a></li>
            </ul>
        </div>
        <div class="heading-sec">
            <div class="row">
                <div class="col-md-4 column">
                    <div class="heading-profile">
                        <h2>Message Center</h2>
                        <span>Check your mailbox.</span>
                    </div>
                </div>
                <div class="col-md-8 column" style="display:none;">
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
                    

                    <!-- MAILBOX CONTENT -->
                    <div class="row">
		<div class="col-md-12" >
			<div class="inbox-sec">
				<div class="row">
					
					<div class="col-sm-12">
						<div class="inbox-lists">




                                <div class="inbox-action mainheading">
                                    <div class="row">
                                    <div class="col-sm-4">
                                        <h4><i class="fa fa-envelope"></i>Message Center</h4>
                                        </div>
                                        <div class="col-sm-8">
                                    <div class="tools pull-right mtop7 mail-btn" style="margin-top: 6px;">
                                        <div class="btn-group">
                                            <a class="btn btn-warning" data-original-title="Reply" href="#" data-toggle="tooltip" data-placement="top">
                                                <i class="fa fa-share-alt"></i>
                                            </a>

                                            <a class="btn btn-danger element" data-original-title="Delete" href="#" onclick="Delete();" data-toggle="tooltip" data-placement="top">
                                                <i class="fa fa-trash"></i>
                                            </a>
                                        </div>
                                        <div class="btn-group">
                                            <a class="btn btn-success element" data-original-title="Compose" href="Composemail.aspx" data-toggle="tooltip" data-placement="top">
                                                <i class="fa fa-plus"></i>
                                            </a>
                                        </div>
                                        <div class="btn-group">
                                            <a class="btn btn-info element" data-original-title="Prev" href="#" onclick="Previous();" data-toggle="tooltip" data-placement="top">
                                                <i class="fa fa-chevron-left"></i>
                                            </a>
                                            <a class="btn btn-info element" data-original-title="Next" onclick="Next();" data-toggle="tooltip" data-placement="top">
                                                <i class="fa fa-chevron-right"></i>
                                            </a>
                                        </div>
                                    </div>
                                    </div>
                                   </div>
                                </div>



                            <div class="mesages-lists">
								<div id="searchDir" class="stepsForm sf-theme-red">

                                <div id="message_div2" class="ng-pristine ng-valid">
                                    <form name="Activate" class="row">
                                        <table id="message_table" class="table table-condensed table-striped table-hover no-margin" style="cursor: pointer">
                                            <thead>
                                                <tr>
                                                    <th class="sf-check" style="width:100px;">
                                                        <label>
                                                            <input type="checkbox" name="Check_ctr2" value="yes" onclick="Check2(document.Activate.check_list2)" class="no-margin"><span></span>
                                                        </label>
                                                    </th>
                                                    <th >Sent by
                                                    </th>
                                                    <th>Subject
                                                    </th>
                                                    <th class="right-align-text hidden-phone" style="width: 17%">Date
                                                    </th>
                                                </tr>
                                            </thead>
                                            <tbody id="repMsg">
                                            </tbody>

                                        </table>
                                    </form>
                                    <div id="message_div" align="center" class="center">
                                    </div>
                                    <div id="errorDiv">
                                    </div>

                                </div>
                                    </div>
                                </div>

                            </div>
                        </div>
                    </div>
                    <!-- END MAILBOX CONTENT -->

                </div>
        </div>


    </div>

                </div>
        </div>


    </div>







    <style>
        #repMsg th #repMsg tr {
            vertical-align:middle;
        }
        #repMsg .sf-check {
        width:auto;
        }
    </style>

</asp:Content>

