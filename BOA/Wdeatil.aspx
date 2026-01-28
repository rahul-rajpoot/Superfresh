<%@ Page Title="" Language="C#" MasterPageFile="~/BOA/AdminMaster.master" AutoEventWireup="true" CodeFile="Wdeatil.aspx.cs" Inherits="BOA_Wdeatil" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server">
 <link rel="stylesheet" type="text/css" href="../assets/gritter/css/jquery.gritter.css" />
    <link rel="stylesheet" type="text/css" href="../assets/uniform/css/uniform.default.css" />
    <link rel="stylesheet" type="text/css" href="../assets/chosen-bootstrap/chosen/chosen.css" />
    <link rel="stylesheet" type="text/css" href="../assets/bootstrap-daterangepicker/daterangepicker.css" />
    <link rel="stylesheet" href="../assets/data-tables/DT_bootstrap.css" />


</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">
 <div class="main-content">
        <div class="breadcrumbs">
            <ul>
                <li><a href="Default.aspx" title="">Home</a></li>
                <li><a href="#/" title="">Financial Manager</a></li>
                <li><a href="#/" title="">Pending Payouts</a></li>
            </ul>
        </div>
        <div class="heading-sec">
            <div class="row">
                <div class="col-md-4 column">
                    <div class="heading-profile">
                        <h2>Approve / Reject Requested Payout</h2>
                        <span>Manage your payouts requested by users</span>
                    </div>
                </div>
                <div class="col-md-8 column hidden">
                    <div class="top-bar-chart">
                        <div class="quick-report">
                            <div class="quick-report-infos">
                                <p>Total Business</p>
                                <h3>$21,561.21</h3>
                            </div>
                            <span class="bar2">5,7,4,6,9,10,13,6,5,4,7,6,5,3</span>
                        </div>
                        <div class="quick-report">
                            <div class="quick-report-infos">
                                <p>Amount Distributed</p>
                                <h3>17,561</h3>
                            </div>
                            <span class="bar">2,3,7,4,6,9,5,4,3,4,6,4,2</span>
                        </div>
                    </div>
                    <!-- Top Bar Chart -->
                </div>
            </div>
        </div>
        <!-- Top Bar Chart -->

        <!-- Panel Content -->

        <div class="panel-content ng-scope">
            <div id="main-content">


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
                                                     <tr>
                                                         <td class="span2">Bank Name:</td>
                                                         <td ><asp:Label ID="lblbankName" runat="server"></asp:Label></td>
                                                         <td class="span2">Account No:</td>
                                                         <td ><asp:Label ID="lblAccountNo" runat="server"></asp:Label></td>
                                                     </tr>
                                                     <tr>
                                                         <td class="span2">Bank Code :</td>
                                                         <td ><asp:Label ID="lblIFSC" runat="server"></asp:Label></td>
                                                         <td class="span2">IP Address:</td>
                                                         <td ><asp:Label ID="lblIP" runat="server"></asp:Label></td>
                                                     </tr>
                                                          <tr>
                                                         <td class="span2">Request Amount:</td>
                                                         <td >
                                                             <asp:Label ID="lblWA" runat="server" CssClass="badge green-skin"></asp:Label>
                                                             <asp:Label ID="lblBt" Visible="false" runat="server" CssClass="badge pink-skin"></asp:Label> 
                                                         </td>
                                                         <td class="span2">Status:</td>
                                                         <td ><asp:Label ID="lblStatus" CssClass="badge red-skin" runat="server"></asp:Label></td>
                                                     </tr>
                                                     <tr style="display:none;">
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
                                                         <td colspan="4">
                                                             
                                                         </td>
                                                     </tr>

                                                 </table>
                                                 <div class="widget-body">
                                                     <div class="col-sm-2">
                                                        <div class="control-group">
                                                            Transaction No
                                                        </div>
                                                         </div>
                                                    <div class="col-sm-10">
                                                        <div class="control-group">

                                                      <asp:TextBox ID="txtTXN" runat="server" CssClass="form-control"></asp:TextBox>
                                                        </div>
                                                    </div>
                                                </div>
                                                <div class="widget-body">
                                                    <div class="col-sm-12">
                                                        <div class="control-group">
                                                            <div class="controls">
                                                                <button id="btSubmit" runat="server" class="btn btn-info" onserverclick="btSubmit_ServerClick" >Confirm</button>

                                                                <button id="btReject" runat="server" class="btn btn-danger" onserverclick="btReject_Click">Reject</button>
                                                             </div>
                                                         </div>
                                                    </div>
                                                </div>
                                                 <br />
                                                <div class="widget-body" style="margin-top:20px">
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
                

                <div class="row" style="display:none;">
                <div class="col-md-12">
                    <div class="panel panel-default">
                        <div class="panel-heading">
                            <i class="fa fa-list-ol"></i>Withdrawal list
                            <div class="panel-action">
                                <a href="javascript:void(0)" data-perform="panel-collapse"><i class="ti-minus"></i></a>

                            </div>
                        </div>
                        <div class="panel-wrapper collapse in">
                            <div class="panel-body" id="printT" style="overflow-x: scroll">
                                <div id="progressdiv" class="col-sm-6" style="text-align: center">
                                </div>

                                <table class="table table-bordered table-hover" id="example">
                                    <thead>
                                        <tr style="background-color: #F0F0F0">
                                            <th style="width: 5px;">#
                                            </th>
                                            <th style="width: 15px;">TX No.
                                            </th>
                                            <th style="width: 15px;">User Id
                                            </th>
                                            <th style="width: 15px;">Name
                                            </th>
                                            <th style="width: 15px;">Date
                                            </th>
                                            <th style="width: 20px;">Amount
                                            </th>
                                            <th style="width: 20px;">Admin fee
                                            </th>
                                            <th style="width: 20px;">State
                                            </th>


                                        </tr>
                                    </thead>
                                    <tbody id="RepMsg">
                                    </tbody>
                                </table>
                            </div>
                        </div>
                    </div>
                </div>
            </div>


        </div>
    </div>
     </div>
<asp:HiddenField ID="hf1" runat="server" />
</asp:Content>

