<%@ Page Title="" Language="C#" MasterPageFile="~/BOA/adminDynamic.master" AutoEventWireup="true" CodeFile="ManageMsg.aspx.cs" Inherits="BOA_ManageMsg" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server">
    <!-- PAGE SPECIFIC SCRIPTS -->
    <link rel="stylesheet" type="text/css" href="../assets/gritter/css/jquery.gritter.css" />
    <link rel="stylesheet" type="text/css" href="../assets/uniform/css/uniform.default.css" />
 
    <link rel="stylesheet" type="text/css" href="../assets/bootstrap-daterangepicker/daterangepicker.css" />
    <link rel="stylesheet" href="../assets/data-tables/DT_bootstrap.css" />
 
 
 
 <script>


     //________________________________________________Document Ready _________________________________


     jQuery(document).ready(function () {

         GetEVoucher('0', '');
     });




     //_______________________________________________Get All E- Voucher List _________________________________________


     function GetEVoucher(msgid, caption) {

         $.ajax({
             type: "POST",
             url: "../BOM/Getdata_member.asmx/All_Message",
             data: "{msgid:'" + msgid + "', caption:'" + caption + "'}",
             contentType: "application/json; charset=utf-8",
             dataType: "json",
             success: BindListVoucher,
             error: function (xhr, status, error) {

             }

         });
     }
     function BindListVoucher(msg) {

         var table = '';
         var jsonData = msg.d;
         for (var iCount = 0; iCount < jsonData.length; iCount++) {
             var row = '<tr>';

             row += '<td>' + (iCount + 1) + '</td>';
             row += '<td><a href="Default.aspx?id=' + jsonData[iCount].caption + '">' + jsonData[iCount].caption + '</a></td>';
             row += '<td>' + jsonData[iCount].message + '</td>';
             row += '<td> <i class="icon-pencil"></i><input id="Button1" type="button" onclick="Edit_Message(' + jsonData[iCount].msgid + ');" value="Edit" role="button"  data-toggle="modal"  href="#myModal3" class="btn btn-link" /></td>';
           //  row += '<td><a href="#!"  role="button"  data-toggle="modal"  href="#myModal3" class="btn btn-link"   onclick="return Edit_Message(' + jsonData[iCount].msgid + ');" style="text-decoration:none;"><i class="icon-pencil"></i><span class="hidden-phone"> Edit</span> </a> | <a href="#!" onclick="return deleteAnnouncement(' + jsonData[iCount].msgid + ');" style="text-decoration:none;"><i class="icon-remove"></i><span class="hidden-phone"> Delete</span> </a></td>';
             
             row += '</tr>';
             table += row;

         }

         $('#repMsg').html(table);

         $('#example').dataTable().val(table);
         $('#progressdiv').html("");
         $('#progressicon_text').html("");
     }
     function Edit_Message(msgid) {
         document.getElementById('<%=txt_p_old2.ClientID%>').disabled = true;
         document.getElementById("msgid_hf").value = msgid;
         $.ajax({
             type: "POST",
             url: "../BOM/Getdata_member.asmx/GetMSg",
             data: "{ msgid:'" + msgid + "' }",
             contentType: "application/json; charset=utf-8",
             dataType: "json",
             success: msg_success,
             error: function (xhr, status, error) {
             }
         });
     }

     function msg_success(msgs) {
         var jsonData = msgs.d;
         $("#<%=txt_p_new2.ClientID%>").val(jsonData[0]);
         $("#<%=txt_p_old2.ClientID%>").val(jsonData[1]);

     }

     function UpdateMessage() {
         var msgid = document.getElementById("msgid_hf").value;
         $('#ErrorDiv_Popup2').html("Message Changed Successfully.");
         $('#ErrorDiv_Popup2').addClass("<button data-dismiss='alert' class='close'>×</button> alert alert-success");
         $('#ErrorDiv_Popup2').show();
         $.ajax({
             type: "POST",
             url: "../BOM/Getdata_member.asmx/UpdateMessage",
             data: "{ msgid:'" + msgid + "', key:'" + $("#<%=txt_p_old2.ClientID%>").val() + "',value:'" + $("#<%=txt_p_new2.ClientID%>").val() + "' }",
             contentType: "application/json; charset=utf-8",
             dataType: "json",
             success: function (result) {
              
             },
             error: function (xhr, status, error) {
                  
             }
         });

         GetEVoucher('0', '');
     }
     //_______________________________________________ Username Search on (TextChang) _________________________________________

     function GetMemberWise() {
         if ($("#<%=txtUserName.ClientID%>").val().length >= 0) {

             $('#progressicon_text').html('<img src="../assets/pre-loader/Textpreloader.GIF"   />');
             setTimeout(function GetMemberWise() { GetEVoucher('', '', '', $("#<%=txtUserName.ClientID%>").val(), type_value) }, 100);
         }
     }

     //_______________________________________________ Kit Code Search on (Kit Item Change) _________________________________________

     function GetListEVoucher_ByKitID() {
         var kid = $('#sel1').val();
         if (kid <= 0) {
             GetEVoucher('', '', '', '', type_value);

         }
         else {
             GetEVoucher(kid, '', '', '', type_value);
         }
     }

     //_______________________________________________ Filter Kid, Username and Sale Date on List Evoucher Button _________________________________________

     function FilterListEvoucher() {
         var username = $('#<%=txtUserName.ClientID%>').val();
         var calender = $('#form-date-range').text();
         var kid = $('#sel1').val();
         $('#progressdiv').html('<img src="../img/progress_loading.GIF" />');
         setTimeout(function FilterListEvoucher() { GetEVoucher(kid, calender, '', username, type_value) }, 100);

     }


     //_______________________________________________ Print _________________________________________


     function callPrint() {
         w = window.open("printwelcome.htm?name=Message Text", "", "location=0,status=1,scrollbars=1,width=1000,height=650");
         w.moveTo(0, 0);
     }

     function NewPassword2() {
         pass = $("#<%=txt_p_new2.ClientID%>").val();
         if (pass == "") {
             $('#div1_new2').removeClass().addClass("control-group error");
             $('#span1_new2').removeClass().addClass("input-error tooltips");
             $('#i1_new2').removeClass().addClass("icon-exclamation-sign");
             return false;
         }
         if (pass.length <= 3) {
             $('#div1_new2').removeClass().addClass("control-group warning");
             $('#span1_new2').removeClass().addClass("input-warning tooltips");
             $('#i1_new2').removeClass().addClass("icon-warning-sign");
             return false;
         }
         else {
             $('#div1_new2').removeClass().addClass("control-group success");
             $('#span1_new2').removeClass().addClass("input-success tooltips");
             $('#i1_new2').removeClass().addClass("icon-ok");
             return false;
         }
     }


     //________________________________________________ Check Previoue Password _________________________________


     function checkoldPassword2() {
         var old_password2 = $("#<%=txt_p_old2.ClientID%>").val();
         $.ajax({
             type: "POST",
             url: "../BOM/Getdata_member.asmx/CheckCaption",
             data: "{ caption:'" + old_password2 + "' }",
             contentType: "application/json; charset=utf-8",
             dataType: "json",
             success: checkoldPasswordSuccess2,
             error: function (xhr, status, error) {

             }

         });
     }
     function checkoldPasswordSuccess2(Resultold2) {
         var jsonData = Resultold2.d;
         switch (Resultold2.d) {
             case "true":
                 $('#div1_old2').removeClass().addClass("control-group success");
                 $('#span1_old2').removeClass().addClass("input-success tooltips");
                 $('#i1_old2').removeClass().addClass("icon-ok");

                 break;
             case "false":
                 $('#div1_old2').removeClass().addClass("control-group error");
                 $('#span1_old2').removeClass().addClass("input-error tooltips");
                 $('#i1_old2').removeClass().addClass("icon-exclamation-sign");

                 break;
         }

     }
 
 
 </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">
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
                        Manage Message <small></small>
                    </h3>
                    <ul class="breadcrumb">
                        <li><a href="Default.aspx"><i class="icon-home"></i></a><span class="divider">&nbsp;</span></li>
                        <li><a href="#">Master</a> <span class="divider">&nbsp;</span></li>
                        <li><a href="ManageMsg.aspx">Manage Message</a><span class="divider-last">&nbsp;</span></li>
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
            <!-- BEGIN FORM-->
            <%-- <form action="#"   class="form-horizontal">--%>
              <div   class="form-horizontal">
                   
            <!-- EVOUCHER DETAILS -->
            <div class="row-fluid hidden">
                <div class="span12">
                    <div class="widget">
                        <div class="widget-title">
                            <h4>
                                <i class="icon-credit-card"></i>List Evoucher</h4>
                            <span class="tools"><a href="javascript:;" class="icon-chevron-down"></a></span>
                        </div>
                        <div id="errorDiv">
                        </div>
                        <div class="widget-body">
                            <div class="span6">
                                <div class="control-group">
                                    <label class="control-label">
                                        Kit Type</label>
                                    <div class="controls">
                                        <select data-placeholder="-- Select Kit --" class="span8"  tabindex="-1" id="sel1" onchange="return GetListEVoucher_ByKitID();">
                                        </select>
                                    </div>
                                </div>
                            </div>
                            <div class="span6">
                                <div class="control-group">
                                    <label class="control-label">
                                        Select Sale Date
                                    </label>
                                    <div class="controls">
                                        <div id="form-date-range" class="btn">
                                            <i class="icon-calendar"></i>&nbsp;<span></span> <b class="caret"></b>
                                        </div>
                                    </div>
                                </div>
                            </div>
                            <div class="clearfix">
                            </div>
                        </div>
                        <div class="widget-body">
                            <div class="span6">
                                <div class="control-group">
                                    <label class="control-label">
                                        User Name</label>
                                    <div class="controls input-icon">
                                        <input type="text" id="txtUserName" class="span8" onkeyup="return GetMemberWise();" runat="server" />
                                           <span id="span_id_fname" class="input-warning ">   
                                             <i id="progressicon_text" >  </i> 
                                           </span>
                                    </div>
                                </div>
                            </div>
                            
                            <div class="span6">
                                  <div class="control-group">
                              <label class="control-label">Evoucher Type</label>
                              <div class="controls">
                                 <label class="radio">
                                 <div class="radio" id="Div1"><span class="checked" > <input    onclick="Free();" runat="server" id="Radio_free" type="radio" name="optionsRadios1" value="Free"  checked="" style="opacity: 0;"></span></div>
                                 Free
                                 </label>
                             
                                 <label class="radio">
                                 <div class="radio" id="Div2"><span class="checked" ><input onclick="Sold();" runat="server" id="Radio_sold" type="radio" name="optionsRadios1" value="Sold"    style="opacity: 0;"></span></div>
                                 Sold </label> 
                                
                                <label class="radio">
                                 <div class="radio" id="Div3"><span class="checked" ><input runat="server" onclick="SoldBNJ();" id="Radio_soldbnj" type="radio" name="optionsRadios1" value="SoldButNotJoin"   style="opacity: 0;"></span></div>
                                 Sold but not Joined
                                 </label>
                                 
                                  
                              </div>
                           </div>
                                
                            </div>

                            </div>
                             <div class="widget-body">
                          <div class="span6" align="right"> <div class="control-group">
                                    <div class="controls right">
                                        <button type="button" id="btnlistvoucher" onclick="return FilterListEvoucher();" class="btn btn-success">
                                            <i class="icon-list"></i>List Message</button>
                                    </div>
                                </div>  </div>
                            <div id="progressdiv" class="span6">
                            
                            </div>
                        </div>
                        <br clear="all">
                    </div>
                </div>
            </div>
            <!-- END EVOUCHER DETAILS -->
              </div>
            <!-- END FORM-->
            <!-- EVOUCHER LIST  -->
            <div class="row-fluid">
                <div class="span12">
                    <div class="widget">
                        <div class="widget-title">
                            <h4>
                                <i class="icon-list-ol"></i>Message List
                            </h4>
                            <span class="tools"><a href="javascript:;" class="icon-download-alt element" data-original-title="Download" data-toggle="tooltip" data-placement="top"></a><a href="javascript:;" class="icon-print element" data-original-title="Print" onclick="callPrint();" data-toggle="tooltip" data-placement="top"></a><a href="javascript:;" class="icon-chevron-down"></a>
                                <!--<a href="javascript:;" class="icon-remove"></a>-->
                            </span>
                        </div>
                        <div class="widget-body" id="printT">
                            <table class="table table-bordered table-hover" id="example">
                                <thead>
                                    <tr style="background-color: #F0F0F0">
                                        <th>
                                            #
                                        </th>
                                        <th>
                                            Caption
                                        </th>
                                        <th>
                                           Message
                                        </th>
                                        <th>
                                            Update
                                        </th> 
                                    </tr>
                                </thead>
                                <tbody id="repMsg">
                                </tbody>
                            </table>
                        </div>
                    </div>
                </div>
                <div id="myModal3" class="modal hide fade" tabindex="-1" role="dialog" aria-labelledby="myModalLabel2" aria-hidden="true">
                       <div class="modal-header">
                           <button type="button" class="close" data-dismiss="modal" aria-hidden="true">
                               ×</button>
                           <h4 id="H1">
                               Update Message</h4>
                       </div>
                       <div class="modal-body">
                       <div id="ErrorDiv_Popup2" >
                       </div>
                       
                                <div class="form-horizontal">
                                        <div id="div1_old2" class="control-group" >  <!--Border Color--> 
                                       <label class="control-label">Caption.</label>
                                     <div   class="controls input-icon"  > <!--Icon put within Textbox-->
                                     <asp:TextBox ID="txt_p_old2" onkeyup="checkoldPassword2();" CssClass="span8 tooltips" runat="server"    data-placement="right"  data-original-title="Enter Valid Caption"  ></asp:TextBox>
                                         <span id="span1_old2" data-original-title="Please Write Valid Caption">  <!--Tooltip-->
                                        <i id="i1_old2" ></i>  <!--Icon-->
                                           </span>
                                       </div>
                                    </div>
                                    <div id="div1_new2" class="control-group" >  <!--Border Color--> 
                                       <label class="control-label">Message</label>
                                     <div   class="controls input-icon"  > <!--Icon put within Textbox-->
                                     <asp:TextBox ID="txt_p_new2" onkeyup="NewPassword2();" CssClass="span8 tooltips"  TextMode="MultiLine" runat="server"    data-placement="right"  data-original-title="Enter Message"  ></asp:TextBox>
                                         <span id="span1_new2" data-original-title="please write a valid message">  <!--Tooltip-->
                                        <i id="i1_new2" ></i>  <!--Icon-->
                                           </span>
                                       </div>
                                    </div>
                                    
                                    </div>

                       </div>
                       
                       <div class="modal-footer">
                           <button class="btn btn-info" type="button" id="PasswordTransactionSubmit" onclick="UpdateMessage();"  ><i class="icon-refresh icon-white"></i>Update</button>
                           <button class="btn btn-inverse" data-dismiss="modal" runat="server" type="button"  id="Button4" ><i class="icon-remove icon-white"></i> Cancel</button>
                       </div>
                   </div>
                <input id="msgid_hf" type="hidden" />
            </div>
            <!-- END EVOUCHER LIST -->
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
    <script type="text/javascript" src="../assets/chosen-bootstrap/chosen/chosen.jquery.min.js"></script>
    <script type="text/javascript" src="../assets/uniform/jquery.uniform.min.js"></script>
    <script type="text/javascript" src="../assets/data-tables/jquery.dataTables.js"></script>
    <script type="text/javascript" src="../assets/data-tables/DT_bootstrap.js"></script>
    <script type="text/javascript" src="../assets/bootstrap-datepicker/js/bootstrap-datepicker.js"></script>
    <script type="text/javascript" src="../assets/bootstrap-daterangepicker/date.js"></script>
    <script type="text/javascript" src="../assets/bootstrap-daterangepicker/daterangepicker.js"></script>
    <script src="../js/scripts.js"></script>
    <!-- END JAVASCRIPTS -->
    </div>




    
</asp:Content>