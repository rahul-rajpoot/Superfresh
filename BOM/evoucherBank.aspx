<%@ Page Title="" Language="C#" MasterPageFile="~/BOM/DynamicMember.master" AutoEventWireup="true" CodeFile="evoucherBank.aspx.cs" Inherits="BOA_list_voucher" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server">
    <!-- PAGE SPECIFIC SCRIPTS -->
    <link rel="stylesheet" type="text/css" href="../assets/gritter/css/jquery.gritter.css" />
    <link rel="stylesheet" type="text/css" href="../assets/uniform/css/uniform.default.css" />
    <link rel="stylesheet" type="text/css" href="../assets/chosen-bootstrap/chosen/chosen.css" />
    <link rel="stylesheet" type="text/css" href="../assets/bootstrap-daterangepicker/daterangepicker.css" />
    <link rel="stylesheet" href="../assets/data-tables/DT_bootstrap.css" />
    <!--- PAGE SPECIFIC SCRIPTS ENDS -->
 
<%--    <script src="../Controler%20JS/list_voucher.aspx.js" type="text/javascript"></script>--%>
 
 
 <script>

     var type_value = "Used";
     var memberRegno = '<%= Session["MaxReg"] %>';
     var mloginid = '<%= Session["Mloginid"] %>';
     //________________________________________________Document Ready _________________________________


  jQuery(document).ready(function () {
      EvoucherCountDetails();
      GetEVoucher(memberRegno,'', '', '', '', 'Used');
      getKit('0');
  });

  //________________________________________________Evoucher Cout Details _________________________________


  function EvoucherCountDetails() { 
      $.ajax({
          type: "POST",
          url: "Getdata_member.asmx/CountEvoucherBank",
          data: "{regno:'" + memberRegno + "'}",
          contentType: "application/json; charset=utf-8",
          dataType: "json",
          success: BuildLabel,
          error: function (xhr, status, error) {
              
          }

      });
  }
  function BuildLabel(msg) {
      $('#<%= lbl_totalevoucher.ClientID%>').html(msg.d[0]);
       $('#<%= lbl_freeevoucher.ClientID%>').html(msg.d[1]);
       $('#<%= lbl_soldevoucher.ClientID%>').html(msg.d[2]);
  }


     //______________________________________________Evoucher Type Select______________________________

     function Used() {
         var free_v = $("#<%= Radio_free.ClientID%>").val();
         type_value = free_v;
         $('#progressdiv').html('<img src="../img/progress_loading.GIF" />');
         setTimeout(function FilterListEvoucher() { GetEVoucher(memberRegno,'', '', '', '', 'Used') }, 100);
     }
     function SoldBNJ() {
         var solbnj_v  = $("#<%= Radio_soldbnj.ClientID%>").val();
         type_value = solbnj_v;
        // GetEVoucher(memberRegno,'', '', '', '', 'All');
         $('#progressdiv').html('<img src="../img/progress_loading.GIF" />');
         setTimeout(function FilterListEvoucher() { GetEVoucher(memberRegno, '', '', '', '', 'All') }, 100);
     }
     function Sold() {
         var sold_v = $("#<%= Radio_sold.ClientID%>").val();
         type_value = sold_v;
       //  GetEVoucher(memberRegno,'', '', '', '', 'Available');
         $('#progressdiv').html('<img src="../img/progress_loading.GIF" />');
         setTimeout(function FilterListEvoucher() { GetEVoucher(memberRegno, '', '', '', '', 'Available') }, 100);
     }

     //_______________________________________________Kit Bind _________________________________________

     function getKit(s) {
         $.ajax({
             type: "POST",
             url: "../BOA/getData.asmx/GetKit",
             //Pass the "Count" parameter, via JSON object.
             data: "{kid:'" + s + "', kitType:'-1'}",
             contentType: "application/json; charset=utf-8",
             dataType: "json",
             success: BuildTable,
             error: function (xhr, status, error) {
                 
             }

         });
     }
     function BuildTable(msg) {
         var JoinCtr = 0;
         var RechargeCtr = 0;
         var table = '<option  value="" >--Select Kit--</option>';
         var jsonData = msg.d;
         for (var iCount = 0; iCount < jsonData.length; iCount++) {
             if (jsonData[iCount].kitType == '0' && JoinCtr == '0') {
                 JoinCtr = JoinCtr + 1;
                 table += '<optgroup label="----Joining Kit----" />'
             }
             if (jsonData[iCount].kitType == '1' && RechargeCtr == '0') {
                 RechargeCtr = RechargeCtr + 1;
                 table += '<optgroup label="----Recharge Kit----" />'
             }
             else {
             }
             table += '<option value=' + jsonData[iCount].kID + '>' + jsonData[iCount].kitCode + '</option>';
         }
         $('#sel1').html(table);



     }

     //_______________________________________________Get All E- Voucher List _________________________________________


     function GetEVoucher(regno, kid, datefrom, dateto, loginid, type) {
         $.ajax({
             type: "POST",
             url: "Getdata_member.asmx/EvoucherBank",
             data: "{regno:'" + regno + "',kid:'" + kid + "', Reg_date_from:'" + datefrom + "', Reg_date_to : '" + dateto + "',loginid:'" + mloginid + "',type:'" + type + "'}",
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
             row += '<td class="hidden-phone">' + jsonData[iCount].RequestNo + '</td>';
             row += '<td>' + jsonData[iCount].EpinNumber + '</td>';
             row += '<td>' + jsonData[iCount].EpinCode + '</td>';
             row += '<td><strong>' + jsonData[iCount].KitCode + '</strong>  <small class="info-fade">' + jsonData[iCount].KitType + '</small></td>';
             row += '<td>' + jsonData[iCount].Registredby + '</td>';
             row += '<td class="hidden-phone">' + jsonData[iCount].RegistredDate + '</td>';
             row += '<td class="hidden-phone">' + jsonData[iCount].InvoiceNo + '</td>';
             row += '<td class="hidden-phone">' + jsonData[iCount].InvoiceDate + '</td>';
             row += '</tr>';
             table += row;
         }
         $('#repMsg').html(table);
         $('#example').dataTable().val(table);
         $('#progressdiv').html("");
         $('#progressicon_text').html("");
     }

     //_______________________________________________ Username Search on (TextChang) _________________________________________

     function GetMemberWise() {
         if ($("#<%=txtUserName.ClientID%>").val().length >= 0)
          {
             $('#progressicon_text').html('<img src="../assets/pre-loader/Textpreloader.GIF"   />');
             setTimeout(function GetMemberWise() { GetEVoucher(memberRegno,'', '', '', $("#<%=txtUserName.ClientID%>").val(), type_value) }, 100);
         }
     }
 
     //_______________________________________________ Kit Code Search on (Kit Item Change) _________________________________________

     function GetListEVoucher_ByKitID() {
         var kid = $('#sel1').val();
         if (kid <= 0) {
             GetEVoucher(memberRegno,'', '', '', '' , type_value);

         }
         else {
             GetEVoucher(memberRegno,kid, '', '', '', type_value);
         }
     }

     //_______________________________________________ Filter Kid, Username and Sale Date on List Evoucher Button _________________________________________

     function FilterListEvoucher() {
         var username = $('#<%=txtUserName.ClientID%>').val();
         var calender = $('#form-date-range').text();
         var kid = $('#sel1').val();
         $('#progressdiv').html('<img src="../img/progress_loading.GIF" />');
         setTimeout(function FilterListEvoucher() { GetEVoucher(memberRegno ,kid, calender, '', username, type_value) }, 100);

     }


     //_______________________________________________ Print _________________________________________


     function callPrint() {
         w = window.open("printwelcome.htm?name=E-Voucher Bank", "", "location=0,status=1,scrollbars=1,width=1000,height=650");
         w.moveTo(0, 0);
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
                        Bank Epin <small></small>
                    </h3>
                    <ul class="breadcrumb">
                        <li><a href="Default.aspx"><i class="icon-home"></i></a><span class="divider">&nbsp;</span></li>
                        <li><a href="">Epin Manager</a> <span class="divider">&nbsp;</span></li>
                        <li><a href="evoucherBank.aspx">Bank Epin</a><span class="divider-last">&nbsp;</span></li>
                    </ul>
                </div>
            </div>
            <!-- END PAGE HEADER-->
            <!-- BEGIN PAGE CONTENT-->
            <!-- BEGIN FORM-->
            <%-- <form action="#"   class="form-horizontal">--%>
              <div   class="form-horizontal">
                  <div class="row-fluid">
                      <div class="span12">
                          <div class="widget">
                              <div class="widget-title">
                                  <div class="span4 widget-title">
                                      <h4 align="center">
                                          <i class="icon-random"></i>Total Epin : 
                                          <asp:Label ID="lbl_totalevoucher" runat="server" Text=""></asp:Label>
                                      </h4>
                                  </div>
                                  <div class="span4 widget-title">
                                      <h4>
                                          <i class=" icon-tint"></i>Used Epin :
                                           <asp:Label ID="lbl_soldevoucher" runat="server" Text=""></asp:Label>
                                      </h4>
                                  </div>
                                  <div class="span4 widget-title">
                                      <h4>
                                          <i class="icon-ok-circle"></i>Available Epin :
                                           <asp:Label ID="lbl_freeevoucher" runat="server" Text=""></asp:Label>
                                      </h4>
                                  </div>
                              </div>
                          </div>
                      </div>
                  </div>
            <!-- EVOUCHER DETAILS -->
            <div class="row-fluid">
                <div class="span12">
                    <div class="widget">
                        <div class="widget-title">
                            <h4>
                                <i class="icon-credit-card"></i>List Epin</h4>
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
                                        Select Registration Date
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
                              <label class="control-label">Epin </label>
                              <div class="controls">
                                 <label class="radio">
                                 <div class="radio" id="Div1"><span class="checked" > <input    onclick="Used();" runat="server" id="Radio_free" type="radio" name="optionsRadios1" value="Used"  checked="" style="opacity: 0;"></span></div>
                                 Used
                                 </label>
                             
                                 <label class="radio">
                                 <div class="radio" id="Div2"><span class="checked" ><input onclick="Sold();" runat="server" id="Radio_sold" type="radio" name="optionsRadios1" value="Available"    style="opacity: 0;"></span></div>
                                 Available </label> 
                                
                                <label class="radio">
                                 <div class="radio" id="Div3"><span class="checked" ><input runat="server" onclick="SoldBNJ();" id="Radio_soldbnj" type="radio" name="optionsRadios1" value="All"   style="opacity: 0;"></span></div>
                                 All
                                 </label>
                                 
                                  
                              </div>
                           </div>
                                
                            </div>
                             <div class="span6">
                                <div class="control-group" style="display:none;">
                                    <label class="control-label">
                                        Username </label>
                                    <div class="controls input-icon">
                                        <input type="text" id="txtUserName" class="span8" onkeyup="return GetMemberWise();" runat="server" />
                                           <span id="span_id_fname" class="input-warning ">   
                                             <i id="progressicon_text" >  </i> 
                                           </span>
                                    </div>
                                </div>
                            </div>
                            </div>
                             <div class="widget-body">
                                <div id="progressdiv" class="span6">
                            
                            </div>
                          <div class="span6" align="right"> <div class="control-group">
                                    <div class="controls right">
                                        <button type="button" id="btnlistvoucher" onclick="return FilterListEvoucher();" class="btn btn-success">
                                            <i class="icon-list"></i>List Epin</button>
                                    </div>
                                </div>  </div>
                         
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
                                <i class="icon-list-ol"></i>Epin List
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
                                        <th class="hidden-phone">
                                        Request Code
                                        </th>
                                        <th>
                                            Epin No
                                        </th>
                                        <th>
                                            Epin Code
                                        </th>
                                        <th>
                                            Kit Details
                                        </th> 
                                         <th>
                                           Registered By
                                        </th>   
                                        <th class="hidden-phone">
                                           Registered Date
                                        </th>
                                           <th class="hidden-phone">
                                           Invoice No
                                        </th>
                                        <th class="hidden-phone">
                                           Invoice Date
                                        </th>
                                     
                                   
                                    </tr>
                                </thead>
                                <tbody id="repMsg">
                                </tbody>
                            </table>
                        </div>
                    </div>
                </div>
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
