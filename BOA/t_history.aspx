<%@ Page Title="" Language="C#" MasterPageFile="~/BOA/adminDynamic.master" AutoEventWireup="true" CodeFile="t_history.aspx.cs" Inherits="BOA_deduct_accnt" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
  
     <link href="http://ajax.googleapis.com/ajax/libs/jqueryui/1.8.1/themes/base/jquery-ui.css" rel="stylesheet" type="text/css"/>
    <script type="text/javascript" src="http://ajax.googleapis.com/ajax/libs/jqueryui/1.8.1/jquery-ui.min.js"></script>  
     <!-- PAGE SPECIFIC SCRIPTS -->
    <link rel="stylesheet" type="text/css" href="../assets/gritter/css/jquery.gritter.css" />
    <link rel="stylesheet" type="text/css" href="../assets/uniform/css/uniform.default.css" />
    <link rel="stylesheet" type="text/css" href="../assets/chosen-bootstrap/chosen/chosen.css" />
    <link rel="stylesheet" type="text/css" href="../assets/bootstrap-daterangepicker/daterangepicker.css" />
    <link rel="stylesheet" href="../assets/data-tables/DT_bootstrap.css" />
    <!--- PAGE SPECIFIC SCRIPTS ENDS -->

    <!-- page specific -->
   	<link rel="stylesheet" type="text/css" href="assets/gritter/css/jquery.gritter.css" />
	<link rel="stylesheet" type="text/css" href="assets/uniform/css/uniform.default.css" />
	<link href="assets/fancybox/source/jquery.fancybox.css" rel="stylesheet" />
   
   <!-- jquery slider -->
    <link rel="stylesheet" href="../assets/jslider/css/jslider.css" type="text/css">
    <link rel="stylesheet" href="../assets/jslider/css/jslider.blue.css" type="text/css">
    <link rel="stylesheet" href="../assets/jslider/css/jslider.plastic.css" type="text/css">
    <link rel="stylesheet" href="../assets/jslider/css/jslider.round.css" type="text/css">
    <link rel="stylesheet" href="../assets/jslider/css/jslider.round.plastic.css" type="text/css">
    <!-- end -->
