<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Mchallan.aspx.cs" Inherits="BOM_Mchallan" %>
<!DOCTYPE html>
<!--[if IE 8]> <html lang="en" class="ie8"> <![endif]-->
<!--[if IE 9]> <html lang="en" class="ie9"> <![endif]-->
<!--[if !IE]><!--> <html lang="en"> <!--<![endif]-->
<!-- BEGIN HEAD -->
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta charset="utf-8" />
   <title>Invoice</title>
   <meta content="width=device-width, initial-scale=1.0" name="viewport" />
   <meta content="" name="description" />
   <meta content="" name="author" />
   <link href="../assets/bootstrap/css/bootstrap.min.css" rel="stylesheet" />
   <link href="../assets/bootstrap/css/bootstrap-responsive.min.css" rel="stylesheet" />
   <link href="../assets/font-awesome/css/font-awesome.css" rel="stylesheet" />
   <link href="../css/style.css" rel="stylesheet" />
   <link href="../css/style_responsive.css" rel="stylesheet" />
   <link href="../css/style_default.css" rel="stylesheet" id="style_color" />

	
   <style>
  body
   {
       color:Black;
       
   }
   .table th 
   {
       font-weight:normal;
   }
   ul.amounts li {
 border: 0px;
background-color:White;
}
.table-striped tbody>tr:nth-child(odd)>td, .table-striped tbody>tr:nth-child(odd)>th
{
    background-color:White;   
    
    }
    .table th, .table td {
  border-top: 1px dotted #ddd;
}
   </style>
   <script>
       function callPrint() {
           w = window.open("printwelcomeinvoice.htm", "", "location=0,status=1,scrollbars=1,width=1000,height=650");
           w.moveTo(0, 0);
       }
   </script>
