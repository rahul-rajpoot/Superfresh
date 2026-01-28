<%@ Page Title="" Language="C#" MasterPageFile="~/BOA/adminDynamic.master" AutoEventWireup="true" CodeFile="ConfirmPayment.aspx.cs" Inherits="BOA_ConfirmPayment" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
    <link rel="stylesheet" type="text/css" href="../assets/gritter/css/jquery.gritter.css" />
    <link rel="stylesheet" type="text/css" href="../assets/uniform/css/uniform.default.css" />
    <link rel="stylesheet" type="text/css" href="../assets/chosen-bootstrap/chosen/chosen.css" />
    <link rel="stylesheet" type="text/css" href="../assets/bootstrap-daterangepicker/daterangepicker.css" />
    <link rel="stylesheet" href="../assets/data-tables/DT_bootstrap.css" />
    <!--- PAGE SPECIFIC SCRIPTS ENDS -->

    <style>
        .DisplayNone
        {
            display: none;
        }
     
 
    </style>
    <script>
        var CurrencyCode = '<%= Session["A_CurrencyCode"] %>';
        var CurrencyRate = '<%= Session["A_CurrencyRate"] %>';
        var CurrencySymbol = '<%= Session["A_CurrencySymbol"] %>';
    </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
 <div id="main-content">
        <!-- BEGIN PAGE CONTAINER-->
        <div class="container-fluid">
            <!-- BEGIN PAGE HEADER-->
            <div class="row-fluid">
                <div class="span12">
                    <!-- BEGIN THEME CUSTOMIZER
                   <div id="theme-change" class="hidden-phone">
                       <i class="icon-cogs"></i>
                        <span class="settings">
                            <span class="text">Theme:</span>
                            <span class="colors">
                                <span class="color-default" data-style="default"></span>
                                <span class="color-gray" data-style="gray"></span>
                                <span class="color-purple" data-style="purple"></span>
                                <span class="color-navy-blue" data-style="navy-blue"></span>
                            </span>
                        </span>
                   </div>-->
                    <!-- END THEME CUSTOMIZER-->
                    <h3 class="page-title">
                        Confirm Payment <small>confirm payment</small>
                    </h3>
                    <ul class="breadcrumb">
                      
                          <li><a href="Default.aspx"><i class="icon-home"></i></a><span class="divider">&nbsp;</span><a href="#">Order Report</a><span class="divider">&nbsp;</span><a href="ProductOrder.aspx">Order List</a><span class="divider-last">&nbsp;</span></li>
                           <li class="pull-right search-wrap">
                                <form class="hidden-phone" action="MemberSearch.aspx" method="get">
                                	<div class="search-input-area">
                                        <input  id="Quick_member_Serch" class="search-query" type="text" placeholder="Quick Member Search">
                                        <i class="icon-search"  id="btn_QuickMemberSearch" ></i>
                                    </div>
                                </form>
                            </li>
                    </ul>
                </div>
            </div>
            <!-- END PAGE HEADER-->
            <!-- BEGIN PAGE CONTENT-->
              <div class="alert alert-success" runat="server" id="successDiv" visible="false">
                       
                    </div>

                        <div class="alert alert-error" runat="server" id="errorDiv" visible="false">
                     
                    </div>


            <!-- BEGIN FORM-->
            <%-- <input type="text" id="Text4" class="span8" onkeyup="return GetName();" runat="server" />--%>
            <div class="form-horizontal">
                <!-- EVOUCHER DETAILS -->
                <div class="row-fluid">
                    <div class="span12" id="BankDetailsDiv" runat="server">
                        <div class="widget">
                            <div class="widget-title">
                                <h4>
                                    <i class="icon-money"></i>Bank Details</h4>
                                <span class="tools"><a href="javascript:;" class="icon-chevron-down"></a></span>
                            </div>
                            <div id="errorDiv">
                            </div>
                            <div class="widget-body">
                           
                               <div class="span6">
                                    <div class="control-group">
                                        <label class="control-label">
                                             Payment Mode
                                        </label>
                                        <div class="controls">
                                      
                                              <asp:DropDownList ID="ddlpaymentmode" runat="server">
                                              <asp:ListItem>select</asp:ListItem>
                                              </asp:DropDownList> 
                                            
                                        </div>
                                    </div>
                                </div>
                                 <div class="span6">
                                    <div class="control-group">
                                        <label class="control-label">
                                         Payment Date</label>
                                        <div class="controls input-icon">
                                           <asp:TextBox ID="txtpaymentDate" runat="server" ReadOnly="true"></asp:TextBox>
                                            <span id="span9" class="input-warning "><i id="I9"></i></span>
                                        </div>
                                    </div>
                                </div>
                            </div>
                            <div class="widget-body">
                                <div class="span6">
                                    <div class="control-group">
                                        <label class="control-label">
                                          Bank Name</label>
                                        <div class="controls input-icon">
                                           <asp:TextBox ID="txtbankName" runat="server"></asp:TextBox>
                                            <span id="span_id_fname" class="input-warning "><i id="progressicon_text"></i></span>
                                        </div>
                                    </div>
                                </div>
                                <div class="span6">
                                    <div class="control-group">
                                        <label class="control-label">
                                            Order No</label>
                                        <div class="controls input-icon">
                                           <asp:TextBox ID="txtorderno" runat="server" ReadOnly="true"></asp:TextBox>
                                            <span id="span_id_name" class="input-warning "><i id="progressicon_text_Name"></i></span>
                                        </div>
                                    </div>
                                </div>
                            </div>
                             <div class="widget-body">
                                <div class="span6">
                                    <div class="control-group">
                                        <label class="control-label">
                                         Refno</label>
                                        <div class="controls input-icon">
                                           <asp:TextBox ID="txtrefno" runat="server"></asp:TextBox>
                                            <span id="span1" class="input-warning "><i id="I1"></i></span>
                                        </div>
                                    </div>
                                </div>
                                <div class="span6">
                                    <div class="control-group">
                                        <label class="control-label">
                                            Order Date</label>
                                        <div class="controls input-icon">
                                          
                                          <asp:TextBox ID="tblorderdate" runat="server" ReadOnly="true"></asp:TextBox>
                                            <span id="span2" class="input-warning "><i id="I2"></i></span>
                                        </div>
                                    </div>
                                </div>
                            </div>
                            <div class="widget-body">
                                <div class="span6">
                                    <div class="control-group">
                                        <label class="control-label">
                                         Account No</label>
                                        <div class="controls input-icon">
                                           <asp:TextBox ID="txt_accountno" runat="server"></asp:TextBox>
                                            <span id="span10" class="input-warning "><i id="I10"></i></span>
                                        </div>
                                    </div>
                                </div>
                                <div class="span6">
                                    <div class="control-group">
                                        <label class="control-label">
                                            Order Status</label>
                                        <div class="controls input-icon">
                                            <asp:DropDownList ID="ddlOrderStatus"  CssClass="chosen"  runat="server">
                                            <asp:ListItem Value="1">Confirmed</asp:ListItem>
                                                <asp:ListItem Value="2">Reject</asp:ListItem>
                                            </asp:DropDownList>
                                        </div>
                                    </div>
                                </div>
                            </div>
                            <div class="widget-body">
                                <div class="span6" align="right">
                                    <div class="control-group">
                                        <div class="controls right">
                                            <button type="button" id="btn_BankConfirm"  runat="server" onserverclick="OrderConfirm_Click" class="btn btn-inverse" >
                                                <i class="icon-ok"></i>Confirm</button>
                                                <button id="btn_reset" class="btn btn-warning" type="reset"  runat="server" onserverclick="Cancel_Click" >
                                        <i class="icon-remove icon-white"></i>Cancel</button>
                                        </div>
                                    </div>
                                </div>
                                <div id="progressdiv" class="span6">
                                </div>
                            </div>
                            <br clear="all">
                        </div>
                    </div>
                </div>
                <!-- END EVOUCHER DETAILS -->
            </div>
            <!-- END FORM-->
            <!-- EVOUCHER LIST  -->
            <div class="form-horizontal">
                <!-- EVOUCHER DETAILS -->
                <div class="row-fluid">
                    <div class="span12" id="CardDetailsDiv" runat="server" >
                        <div class="widget">
                            <div class="widget-title">
                                <h4>
                                    <i class="icon-money"></i>Card Details</h4>
                                <span class="tools"><a href="javascript:;" class="icon-chevron-down"></a></span>
                            </div>
                            <div id="Div1">
                            </div>
                               <div class="widget-body">
                               <div class="span6">
                                    <div class="control-group">
                                        <label class="control-label">
                                            Order No</label>
                                        <div class="controls input-icon">
                                           <asp:TextBox ID="txt_orderno" runat="server" ReadOnly="true"></asp:TextBox>
                                            <span id="span6" class="input-warning "><i id="I6"></i></span>
                                        </div>
                                    </div>
                                </div>
                                <div class="span6">
                                    <div class="control-group">
                                        <label class="control-label">
                                            Order Date</label>
                                        <div class="controls input-icon">
                                          
                                          <asp:TextBox ID="txt_orderdate" runat="server" ReadOnly="true"></asp:TextBox>
                                            <span id="span8" class="input-warning "><i id="I8"></i></span>
                                        </div>
                                    </div>
                                </div>
                               </div>
                            <div class="widget-body">
                                <div class="span6">
                                    <div class="control-group">
                                        <label class="control-label">
                                           Card No</label>
                                        <div class="controls input-icon">
                                           
                                      <asp:TextBox ID="txtcarno" runat="server"></asp:TextBox>
                                            <span id="span7" class="input-warning "><i id="I7"></i></span>
                                        </div>
                                    </div>
                                </div>
                                <div class="span6">
                                    <div class="control-group">
                                        <label class="control-label">
                                           Card valid</label>
                                        <div class="controls input-icon">
                                            <%-- <td align="center">
                                    <%# Container.ItemIndex+1 %>
                                </td>--%>
                                            <asp:TextBox ID="txtadvalid" runat="server"></asp:TextBox>
                                            <span id="span5" class="input-warning "><i id="I5"></i></span>
                                        </div>
                                    </div>
                                </div>
                               
                            </div>
                            <div class="widget-body">
                                <div class="span6">
                                    <div class="control-group">
                                        <label class="control-label">
                                           Card Name</label>
                                        <div class="controls input-icon">
                                            
                                           <asp:TextBox ID="txtcdname" runat="server"></asp:TextBox>
                                            <span id="span3" class="input-warning "><i id="I3"></i></span>
                                        </div>
                                    </div>
                                </div>
                                <div class="span6">
                                    <div class="control-group">
                                        <label class="control-label">
                                           Cvv No</label>
                                        <div class="controls input-icon">
                                            <%-- <td align="center">
                                    <%# Container.ItemIndex+1 %>
                                </td>--%>
                                            <asp:TextBox ID="txtcvvno" runat="server"></asp:TextBox>
                                            <span id="span4" class="input-warning "><i id="I4"></i></span>
                                        </div>
                                    </div>
                                </div>
                            </div>
                               <div class="widget-body">
                                <div class="span6">
                                    <div class="control-group">
                                        <label class="control-label">
                                            Order Status</label>
                                        <div class="controls input-icon">
                                            <asp:DropDownList ID="ddlorderstatus_card"  CssClass="chosen"  runat="server">
                                             <asp:ListItem Value="1">Confirmed</asp:ListItem>
                                                <asp:ListItem Value="2">Reject</asp:ListItem>
                                            </asp:DropDownList>
                                        </div>
                                    </div>
                                </div>
                                   <div class="span6">
                                    <div class="control-group">
                                        <label class="control-label">
                                         Payment Date</label>
                                        <div class="controls input-icon">
                                           <asp:TextBox ID="txt_payDateCard" runat="server" ReadOnly="true"></asp:TextBox>
                                            <span id="span11" class="input-warning "><i id="I11"></i></span>
                                        </div>
                                    </div>
                                </div>
                               
                            </div>
                           
                            <div class="widget-body">
                               <div id="Div3" class="span6">
                                </div>
                                <div class="span6" align="right">
                                    <div class="control-group">
                                        <div class="controls center">
                                            <button type="button" id="btn_orderConfirm"    runat="server" onserverclick="OrderConfirm_Click" class="btn btn-inverse">
                                                <i class="icon-ok"></i>Confirm</button>

                                                     <button id="Button2" class="btn btn-warning" type="reset"  runat="server" onserverclick="Cancel_Click" >
                                        <i class="icon-remove icon-white"></i>Cancel</button>
                                             
                                        </div>
                                    </div>
                                </div>
                            </div>
                            <br clear="all">
                        </div>
                    </div>
                </div>
                <!-- END EVOUCHER DETAILS -->
            </div>
            <div class="form-horizontal">
                <!-- EVOUCHER DETAILS -->
                <div class="row-fluid">
                    <div class="span12">
                        <div class="widget">
                            <div class="widget-title">
                                <h4>
                                    <i class="icon-money"></i>Product List</h4>
                                <span class="tools"><a href="javascript:;" class="icon-chevron-down"></a></span>
                            </div>
                            <div id="Div2">
                            </div>
                            <div class="widget-body printarea">
                           
                                
                           
                            <div class="row-fluid">
                                <asp:Repeater ID="repeater1" runat="server" onitemdatabound="repeater1_ItemDataBound" 
                      >
                        <HeaderTemplate>
                            <table class="table table-striped table-hover" id="example">
                                <thead>
                                        <tr>
                                        
                                        <th width="5%">
                                        #
                                        </th>
                                        <th width="55%">
                                       Product Name
                                        </th>
                                        <th width="10%">
                                       
                                         <span class="hidden-desktop hidden-tablet">M.R.P./Quantity(<%= Session["A_CurrencySymbol"] %>)</span> <span class="hidden-phone">M.R.P (<%= Session["A_CurrencySymbol"] %>)</span>
                                        </th>
                                         <th class="hidden-phone" width="10%">
                                            Quantity
                                        </th>
                                        <th class="hidden-phone" width="10%">
                                           D.P.(<%= Session["A_CurrencySymbol"] %>)
                                        </th>
                                        <th width="10%">
                                            Total Amount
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
                                 <td>
                                    <%#Eval("mrp","{0:f}")%><span class="hidden-desktop hidden-tablet">on  <%#Eval("Quantity")%></span>
                                </td>
                                <td class="hidden-phone">
                                    <%#Eval("Quantity")%>
                                </td>
                                 <td class="hidden-phone">
                                    <%#Eval("dp","{0:f}")%>
                                </td>
                                 <td >
                             <asp:Label ID="Total" runat="server" Text=' <%#Eval("totalamount", "{0:f}")%>'></asp:Label>    
                                </td>
                               
                            
                            </tr>
                        </ItemTemplate>
                        <FooterTemplate>
                             </table>
                                      <div class="space20"></div>
                            <div class="row-fluid">
                                <div class="span4 invoice-block pull-right">
                                    <ul class="unstyled amounts">
                                        <li><strong>Sub - Total amount :</strong>&nbsp;<%= Session["A_CurrencySymbol"] %>&nbsp;<asp:Label ID="lbltotalamt" runat="server">0.00</asp:Label> <%= Session["A_CurrencyCode"] %></li>
                                        <li><strong>Discount :</strong>&nbsp;<%= Session["A_CurrencySymbol"] %>&nbsp;<asp:Label ID="lbldiscount" runat="server">0.00</asp:Label> <%= Session["A_CurrencyCode"] %></li>
                                        <li><strong>VAT :</strong> &nbsp;<%= Session["A_CurrencySymbol"] %>&nbsp;<asp:Label ID="lblvat" runat="server">0.00</asp:Label> <%= Session["A_CurrencyCode"] %> </li>
                                        <li><strong>Grand Total :</strong> &nbsp;<%= Session["A_CurrencySymbol"] %>&nbsp; <asp:Label ID="lblgtotal" runat="server">0.00</asp:Label> <%= Session["A_CurrencyCode"] %> </li>
                                    </ul>
                                </div>
                            </div>
                            <div class="space20"></div>
                            <div class="row-fluid text-center">
                                <button type="button" id="btSubmit" runat="server" onserverclick="GoBackOrderList" class="btn btn-primary"> <i class="icon-step-backward"></i> &nbsp; Back</button>
                            </div>
                        </FooterTemplate>
                    </asp:Repeater>
                            </div>
                            
                        </div>
                            <br clear="all">
                        </div>
                    </div>
                </div>
                <!-- END EVOUCHER DETAILS -->
            </div>
            <!-- END EVOUCHER LIST -->
            <!-- END PAGE CONTENT-->
        </div>
        <!-- END PAGE CONTAINER-->
         <script type="text/javascript" src="../assets/data-tables/jquery.dataTables.js"></script>
           <script type="text/javascript" src="../assets/chosen-bootstrap/chosen/chosen.jquery.min.js"></script>
    <script type="text/javascript" src="../assets/uniform/jquery.uniform.min.js"></script>
        <%#Eval("pName")%>
    <script type="text/javascript" src="../assets/data-tables/DT_bootstrap.js"></script>
    <script type="text/javascript" src="../assets/bootstrap-datepicker/js/bootstrap-datepicker.js"></script>
    <script type="text/javascript" src="../assets/bootstrap-daterangepicker/date.js"></script>
    <script type="text/javascript" src="../assets/bootstrap-daterangepicker/daterangepicker.js"></script>
    <script src="../js/scripts.js"></script>
    </div>
    </span></span></span>





</asp:Content>

