<%@ Page Title="" Language="C#" MasterPageFile="~/BOA/adminDynamic.master" AutoEventWireup="true" CodeFile="ProInvoice.aspx.cs" Inherits="BOA_ProductInvoice" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
	<!-- PAGE SPECIFIC SCRIPTS -->
   <link rel="stylesheet" type="text/css" href="../assets/gritter/css/jquery.gritter.css" />
   <link rel="stylesheet" type="text/css" href="../assets/uniform/css/uniform.default.css" />
   <link rel="stylesheet" type="text/css" href="../assets/chosen-bootstrap/chosen/chosen.css" />
   <link rel="stylesheet" href="../assets/data-tables/DT_bootstrap.css" />
   <!--- PAGE SPECIFIC SCRIPTS ENDS -->
    <script src="../js/jquery-1.7.2.min.js" type="text/javascript"></script>
 

    <script>
        function callPrint() {
            w = window.open("PrintChallan.htm", "", "location=0,status=1,scrollbars=1,width=1100,height=700");
            w.moveTo(0, 0);
        }
    </script>

     
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">

 <!-- BEGIN PAGE -->  
      <div id="main-content">
         <!-- BEGIN PAGE CONTAINER-->
         <div class="container-fluid">
            <!-- BEGIN PAGE HEADER-->   
            <div class="row-fluid">
               <div class="span12">                  
                  <!-- BEGIN PAGE TITLE & BREADCRUMB-->
                   <h3 class="page-title">
                   View Invoice
                     <small>Product order Invoice </small>
                  </h3>
                   <ul class="breadcrumb">
                       <li>
                           <a href="Default.aspx"><i class="icon-home"></i></a><span class="divider">&nbsp;</span>
                       </li>
                       <li>
                           <a href="ProductOrder.aspx">Order manager</a> <span class="divider">&nbsp;</span>
                       </li>
                       <li><a href="#">Invoice</a><span class="divider-last">&nbsp;</span></li>
                   </ul>
                   <!-- END PAGE TITLE & BREADCRUMB-->
               </div>
            </div>
            <!-- END PAGE HEADER-->
              <div class="row-fluid">
                 <a class="icon-btn span2" href="#">
                     <i class=" icon-edit"></i>
                     <div>View Invoice</div>
                 </a>
                
                 <a class="icon-btn span2" href="ProductOrder.aspx">
                     <i class=" icon-th-list"></i>
                     <div>Order List</div>
                 </a>

                    <a class="icon-btn span2" id="challanancher" runat="server" target="_blank">
                     <i class=" icon-eye-open"></i>
                     <div>View Challan</div>
                 </a>
             </div>
             <div class="space10"></div>
            <!-- BEGIN PAGE CONTENT-->
            <div  class="row-fluid">
               <div class="span12">
                  <div class="widget">
                        <div   class="widget-title">
                           <h4><i class="icon-edit"></i>Product Invoice</h4>
                           <span class="tools">
                           <a href="javascript:;" class="icon-chevron-down"></a>
                           <a href="javascript:;" class="icon-remove"></a>
                           </span>                    
                        </div>
                        <div   id="printT" class="widget-body printarea">
                            <div class="row-fluid">
                                <div class="span12">
                                    <img src="../img/logo.png" alt="">
                                </div>
                            </div>
                            <div class="space20"></div>
                            <div class="row-fluid invoice-list">
                                <div class="span4">
                                    <h5>BILLING ADDRESS</h5>
                                    <p>
                                       
                                       <span id="com_name"><asp:Label ID="lblname" runat="server"></asp:Label></span><br/>
                                        <span id="com_address"><asp:Label ID="lbladdress" runat="server"></asp:Label> </span> <span id="InvoiceNo"> </span><br/>
                                      <span id="P_Landmark"><asp:Label ID="lbllandmark" runat="server"></asp:Label></span>   Pin-  <span id="P_Pincode"><asp:Label ID="lblpincode" runat="server"></asp:Label></span>  <br />
                                       <span id="P_City"><asp:Label ID="lblcity" runat="server"></asp:Label></span> , <span id="P_State"><asp:Label ID="lblstate" runat="server"></asp:Label></span><br/>
                                        Mob: +91   
                                        <asp:Label ID="P_Mobile" runat="server" Text="Label"></asp:Label><br />
                                        
                                        P:<asp:Label ID="com_phone" runat="server" Text="Label"></asp:Label> <br>
                                    </p>
                                </div>
                                <div class="span4">
                                    <h5>SHIPPING ADDRESS</h5>
                                   <p>
                                        <span id="S_Name"><asp:Label ID="lblsname" runat="server"></asp:Label></span><br/>
                                        <span id="S_Address"><asp:Label ID="lblsaddress" runat="server"></asp:Label></span><br/>
                                      <span id="S_Landmark"><asp:Label ID="lblslandm" runat="server"></asp:Label></span> , Pin-  <span id="S_Pincode"><asp:Label ID="lblspincode" runat="server"></asp:Label></span>  <br />
                                       <span id="S_City"><asp:Label ID="lblscity" runat="server"></asp:Label></span> , <span id="S_State"><asp:Label ID="lblsstate" runat="server"></asp:Label></span> <br/>
                                        Mob: + 91 <asp:Label ID="S_Mobile" runat="server" Text="Label"></asp:Label>
                                    </p>
                                </div>
                                <div class="span4">
                                    <h5>ORDER INFO</h5>
                                    <ul class="unstyled">
                                        <li>Order Number		: <strong><asp:Label ID="lblinvo" runat="server"></asp:Label></strong></li>
                                        <li>Order Date		: <asp:Label ID="lblinvodate" runat="server" Text="Label"></asp:Label> </li>
                                        <li>Due Date			: <asp:Label ID="lblDuaDate" runat="server" Text="Label">05/11/2014</asp:Label> </li>
                                        <li>Order Status		: <asp:Label ID="lblinvstatus" runat="server"></asp:Label> </li>
                                           <li>Payment Status		: <asp:Label ID="lblpaystatus" runat="server"></asp:Label> </li>
                                            <li>Type    	: <strong> <asp:Label ID="protype" runat="server"></asp:Label>  </strong></li>
                                    </ul>
                                </div>
                            </div>
                            <div class="space20"></div>
                            <div class="space20"></div>
                            <div class="row-fluid">
                                <asp:Repeater ID="repeater1" runat="server" 
                      >
                        <HeaderTemplate>
                            <table class="table table-striped table-hover" id="example">
                                <thead>
                                    <tr>
                                        <th width="5%">
                                            #
                                        </th>
                                        <th width="20%">
                                            Item
                                        </th>
                                        <th class="hidden-phone" width="45%">
                                            Description
                                        </th>
                                        <th width="10%">
                                          Unit Cost(<%= Session["A_CurrencySymbol"] %>)
                                        </th >
                                        <th width="10%">
                                        Quantity
                                        </th>
                                        <th width="10%">
                                           Total(<%= Session["A_CurrencySymbol"] %>)
                                        </th>
                                    </tr>
                                </thead>
                        </HeaderTemplate>
                        <ItemTemplate>
                            <tr>
                                <td>
                                    <%# Container.ItemIndex+1 %>
                                </td>
                                 <td>
                                    <%#Eval("pName")%>
                                </td>
                                  <td class="hidden-phone">
                                    <%#Eval("pdesc")%>
                                </td>
                                 <td>
                                    <%#Eval("DP", "{0:f}")%>
                                </td>
                                 <td>
                                    <%#Eval("Quantity")%>
                                </td>
                                 <td>
                                 <%#Eval("totalamount", "{0:f}")%>
                                </td>
                               
                            
                            </tr>
                        </ItemTemplate>
                        <FooterTemplate>
                             </table>
                                     
                        </FooterTemplate>
                    </asp:Repeater>
                            </div>
                            <div class="space20"></div>
                               <div class="row-fluid">
                                <div class="span4 invoice-block pull-right">
                                    <ul class="unstyled amounts">
                                        <li><strong>Sub - Total amount :</strong> &nbsp;<%= Session["A_CurrencySymbol"] %>&nbsp; <asp:Label ID="lbl_TotalAmount" runat="server" Text="0.00"></asp:Label> <%= Session["A_CurrencyCode"] %> </li>
                                        <li><strong>Discount :</strong>  &nbsp;<%= Session["A_CurrencySymbol"] %>&nbsp;<asp:Label ID="lbl_discount" runat="server" Text="0.00"></asp:Label> <%= Session["A_CurrencyCode"] %> </li>
                                        <li><strong>VAT :</strong> &nbsp;<%= Session["A_CurrencySymbol"] %>&nbsp; <asp:Label ID="lbl_vat" runat="server" Text="0.00"></asp:Label> <%= Session["A_CurrencyCode"] %> </li>
                                        <li><strong>Grand Total :</strong> &nbsp;<%= Session["A_CurrencySymbol"] %>&nbsp; <asp:Label ID="lbl_grandtotal" runat="server" Text="0.00"></asp:Label>  <%= Session["A_CurrencyCode"] %></li>
                                    </ul>
                                </div>
                            </div>
                            <div class="space20"></div>
                            <div id="p_div" class="row-fluid text-center">
                                 
                                <a class="btn btn-success btn-large hidden-print" onclick="callPrint();" id="print">Print <i class="icon-print icon-big"></i></a>
                            </div>
                        </div>
                  </div>
               </div>
            </div>
            <!-- END PAGE CONTENT-->         
         </div>
         <!-- END PAGE CONTAINER-->
      </div>

      <!-- END PAGE -->  

        <!-- BEGIN JAVASCRIPTS -->    
   <!-- Load javascripts at bottom, this will reduce page load time -->
<%--  <script src="../js/jquery-1.8.2.min.js"></script>    --%>
 <%--    <script src="../assets/bootstrap/js/bootstrap.min.js"></script> --%>

   <!-- ie8 fixes -->
   <!--[if lt IE 9]>
   <script src="js/excanvas.js"></script>
   <script src="js/respond.js"></script>
   <![endif]-->
   <script type="text/javascript" src="../assets/uniform/jquery.uniform.min.js"></script>
   <script type="text/javascript" src="../assets/data-tables/jquery.dataTables.js"></script>
   <script type="text/javascript" src="../assets/data-tables/DT_bootstrap.js"></script>
  <%-- <script src="../js/scripts.js"></script>--%>
<%--   <script type="text/javascript" src="../js/jquery.print.js"></script>  --%>
   <!-- END JAVASCRIPTS -->   



</asp:Content>