<!-- page specific -->
    <style>
    .DisplayNone{
  display:none;
  
}  
    </style>
    <script>
        var CurrencyCode = '<%= Session["A_CurrencyCode"] %>';
        var CurrencyRate = '<%= Session["A_CurrencyRate"] %>';
        var CurrencySymbol = '<%= Session["A_CurrencySymbol"] %>';
        //________________________________________________ Document ready _________________________________

        $(document).ready(function () {
          
            SearchText();
            $("#Div_memberDetails").addClass("DisplayNone");
            $("#printT").addClass("DisplayNone");

        });

        //________________________________________________ AutoComplete ready _________________________________

        function SearchText() {
            $(".autosuggest").autocomplete({
                source: function (request, response) {
                    $.ajax({
                        type: "POST",
                        contentType: "application/json; charset=utf-8",
                        url: "getdata.asmx/GetAutoCompleteData",
                        data: "{'username':'" + document.getElementById('txtSearch').value + "'}",
                        dataType: "json",
                        success: function (data) {
                            response(data.d);
                        },
                        error: function (result) {
                             
                        }
                    });
                }
            });
        }
        //________________________________________________ Button Click [Get Member Details Details]  _________________________________

        function GetMember_Details() {
            var errorText = '';
            username = document.getElementById('txtSearch').value;

            if (username == "") {
                errorText = "" + '<%=  MSG.Show("Required_username") %>' + " <br>";
            }
            if (errorText != '') {
                $('html, body').animate({ scrollTop: 0 }, '-10.2');
                $('#errorDiv').html(errorText);
                $('#errorDiv').addClass("alert alert-error");
                $('#errorDiv').show();
                $("#Div_memberDetails").addClass("DisplayNone");
                $("#printT").addClass("DisplayNone");
                return false;
            }
            else {
                $('#errorDiv').hide();
            //    $("#Div_memberDetails").removeClass("DisplayNone");
             //   $("#printT").removeClass("DisplayNone");
                 GetMemberDetails(username);
            }
        }
            


            //________________________________________________Get Member Details _________________________________


            function GetMemberDetails(username) {
                $.ajax({
                    type: "POST",
                    url: "getData.asmx/GetMember_Details",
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
                        var Currentbalance = document.getElementById("txt_currentbal");
                        username.innerHTML = "";
                        name.innerHTML = "";
                        doj.innerHTML = "";
                        designation.innerHTML = "";
                        sponame.innerHTML = "";
                        spousername.innerHTML = "";
                        Currentbalance.value = "00";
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
                var Currentbalance = document.getElementById("txt_currentbal");

                if (jsonData.length > 0) {
                    $("#Div_memberDetails").removeClass("DisplayNone");
                    $("#printT").removeClass("DisplayNone");
                    $('#errorDiv').hide();

                    for (var iCount = 0; iCount < jsonData.length; iCount++) {
                        TransactionHistoryBind(jsonData[0].regno);
                        username.innerHTML = (jsonData[0].Username);
                        name.innerHTML = (jsonData[0].Name);
                        fullname =  (jsonData[0].Name);
                        doj.innerHTML = (jsonData[0].Doj);
                        designation.innerHTML = (jsonData[0].Designation);
                        sponame.innerHTML = (jsonData[0].Sponame);
                        spousername.innerHTML = (jsonData[0].Spousername);
                        Currentbalance.value = jsonData[0].CurrentBalance;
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
                    var Currentbalance = document.getElementById("txt_currentbal");
                    username.innerHTML = "";
                    name.innerHTML = "";
                    doj.innerHTML = "";
                    designation.innerHTML = "";
                    sponame.innerHTML = "";
                    spousername.innerHTML = "";
                    Currentbalance.value = "00";
                    $('html, body').animate({ scrollTop: 0 }, '0.2');
                    $('#errorDiv').html("No Record Found.");
                    $('#errorDiv').addClass("alert alert-error");
                    $('#errorDiv').show();
                    return false;
                }
            }
         
            //_______________________________________________ Get All Requested Evouhcher  _________________________________________

            function TransactionHistoryBind( regnumber) {
                $.ajax({
                    type: "POST",
                    url: "getData.asmx/TransactionHistory",
                    data: "{ regno:'" + regnumber + "'}",
                    contentType: "application/json; charset=utf-8",
                    dataType: "json",
                    success: BindTransactionHistory,
                    error: function (xhr, status, error) {
                        $('html, body').animate({ scrollTop: 0 }, '0.2');
                        $('#errorDiv').html("There are some technical error please try again."+ xhr.statusText);
                        $('#errorDiv').removeClass("alert alert-info").addClass("alert alert-error");
                        $('#errorDiv').show();
                       
                    }

                });
            }
            function BindTransactionHistory(msg) {

                var table = '';
                var jsonData = msg.d;

                for (var iCount = 0; iCount < jsonData.length; iCount++) {

                    var row = '<tr>';
                    row += '<td>' + (iCount + 1) + '</td>';
                    row += '<td>' + jsonData[iCount].PayoutNo + ' </td>';
                    row += '<td>' + jsonData[iCount].Date + '</td>';
                    row += '<td>' +  jsonData[iCount].Short_remark+ '</td>';
                    row += '<td>' + (parseFloat(jsonData[iCount].Debit) * parseFloat(CurrencyRate) ).toFixed(2) + '</td>';
                    row += '<td>' + (parseFloat(jsonData[iCount].Credit) * parseFloat(CurrencyRate)).toFixed(2) + '</td>';
                    row += '</tr>';
                    table += row;
                    
                }
                if (jsonData.length <= 0) {
                    $("#printT").addClass("DisplayNone");
                    $('html, body').animate({ scrollTop: 0 }, '0.2');
                    $('#errorDiv').html("Dear <strong>" + fullname + "</strong>  not found any transaction in you account.");
                    $('#errorDiv').removeClass("alert alert-error").addClass("alert alert-info");
                    $('#errorDiv').show();
                }
                else {
                    $('#errorDiv').hide();
                }
                $('#repMsg').html(table);
                $('#example').dataTable().val(table);


            }

            //_______________________________________________ Print _________________________________________


            function callPrint() {
                w = window.open("printwelcome.htm?name=Transaction History", "", "location=0,status=1,scrollbars=1,width=1000,height=650");
                w.moveTo(0, 0);
            }
 

    </script>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
     <!-- BEGIN PAGE -->  
      <div id="main-content" >
         <!-- BEGIN PAGE CONTAINER-->
         <div class="container-fluid">
            <!-- BEGIN PAGE HEADER-->   
            <div class="row-fluid">
               <div class="span12">
            
                   <h3 class="page-title">
                     Transaction history
					<small>Transaction History of Member</small>
                  </h3>
                   <ul class="breadcrumb">
                       <li>
                           <a href="Default.aspx"><i class="icon-home"></i></a><span class="divider">&nbsp;</span>
                       </li>
                              <li><a href="#">Financial</a> <span class="divider">&nbsp;</span></li>
                       <li><a href="deduct_accnt.aspx">Transaction History</a><span class="divider-last">&nbsp;</span></li>
                       <li class="pull-right search-wrap">
                                <form class="hidden-phone" action="MemberSearch.aspx" method="get">
                                	<div class="search-input-area">
                                        <input  id="Quick_member_Serch" class="search-query" type="text" placeholder="Quick Member Search">
                                        <i class="icon-search"  id="btn_QuickMemberSearch" ></i>
                                    </div>
                                </form>
                            </li>
                   </ul>
                   <!-- END PAGE TITLE & BREADCRUMB-->
               </div>
            </div>
            <!-- END PAGE HEADER-->

            <!--Enter Evoucher -->
             
            <div class="row-fluid">
               <div class="span12">
                  <div class="widget">
                     <div class="widget-title">
                        <h4><i class="icon-money"></i>Member Transaction History</h4>
                        <span class="tools">
                           <a href="javascript:;" class=icon-chevron-up" ></a>
                        </span>
                     </div>
                      <div id="errorDiv"> </div>
                      <div id="errorT" runat="server"></div>
                     <div class="widget-body">
          <%--              <form action="transfer_Evoucher.js">--%>
                        <div class="form-horizontal" >
                          
                          <div class="control-group">
                            <label class="control-label">User Name</label>
                              <div class="controls">
                                 <div class="input-append">
                         <input type="text" id="txtSearch"  class="autosuggest span10  classic-search" />
                                 <button class="btn" type="button" id="SchButton"  onclick="GetMember_Details();" runat="server" ><i class="icon-search"></i>
                                 </button>
                               </div> 
                                                  
                              </div>
                          </div>
                        </div>
             
                        <br clear="all">
                          <p  align="center"  id="progressbar" >
                           </p>
                          <p align="center"  >
                          
                              
                           </p>
  				<%--		</form>--%>
                     </div>
                  </div>
                  
               </div>
            </div>
            <!-- END Enter Evoucher --> 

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
                                 <td width="35%"><label class="control-label" id="lbl_username" ></label> </td>
                                 <td width="15%"><strong>Name</strong></td>
                                 <td width="35%"><label class="control-label" id="lbl_name" ></label></td>
                              </tr>
                                 <tr>
                                 <td width="15%"><strong>Designation</strong></td>
                                 <td width="35%"><label class="control-label" id="lbl_designation" ></label> </td>
                                 <td width="15%"><strong>Date of Registration</strong></td>
                                 <td width="35%"><label class="control-label" id="lbl_doj" ></label></td>
                              </tr>
                              <tr>
                                 <td width="15%"><strong>Sponsor Username</strong></td>
                                 <td width="35%"><label class="control-label" id="lbl_spousername" ></label></td>
                                 <td width="15%"><strong>Sponsor Name</strong></td>
                                 <td width="35%"><label class="control-label" id="lbl_sponame" ></label></td>
                              </tr>
                           </tbody>
                        </table>
                      
                    </div>
                 </div>
               </div>
             
               
            </div>
            <!-- END Member Details Status CONTENT --> 
			
            

                      <!-- TRANSACTION HISTORY  -->
            <div class="row-fluid">
               <div class="span12">
                  <div class="widget">
                           <div class="widget-title">
                                <h4><i class="icon-list-ol"></i> Transaction history </h4>
                                
                            <span class="tools">
                           	<a href="javascript:;" class="icon-download-alt element" data-original-title="Download" data-toggle="tooltip" data-placement="top"></a>
                            <a href="javascript:;" class="icon-print element" data-original-title="Print" onclick=" callPrint();"  data-toggle="tooltip" data-placement="top"></a>
                            <a href="javascript:;" class="icon-chevron-down"></a>
                           	<!--<a href="javascript:;" class="icon-remove"></a>-->
                           	</span>
                           </div>
                    	  <div class="widget-body" id="printT"  >
                                <table class="table table-bordered table-hover" id="example">
                                    <thead>
                                      <tr style="background-color:#F0F0F0">
                                       <th width="2%">#</th>
                                       <th width="10%">Payout No.</th>
                                       <th width="16%">Date</th>
                                       <th width="19%"> Particulars</th>
                                       <th width="9%">Debit(<%= Session["A_CurrencySymbol"]%>)</th>
                                       <th width="9%">Credit(<%= Session["A_CurrencySymbol"]%>)</th>
                                     
                                      </tr>
                                    </thead>
                                    <tbody id="repMsg">
                                    
                              
                                    </tbody>
                                </table>
                          </div>
                 </div>
               </div>
            </div>
            <!-- END TRANSACTION HISTORY --> 
                    
         </div>
         <!-- END PAGE CONTAINER-->
      </div>
      <!-- END PAGE -->  
        <!-- END FOOTER -->
   <!-- BEGIN JAVASCRIPTS -->    
   <!-- Load javascripts at bottom, this will reduce page load time -->
  
   <!-- ie8 fixes -->
   <!--[if lt IE 9]>
   <script src="js/excanvas.js"></script>
   <script src="js/respond.js"></script>
   <![endif]-->
  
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


      <script type="text/javascript" src="../assets/uniform/jquery.uniform.min.js"></script>
	<script type="text/javascript" src="../assets/gritter/js/jquery.gritter.js"></script>
	<script type="text/javascript" src="../js/jquery.pulsate.min.js"></script>
	<script src="../assets/fancybox/source/jquery.fancybox.pack.js"></script>


    <!-- jquery slider -->
    <script type="text/javascript" src="../assets/jslider/js/jshashtable-2.1_src.js"></script>
    <script type="text/javascript" src="../assets/jslider/js/jquery.numberformatter-1.2.3.js"></script>
    <script type="text/javascript" src="../assets/jslider/js/tmpl.js"></script>
    <script type="text/javascript" src="../assets/jslider/js/jquery.dependClass-0.1.js"></script>
    <script type="text/javascript" src="../assets/jslider/js/draggable-0.1.js"></script>
    <script type="text/javascript" src="../assets/jslider/js/jquery.slider.js"></script>
    <!-- END JAVASCRIPTS -->
   <!-- END JAVASCRIPTS -->   
</asp:Content>

