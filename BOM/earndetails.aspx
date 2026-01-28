<%@ Page Language="C#" MasterPageFile="~/BOM/newMaster.master" AutoEventWireup="true" CodeFile="earndetails.aspx.cs" Inherits="earndetails" Title="Untitled Page" %>
    
<asp:Content ID="Content2" ContentPlaceHolderID="head" runat="Server"> 
 
<script>
    //_______________________________________________ Print _________________________________________


    function callPrint() {
        w = window.open("printwelcome.htm?name=Level Details", "", "location=0,status=1,scrollbars=1,width=1000,height=650");
        w.moveTo(0, 0);
    }
 
</script>
</asp:Content>
 

<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">
  <div class="app-content content">
  <div class="content-wrapper">
    <div class="content-header row">
      <div class="content-header-left col-md-6 col-12 mb-2 breadcrumb-new">
       <h3 class="content-header-title mb-0 d-inline-block">Level Details</h3>
        <div class="row breadcrumbs-top d-inline-block">
          <div class="breadcrumb-wrapper col-12">
            <ol class="breadcrumb">
              <li class="breadcrumb-item"><a href="#">My Network</a> </li>
              <li class="breadcrumb-item active">Level Details</li>
            </ol>
          </div>
        </div>
      </div>
    </div>
    
     <div class="content-header row"> </div>
    <div class="content-body"><!-- eCommerce statistic --> 
      <!-- Basic Horizontal Timeline -->
      <div class="row match-height">



          <div class="col-xl-12 col-lg-12 hidden">
          <div class="card">

               <div class="card-header">
                  <h4 class="card-title">Select Payout</h4>
                  <a class="heading-elements-toggle"><i class="la la-ellipsis-v font-medium-3"></i></a>
                  <div class="heading-elements">
                    <ul class="list-inline mb-0">
                      <li><a data-action="collapse"><i class="ft-minus"></i></a></li>
                      <li><a data-action="reload"><i class="ft-rotate-cw"></i></a></li>
                      <li><a data-action="expand"><i class="ft-maximize"></i></a></li>
                      <li><a data-action="close"><i class="ft-x"></i></a></li>
                    </ul>
                  </div>
                </div>


               <div class="card-content collpase show">
                 <div class="card-body card-bodyother">
                      <div class="widget">
                        
                                <div class="widget-body">
                                    <div class="col-md-6" style="margin-left:30px">
                                        <strong>Select Payout: </strong>
                                        <asp:DropDownList ID="ddlPay" runat="server" CssClass="form-control" AutoPostBack="True" OnSelectedIndexChanged="ddlPay_SelectedIndexChanged">
                                            <asp:ListItem Text="--Select Payout--" Value="0"></asp:ListItem>
                                            <asp:ListItem Text="--Current Payout--" Value="1"></asp:ListItem>
                                        </asp:DropDownList>
                                    </div>
                               </div>
                          </div>
                 </div>
               </div>
          </div>
          </div>


          
          <div class="col-xl-12 col-lg-12">
          <div class="card">

           <div class="card-header">
              <h4 class="card-title">Level Details</h4>
              <a class="heading-elements-toggle"><i class="la la-ellipsis-v font-medium-3"></i></a>
              <div class="heading-elements">
                <ul class="list-inline mb-0">
                  <li><a data-action="collapse"><i class="ft-minus"></i></a></li>
                  <li><a data-action="reload"><i class="ft-rotate-cw"></i></a></li>
                  <li><a data-action="expand"><i class="ft-maximize"></i></a></li>
                  <li><a data-action="close"><i class="ft-x"></i></a></li>
                </ul>
              </div>
            </div>


            <div class="card-content collpase show">
              <div class="card-body card-bodyother">

                  <div class="widget">
                        
                            <div class="widget-body" id="printT"  >
                        <table class="table table-striped table-bordered table-advance table-hover">
                        <thead>
                            <tr>
                               <th>
                               <i class=" icon-sitemap"></i>
                                   Level
                                </th>
                                <th  class="right-align-text"  style="text-align:right; padding-right:75px;">
                                    <i class="  icon-money"></i>
                                 Total BV
                                </th>
                                <th  class="right-align-text"  style="text-align:right; padding-right:75px;">
                                    <i class="icon-plus-sign"></i>
                                   Rate (%)
                                </th>

                                <th class="left-align-text"  style="text-align:right; padding-right:75px;">
                                    <i class="  icon-money"></i>
                                   Total Incentive (<%= Session["CurrencySymbol"]%>)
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
                            <tr>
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
                            <tr>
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
							  
							  <tr style="display:none;">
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
							  
							  <tr style="display:none">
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
                              <td></td>
                              <td colspan="2" style="text-align:right; padding-left:200px;"><strong>Total Amount </strong></td>
                              <td style="text-align:right; padding-right:75px;">
                              <strong>  <asp:Label ID="lbltotal10" runat="server"></asp:Label> &nbsp; <%= Session["CurrencyCode"]%></strong>
                              </td>
                            </tr>
                            </tfoot>
                        </table>
                        </div>
                  </div>
                  
               </div>
            </div>

              </div>
              </div>
            <!-- END PAGE CONTENT-->         
         </div>
         <!-- END PAGE CONTAINER-->
      </div>
      </div>
      </div>
      <!-- END PAGE -->  
              <script src="../js/scripts.js"></script>
<script type="text/javascript">

    $(window).load(function () {
        $('.is-shown12').addClass('active');
        $('.nav-item').removeClass('active');
    });

</script>
            
</asp:Content>
