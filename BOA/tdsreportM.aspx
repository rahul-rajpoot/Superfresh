<%@ Page Title="" Language="C#" MasterPageFile="~/BOA/adminDynamic.master" AutoEventWireup="true" CodeFile="tdsreportM.aspx.cs" Inherits="BOA_tdsreportM" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
    <link rel="stylesheet" type="text/css" href="../assets/gritter/css/jquery.gritter.css" />
    <link rel="stylesheet" type="text/css" href="../assets/uniform/css/uniform.default.css" />
    <link rel="stylesheet" type="text/css" href="../assets/chosen-bootstrap/chosen/chosen.css" />
    <link rel="stylesheet" type="text/css" href="../assets/bootstrap-daterangepicker/daterangepicker.css" />
    <link rel="stylesheet" href="../assets/data-tables/DT_bootstrap.css" />
      <script type="text/javascript">

          var mloginid = '<%= Session["MloginiD"] %>';

          jQuery(document).ready(function () {

              if (mloginid != "") {

                  GetMemberDetails(mloginid);
                  gettdsReport(mloginid);
              }
              else {

              }

          });
        
          //_________________________Bind Member Details______________
          function GetMemberDetails(username) {
              $.ajax({
                  type: "POST",
                  url: "Payoutreport.asmx/GetMember_Details",
                  data: "{ username:'" + username + "' }",
                  contentType: "application/json; charset=utf-8",
                  dataType: "json",
                  success: BindMemberDetails,
                  error: function (xhr, status, error) {
                      // Empty Text BoX Start
                      var username = document.getElementById("lbl_username");
                      var name = document.getElementById("lbl_name");
                      var doj = document.getElementById("lbl_doj");
                      var designation = document.getElementById("lbl_designation");
                      var sponame = document.getElementById("lbl_sponame");
                      var spousername = document.getElementById("lbl_spousername");
                      var package = document.getElementById("lbl_package");
                      //   var Currentbalance = document.getElementById("txt_currentbal");
                      username.innerHTML = "";
                      name.innerHTML = "";
                      doj.innerHTML = "";
                      designation.innerHTML = "";
                      sponame.innerHTML = "";
                      spousername.innerHTML = "";
                      package.innerHTML = "";
                      //  Currentbalance.value = "00";
                      // End

                      $('html, body').animate({ scrollTop: 0 }, '0.2');
                      $('#errorDiv').html("" + '<%=  MSG.Show("Invalid_DistributorID") %>' + "");
                      $('#errorDiv').addClass("alert alert-error");
                      $('#errorDiv').show();
                  }

              });
          }

          function BindMemberDetails(Result) {
              //  $('#progressbar').html("");
              FillData(Result);
          }


          //________________________________________________Bind Label  _________________________________
          var Regno = 0;
          var fullname = "";
          function FillData(Result) {
              var jsonData = Result.d;
              var username = document.getElementById("lbl_username");
              var name = document.getElementById("lbl_name");
              var doj = document.getElementById("lbl_doj");
              var designation = document.getElementById("lbl_designation");
              var sponame = document.getElementById("lbl_sponame");
              var spousername = document.getElementById("lbl_spousername");
              var package = document.getElementById("lbl_package");
              //var Currentbalance = document.getElementById("txt_currentbal");

              if (jsonData.length > 0) {
                  $("#Div_memberDetails").removeClass("DisplayNone");
                  $("#printT").removeClass("DisplayNone");
                  $('#errorDiv').hide();

                  for (var iCount = 0; iCount < jsonData.length; iCount++) {
                      username.innerHTML = (jsonData[0].Username);
                      name.innerHTML = (jsonData[0].Name);
                      fullname = (jsonData[0].Name);
                      doj.innerHTML = (jsonData[0].Doj);
                      designation.innerHTML = (jsonData[0].Designation);
                      sponame.innerHTML = (jsonData[0].Sponame);
                      spousername.innerHTML = (jsonData[0].Spousername);
                      package.innerHTML = (jsonData[0].package);
                      //   Currentbalance.value = jsonData[0].CurrentBalance;
                      Regno = jsonData[0].regno;
                  }


              }
              else {
                  var username = document.getElementById("lbl_username");
                  var name = document.getElementById("lbl_name");
                  var doj = document.getElementById("lbl_doj");
                  var designation = document.getElementById("lbl_designation");
                  var sponame = document.getElementById("lbl_sponame");
                  var spousername = document.getElementById("lbl_spousername");
                  var package = document.getElementById("lbl_package");
                  //var Currentbalance = document.getElementById("txt_currentbal");
                  username.innerHTML = "";
                  name.innerHTML = "";
                  doj.innerHTML = "";
                  designation.innerHTML = "";
                  sponame.innerHTML = "";
                  spousername.innerHTML = "";
                  package.innerHTML = "";
                  //   Currentbalance.value = "00";
                  $('html, body').animate({ scrollTop: 0 }, '0.2');
                  $('#errorDiv').html("No Record Found.");
                  $('#errorDiv').addClass("alert alert-error");
                  $('#errorDiv').show();
                  return false;
              }
          }
          //_________________________Bind table_________________________
          function gettdsReport(mloginid) {
              $.ajax({
                  type: "POST",
                  url: "Payoutreport.asmx/Get_tdsReport",
                  data: "{username:'" + mloginid + "'}",
                  contentType: "application/json; charset=utf-8",
                  dataType: "json",
                  success: BindActivetionRequest1,
                  error: function (xhr, status, error) {

                  }

              });
          }
          function BindActivetionRequest1(msg) {

              var table = '';
              var jsonData = msg.d;
              for (var iCount = 0; iCount < jsonData.length; iCount++) {
                  var row = '<tr>';
                  row += '<td>' + (iCount + 1) + '</td>';
                  row += '<td>' + jsonData[iCount].Payid + '</td>';
                  row += '<td>' + jsonData[iCount].total + '</td>';
                  row += '<td>' + jsonData[iCount].tdsRate + '</td>';
                  row += '<td>' + jsonData[iCount].tds + '</td>';                
                  row += '</tr>';
                  table += row;
              }
              $('#repMsg').html(table);
              $('#example').dataTable().val(table);

          }
          function callPrint() {
              w = window.open("printwelcome.htm?name=TDS Report", "", "location=0,status=1,scrollbars=1,width=1000,height=650");
              w.moveTo(0, 0);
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
                    <h3 class="page-title">
                       TDS Report <small></small>
                    </h3>
                    <ul class="breadcrumb">
                        <li><a href="Default.aspx"><i class="icon-home"></i></a><span class="divider">&nbsp;</span>
                        </li>
                        <li><a href="#">Member Wiae</a> <span class="divider">&nbsp;</span> </li>
                        <li><a href="#">TDS Report</a><span class="divider-last">&nbsp;</span></li>
                       
                    </ul>
                </div>
            </div>
            <!-- END PAGE HEADER-->
            <div class="form-horizontal">
             <!-- Member Details Status CONTENT -->
                <div class="row-fluid">
               <div class="span12">
                  <div class="widget">
                            <div class="widget-title">
                                <h4><i class="icon-pushpin"></i>Member Details:</h4>
                                <span class="tools">
                           			<a href="javascript:;" id="A1" class="icon-chevron-down"></a>
                        		</span>
                            </div>                   
                    <div id="Div_memberDetails"  class="widget-body">
                      <table class="table table-striped table-bordered table-advance  ">
                           <thead>
                              <tr>
                                 <th colspan="4"><i class="icon-question-sign"></i> Member Status</th>
                              </tr>
                           </thead>
                           <tbody>
                              <tr>
                                 <td width="15%"><strong>Username</strong></td>
                                 <td width="35%"><label class="control-label" id="lbl_username" style="width:100%;" ></label> </td>
                                 <td width="15%"><strong>Name</strong></td>
                                 <td width="35%"><label class="control-label" id="lbl_name" style="width:100%;" ></label></td>
                              </tr>
                                 <tr>
                                 <td width="15%"><strong>Designation</strong></td>
                                 <td width="35%"><label class="control-label" id="lbl_designation" style="width:100%;" ></label> </td>
                                 <td width="15%"><strong>Date of Joining</strong></td>
                                 <td width="35%"><label class="control-label" id="lbl_doj" style="width:100%;" ></label></td>
                              </tr>
                              <tr>
                                 <td width="15%"><strong>Sponsor Username</strong></td>
                                 <td width="35%"><label class="control-label" id="lbl_spousername"  style="width:100%;"></label></td>
                                 <td width="15%"><strong>Sponsor Name</strong></td>
                                 <td width="35%"><label class="control-label" id="lbl_sponame"  style="width:100%;"></label></td>
                              </tr>
                               <tr>
                                 <td width="15%"><strong>Package Name</strong></td>
                                 <td width="35%"><label class="control-label" id="lbl_package"  style="width:100%;"></label></td>
                                 <td width="15%"><strong></strong></td>
                                 <td width="35%"><label></label></td>
                              </tr>
                           </tbody>
                        </table>
                      
                    </div>
                 </div>
               </div>
             
               
            </div>
                <!-- END Member Details Status CONTENT --> 
                 <!--START CONTENT OF TDS REPORT-->
                <div class="row-fluid" id="txtgrid">
                    <div class="span12">
                        <div class="widget">
                            <div class="widget-title">
                                <h4>
                                    <i class="icon-list-ol"></i>TDS Report
                                </h4>
                                <span class="tools"><a href="#" onclick="tableToExcel('example', 'TDSReport' , 'PAYOUT REPORT ALL LIST')" class="icon-download-alt element" data-original-title="Download"
                                    data-toggle="tooltip" data-placement="top"></a><a href="javascript:;" class="icon-print element"
                                        data-original-title="Print" onclick="callPrint();" data-toggle="tooltip" data-placement="top">
                                    </a><a href="javascript:;" class="icon-chevron-down"></a>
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
                                               Cutoff-Month 
                                            </th>
                                            <th class="hidden-phone">
                                              Total Income
                                            </th>
                                            <th class="hidden-phone">
                                              TDS Rate(%)
                                            </th>
                                            <th class="hidden-phone">
                                              TDS Amount (Rs.)
                                            </th>
                                           <%-- <th class="hidden-phone">
                                              Net Payble
                                            </th>--%>
                                           
                                           
                                        </tr>
                                    </thead>
                                    <tbody id="repMsg">
                                    </tbody>
                                </table>
                            </div>
                        </div>
                    </div>
                </div>
                <!--END CONTENT OF TDS REPORT-->
            </div>
            </div>
               <!-- END PAGE CONTAINER-->
 </div>
</asp:Content>

