<%@ Page Title="" Language="C#" MasterPageFile="~/BOA/AdminMaster.master" AutoEventWireup="true" CodeFile="SupportTickets.aspx.cs" Inherits="User_SupportTickets" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
    <script src="d_newdhr/js/jquery-2.1.3.js"></script>
     <link href="http://ajax.googleapis.com/ajax/libs/jqueryui/1.8.1/themes/base/jquery-ui.css" rel="stylesheet" type="text/css"/>
    <script type="text/javascript" src="http://ajax.googleapis.com/ajax/libs/jqueryui/1.8.1/jquery-ui.min.js"></script>  
    <style>
        .go-top{
            float:right;
        }
    </style>
           <script>

           // _______________________ Global Variable ______________________

           var PageIndex = 1;
           var PageSize = 10;
           //______________________ Document Ready ____________________

           jQuery(document).ready(function () {
               $('#message_div').html('<img id="ProgressImg" src="img/progress_loadingText.GIF" />');
               setTimeout(  function () { GetAllMessage(1, PageSize); }, 200);
              
           });

           //_______________________ Message Box Bind ______________________

          function GetAllMessage(PageIndex_new, PageSize_new) {
              var _Message = {};
              _Message.PageIndex = PageIndex_new;
              _Message.PageSize = PageSize_new;
              _Message.Regno = '1';
              _Message.Loginid = $('#txtSearc_msg').val();
                      $.ajax({
                         type: "POST",
                         url: "../BOM/GetData_Member.asmx/GetAdminMails",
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
              for (var iCount=0;iCount<jsonData.length; iCount++) {
                  var row = '<tr>';
                  if (jsonData[iCount].msgSubject == "Inquiry form") {
                      row += '<td >' + jsonData[iCount].msgType + '</td>';
                      row += '<td >' + jsonData[iCount].FullName + '</td>';
                      row += '<td >' + jsonData[iCount].Contact + '</td>';
                      row += '<td >' + jsonData[iCount].Email + '</td>';
  
                      row += '<td >' + jsonData[iCount].msgDate + '</td>';
                      row += '<td > <i class="icon ' + jsonData[iCount].Attachments + '"> </i> &nbsp;<strong>' + jsonData[iCount].msgSubject + '</strong> </td>';
                      row += '<td >' + jsonData[iCount].Sendstatus + '</td>';
                      row += '<td >' + jsonData[iCount].activeFlag + '</td>';

                  }
                  else {
                      row += '<td onclick="tablerowClick(' + jsonData[iCount].msgID + ',' + jsonData[iCount].Rmsgid + ')" class=" ' + jsonData[iCount].seen + '">' + jsonData[iCount].msgType + '</td>';
                      row += '<td onclick="tablerowClick(' + jsonData[iCount].msgID + ',' + jsonData[iCount].Rmsgid + ')" class=" ' + jsonData[iCount].seen + '">' + jsonData[iCount].FullName + '</td>';
                      row += '<td onclick="tablerowClick(' + jsonData[iCount].msgID + ',' + jsonData[iCount].Rmsgid + ')" class=" ' + jsonData[iCount].seen + '">' + jsonData[iCount].Contact + '</td>';
                      row += '<td onclick="tablerowClick(' + jsonData[iCount].msgID + ',' + jsonData[iCount].Rmsgid + ')" class=" ' + jsonData[iCount].seen + '">' + jsonData[iCount].Email + '</td>';

                      row += '<td onclick="tablerowClick(' + jsonData[iCount].msgID + ',' + jsonData[iCount].Rmsgid + ')" class=" ' + jsonData[iCount].seen + '">' + jsonData[iCount].msgDate + '</td>';
                      row += '<td  onclick="tablerowClick(' + jsonData[iCount].msgID + ',' + jsonData[iCount].Rmsgid + ')">  <i class="icon ' + jsonData[iCount].Attachments + '"> </i> &nbsp;<strong>' + jsonData[iCount].msgSubject + '</strong> </td>';
                      row += '<td onclick="tablerowClick(' + jsonData[iCount].msgID + ',' + jsonData[iCount].Rmsgid + ')" class="hidden-phone ' + jsonData[iCount].seen + '">' + jsonData[iCount].Sendstatus + '</td>';
                      row += '<td onclick="tablerowClick(' + jsonData[iCount].msgID + ',' + jsonData[iCount].Rmsgid + ')" class="hidden-phone ' + jsonData[iCount].seen + '">' + jsonData[iCount].activeFlag + '</td>';
                  }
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
             //__________________________ Next _______________________________

             function Next() {
                 PageIndex = PageIndex + 1;
                 $('#message_div').html('<img id="ProgressImg" src="img/progress_loadingText.GIF" />');
                 setTimeout(function Next() { GetAllMessage(PageIndex, PageSize); }, 200);


             }
             //__________________________ Previous _______________________________

             function Previous() {
                 PageIndex = PageIndex - 1;
                 if (PageIndex <= 0) {

                     $('#message_div').html('<img id="ProgressImg" src="img/progress_loadingText.GIF" />');
                     setTimeout(function Previous() { GetAllMessage(1, PageSize); }, 200);
                 }
                 $('#message_div').html('<img id="ProgressImg" src="img/progress_loadingText.GIF" />');
                 setTimeout(function Previous() { GetAllMessage(PageIndex, PageSize); }, 200);

             }
             function tablerowClick(msgid, rmgid) {

                 $(location).attr('href', 'TicketDetail.aspx?msgid=' + msgid + '&rmsgid=' + rmgid);

             }
</script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <div class="main-content">
        <div class="breadcrumbs">
            <ul>
                <li><a href="Default.aspx" title="">Home</a></li>
                <li><a href="#/" title="">Customer Support</a></li>
                
            </ul>
        </div>
        <div class="heading-sec">
            <div class="row">
                <div class="col-md-4 column">
                    <div class="heading-profile">
                        <h2>Customer Support</h2>
                        <span>Manage support ticket</span>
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
    


    
	<div class="panel-content ng-scope">
            <div class="row">
                <div class="col-md-12">
                    <div class="inbox-sec">
                        <div class="row">

                            <div class="col-sm-12">
                                <div class="inbox-lists">
                                     <div class="inbox-action mainheading">
                                        <div class="row">
                                        <div class="col-sm-6">

                                            <h4><i class="fa fa-list"></i>Ticket List</h4>
                                        </div>
                                        <div class="col-sm-6">
                                            
                                        </div>
                                            </div>
                                    </div>

                <div class="mesages-lists">

                                        <div class="slimScrollDiv" style="position: relative; overflow: hidden; width: 100%;">
                                            <ul class="message-list message-list2" style="overflow: hidden; width: 100%;">
                                                <div class="row">
                                                </div>

                                                <div class="row">
                                                    <div class="col-sm-12">
                                                        <div class="table-d">

                <div class="table-responsive">
                        <table class="table table-striped table-hover table-bordered" id="example">
                                <thead>
                                <tr>
                                        <th style="width:10%">
                                        Ticket No
                                    </th>
                                    <th style="width:10%">
                                        Username
                                    </th>
                                    <th style="width:10%">
                                        Contact No
                                    </th>
                                    <th style="width:10%">
                                        EmailID
                                    </th>
                                       
                                    <th style="width:10%">
                                        Date
                                    </th>
                                    <th class="hidden-phone" style="width:33%">
                                        Subject
                                    </th>
                                        <th class="right-align-text" style="width:17%">
                                        Action
                                    </th>
                                    <th class="right-align-text" style="width:17%">
                                        Status
                                    </th>
                                </tr>
                                </thead>
                                <tbody id="repMsg">
                                </tbody>
                                              
                            </table>
                </div>
                <div id="message_div" align="center"  class="center"></div>                      
                <div id="errorDiv" ></div>                      
                </div>
                                                        </div>
                                                    </div>
                                                </ul>
                            </div>
                                <!-- Inbox lists -->
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>


    </div>
        </div>
        </div>
</asp:Content>

