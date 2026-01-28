<%@ Page Title="" Language="C#" MasterPageFile="~/BOA/adminDynamic.master" AutoEventWireup="true"
    CodeFile="DownlinePurchaseDetails.aspx.cs" Inherits="BOA_DownlinePurchaseDetails" %>

<%@ Register Src="~/BOA/UserControl/DistributorDetails.ascx" TagPrefix="UserControl"
    TagName="Distributor" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server">
    <link rel="stylesheet" type="text/css" href="assets/gritter/css/jquery.gritter.css" />
    <link rel="stylesheet" type="text/css" href="assets/uniform/css/uniform.default.css" />
    <link rel="stylesheet" type="text/css" href="assets/chosen-bootstrap/chosen/chosen.css" />
    <link rel="stylesheet" href="assets/data-tables/DT_bootstrap.css" />
    <script>
        jQuery(document).ready(function () {
            $('#example').dataTable().fnDestroy();
            $('#example').dataTable();
        });

        //_______________________Bind Payout Dropdown____________________

        //_______________________________________________ Print _________________________________________


        function callPrint() {
            w = window.open("printwelcome.htm?name=Downline List", "", "location=0,status=1,scrollbars=1,width=1000,height=650");
            w.moveTo(0, 0);
        }
 
    </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">
    <div id="main-content">
        <!-- BEGIN PAGE CONTAINER-->
        <div class="container-fluid">
            <!-- BEGIN PAGE HEADER-->
            <div class="row-fluid">
                <div class="span12">
                    <h3 class="page-title">
                        Team Business List <small>View Team Business list</small>
                    </h3>
                    <ul class="breadcrumb">
                        <li><a href="Default.aspx"><i class="icon-home"></i></a><span class="divider">&nbsp;</span>
                        </li>
                        <li><a href="#">Member View</a><span class="divider">&nbsp;</span> </li>
                        <li><a href="DownLineList.aspx">Team Business</a><span class="divider-last">&nbsp;</span></li>
                        <li class="pull-right search-wrap">
                            <form class="hidden-phone" action="MemberSearch.aspx" method="get">
                            <div class="search-input-area">
                                <input id="Quick_member_Serch" class="search-query" type="text" placeholder="Quick Member Search">
                                <i class="icon-search" id="btn_QuickMemberSearch"></i>
                            </div>
                            </form>
                        </li>
                    </ul>
                    <!-- END PAGE TITLE & BREADCRUMB-->
                </div>
            </div>
            <div id="forge-errorDiv">
            </div>
            <div id="errorDiv" runat="server" style="display: none" class="alert alert-error">
                <button data-dismiss="alert" class="close">
                    ×</button>
                <asp:Label ID="lblErrorText" runat="server" EnableViewState="false"></asp:Label>
            </div>
            <UserControl:Distributor ID="Distributor1" runat="server" />
            <div class="row-fluid">
                <div class="span12">
                    <div class="widget">
                        <div class="widget-title">
                            <h4>
                                <i class="icon-edit"></i>Payout Report</h4>
                            <span class="tools"><a href="javascript:;" id="A1" class="icon-chevron-down"></a>
                            </span>
                        </div>
                        <div class="widget-body" id="ManageProductBox">
                            <div class="widget-body " style="height:20px">
                                <div class="span8">
                                    <div id="div2" class="control-group">
                                        <label class="control-label span2">
                                            Payout No.</label>
                                        <div class="controls input-icon span8">
                                            <asp:DropDownList ID="ddlPayoutNo" class="span12" runat="server">
                                            </asp:DropDownList>
                                            &nbsp;
                                        </div>
                                    </div>
                                </div>
                                
                                
                                <div class="span2">
                                    <div id="div_border_bcode" class="control-group">
                                        <asp:Button class="btn btn-success" Text="Submit" runat="server" ID="Button2" TabIndex="1"
                                            OnClick="Button2_Click" />
                                    </div>
                                </div>
                                <div class="span12 center" align="center">
                                </div>
                                <p align="center" id="progressbar">
                                </p>
                                <br clear="all" />
                            </div>
                        </div>
                    </div>
                </div>
                <!-- END Enter Evoucher -->
              
                <div id="error_Div2" runat="server">
                </div>
                <div id="error_bal">
                </div>
            </div>
               <div class="row-fluid">
                <div class="span12"  >
                    <div class="widget" style="height:80px;" >
                        <div class="widget-title">
                            <h4>
                                <i class="icon-edit"></i>Total</h4>
                            <span class="tools"><a href="javascript:;" id="A2" class="icon-chevron-down"></a>
                            </span>
                        </div>
                            <div class="widget-body form-horizontal">
                                <div class="span4">
                                    <div class="control-group">
                                        <div class="controls input-icon span3">
                                        <asp:Label ID="Label3" runat="server" Text=" Payout No:"></asp:Label>
                                           
                                         </div>
                                        <div class="controls input-icon span7">
                                            <asp:Label ID="lblbv" runat="server" Text="0.00"></asp:Label>
                                            <span id="span_bv" class="input-warning "><i id="I_bv"></i></span>
                                        </div>
                                    </div>
                                </div>
                              <div class="span4">
                                     <div class="control-group">
                                         <div class="controls input-icon span5">
                                       <asp:label ID="x" runat="server" Text="Total Amount"></asp:label>
                                       </div>
                                        <div class="controls input-icon span5">
                                            <asp:label ID="lbltotalamount" runat="server" Text="0.00"></asp:label>
                                            <span id="span_id_fname" class="input-warning "><i id="progressicon_text"></i></span>
                                        </div>
                                    </div>
                                    </div>
                              
                               
                                     <div class="span4">
                                    <div class="control-group">
                                        <div class="controls input-icon span3">
                                        <asp:Label ID="Label2" runat="server" Text="Total PV"></asp:Label>
                                           </div>
                                        <div class="controls input-icon span5">
                                          <asp:label ID="lblpv" runat="server" Text="0.00"></asp:label>
                                            <span id="span_pv" class="input-warning "><i id="I_pv"></i></span>
                                        </div>
                                    </div>
                                </div>
                                 </div>
                                 </div>
                        </div>
                    </div>
                <!-- END Enter Evoucher -->
            <div class="row-fluid">
                <div class="span12">
                    <div class="widget">
                        <div class="widget-title">
                            <h4>
                                <i class="icon-group"></i>
                                <asp:Label ID="Label1" runat="server"></asp:Label></h4>
                            <span class="tools"><a href="javascript:;" class="icon-download-alt element" data-original-title="Download" data-toggle="tooltip" data-placement="top"></a><a href="javascript:;" class="icon-print element" data-original-title="Print" onclick=" callPrint();" data-toggle="tooltip" data-placement="top"></a><a href="javascript:;" class="icon-chevron-down"></a>
                                <!--<a href="javascript:;" class="icon-remove"></a>-->
                            </span>
                        </div>
                        <div id="printT" class="widget-body">
                            <asp:Repeater ID="repeater1" runat="server" OnItemDataBound="repeater1_ItemDataBound" EnableViewState="false" OnItemCommand="repeater1_ItemCommand">
                                <HeaderTemplate>
                                    <table class="table table-bordered table-hover dataTable" id="example">
                                        <thead>
                                            <tr>
                                                <th>
                                                    <i class="icon-list-ol"></i>
                                                </th>
                                                <th>
                                                    User name
                                                </th>
                                                <th class="hidden-phone">
                                                    Name
                                                </th>
                                                <th>
                                                    INV. NO.
                                                </th>
                                                <th>
                                                    INV. Date
                                                </th>
                                                <th>
                                                    Total Amount
                                                </th>
                                                <th>
                                                    Discount
                                                </th>
                                               
                                                <th>
                                                    PV
                                                </th>
                                            </tr>
                                        </thead>
                                </HeaderTemplate>
                                <ItemTemplate>
                                    <tr class="<%= Utility.RepeaterCurrentRowCssClass %> input_noborder">
                                        <td>
                                            <%# Container.ItemIndex+1 %>
                                        </td>
                                        <td>
                                            <%#Eval("loginid") %>
                                        </td>
                                        <td class="hidden-phone">
                                            <%#Eval("fname") %>
                                            <asp:Label ID="loginid" runat="server" Visible="false" Text='<%# bind("loginid") %>'></asp:Label>
                                        </td>
                                        <td class="hidden-phone">
                                            <%#Eval("invno")%>
                                        </td>
                                        <td class="hidden-phone">
                                            <asp:Label ID="lblINVDate" runat="server" Text='<%# Eval("invdate") %>'></asp:Label>
                                        </td>
                                        <td class="hidden-phone">
                                            <asp:Label ID="lblTOTALAMOUNT" runat="server" Text='<%# Eval("totalamount","{0:f}") %>'></asp:Label>
                                        </td>
                                        <td class="hidden-phone">
                                            <asp:Label ID="lblCompanyDiscount" runat="server" Text='<%# Eval("companydiscount","{0:f}") %>'></asp:Label>
                                        </td>
                                         
                                        <td class="hidden-phone">
                                            <asp:Label ID="lblIP" runat="server" Text='<%# Eval("IP","{0:f}") %>'></asp:Label>
                                        </td>
                                    </tr>
                                </ItemTemplate>
                                <FooterTemplate>
                                    </tbody> </table>
                                </FooterTemplate>
                            </asp:Repeater>
                        </div>
                    </div>
                </div>
            </div>
                
            </div>
          
        </div>
    
    <!-- BEGIN JAVASCRIPTS -->
    <!-- Load javascripts at bottom, this will reduce page load time -->
    <!-- ie8 fixes -->
    <!--[if lt IE 9]>
   <script src="js/excanvas.js"></script>
   <script src="js/respond.js"></script>
   <![endif]-->
    <script type="text/javascript" src="../assets/chosen-bootstrap/chosen/chosen.jquery.min.js"></script>
    <script type="text/javascript" src="../assets/uniform/jquery.uniform.min.js"></script>
    <script type="text/javascript" src="../assets/data-tables/jquery.dataTables.js"></script>
    <script type="text/javascript" src="../assets/data-tables/DT_bootstrap.js"></script>
    <script src="../js/scripts.js"></script>
    <!-- END JAVASCRIPTS -->
     
     
</asp:Content>