</head>
<body>
    <form id="form1" runat="server">
    <body class="fixed-top">
  
         <div class="space20"></div>
    <!-- BEGIN PAGE CONTENT-->
            <div class="row-fluid">
       <div class="span2"></div>
               <div class="span8">
                  <div class="widget" id="printT" style="padding: 20px 20px 20px 20px ; border:1px solid #333;">
                      
                        <div class="widget-body printarea">
                            <div class="row-fluid">
                                <div class="span12 text-center">
                                  <b><h3>CHALLAN INVOICE</h3></b>
                                </div>
                            </div>
                          
                            
                            <div class="row-fluid invoice-list  ">
                                <div class="span6">
                                    <h5><img src="../img/logo.png" /></h5>
                                     <p>
                                       
                                       <span id="com_name"><asp:Label ID="lblname" runat="server"></asp:Label></span><br/>
                                        <span id="com_address"><asp:Label ID="lbladdress" runat="server"></asp:Label> </span> <span id="InvoiceNo"> </span><br/>
                                      <span id="P_Landmark"><asp:Label ID="lbllandmark" runat="server"></asp:Label></span>   Pin-  <span id="P_Pincode"><asp:Label ID="lblpincode" runat="server"></asp:Label></span>  <br />
                                       <span id="P_City"><asp:Label ID="lblcity" runat="server"></asp:Label></span> , <span id="P_State"><asp:Label ID="lblstate" runat="server"></asp:Label></span><br/>
                                        Mob: +91   
                                        <asp:Label ID="P_Mobile" runat="server" Text="Label"></asp:Label><br /> 
                                        <strong>Tel:  <asp:Label ID="com_phone" runat="server" Text="Label"></asp:Label>  </strong>
                                    </p>
                                         
                                     
                                   
                                </div>
                               
                                <div class="span6 text-right">
                                
                                    <img src=" ../img/barcode.jpg" />
                                   
                                </div>
                            </div>
                    <hr style="height:3px;" />
                     <div class="row-fluid invoice-list  ">
                     <div class="span2"> <img src="../img/verticalBarcoder.jpg" /></div>
                     <div class="span4"> 
                    <p><b>PREPAID (No Amount Due)</b></p>
                    <p class=""><b>Amount Paid : <asp:Label ID="lblAmountpaid" runat="server"></asp:Label>    </b><br /> <span class="small">(Price is included of all Tax)  </span> </p>
                    <p><b>Order No :  <asp:Label ID="lblorderNO" runat="server"></asp:Label></b><br /> <span class=" ">Order Date : <asp:Label ID="lblorderDate" runat="server"></asp:Label> </span></p>
                    <p><b>Invoice No : <asp:Label ID="lblinvoiceno" runat="server"></asp:Label></b><br /> <span class="">Invoice Date :  <asp:Label ID="lblinvoicedate" runat="server"></asp:Label> </span><br />
                    <span ><b>Shipment No :####  </b></span>
                    </p>
                     </div>
                     <div class="span1"></div>
                     <div class="span5"  style="border-left:1PX SOLId #333; padding-left:20px">
                     <p>Ship To <b> <asp:Label ID="lblshipto" runat="server"></asp:Label></b>(###)</p>
                     <p>
                     <b><asp:Label ID="lblfullname" runat="server"></asp:Label></b>
                     <p class=""> 
                     305 jaina Extension Dwarika Sec-56 Gaziabaad,,  Pin Code110047 , Country India<br />
                     67-D First Floor Majid Moth South Ex-II New Delhi<br />
                     near Sai Mandir Udaya Park (Green Park) <br />
                     South Extension - 110049<br />
                     New Delhi (India)
                     </p>
                     <b>Mob.  <asp:Label ID="lblphone1" runat="server" Text="Label"></asp:Label> , <asp:Label ID="lblphone2" runat="server"></asp:Label></b><br />
                     <b>Phone <asp:Label ID="lblphoneno" runat="server" Text="## #####"></asp:Label></b>
                     </p>
                     
                     </div>
                     </div>
                     <hr style="border-style:dotted ;" />
                     <div class="space12 text-center"> 
                     <div class="space20"></div>
                    
                     <b>Invoice Details</b>
                     <p><span class="small"><b>Note : </b> this Shipment Contain follwing items   </span> </p>
                     </div> 
                   
             
                        
                           <div class="space20"></div>
                            <div class="space20"></div>
                                <hr style="border : 1PX solid #333;"/>
                            <div class="row-fluid">
                            <!--Repeater Body Start  -->
                                <asp:Repeater ID="InvoiceRepeater1" runat="server">
                                <ItemTemplate>
                                <div class="text-left"><b>  <%# Container.ItemIndex+1 %>. <%# Eval("ProductDetails") %></b></div>
                            <div class="text-right" style="padding-left:100px;">
                            <table class="table table-striped ">
                                    <thead >
                                    <tr>
                                      
                                        <th>Item</th>
                                        <th class="hidden-480">Description</th>
                                        <th class="hidden-480">Unit Cost(<%= Session["A_CurrencySymbol"] %> )</th>
                                        <th class="hidden-480">Quantity</th>
                                        <th style="text-align:right">Sub Total (<%= Session["A_CurrencySymbol"] %> )</th>
                                    </tr>
                                    </thead>
                                    <tbody >
                                    <tr>
                                      
                                        <td><%# Eval("Item")%></td>
                                        <td class="hidden-480"><%# Eval("Description")%> </td>
                                        <td class="hidden-480">  <%# Eval("unitCost" ,"{0:f}")%></td>
                                        <td class="hidden-480"><%# Eval("Quantity")%></td>
                                        <td style="text-align:right">  <%# Eval("Subtotal","{0:f}")%> </td>
                                    </tr>
                                    
                                    </tbody>
                                </table>
                            </div>
                                </ItemTemplate>
                                </asp:Repeater>
                            
                                
                               <%-- <div class="text-left"><b>  2. CXNHSWTR0347 - Locomotive Men Red Sweater (KJGDSH324335)</b></div>
                            <div class="text-right" style="padding-left:100px;">
                            <table class="table table-striped ">
                                    <thead>
                                    <tr>
                                       
                                        <th>Item</th>
                                        <th class="hidden-480">Description</th>
                                        <th class="hidden-480">Unit Cost</th>
                                        <th class="hidden-480">Quantity</th>
                                        <th style="text-align:right">Sub Total</th>
                                    </tr>
                                    </thead>
                                    <tbody >
                                    <tr>
                                       
                                        <td>LCD Monitor</td>
                                        <td class="hidden-480">52 inch Panasonic Plasma Black 3D </td>
                                        <td class="hidden-480">$ 9700</td>
                                        <td class="hidden-480">1</td>
                                        <td style="text-align:right">$ 2000.00</td>
                                    </tr>
                                    
                                    </tbody>
                                </table>
                            </div>--%>
                                   <!--Repeater Body End  -->
                            </div>
                     
                            <div class="space20"></div>
                              <hr style="border : 1PX solid #333;"/>
                            <div class="row-fluid">
                                <div class="span4 invoice-block pull-right">
                                    <ul class="unstyled amounts">
                                        <li><span class="span6 text-left">Shipment Value</span> <span class="span6 text-right">   <asp:Label ID="lblshipmentvalue" runat="server" Text="Label"></asp:Label> <%= Session["A_CurrencyCode"] %></span>   </li>
                                        <li><span class="span6 text-left">Discount </span> <span class="span6 text-right"><%= Session["A_CurrencySymbol"] %> 0.0 <%= Session["A_CurrencyCode"] %></span></li>
                                        <li><span class="span6 text-left">VAT Collected </span> <span class="span6 text-right"><%= Session["A_CurrencySymbol"] %> 0.0 <%= Session["A_CurrencyCode"] %></span> </li>
                                            <li><span class="span6 text-left">Shipping</span> <span class="span6 text-right"> <strong class="small"> FREE</strong></span></li>
                                            <li><hr style="border : 1PX solid #333;margin:0px ;"/></li>  
                                              <li><span class="span6 text-left"><strong>Amount Paid</strong></span> <span class="span6 text-right"> <strong> <asp:Label ID="lblTotalAmountPaid" runat="server" Text="Label"></asp:Label>  <%= Session["A_CurrencyCode"] %></strong></span></li>
                                              <li><hr style="border : 1PX solid #333;margin:0px ;"/></li>  
                                    </ul>
                                   
                                   
                                </div>
                                  
                            </div>
                              <div class="space20"></div>
                        
                            <div class="row-fluid">
                            <b>Items Not part of Shipment</b>
                                <asp:Repeater ID="Repeater2" runat="server">
                                <HeaderTemplate>
                                  <table class="table table-striped ">
                                    <thead>
                                    <tr style="border-top:1px dotted #333;"  >
                                       
                                        <th>Item</th>
                                        <th class="hidden-480">Product Description</th>
                                        <th class="hidden-480">Unit Cost(<%= Session["A_CurrencySymbol"] %> )</th>
                                        <th class="hidden-480">Quantity</th>
                                        <th>Status</th>
                                    </tr>
                                    </thead>
                                   
                                </HeaderTemplate>
                                <ItemTemplate>
                                
                                    <tr style="border-top:1px dotted #333;" >
                                       
                                        <td><%# Container.ItemIndex+1 %>. <%# Eval("Item") %></td>
                                        <td class="hidden-480"><%# Eval("Description") %> </td>
                                        <td class="hidden-480"><%# Eval("UnitCost" , "{0:f}") %></td>
                                        <td class="hidden-480"><%# Eval("Quantity") %></td>
                                        <td >Pending</td>
                                    </tr> 
                                     
                                </ItemTemplate>
                                <FooterTemplate>
                                </table>
                                </FooterTemplate>
                                </asp:Repeater>
                          
                                    
                                
                                <p class="small text-center"> <b> Pending or Shipped items will be dilivered to you separately</b> </p>
                            </div>
                             <div class="space20"></div>
                              <div class="space20"></div>
                              <p class="small">*Diffrential VAT <b>,if applicable is born by STT Venture pvt ltd.</b> </p>
                              <p class="small">if you have any question , feel paid to call customer care at +91 9650645065 or email <b>support@STT Venture.com</b></p>
                            <div class="space20"></div>
                            <div class="row-fluid text-center">
                                <a class="btn btn-primary btn-large hidden-print"  >  Close <i class="m-icon-big-swapright m-icon-white"></i></a>
                              
                                <a class="btn btn-success btn-large hidden-print" id="print" onclick="callPrint();">Print <i class="icon-print icon-big"></i></a>
                            </div>
                        </div>
                  </div>
               </div>
       <div class="span2"></div>      
            </div>
            <!-- END PAGE CONTENT-->   
          
   <!-- END FOOTER -->
   <!-- BEGIN JAVASCRIPTS -->    
   <!-- Load javascripts at bottom, this will reduce page load time -->
   <script src="../js/jquery-1.8.2.min.js"></script>    
   <script src="../assets/bootstrap/js/bootstrap.min.js"></script>
   <script src="../js/jquery.blockui.js"></script>
   <!-- ie8 fixes -->
   <!--[if lt IE 9]>
   <script src="js/excanvas.js"></script>
   <script src="js/respond.js"></script>
   <![endif]-->
   <script type="text/javascript" src="../assets/uniform/jquery.uniform.min.js"></script>
   <script type="text/javascript" src="../assets/data-tables/jquery.dataTables.js"></script>
   <script type="text/javascript" src="../assets/data-tables/DT_bootstrap.js"></script>
   <script src="../js/scripts.js"></script>
   <script type="text/javascript" src="../js/jquery.print.js"></script>
  
   <!-- END JAVASCRIPTS -->   
</body>
    </form>
</body>
</html>
