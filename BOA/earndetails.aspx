<%@ Page Language="C#" MasterPageFile="~/BOA/AdminMaster.master" AutoEventWireup="true" CodeFile="earndetails.aspx.cs"
    Inherits="earndetails" Title="Untitled Page" %>
<%@ Register Src="~/BOM/UserControl/DistributorDetails.ascx" TagPrefix="UserControl" TagName="Distributor" %>
<asp:Content ID="Content2" ContentPlaceHolderID="head" runat="Server">
<link rel="stylesheet" href="../assets/data-tables/DT_bootstrap.css" />

<script>
    //_______________________________________________ Print _________________________________________


    function callPrint() {
        w = window.open("printwelcome.htm?Level Details", "", "location=0,status=1,scrollbars=1,width=1000,height=650");
        w.moveTo(0, 0);
    }
 
</script>
 
</asp:Content>


<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">
  <div class="main-content">
        <div class="breadcrumbs">
            <ul>
                <li><a href="Default.aspx" title="">Home</a></li>
                <li><a href="#" title="">User Network</a></li>
                <li><a href="#" title="">Level Details</a></li>
            </ul>                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                          
        </div>
        <div class="heading-sec">
            <div class="row">
                <div class="col-md-4 column">
                    <div class="heading-profile">
                        <h2>Level Details</h2>
                        <span>Business on different levels</span>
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

                  <UserControl:Distributor ID="Distributor1" runat="server" />

      <div class="panel-content ng-scope">
            <div class="row-fluid">
               <div class="span12">
                  <div class="widget">
                        <div class="widget-title">
                           <h4><i class=" icon-group"></i>Level Details</h4>
                        <span class="tools"><a href="javascript:;" class="icon-download-alt element" data-original-title="Download" data-toggle="tooltip" data-placement="top"></a><a href="javascript:;" class="icon-print element" data-original-title="Print" onclick="callPrint();" data-toggle="tooltip" data-placement="top"></a><a href="javascript:;" class="icon-chevron-down"></a>        
                        </div>
                            <div class="widget-body" id="printT" >
                 <table class="table table-striped table-bordered table-advance table-hover">
                 <thead>
                            <tr>
                               <th>
                               <i class=" icon-sitemap"></i>
                                   Level
                                </th>
                                <th style="text-align:center;">
                               <i class=" icon-list-ol"></i>
                                   Total BV
                                </th>
                                <th  class="right-align-text" style="text-align:right; padding-right:75px;">
                               <i class="  icon-money"></i>
                                   Rate (%)
                                </th>
                                <th class="left-align-text" style="text-align:right; padding-right:75px;">
                               <i class="  icon-money"></i>
                                   Amount (<%= Session["A_CurrencySymbol"]%>)
                                </th>
                            </tr>
                            </thead>
                             <tbody>

                                <tr style="display:none">
                                <td>
                                 <strong>
                                               Level 0
                                            </strong>
                                            <small class="info-fade">
                                              [ SELF ]
                                            </small>
                                     
                                </td>
                                <td class="right-align-text" style="text-align:right; padding-right:75px;">
                                    <asp:Label ID="lbllevelmem10" runat="server">0</asp:Label>
                                </td>
                                <td  class="right-align-text" style="text-align:right; padding-right:75px;">
                                    <asp:Label ID="lblRate10" runat="server"  ></asp:Label>
                                </td>
                                <td  class="right-align-text" style="text-align:right; padding-right:75px;">
                                    <asp:HyperLink ID="lblAmount10" style="text-decoration:underline" runat="server">0</asp:HyperLink>
                                </td>
                            </tr>

                            <tr>
                                <td>
                                 <strong>
                                               Level 1
                                            </strong>
                                            <small class="info-fade">
                                              [ DIRECT ]
                                            </small>
                                     
                                </td>
                                <td class="right-align-text" style="text-align:right; padding-right:75px;">
                                    <asp:Label ID="lbllevelmem11" runat="server">0</asp:Label>
                                </td>
                                <td  class="right-align-text" style="text-align:right; padding-right:75px;">
                                    <asp:Label ID="lblRate11" runat="server"  ></asp:Label>
                                </td>
                                <td  class="right-align-text" style="text-align:right; padding-right:75px;">
                                    <asp:HyperLink ID="lblAmount11" style="text-decoration:underline" runat="server">0</asp:HyperLink>
                                </td>
                            </tr>
                            <tr>
                                <td><strong>
                                   Level 2
                                            </strong>
                                            <small class="info-fade">
                                              [ INDIRECT ]
                                            </small>
                             
                                </td>
                                <td class="right-align-text" style="text-align:right; padding-right:75px;">
                                    <asp:Label ID="lbllevelmem12" runat="server">0</asp:Label>
                                </td>
                                <td  class="right-align-text"  style="text-align:right; padding-right:75px;">
                                    <asp:Label ID="lblRate12" runat="server"></asp:Label>
                                </td>
                                <td  class="right-align-text" style="text-align:right; padding-right:75px;">
                                    <asp:HyperLink ID="lblAmount12" style="text-decoration:underline" runat="server">0</asp:HyperLink>
                                </td>
                            </tr>
                            <tr >
                                <td ><strong>
                                     Level 3
                                            </strong>
                                            <small class="info-fade">
                                              [ INDIRECT ]
                                            </small>
                                </td>
                                <td class="right-align-text" style="text-align:right; padding-right:75px;">
                                    <asp:Label ID="lbllevelmem13" runat="server">0</asp:Label>
                                </td>
                                <td  class="right-align-text" style="text-align:right; padding-right:75px;">
                                    <asp:Label ID="lblRate13" runat="server"></asp:Label>
                                </td>
                                <td  class="right-align-text" style="text-align:right; padding-right:75px;">
                                    <asp:HyperLink ID="lblAmount13" style="text-decoration:underline" runat="server">0</asp:HyperLink>
                                </td>
                            </tr>
                            <tr >
                                <td ><strong>
                                      Level 4
                                            </strong>
                                            <small class="info-fade">
                                              [ INDIRECT ]
                                            </small>
                                </td>
                                <td class="right-align-text" style="text-align:right; padding-right:75px;">
                                    <asp:Label ID="lbllevelmem14" runat="server">0</asp:Label>
                                </td>
                                <td  class="right-align-text"  style="text-align:right; padding-right:75px;">
                                    <asp:Label ID="lblRate14" runat="server"></asp:Label>
                                </td>
                                <td  class="right-align-text" style="text-align:right; padding-right:75px;">
                                    <asp:HyperLink ID="lblAmount14" style="text-decoration:underline" runat="server">0</asp:HyperLink>
                                </td>
                            </tr>
                            <tr>
                                <td><strong>
                                       Level 5
                                            </strong>
                                            <small class="info-fade">
                                              [ INDIRECT ]
                                            </small>
                                </td>
                                <td class="right-align-text" style="text-align:right; padding-right:75px;">
                                    <asp:Label ID="lbllevelmem15" runat="server">0</asp:Label>
                                </td>
                                <td  class="right-align-text" style="text-align:right; padding-right:75px;">
                                    <asp:Label ID="lblRate15" runat="server"></asp:Label>
                                </td>
                                <td  class="right-align-text" style="text-align:right; padding-right:75px;">
                                    <asp:HyperLink ID="lblAmount15" style="text-decoration:underline" runat="server">0</asp:HyperLink>
                                </td>
                              
                              </tr>
                            <tr>
                                <td><strong>
                                       Level 6
                                            </strong>
                                            <small class="info-fade">
                                              [ INDIRECT ]
                                            </small>
                                </td>
                                <td class="right-align-text" style="text-align:right; padding-right:75px;">
                                    <asp:Label ID="lbllevelmem16" runat="server">0</asp:Label>
                                </td>
                                <td  class="right-align-text" style="text-align:right; padding-right:75px;">
                                    <asp:Label ID="lblRate16" runat="server"></asp:Label>
                                </td>
                                <td  class="right-align-text" style="text-align:right; padding-right:75px;">
                                    <asp:HyperLink ID="lblAmount16" style="text-decoration:underline" runat="server">0</asp:HyperLink>
                                </td>                              
                              </tr>
                            <tr>
                                <td><strong>Level 7</strong> <small class="info-fade">[ INDIRECT ]</small>
                                </td>
                                <td class="right-align-text" style="text-align:right; padding-right:75px;">
                                    <asp:Label ID="lbllevelmem17" runat="server">0.00</asp:Label>
                                </td>
                                <td  class="right-align-text" style="text-align:right; padding-right:75px;">
                                    <asp:Label ID="lblRate17" runat="server"></asp:Label>
                                </td>
                                <td  class="right-align-text" style="text-align:right; padding-right:75px;">
                                    <asp:HyperLink ID="lblAmount17" style="text-decoration:underline" runat="server">0.00</asp:HyperLink>
                                </td>                              
                              </tr>                               
							  
							  <tr>
                                <td><strong>Level 8</strong> <small class="info-fade">[ INDIRECT ]</small></td>
                                <td class="right-align-text" style="text-align:right; padding-right:75px;">
                                    <asp:Label ID="lbllevelmem18" runat="server">0.00</asp:Label>
                                </td>
                                <td  class="right-align-text" style="text-align:right; padding-right:75px;">
                                    <asp:Label ID="lblRate18" runat="server"></asp:Label>
                                </td>
                                <td  class="right-align-text" style="text-align:right; padding-right:75px;">
                                    <asp:HyperLink ID="lblAmount18" style="text-decoration:underline" runat="server">0.00</asp:HyperLink>
                                </td>                              
                              </tr>                               
							  
							  <tr  style="display:none;">
                                <td><strong>Level 9</strong> <small class="info-fade">[ INDIRECT ]</small>
                                </td>
                                <td class="right-align-text" style="text-align:right; padding-right:75px;">
                                    <asp:Label ID="lbllevelmem19" runat="server">0.00</asp:Label>
                                </td>
                                <td  class="right-align-text" style="text-align:right; padding-right:75px;">
                                    <asp:Label ID="lblRate19" runat="server"></asp:Label>
                                </td>
                                <td  class="right-align-text" style="text-align:right; padding-right:75px;">
                                    <asp:HyperLink ID="lblAmount19" style="text-decoration:underline" runat="server">0.00</asp:HyperLink>
                                </td>                              
                              </tr>                               
							  
							  <tr style="display:none;">
                                <td><strong>Level 10</strong> <small class="info-fade">[ INDIRECT ]</small>
                                </td>
                                <td class="right-align-text" style="text-align:right; padding-right:75px;">
                                    <asp:Label ID="lbllevelmem110" runat="server">0</asp:Label>
                                </td>
                                <td  class="right-align-text" style="text-align:right; padding-right:75px;">
                                    <asp:Label ID="lblRate110" runat="server"></asp:Label>
                                </td>
                                <td  class="right-align-text" style="text-align:right; padding-right:75px;">
                                    <asp:HyperLink ID="lblAmount110" style="text-decoration:underline" runat="server">0.00</asp:HyperLink>
                                </td>                              
                              </tr>                               
							  
                              </tbody>
                            <tfoot>
                            <tr class="" >
                                <td>
                                   
                                </td>
                                <td colspan="2" style="text-align:right; padding-left:200px;" ><strong>Total Amount </strong></td>
                                <td style="text-align:right; padding-right:75px;">
                                  <strong>  <%= Session["A_CurrencySymbol"]%> &nbsp;  <asp:Label ID="lbltotal10" runat="server"></asp:Label> &nbsp;   <%= Session["A_CurrencyCode"]%>  </strong>
                                </td>
                            </tr>
                            </tfoot>
                        </table>
                        </div>
                  </div>
                  
               </div>
            </div>
            <!-- END PAGE CONTENT-->         
         </div>
      
       <script src="../js/scripts.js"></script>
      
</asp:Content>
