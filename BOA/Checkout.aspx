<%@ Page Title="" Language="C#" MasterPageFile="~/BOA/adminDynamic.master" MaintainScrollPositionOnPostback="true" AutoEventWireup="true" CodeFile="Checkout.aspx.cs" Inherits="BOM_AutoShipCheckout" %>
<%@ Register Src="~/BOA/UserControl/DistributorDetails.ascx" TagPrefix="UserControl" TagName="Distributor" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server">
     <link rel="stylesheet" href="../assets/data-tables/DT_bootstrap.css" />
    <link href="../assets/fancybox/source/jquery.fancybox.css" rel="stylesheet">
    <script src="../assets/chosen-bootstrap/chosen/chosen.jquery.min.js" type="text/javascript"></script>
    <link rel="stylesheet" type="text/css" href="../assets/chosen-bootstrap/chosen/chosen.css" />
    <link rel="stylesheet" type="text/css" href="../assets/uniform/css/uniform.default.css" />

    
    <style>
        .DisplayNone
        {
            display: none;
        }
    </style>
     
 <script>
     //___________________________   Validate Card Details ______________________
     function Validate_CardDetails() {
         var errorText = "";

         var cardno = $("#<%=txt_CardNo.ClientID%>").val();

         var cardname = $("#<%=txtCardonname.ClientID%>").val();
         var cvvno = $("#<%=txtcvvno.ClientID%>").val();
         var carddetail = $("#<%=DdlCardType.ClientID%>").val();
         var cardvalid = $("#<%=txtcardValidTo.ClientID%>").val();
         if (cardno == '') {
             errorText += '&nbsp;<strong>* </strong> Enter the cardno.!!</br>';
             $("#<%=txt_CardNo.ClientID%>").focus();
         }
         if (cardname == '') {
             errorText += '&nbsp;<strong>* </strong> Enter the cardname.!!</br>';
             $("#<%=txtCardonname.ClientID%>").focus();
         }
         if (cvvno == '') {
             errorText += '&nbsp;<strong>* </strong> Enter the Cvv number.!!</br>';
             $("#<%=txtcvvno.ClientID%>").focus();
         }
         if (carddetail == '') {
             errorText += '&nbsp;<strong>* </strong>Select card Details.!!</br>';
             $("#<%=DdlCardType.ClientID%>").focus();
         }
         if (cardvalid == '') {
             errorText += '&nbsp;<strong>* </strong> Enter the Valid card.!!</br>';
             $("#<%=txtcardValidTo.ClientID%>").focus();
         }
         if (errorText != '') {
             $('html, body').animate({ scrollTop: 0 }, '0.2');
             $('#errorDiv').show();
             $('#errorDiv').removeClass().addClass('alert alert-error');
             $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Required ,</strong> Some field empty...<br/>" + errorText);
             return false;
         }
         else {
             $('#errorDiv').removeClass();
             $('#errorDiv').html('');
             $('#errorDiv').hide();
             return true;
         }
         return true;
     }

     // ____________________________ Validate Bank Details _______________________
     function Validate_BankDetails() {

         var errorText = "";
         var paymentmode = $("#<%=DdlPaymode.ClientID%>").val();
         var bankname = $("#<%=txtbankname.ClientID%>").val();
         var ifscode = $("#<%=txtifsccode.ClientID%>").val();
         var bankaddress = $("#<%=txtbankaddress.ClientID%>").val();
         var branchcode = $("#<%=txtbranchcode.ClientID%>").val();
         var Accountno = $("#<%=txtaccountno.ClientID%>").val();
         var refno = $("#<%=txtrefno.ClientID%>").val();
         if (paymentmode == 0) {
             errorText += '&nbsp;<strong>* </strong>Select PaymentMode...!!</br>';
             $("#<%=DdlPaymode.ClientID%>").focus();
             $('html, body').animate({ scrollTop: 0 }, '0.2');
             $('#errorDiv').show();
             $('#errorDiv').removeClass().addClass('alert alert-error');
             $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Required ,</strong> Some field empty...<br/>" + errorText);
             return false;
           
         }

          
         if (paymentmode != "Cash") {

             if (bankname == '') {
                 errorText += '&nbsp;<strong>* </strong> Enter  Bank Name..!!</br>';
                 $("#<%=txtbankname.ClientID%>").focus();
             }
             if (ifscode == '') {
                 errorText += '&nbsp;<strong>* </strong> Enter   the IFSC Code!!</br>';
                 $("#<%=txtifsccode.ClientID%>").focus();
             }
             if (bankaddress == '') {
                 errorText += '&nbsp;<strong>* </strong> Enter   the Bank Address.!!</br>';
                 $("#<%=txtbankaddress.ClientID%>").focus();
             }
             if (branchcode == '') {
                 errorText += '&nbsp;<strong>* </strong>Enter   Branch code...!!</br>';
                 $("#<%=txtbranchcode.ClientID%>").focus();
             }
             if (Accountno == '') {
                 errorText += '&nbsp;<strong>* </strong> Enter  Account Number.!!</br>';
                 $("#<%=txtaccountno.ClientID%>").focus();
             }
             if (refno == '') {
                 errorText += '&nbsp;<strong>* </strong> Enter Reference No.!!</br>';
                 $("#<%=txtrefno.ClientID%>").focus();
             }
             




         }
         if (errorText != '') {
             $('html, body').animate({ scrollTop: 0 }, '0.2');
             $('#errorDiv').show();
             $('#errorDiv').removeClass().addClass('alert alert-error');
             $('#errorDiv').html("<button data-dismiss='alert' class='close'>×</button> <strong>Required ,</strong> Some field empty...<br/>" + errorText);
             return false;
         }
         else {
             $('#errorDiv').removeClass();
             $('#errorDiv').html('');
             $('#errorDiv').hide();
             return true;
         }
         return true;
        
     }

     //____________________ Enter only Numeric_______________________

     var specialKeys = new Array();
     specialKeys.push(8); //Backspace
     function IsNumeric(e) {
         var keyCode = e.which ? e.which : e.keyCode
         var ret = ((keyCode >= 48 && keyCode <= 57) || specialKeys.indexOf(keyCode) != -1);
         document.getElementById("span_id_ifsccode").style.display = ret ? "none" : "inline";
         return ret;
     }
 
 </script>

 <script>
 //__________________  Copy Ship Address Address __________________
     function ShipAddress_Change() {
         if (ShipChk.checked == true) {
             $("#<%=txt_state.ClientID%>").val($("#<%=txt_oState.ClientID%>").val());
             $("#<%=txt_city.ClientID%>").val($("#<%=txt_ocity.ClientID%>").val());
             $("#<%=txt_mobile.ClientID%>").val($("#<%=txt_omobile.ClientID%>").val());
             $("#<%=txt_address.ClientID%>").val($("#<%=txt_oaddress.ClientID%>").val());

         }
         else {
             $("#<%=txt_state.ClientID%>").val('');
             $("#<%=txt_city.ClientID%>").val('');
             $("#<%=txt_mobile.ClientID%>").val('');
             $("#<%=txt_address.ClientID%>").val('');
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
            
                   <h3 class="page-title">
                    Make Payment
                    
					<small>make Payment</small>
                  </h3>
                   <ul class="breadcrumb">
                        <li><a href="Default.aspx"><i class="icon-home"></i></a><span class="divider">&nbsp;</span></li>
                       <li><a href="">Product Manager</a> <span class="divider">&nbsp;</span></li>
                       <li><a href="SellProduct.aspx">Sell Product</a> <span class="divider">&nbsp;</span></li>
                       <li><a href="#">Payment</a><span class="divider-last">&nbsp;</span></li>
                    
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

            <!--Enter Message  -->
             
             <div id="errorDiv">
            </div>
            <div id="SuccessDiv" class="alert alert-success" runat="server" visible="false">
                        <button data-dismiss="alert" class="close">×</button>
                <asp:Label ID="lblSuccess" runat="server" ></asp:Label>
            </div>
            <div id="ErrorDiv" runat="server" class="alert alert-error" visible="false" >
            <button data-dismiss="alert" class="close">×</button>
                <asp:Label ID="lblError" runat="server"  ></asp:Label>
            </div>
            <!-- END Message BOX --> 

       
			
         
     <div class="row-fluid">
               <div class="span12">
                  <div class="widget">
                            <div class="widget-title">
                                <h4><i class="icon-shopping-cart"></i>Product Cart</h4>
                                <span class="tools">
                           			<a href="javascript:;" id="A4" class="icon-chevron-down"></a>
                        		</span>
                            </div>     
                                          
                     <div id="div5" class="widget-body">
                         
                       <%--Cart Details Update or View Start --%>
                       
            <div   class="row-fluid">
           
                

                <asp:Repeater ID="Cart_Rep" runat="server" onitemcreated="Cart_Rep_ItemCreated" onitemdatabound="Cart_Rep_ItemDataBound">
                <HeaderTemplate>
                   <table class="table table-striped table-hover">
                                    <thead>
                                    <tr>
                                        <th width="5%">#</th>
                                        <th width="20%">Item</th>
                                        <th class="hidden-480" width="45%">Description</th>
                                        <th class="hidden-480" width="10%">Unit Cost(<%= Session["A_CurrencySymbol"]%>)</th>
                                        <th class="hidden-480" width="10%">Quantity</th>
                                        <th width="10%">Total(<%= Session["A_CurrencySymbol"]%>)</th>
                                    </tr>
                                    </thead>
                                    <tbody>
                </HeaderTemplate>
                <ItemTemplate>
             
                                    
                                    <tr>
                                        <td>   <%# Container.ItemIndex+1 %> </td>
                                        <td> <asp:Label ID="lbl_Rep_ProductName" runat="server" Text=' <%#Eval("Pname") %>'></asp:Label></td>
                                        <td class="hidden-480"> <asp:Label ID="lbl_Rep_ProductDesc" runat="server" Text='<%#Eval("Pdesc")  %>'></asp:Label>   </td>
                                        <td class="hidden-480"> <asp:Label ID="lbl_Rep_mrp" runat="server" Text=' <%# Eval("mrp", "{0:f}" ) %> '></asp:Label></td>
                                        <td class="hidden-480"> <asp:TextBox ID="txt_Rep_Quantity"   ondrop="return false;" onpaste="return false;" ontextchanged="Quantity_textChange" AutoPostBack="true"     onkeypress="return IsNumeric(event);" Text="1"     CssClass="span3 tooltips" runat="server" data-placement="right" data-original-title="Enter Product Quantity"  ></asp:TextBox>
                                        <td>  <asp:Label ID="lbl_Rep_totalUnit" runat="server" Text='<%#Eval("mrp", "{0:f}")%>'></asp:Label> </td>
                                            <asp:HiddenField ID="hdf_pid" runat="server" Value='<%#Eval("pid")%>' />
                                            <asp:HiddenField ID="hdfdp" runat="server" Value='<%#Eval("dp")%>' />
                                            <asp:HiddenField ID="hdfbv" runat="server" Value='<%#Eval("bv")%>' />
                                    </tr>
                                    
                                
                </ItemTemplate>
           
                <FooterTemplate>
                </tbody>
                </table>
                </FooterTemplate>
                </asp:Repeater>
             
                                
                            </div>

                            <div class="space20"></div>
                            <div class="row-fluid">
                                
                                <div class="span4 invoice-block pull-right">
                                    <ul class="unstyled amounts">
                                        <li><strong>Sub - Total amount :</strong> 
                                          <%= Session["A_CurrencySymbol"]%>  <asp:Label ID="lbl_SubTotal" runat="server" Text="0.00"></asp:Label> <strong><%= Session["A_CurrencyCode"]%></strong> </li>
                                        <li><strong>Discount :</strong> <%= Session["A_CurrencySymbol"]%> <asp:Label ID="lbl_discount" runat="server" Text="0.00"></asp:Label> <strong><%= Session["A_CurrencyCode"]%></strong> </li>
                                            <li><strong>VAT :</strong> <%= Session["A_CurrencySymbol"]%> <asp:Label ID="lvlvat" runat="server" Text="0.00"></asp:Label> <strong><%= Session["A_CurrencyCode"]%></strong> </li>
                                        <li><strong>Grand Total :</strong> <%= Session["A_CurrencySymbol"]%> <asp:Label ID="lbl_Grandtotal" runat="server" Text="0.00"></asp:Label> <strong><%= Session["A_CurrencyCode"]%></strong> </li>
                                        
                                         
                                    </ul>
                                </div>
                            </div>
                            
     <%--Card Detail update or View End--%>

                                  
                     </div>
                     </div>
                     
                 </div>
               </div>
             
               
           
      

     <%--Success Div Begin--%>
     <div class="row-fluid">
               <div class="span12">
                  <div class="widget">
                            <div class="widget-title">
                                <h4><i class="icon-money"></i>Shipping  Address</h4>
                                <span class="tools">
                           			<a href="javascript:;" id="A2" class="icon-chevron-down"></a>
                        		</span>
                            </div>     
                                          
                     <div id="div3" class="widget-body">
                        <div class=" span12 control-group text-center "  >
                                    <label class="control-label">&nbsp;</label>
                                    <div class="controls">
                                    <div class="span1">
                                    </div>
                                   
                                        <label class="checkbox">
                                        
                                            <input type="checkbox" id="ShipChk" onclick="ShipAddress_Change();" value="" /> Shipping Address Same
                                        </label>
                                        
                                     
                                    </div>
                                </div>
                            <div class="form-horizontal">
                         
                           
                        <div class="span6">
                         <div class="control-group">
                                       <label class="control-label">State</label>
                                       <div class="controls">
                                             <asp:TextBox ID="txt_oState"  Enabled="false"  CssClass="span10   tooltips" runat="server" data-placement="right" data-original-title="Enter Bank Name"  ></asp:TextBox>
                                       </div>
                                    </div>
                             <div class="control-group">
                                       <label class="control-label">City</label>
                                       <div class="controls">
                                             <asp:TextBox ID="txt_ocity" Enabled="false"  CssClass="span10   tooltips" runat="server" data-placement="right" data-original-title="Enter Bank Name"  ></asp:TextBox>
                                       </div>
                                    </div>
                                    <div class="control-group">
                                       <label class="control-label">Mobile</label> 
                                       <div class="controls">
                                             <asp:TextBox ID="txt_omobile" Enabled="false"  CssClass="span10   tooltips" runat="server" data-placement="right" data-original-title="Enter IFSC Code"  ></asp:TextBox>
                                       </div>
                                    </div>
                                    <div class="control-group">
                                       <label class="control-label">Address</label>
                                       <div class="controls">
                                               <textarea class="span10"  disabled="disabled" rows="3" runat="server" id="txt_oaddress" tabindex="8"></textarea>
                                       </div>
                                    </div>

                                      
                        </div>
                         <div class="span6">
                         <div class="control-group">
                                       <label class="control-label">State</label>  
                                       <div class="controls">
                                             <asp:TextBox ID="txt_state"   CssClass="span10   tooltips" runat="server" data-placement="right" data-original-title="Enter State Name"  ></asp:TextBox>
                                       </div>
                                    </div>
                             <div class="control-group">
                                       <label class="control-label">City</label>
                                       <div class="controls">
                                             <asp:TextBox ID="txt_city"   CssClass="span10   tooltips" runat="server" data-placement="right" data-original-title="Enter City Name"  ></asp:TextBox>
                                       </div>
                                    </div>
                                    <div class="control-group">
                                       <label class="control-label">Mobile</label>
                                       <div class="controls">
                                             <asp:TextBox ID="txt_mobile"   CssClass="span10   tooltips" runat="server" data-placement="right" data-original-title="Enter Mobile No."  ></asp:TextBox>
                                       </div>
                                    </div>
                                    <div class="control-group">
                                       <label class="control-label">Address</label>
                                       <div class="controls">
                                               <textarea class="span10 " rows="3" runat="server" id="txt_address" tabindex="8"></textarea>
                                       </div>
                                    </div>

                                      
                        </div>
                       
                      
                            
                                   
                              
                        
                        <br clear="all">
                                  
                     </div>
                       <div id="Div4" >
                       
                    </div>
                      

                   
                     </div>
                     
                 </div>
               </div>
             
               
            </div>
             <%--Success Div Begin--%>


                
          <div class="span12 text-center " > 
          <h5>
    Card &nbsp;&nbsp;  <asp:RadioButton   ID="RadioButton1" runat="server" GroupName="paymenttype" AutoPostBack="true"  Font-Size="Large"  
                            oncheckedchanged="RadioButton1_CheckedChanged"   />
                            &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
                        Bank & Ewallet       &nbsp;&nbsp; <asp:RadioButton   ID="RadioButton2" runat="server" GroupName="paymenttype"  AutoPostBack="true"  
                            oncheckedchanged="RadioButton2_CheckedChanged" />
                            </h5>
          </div>
           
          <div class="row-fluid">
               <div class="span12">
                  <div class="widget">
                            <div class="widget-title">
                                <h4><i class="icon-credit-card"></i>Card Details</h4>
                                <span class="tools">
                           			<a href="javascript:;" id="A1" class="icon-chevron-down"></a>
                        		</span>
                            </div>                   
                     <div id="CardDiv" runat="server" class="widget-body">
                            <div class="form-horizontal">
                        <div class="span6">
                <div class="control-group">
                                       <label class="control-label">Card No.</label>
                                       <div class="controls">
                                             <asp:TextBox ID="txt_CardNo"   CssClass="span10   tooltips" runat="server" ondrop="return false;" onpaste="return false;"  onkeypress="return IsNumeric(event);"  data-placement="right" data-original-title="Enter Card No."  ></asp:TextBox>
                                            <span id="span_id_ifsccode" data-original-title="IFSC Code : - (XXXX#######) ||  ALPS1234567" class="tooltips"><i id="icon_id_ifsccode"></i></span>
                                       </div>
                                    </div>
                                    <div class="control-group">
                                       <label class="control-label">Name On Card</label>
                                       <div class="controls">
                                             <asp:TextBox ID="txtCardonname"   CssClass="span10   tooltips" runat="server" data-placement="right" data-original-title="Enter Name On Card"  ></asp:TextBox>
                                       </div>
                                    </div>
                                    <div class="control-group">
                                       <label class="control-label">CVV Number</label>
                                       <div class="controls">
                                             <asp:TextBox ID="txtcvvno"  data-mask="999" CssClass="span10   tooltips"  ondrop="return false;" onpaste="return false;"  onkeypress="return IsNumeric(event);"    runat="server" data-placement="right" data-original-title="Enter CVV Number"  ></asp:TextBox>
                                       </div>
                                    </div>

                                      
                        </div>
                        <div class="span6">
                          
                        <div class="control-group">
                                       <label class="control-label">Card Type</label>
                                       <div class="controls">
                                             <asp:TextBox ID="DdlCardType"   CssClass="span10   tooltips" runat="server" data-placement="right" data-original-title="Select Card Type"  ></asp:TextBox>
                                       </div>
                                    </div>

                       <div class="control-group">
                                       <label class="control-label">Valid To</label>
                                       <div class="controls">
                                               <asp:TextBox ID="txtcardValidTo"  data-mask="99/9999"  ondrop="return false;" onpaste="return false;"  onkeypress="return IsNumeric(event);"   placeholder="MM/YYYY"  CssClass="span10   tooltips" runat="server" data-placement="right" data-original-title="Enter Valid To Date"  ></asp:TextBox>
                                       </div>
                                    </div>
                                   
                                   <div class="control-group">
                                       <label class="control-label"></label>
                                       <div class="controls">
                                              <button class="btn btn-success" type="button" id="Btn_CardPay"  runat="server"   onclick="if (!Validate_CardDetails()) {return false;}" onserverclick="PaymentButtonOnServer_Click"> <i class="icon-ok icon-white"></i>Make Payment</button>
                              <button class="btn btn-danger" runat="server" type="button"    onserverclick="Cancelpayment_Click"  id="Button3"><i class="icon-ban-circle icon-white"></i> Cancel</button>
                                       </div>
                                    </div>
                        </div>
                       
                      
                            
                                   
                              
                        
                        <br clear="all">
                                  
                     </div>
                       <div id="Div2" >
                       
                    </div>
                            <%--  Success Div End--%>
                
                     </div>
                     
                 </div>
               </div>
             
               
            </div>




            

            <div class="row-fluid">
               <div class="span12">
                  <div class="widget">
                            <div class="widget-title">
                                <h4><i class="icon-money"></i>Bank Details</h4>
                                <span class="tools">
                           			<a href="javascript:;" id="A3" class="icon-chevron-down"></a>
                        		</span>
                            </div>                   
                     <div id="BankDiv" runat="server" class="widget-body">
                            <div class="form-horizontal">
                        <div class="span6">
                          <div class="control-group">
                                        <label class="control-label">
                                       Payment Mode
                                        </label>
                                        <div class="controls">
                                            <%--Success Div Begin--%>
                                       <asp:DropDownList ID="DdlPaymode" runat="server" data-placement="right" data-original-title="Select payment Mode" >
                                       
                                       </asp:DropDownList>
                                        </div>
                                    </div>
                             <div class="control-group">
                                       <label class="control-label">Bank Name</label>
                                       <div class="controls">
                                             <asp:TextBox ID="txtbankname"   CssClass="span10   tooltips" runat="server" data-placement="right" data-original-title="Enter Bank Name"  ></asp:TextBox>
                                       </div>
                                    </div>
                                    <div class="control-group">
                                       <label class="control-label">IFSC Code</label>
                                       <div class="controls">
                                             <asp:TextBox ID="txtifsccode"   CssClass="span10   tooltips" runat="server" data-placement="right" data-original-title="Enter IFSC Code"  ></asp:TextBox>
                                       </div>
                                    </div>
                                    <div class="control-group">
                                       <label class="control-label">Bank Address</label>
                                       <div class="controls">
                                             <asp:TextBox ID="txtbankaddress"   CssClass="span10   tooltips" runat="server" data-placement="right" data-original-title="Enter Bank Address"  ></asp:TextBox>
                                       </div>
                                    </div>

                                      
                        </div>
                        <div class="span6">
                        <div class="control-group">
                                       <label class="control-label">Branch Code</label>
                                       <div class="controls">
                                             <asp:TextBox ID="txtbranchcode"   CssClass="span10   tooltips" runat="server" data-placement="right" data-original-title="Enter Branch Code"  ></asp:TextBox>
                                       </div>
                                    </div>

                       <div class="control-group">
                                       <label class="control-label">Account Number</label>
                                       <div class="controls">
                                             <asp:TextBox ID="txtaccountno"  ondrop="return false;" onpaste="return false;"  onkeypress="return IsNumeric(event);"   CssClass="span10   tooltips" runat="server" data-placement="right" data-original-title="Enter Account Number"  ></asp:TextBox>
                                       </div>
                                    </div>

                                     <div class="control-group">
                                       <label class="control-label">Refrence No.</label>
                                       <div class="controls">
                                             <asp:TextBox ID="txtrefno"  ondrop="return false;" onpaste="return false;"  onkeypress="return IsNumeric(event);"   CssClass="span10   tooltips" runat="server" data-placement="right" data-original-title="Enter Reference Number"  ></asp:TextBox>
                                       </div>
                                    </div>
                                   
                                   <div class="control-group">
                                       <label class="control-label"></label>
                                       <div class="controls">
                                              <button class="btn btn-success" type="submit" id="Btn_BankPay"    onclick="if (!Validate_BankDetails()) {return false;}" runat="server" onserverclick="PaymentButtonOnServer_Click"   ><i class="icon-ok icon-white"></i>Make Payment</button>
                              <button class="btn btn-danger" runat="server" type="button"   onserverclick="Cancelpayment_Click"  id="btCancel"><i class="icon-ban-circle icon-white"></i> Cancel</button>
                                       </div>
                                    </div>
                        </div>
                       
                      
                            
                                   
                              
                        
                        <br clear="all">
                                  
                     </div>
                       <div id="InfoDiv" >
                       
                    </div>
                      

                   
                     </div>
                     
                 </div>
               </div>
             
               
            </div>

             <%--Success Div Begin--%>
          
           <%--  Success Div End--%>
         </div>
         <!-- END PAGE CONTAINER-->
      </div>
      <!-- END PAGE -->  
    <script src="../js/scripts.js" type="text/javascript"></script>
</asp:Content>
