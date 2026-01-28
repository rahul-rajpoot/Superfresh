<%@ Page Title="" Language="C#" MasterPageFile="~/BOM/CustomerMaster.master" AutoEventWireup="true" CodeFile="EpinTransactionInvoice.aspx.cs" Inherits="BOA_EpinTransactionInvoice" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">

	<!-- PAGE SPECIFIC SCRIPTS -->
   <link rel="stylesheet" type="text/css" href="../assets/gritter/css/jquery.gritter.css" />
   <link rel="stylesheet" type="text/css" href="../assets/uniform/css/uniform.default.css" />
   <link rel="stylesheet" type="text/css" href="../assets/chosen-bootstrap/chosen/chosen.css" />
   <link rel="stylesheet" href="../assets/data-tables/DT_bootstrap.css" />
   <!--- PAGE SPECIFIC SCRIPTS ENDS -->
    <script src="../js/jquery-1.7.2.min.js" type="text/javascript"></script>

   <script >
       var TransactionID = 0;
       //______________________ Document Ready ____________________

       jQuery(document).ready(function () {
           // Query String Values Get
           params = getParams();
           TransactionID = unescape(params["TransactionID"]);
           
           GetAllMessage();
           GetkitDetails();
       });


       //________________________________________________Query String  _________________________________

       function getParams() {
           var idx = document.URL.indexOf('?');
           var params = new Array();
           if (idx != -1) {
               var pairs = document.URL.substring(idx + 1, document.URL.length).split('&');
               for (var i = 0; i < pairs.length; i++) {
                   nameVal = pairs[i].split('=');
                   params[nameVal[0]] = nameVal[1];
               }
           }
           else {
               window.location.assign("trans_voucher.aspx")
           }

           return params;

       }

     //_______________________ Message Box Bind ______________________

   
       function GetkitDetails() {
      
           var _Invoice = {};
           _Invoice.TransactionNo = TransactionID;

           $.ajax({
               type: "POST",
               url: "Getdata_member.asmx/EpinTransactionInvoice_kitDetails",
               data: "{invoice:" + JSON.stringify(_Invoice) + " }",
               contentType: "application/json; charset=utf-8",
               dataType: "json",
               success: BuildTableKitDetails,
               error: function (xhr, status, error) {
                   alert(xhr.statusText);
               }
           });
       }
       function BuildTableKitDetails(msg) {
           var table = '';
           var jsonData = msg.d;
           for (var iCount = 0; iCount < jsonData.length; iCount++) {
               var row = '<tr>';
               row += '<td>' + (iCount + 1) + '</td>';
               row += '<td>' + jsonData[iCount].kitcode + '</td>';
               row += ' <td class="hidden-480">' + jsonData[iCount].epinnumber + ' </td>';
               row += ' <td class="hidden-480">' + jsonData[iCount].epincode + '</td> ';
               row += '<td class="hidden-480">' + (jsonData[iCount].kitprice * '<%=  Session["CurrencyRate"] %>').toFixed(2)+ '</td>  ';
               row += ' <td class="hidden-480">1</td> ';
               row += ' <td>' + (jsonData[iCount].kitprice * '<%=  Session["CurrencyRate"] %>').toFixed(2) + '</td>';
               row += '</tr>';

               table += row;
           }
           $('#repMsg').html(table);
       }

       function GetAllMessage() {
           var _Invoice = {};
           _Invoice.TransactionNo = TransactionID;

           $.ajax({
               type: "POST",
               url: "../BOA/getData.asmx/EpinTransactionInvoice",
               data: "{invoice:" + JSON.stringify(_Invoice) + " }",
               contentType: "application/json; charset=utf-8",
               dataType: "json",
               success: BuildTable,
               error: function (xhr, status, error) {
                   alert(xhr.statusText);
               }
           });
       }
       function BuildTable(msg) {
           var jsonData = msg.d;
           
           document.getElementById('P_Address').innerHTML = jsonData[0].P_Address;
           document.getElementById('P_Name').innerHTML = jsonData[0].P_Name;
           document.getElementById('S_Name').innerHTML = jsonData[0].S_Name;
           document.getElementById('S_Address').innerHTML = jsonData[0].S_Address;
           document.getElementById('S_City').innerHTML = jsonData[0].S_City;
           document.getElementById('S_State').innerHTML = jsonData[0].S_State;

           document.getElementById("ctl00_ContentPlaceHolder1_P_Mobile").innerHTML = jsonData[0].P_Mobile;

           document.getElementById("ctl00_ContentPlaceHolder1_S_Mobile").innerHTML = jsonData[0].S_Mobile;

           document.getElementById("ctl00_ContentPlaceHolder1_InvoiceNo").innerHTML = jsonData[0].InvoiceNo;
           document.getElementById("ctl00_ContentPlaceHolder1_Date").innerHTML = jsonData[0].Date;
           document.getElementById("ctl00_ContentPlaceHolder1_DuaDate").innerHTML = jsonData[0].DuaDate;
           document.getElementById("ctl00_ContentPlaceHolder1_TotalAmount").innerHTML = (jsonData[0].TotalAmount * '<%=  Session["CurrencyRate"] %>').toFixed(2);
           
           document.getElementById('P_Name').innerHTML = jsonData[0].P_Name;
           document.getElementById('P_Address').innerHTML = jsonData[0].P_Address;
           document.getElementById('P_Landmark').innerHTML = jsonData[0].P_Landmark;
           document.getElementById('P_State').innerHTML = jsonData[0].P_State;
           document.getElementById('P_City').innerHTML = jsonData[0].P_City;
           document.getElementById('P_District').innerHTML = jsonData[0].P_District;
        
           document.getElementById('P_Pincode').innerHTML = jsonData[0].P_Pincode;

           document.getElementById('TotalAmount').innerHTML = (jsonData[0].TotalAmount * '<%=  Session["CurrencyRate"] %>').toFixed(2);
                  }

                  //_______________________________________________ Print _________________________________________


                  function callPrint() {

                      var divToPrint = document.getElementById('printT');
                          var popupWin = window.open('', '_blank', 'width=1000,height=300');
                          popupWin.document.open();
                          popupWin.document.write('<html><head><link href="css/bootstrap.min.css" rel="stylesheet" type="text/css"></head><body onload="window.print()">' + divToPrint.innerHTML + '</html>');
                          popupWin.document.close();
                      
                     
                  }
   </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
     <!-- BEGIN PAGE -->  
    
            <!-- BEGIN PAGE HEADER-->   
            <div class="row-fluid">
               <div class="span12">                  
                  <!-- BEGIN PAGE TITLE & BREADCRUMB-->
                 
                   <ul class="breadcrumb">
                       <li>
                           <a href="Default.aspx"><i class="icon-home"></i></a><span class="divider">&nbsp;</span>
                       </li>
                       <li>
                           <a href="#">KYC Manager</a> <span class="divider">&nbsp;</span>
                       </li>
                       <li><a href="EpinTransactionInvoice.aspx">Invoice</a><span class="divider-last">&nbsp;</span></li>
                   </ul>
                   <!-- END PAGE TITLE & BREADCRUMB-->
               </div>
            </div>
            <!-- END PAGE HEADER-->
            
             <div class="space10"></div>
            <!-- BEGIN PAGE CONTENT-->
            <div    class="row-fluid"  >
               <div class="span12">
                  <div class="widget">
                        <div   class="widget-title">
                           <h4><i class="icon-edit"></i>Invoice</h4>
                           <span class="tools">
                           <a href="javascript:;" class="icon-chevron-down"></a>
                           <a href="javascript:;" class="icon-remove"></a>
                           </span>                    
                        </div>
                        <div class="widget-body printarea" >
                        <div  id="printT" >
                            <div class="row-fluid">
                                <div class="span12">
                                    <img src="img/logo.png" width="250px" height="80px" alt="">
                                </div>
                            </div>
                            <div class="space20"></div>
                            <div class="row-fluid invoice-list">
                                <div class="span4">
                                    <h5>Personal ADDRESS</h5>
                                    <p>
                                       
                                       <span id="P_Name"></span><br/>
                                        <span id="P_Address">67-D Masjid Moith </span> <span id="InvoiceNo"> </span><br/>
                                      <span id="P_Landmark">GTB Metro</span> , Pin-  <span id="P_Pincode">110049</span>  <br />
                                       <span id="P_City">South Extension</span> , <span id="P_State">Delhi</span><br/>
                                        Mob: +91   
                                        <asp:Label ID="P_Mobile" runat="server" Text="Label"></asp:Label><br />
                                    </p>
                                </div>
                                <div class="span4">
                                    <h5>SHIPPING ADDRESS</h5>
                                   <p>
                                        <span id="S_Name">Mr. Fida HusaIN</span><br/>
                                        <span id="S_Address">67-D Masjid Moith </span><br/>
                                      <span id="S_Landmark">GTB Metro</span> , Pin-  <span id="S_Pincode">110049</span>  <br />
                                       <span id="S_City">South Extension</span> , <span id="S_State">Delhi</span> <br/>
                                        Mob: +91   <asp:Label ID="S_Mobile" runat="server" Text="Label"></asp:Label>
                                    </p>
                                </div>
                                <div class="span4">
                                    <h5>INVOICE INFO</h5>
                                    <ul class="unstyled">
                                        <li>Invoice Number		: <strong><asp:Label ID="InvoiceNo" runat="server" Text="Label"></asp:Label></strong></li>
                                        <li>Invoice Date		: <asp:Label ID="Date" runat="server" Text="Label"></asp:Label> </li>
                                        <li>Due Date			: <asp:Label ID="DuaDate" runat="server" Text="Label"></asp:Label> </li>
                                        <li>Invoice Status		: Paid</li>
                                    </ul>
                                </div>
                            </div>
                            
                            <div class="row-fluid"  >
                                <table class="table  table-advance  table-striped table-hover   ">
                                    <thead >
                                    <tr>
                                        <th>#</th>
                                        <th>Kit Code</th>
                                        <th class="hidden-480">E-pin #</th>
                                        <th class="hidden-480">E-Pin Code</th>
                                        <th class="hidden-480">Unit Cost(<%= Session["CurrencySymbol"]%>)</th>
                                        <th class="hidden-480">Quantity</th>
                                        <th>Total (<%= Session["CurrencySymbol"]%>)</th>
                                    </tr>
                                    </thead>
                                       <tbody id="repMsg">
                                    </tbody>
                                </table>
                            </div>
                            <div class="space20"></div>
                            <div class="row-fluid">
                                <div class="span4 invoice-block pull-right">
                                    <ul class="unstyled amounts">
                                        <li><strong>Sub - Total amount :</strong> <%= Session["CurrencySymbol"]%> <asp:Label ID="TotalAmount" runat="server" Text=""></asp:Label> <%= Session["CurrencyCode"] %> </li>
                            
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
            </div>
            <!-- END PAGE CONTENT-->         
         

      <!-- END PAGE -->  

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
<%--   <script type="text/javascript" src="../js/jquery.print.js"></script>  --%>
   <!-- END JAVASCRIPTS -->   
</asp:Content>

