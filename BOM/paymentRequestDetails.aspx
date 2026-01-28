<%@ Page Title="" Language="C#" MasterPageFile="~/BOM/newMaster.master" AutoEventWireup="true" CodeFile="paymentRequestDetails.aspx.cs" Inherits="BOM_paymentRequestDetails" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server">
 <link rel="stylesheet" type="text/css" href="../assets/gritter/css/jquery.gritter.css" />
    <link rel="stylesheet" type="text/css" href="../assets/uniform/css/uniform.default.css" />
    <link rel="stylesheet" type="text/css" href="../assets/chosen-bootstrap/chosen/chosen.css" />
    <link rel="stylesheet" type="text/css" href="../assets/bootstrap-daterangepicker/daterangepicker.css" />
    <link rel="stylesheet" href="../assets/data-tables/DT_bootstrap.css" />


</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">
 <div class="app-content content">
    <div class="content-wrapper">
        <div class="content-header row">
          <div class="content-header-left col-md-6 col-12 mb-2 breadcrumb-new">
           <h3 class="content-header-title mb-0 d-inline-block">Payout Details </h3>
            <div class="row breadcrumbs-top d-inline-block">
              <div class="breadcrumb-wrapper col-12">
                <ol class="breadcrumb">
                  <li class="breadcrumb-item"><a href="#"> Financial Report </a> </li>
                  <li class="breadcrumb-item active">Payout Received </li>
                </ol>
              </div>
            </div>
          </div>
        </div>
       <div class="content-header row"> </div>
        <div class="content-body"><!-- eCommerce statistic --> 
            <div class="row match-height">
                <div class="col-xl-12 col-lg-12">
                    <div class="card">
                        <div class="card-header">
              <h4 class="card-title">Payout Request Details</h4>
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


                                <div class="row">
                    <div class="col-md-12">
                        <div class="inbox-sec">
                            <div class="row">
                                <div class="col-sm-12">
                                    <div class="inbox-lists">
                                         <div class="inbox-action mainheading">
                                            <h4><i class="icon-money"></i>Payout Request Details</h4>
                                            <span class="tools">
                                                <a href="javascript:;" class="icon-chevron-up"></a>
                                            </span>
                                        </div>

                                         <div class="mesages-lists">
                                             <div id="searchDir" class="stepsForm sf-theme-red">
                                                 <table class="table profile-detail table-condensed table-hover">
                                                     <tr>
                                                         <td class="span2">
                                                             User ID:
                                                         </td>
                                                         <td>
                                                                <asp:Label ID="lblUserName" CssClass="span8" runat="server"></asp:Label>
                                                         </td>
                                                         <td class="span2">
                                                             Name:

                                                         </td>
                                                         <td>
                                                             <asp:Label ID="lblName" runat="server"></asp:Label>
                                                         </td>
                                                     </tr>
                                                     <tr >
                                                         <td class="span2">Bank Name:</td>
                                                         <td ><asp:Label ID="lblbankName" runat="server"></asp:Label></td>
                                                         <td class="span2">Account No:</td>
                                                         <td ><asp:Label ID="lblAccountNo" runat="server"></asp:Label></td>
                                                     </tr>
                                                          <tr>
                                                         <td class="span2">IFSC:</td>
                                                         <td ><asp:Label ID="lblIFSC" runat="server"></asp:Label></td>
                                                         <td class="span2">IP Address:</td>
                                                         <td ><asp:Label ID="lblIP" runat="server"></asp:Label></td>
                                                     </tr>
                                                          <tr>
                                                         <td class="span2">Request Amount:</td>
                                                         <td ><asp:Label ID="lblWA" runat="server" CssClass="badge green-skin"></asp:Label>
                                                                <asp:Label ID="lblBt" Visible="false" runat="server" CssClass="badge pink-skin"></asp:Label> 
														 </td>
                                                         <td class="span2">Status:</td>
                                                         <td ><asp:Label ID="lblStatus" runat="server"></asp:Label></td>
                                                     </tr>
                                                     <tr style="display:none">
                                                         <td class="span2">Withholding Tax:</td>
                                                         <td ><asp:Label ID="lblWTax" runat="server" CssClass="badge sky-skin"></asp:Label> </td>
                                                         <td class="span2">System Fee:</td>
                                                         <td ><asp:Label ID="lblSTax" runat="server"  CssClass="badge sky-skin"></asp:Label></td>
                                                     </tr>

                                                     <tr>
                                                         <td class="span2">Request Date:</td>
                                                         <td ><asp:Label ID="lblTRDate" runat="server"></asp:Label></td>
                                                         <td class="span2">Approved Date:</td>
                                                         <td ><asp:Label ID="lblApprovedDate" runat="server"></asp:Label></td>
                                                     </tr>
<tr>
                                                         <td class="span2">Transaction No:</td>
                                                         <td colspan="3"><asp:HyperLink ID="hpL" Target="_blank" runat="server"></asp:HyperLink></td>
                                                    
                                                     </tr>
                                                    <tr>
                                                         <td colspan="4">
                                                             
                                                         </td>
                                                     </tr>

                                                 </table>
                                                

                                                <div class="widget-body">
                                            <div class="span12">
                                                <div class="control-group">
                                                    <div id="errorT" runat="server"></div>
                                                </div>
                                            </div>


                                        </div>
                                            </div>
                                            <div class="clearfix"></div>

                                        </div>
                                    </div>
                                </div>
                            </div>
                         </div>
                    </div>
                </div>
                


                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
 </div>   
</asp:Content>

<asp:Content ID="Content3" ContentPlaceHolderID="ContentPlaceHolder2" Runat="Server">
</asp:Content>

