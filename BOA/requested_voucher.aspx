<%@ Page Title="" Language="C#" MasterPageFile="~/BOA/AdminMaster.master" AutoEventWireup="true" CodeFile="requested_voucher.aspx.cs" Inherits="BOA_requested_voucher" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
    <!-- PAGE SPECIFIC SCRIPTS -->
   <link rel="stylesheet" type="text/css" href="../assets/gritter/css/jquery.gritter.css" />
   <link rel="stylesheet" type="text/css" href="../assets/uniform/css/uniform.default.css" />
   <link rel="stylesheet" type="text/css" href="../assets/chosen-bootstrap/chosen/chosen.css" />
   <%--<link rel="stylesheet" type="text/css" href="../assets/bootstrap-daterangepicker/daterangepicker.css" />--%>
   <link rel="stylesheet" href="../assets/data-tables/DT_bootstrap.css" />
   <!--- PAGE SPECIFIC SCRIPTS ENDS -->

    <%--  Date pivker csss--%>
    <link rel="stylesheet" href="//code.jquery.com/ui/1.12.1/themes/base/jquery-ui.css"/>
	<link rel="stylesheet" href="/resources/demos/style.css"/>
	<script src="https://code.jquery.com/jquery-1.12.4.js"></script>
	<script src="https://code.jquery.com/ui/1.12.1/jquery-ui.js"></script>
     <%--  Date pivker csss--%>

   <%--  LOGIC SCRIPTS  --%>
  <script src="../Controler%20JS/requested_voucher.js" type="text/javascript"></script>

    
  <!--  LOGIC SCRIPTS END -->

</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <!-- BEGIN PAGE -->  
      <div class="main-content">
         <div class="breadcrumbs">
            <ul>
              <li><a href="Default.aspx" title="">Dashboard</a></li>
                <li><a href="#" title="">E-Pin Manager</a></li>
              <li><a href="#" title="">Pending Codes</a></li>
            </ul>
        </div>
            <div class="heading-sec">
            <div class="row">
                <div class="col-md-4 column">
                    <div class="heading-profile">
                        <h2>Pending E-Pin</h2>
                        <span>E-Pin purchase request made by user</span>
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
            <div id="main-content">
            
            <!-- REQUEST DETAILS -->
         	<div class="row hidden">
               <div class="col-md-12">
                  <div class="widget">
                     <div class="inbox-action mainheading">
                        <h4>Pending E-Pin</h4>
                        <span class="tools">
                           <a href="javascript:;" class="icon-chevron-down"></a>
                        </span>
                     </div>
                        <div id="errorDiv"> </div>
                        
                      <div class="message-list">
                           <div class="row">
                        <div class="col-sm-6">
                          <div class="form-group">
                            <label class="control-label">Select Date </label>
                         
                                  <input class="form-control"  type="text" value="01-06-2013" id="txtDate" runat="server" />                            
                          </div>
                        </div></div>
                                    <div class="row">
                        <div class="col-sm-6">
                          <div class="form-group">
                        
                                 <button type="button" class="btn btn-success" onclick=" return GetRequestedEvoucherDateWise();"><i class="icon-search"></i> Search</button>
                              </div>
                                <div  id="progressdiv" class="controls span3">
                                 
                    
                           </div>
                        </div>
                                
                     </div>
                   <br clear="all">
           
               </div>  </div>
            </div>
            <!-- END REQUEST DETAILS -->
            
           </div>
            <!-- END FORM-->
            
             <!-- EVOUCHER LIST  -->
            <div class="row">
               <div class="col-sm-12">
                  <div class="widget">
                           <div class="inbox-action mainheading">
                                
                                <h4><i class="icon-list-ol"></i> E-Pin Request(s) </h4>
                                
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
                                       <th width="10%" class="hidden-phone">Request E-Pin</th>
                                       <th width="10%">User Name</th>
                                       <th width="10%">Name</th>
                                       <th width="9%">No. of E-Pin</th>
                                       <th width="9%">Package</th>
                                       <th width="9%" class="hidden-phone">Date</th>
                                       <th width="8%" class="hidden-phone">Payment Mode</th>
                                       <th width="8%" class="hidden-phone">Transaction ID</th>
                                       <th width="8%" class="hidden-phone">Bank Name</th>
                                        <th width="8%" class="hidden-phone">Status</th>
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

          </div>
      <!-- END PAGE -->  
         <script type="text/javascript" src="../assets/chosen-bootstrap/chosen/chosen.jquery.min.js"></script>
    <script type="text/javascript" src="../assets/uniform/jquery.uniform.min.js"></script>
    <script type="text/javascript" src="../assets/data-tables/jquery.dataTables.js"></script>
    <script type="text/javascript" src="../assets/data-tables/DT_bootstrap.js"></script>
    
    <script src="../js/scripts.js"></script>
</asp:Content>

