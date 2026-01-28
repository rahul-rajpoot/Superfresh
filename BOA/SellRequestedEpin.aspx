<%@ Page Title="" Language="C#" MasterPageFile="~/BOA/AdminMaster.master" AutoEventWireup="true" CodeFile="SellRequestedEpin.aspx.cs" Inherits="BOA_sellEpin" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
  <script>
          var CurrencyCode = '<%= Session["A_CurrencyCode"] %>';
          var CurrencyRate = '<%= Session["A_CurrencyRate"] %>';
          var CurrencySymbol = '<%= Session["A_CurrencySymbol"] %>';
      </script>
    <script src="../Controler%20JS/SellRequestedEpin.aspx.js" type="text/javascript"></script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
 <div class="main-content">
         <div class="breadcrumbs">
            <ul>
              <li><a href="Default.aspx" title="">Dashboard</a></li>
                <li><a href="#" title="">Code Manager</a></li>
              <li><a href="#" title="">Approve Pending Codes</a></li>
            </ul>
        </div>
            <div class="heading-sec">
            <div class="row">
                <div class="col-md-4 column">
                    <div class="heading-profile">
                        <h2>Approve Pending Code</h2>
                        <span>Code purchase request made by user</span>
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
      
                <div class="inbox-sec">					                   	
                    <div class="row">
                        <div class="inbox-lists">
                            <div class="inbox-action mainheading">
                                <h4><i class="icon-credit-card"></i>Customer Details</h4>
                            </div>

                           <div class="mesages-lists">
								<div id="searchDir" class="stepsForm sf-theme-red">
                                    <div id="div_EvoucherDetails" class="ng-pristine ng-valid">

                                        <div class="form-horizontal">
                                            <!-- USER DETAILS -->
         
                                            <div class="col-md-12 column">                     
                                                <div class="widget">
                      <div id="errorDiv"></div>
                      <div id="errorT"  ></div>
                     <div class="widget-body">
                           <div class="row">
                        <div class="col-md-6 column">
                          
                         
                          <div class="control-group">
                            <label class="control-label">User Name</label>
                              <div class="controls">
                               <div class="input-append">
                                 <input type="text" id="txtUserName"   class="span8" onkeyup="return getMem();" style="width: 450px;"><button class="btn" type="button" id="btSearch"   onclick="return getMem();" style="height: 40px;background: black;margin-bottom: 1px;"><i class="fa fa-search"></i></button>
                               </div>                       
                              </div>
                          </div>
                          </div>

                          <div class="col-md-6 column">
                          <div class="control-group">
                            <label class="control-label">Name</label>
                              <div class="controls">
                                     <input type="text" class="col-md-6 column"  disabled="disabled"  id="name"   />  
                              </div>
                          </div>
                          </div>
                               </div>

                            <div class="row hidden">
                                 <div class="col-md-6 column">

                          <div class="control-group">
                            <label class="control-label">Location</label>
                              <div class="controls">
                                 <input type="text" class="span10" disabled="disabled"  id="txtLocation" />                       
                              </div>
                          </div>
                            </div>
                          
                        
                                <div class="col-md-6 column" style="display:none">
                          <div class="control-group">
                            <label class="control-label">Name</label>
                              <div class="controls">
                                 <input type="text" class="span10"   id="txtProvince" disabled="disabled" />                       
                              </div>
                          </div>

                            </div> 

                                <div class="col-md-6 column">
                          <div class="control-group">
                            <label class="control-label">Address</label>
                              <div class="controls">
                                 <textarea class="col-md-6 " rows="4"   id="txtAddress" disabled="disabled"></textarea>
                              </div>
                          </div>
                          </div>
                            </div>
                          <br clear="all">
                                  
                     </div>
                  </div>
                                              <!-- END SAMPLE FORM widget-->
                                           </div>
                                        </div>
                                        <!-- END USER DETAILS -->
                                    </div>
                                </div>
                             </div>
                            </div>
                           </div>
                        </div>
                    </div>
                </div>    

               <div class="inbox-sec">					                   	
                    <div class="row">	
                			<div class="inbox-lists">
                                <div class="inbox-action mainheading">
                                     <h4><i class="icon-credit-card"></i> Package Details</h4>
                                    </div>

                                <div class="mesages-lists">
								<div id="searchDir1" class="stepsForm sf-theme-red">


                                <div id="div_EvoucherDetails1" class="ng-pristine ng-valid">

                                    <div class="form-horizontal">
                                        <!-- EVOUCHER DETAILS -->
         
                                        <div class="col-md-12 column">
                                  <!-- BEGIN SAMPLE FORM widget-->   
                                  <div class="widget">
                                     <div class="widget-title">
                       
                                        <span class="tools">
                                           <a href="javascript:;" class="icon-chevron-down"></a>
                                        </span>
                                     </div>
                                     <div class="widget-body">
                                           <div class="row">
                                        <div class="col-md-6 column">
                          
                                          <div class="control-group">
                                              <label class="control-label">Pin</label>
                                              <div class="controls">
                               
                                                 <input type="text" class="col-md-6" id="kit" disabled="disabled"   />
                                              </div>
                                           </div>
                                          </div>
                                                <div class="col-md-6 column">
                                          <div class="control-group">
                                            <label class="control-label">No. of Pin</label>
                                              <div class="controls">
                                                 <input type="text" class="col-md-6" id="txtNoOfEpin" disabled="disabled"   />                       
                                              </div>
                                          </div>
                                        </div>
                                               </div>
                                          <div class="row">

                                        <div class="col-md-6 column">
                                          <div class="control-group">
                                            <label class="control-label">Price</label>
                                              <div class="controls">
                                                <div class="input-prepend input-append span10">
                                                     <span class="add-on"><%= Session["A_CurrencySymbol"]%></span><input type="text" class="span10"   id="txtPrice" disabled="disabled"  />                       
                                              </div>
                                          </div>
                                          </div>
                                            </div>
                                               <div class="col-md-6 column">
                                          <div class="control-group">
                                            <label class="control-label">Discount</label>
                                              <div class="controls">
                                               <div class="input-prepend input-append span10">
                                                     <span class="add-on"><%= Session["A_CurrencySymbol"]%></span><input type="text" class="span10"   id="txtdisc" disabled="disabled" />     
                                                     </div>                  
                                              </div>    
                                          </div>
                          
                                        </div>
                                              </div>

                                         <div class="row">

                                               <div class="col-md-6 column">
                                          <div class="control-group">
                                            <label class="control-label">Amount</label>
                                              <div class="controls">
                                               <div class="input-prepend input-append span10">
                                                     <span class="add-on"><%= Session["A_CurrencySymbol"]%></span><input type="text" class="span10"   id="txtAmount" disabled="disabled" />     
                                                     </div>                  
                                              </div>    
                                          </div>
                          
                                        </div>
                                              </div>
                                         </div>
                                        <br clear="all">
                                  
                                     </div>
                                  </div>
                                        
                                        <!-- END SAMPLE FORM widget-->
                                      </div>
                                    
                                </div>
                                </div>
                                </div>
        
                            <!-- END EVOUCHER DETAILS -->
                        </div>
                     </div>
                  </div>
            
        
              <div class="form-horizontal">
            <!-- PAYMENT DETAILS -->
            <div class="row-fluid">
               <div class="span12">
                  <%--BEGIn FORM--%>



               <div class="inbox-sec">					                   	
            <div class="row">	
                
                			<div class="inbox-lists">
                                <div class="inbox-action mainheading">
                                     <h4><i class="icon-credit-card"></i> Payment Details</h4>
                                    </div>
                                <div class="mesages-lists">
								<div id="searchDir2" class="stepsForm sf-theme-red">
                                <div id="div_EvoucherDetails2" class="ng-pristine ng-valid">
            <div class="form-horizontal">
            <!-- EVOUCHER DETAILS -->
         
               <div class="col-md-12 column">
                  <!-- BEGIN SAMPLE FORM widget-->   
                  <div class="widget">
                     <div class="widget-title">
                       
                        <span class="tools">
                           <a href="javascript:;" class="icon-chevron-down"></a>
                        </span>
                     </div>
                     <div class="widget-body">
                           <div class="row">
                        <div class="col-md-6 column">
                          
                          <div class="control-group">
                              <label class="control-label">Mode of Payment</label>
                              <div class="controls">
                               
                                 <select class="span8 chosen" data-placeholder="--Choose a Category--" tabindex="-1" id="selPayMode" disabled="disabled"  >
                                    <option>Cash</option>
                                    
                                    <option value="Cheque">Cheque</option>
                                 
                                    <option value="BankTransfer">Bank Transfer</option>
                                 </select>
                              </div>
                           </div>
                          </div>
                                <div class="col-md-6 column">
                          <div class="control-group">
                            <label class="control-label">Reference Note</label>
                              <div class="controls">
                                 <textarea class="span10 " rows="2"   id="txtRef" disabled="disabled"></textarea>                     
                              </div>
                          </div>
                        </div>
                               </div>
                          <div class="row">
                        <div class="col-md-6 column">
                          <div class="control-group">
                            <label class="control-label">Payment Date</label>
                              <div class="controls">
                                <div class="input-prepend input-append span10">
                                     <input class="m-ctrl-medium date-picker span10" size="16" type="text" value="01-06-2013" id="txtDate" disabled="disabled"/>                       
                              </div>
                          </div>
                          </div>
                            </div>
                               <div class="col-md-6 column">
                          <div class="control-group">
                            <label class="control-label">Bank Details</label>
                              <div class="controls">
                               <div class="input-prepend input-append span10">
                                     <textarea class="span10" rows="2"   id="txtBank" disabled="disabled"></textarea>     
                                     </div>                  
                              </div>    
                          </div>
                          
                        </div>
                              </div>
                         </div>
                        <br clear="all">
                              
                           
                          <p align="center">
                             
                                   <a href="#myModal2" role="button"  data-toggle="modal">
                                       <button type="button" class="btn btn-success"> <i class="icon-ok icon-white"></i> Transfer </button>
                                   </a>
                              <button class="btn btn-danger" id="btCancel" onclick="Cancel();"><i class="icon-ban-circle icon-white"></i> Cancel</button>
                              <button class="btn btn-primary" id="btReject" onclick="Reject();"><i class="icon-ban-circle icon-white"></i> Reject</button>
                           </p>							  
                     </div>
                  </div>
                  <!-- END SAMPLE FORM widget-->
               </div>
                                    </div>
                                    </div>
                                    </div>
        
            <!-- END EVOUCHER DETAILS -->
            </div></div>
                  </div>


            <%--END FORM--%>
                   <div id="myModal2" class="modal fade bs-example-modal-sm" tabindex="-1" role="dialog" aria-labelledby="myModalLabel2" aria-hidden="true">
                       <div class="modal-dialog">
                           <div class="modal-content">
                           <button type="button" class="close" data-dismiss="modal" aria-hidden="true">
                               ×</button>
                           <h3 id="myModalLabel2" style="margin-left: 12px;">
                               Transfer Requested Pin</h3>
                       
                       <div class="modal-body">
                           <p>
                               Are You Sure To Transfer Pin...</p>
                       </div>
                       <div class="modal-footer">
                           <button data-dismiss="modal" id="btnok" runat="server" onclick="javascript:SellRequestedEvoucher();" class="btn btn-primary">
                               OK</button>
                       </div>
                       </div>
                   </div>
                   </div>
               </div>
            </div>
            <!-- END PAYMENT DETAILS -->
          <%--  END FORM--%>
            <!-- END FORM-->
            <!-- END PAGE CONTENT-->         
         </div>

        
            </div>
     
    <script src="d_newdhr/js/jquery-2.1.3.js"></script>
</asp:Content>