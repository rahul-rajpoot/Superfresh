<%@ Page Title="" Language="C#" MasterPageFile="~/BOA/AdminMaster.master" AutoEventWireup="true" CodeFile="message.aspx.cs" Inherits="BOM_newmessage" %>

<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="cc1" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server">
   
<link href="https://fonts.googleapis.com/css?family=Open+Sans:300,300i,400,400i,600,600i,700,700i%7CQuicksand:300,400,500,700" rel="stylesheet" />
    <!-- BEGIN VENDOR CSS-->
    <link rel="stylesheet" type="text/css" href="../BOM/d_newcss/css/vendors.css" />
    <link rel="stylesheet" type="text/css" href="../BOM/d_newcss/vendors/css/weather-icons/climacons.min.css" />
    <link rel="stylesheet" type="text/css" href="../BOM/d_newcss/fonts/meteocons/style.css" />
    <link rel="stylesheet" type="text/css" href="../BOM/d_newcss/fonts/font/css/all.css" />
    <link rel="stylesheet" type="text/css" href="../BOM/d_newcss/vendors/css/charts/morris.css" />
    <link rel="stylesheet" type="text/css" href="../BOM/d_newcss/vendors/css/charts/chartist.css" />
    <link rel="stylesheet" type="text/css" href="../BOM/d_newcss/vendors/css/charts/chartist-plugin-tooltip.css" />
    <!-- END VENDOR CSS-->
    <!-- BEGIN MODERN CSS-->
    <link rel="stylesheet" type="text/css" href="../BOM/d_newcss/css/app.css" />
    <!-- END MODERN CSS-->
    <!-- BEGIN Page Level CSS-->
    <link rel="stylesheet" type="text/css" href="../BOM/d_newcss/css/core/menu/menu-types/vertical-menu-modern.css" />
    <link rel="stylesheet" type="text/css" href="../BOM/d_newcss/css/core/colors/palette-gradient.css" />
    <link rel="stylesheet" type="text/css" href="../BOM/d_newcss/fonts/simple-line-icons/style.css" />
    <link rel="stylesheet" type="text/css" href="../BOM/d_newcss/fonts/line-awesome/css/line-awesome.css" />
    <link rel="stylesheet" type="text/css" href="../BOM/d_newcss/css/core/colors/palette-gradient.css" />
    <link rel="stylesheet" type="text/css" href="../BOM/d_newcss/css/pages/timeline.css" />
    <link rel="stylesheet" type="text/css" href="../BOM/d_newcss/css/pages/dashboard-ecommerce.css" />
    <!-- END Page Level CSS-->
    <!-- BEGIN Custom CSS-->
    <link rel="stylesheet" type="text/css" href="../BOM/d_newcss/css/style.css" />
 <script>

        function Reset() {
            window.location = "newSell2.aspx";
        }
        function printXml() {

        }

    </script>

</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">
    <!-- BEGIN PAGE HEADER-->


    <div class="main-content">
  <div class="content-wrapper">


    <div class="content-header row">
      <div class="content-header-left col-md-12 col-12 mb-2 breadcrumb-new">
            <h3 class="content-header-title mb-0 d-inline-block">Your Order Details</h3>
        <div class="row breadcrumbs-top d-inline-block">
          <div class="breadcrumb-wrapper col-12">
            <ol class="breadcrumb">
                  <li class="breadcrumb-item"><a href="#">Shopping</a>
                  </li>
                  <li class="breadcrumb-item "><a href="#">Shop Now</a>
                  </li>
                <li class="breadcrumb-item active">
                     <asp:Label ID="Label1" runat="server" Font-Bold="True" Font-Names="Verdana" Font-Size="Small">Ostatus</asp:Label>
                                    <span class="divider-last">&nbsp;</span>
                </li>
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
              <h4 class="card-title"><i class="ft-file-text"></i> Your Order Details</h4>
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



    <!-- END PAGE HEADER-->
    <div id="errorDiv">
    </div>
    <div id="errorT" runat="server">
    </div>
    <%--Shoping Cart Start--%>
    <!-- Product CONTENT -->
    <div class="row-fluid" runat="server" visible="true" id="tablecart">
        <div class="span12">
            <div class="widget">
                <div class="widget-title">
                    <li class=" mb-4" style="list-style:none;">Thank you for your patronage. Your confirmation number is: <asp:Label ID="Label2" runat="server"></asp:Label><span class="divider">&nbsp;</span>
            </li>
                    <h4 >
                     <i class="ft-shopping-cart"></i> Order Summary</h4>
                    <span class="tools"><a href="javascript:;" id="A4" class="icon-chevron-down"></a>
                    </span>
                </div>
                <div class="widget-title">
                </div>
                <div id="div6" class="widget-body">
                    <%--Cart Details Update or View Start --%>
                    <div class="row-fluid">
                        
                        <asp:Repeater ID="Cart_Rep" runat="server">
                            <HeaderTemplate>
                                <table class="table table-striped table-hover">
                                    <thead>
                                        <tr>
                                            <th width="5%">#
                                            </th>
                                            <th width="15%">Image
                                            </th>
                                            <th class="hidden-480" width="20%">Category
                                            </th>
                                            <th class="hidden-480" width="20%">Product
                                            </th>
                                            <th class="hidden-480" width="10%">DP
                                            </th>
                                            <th class="hidden-480" width="10%">Quantity
                                            </th>
                                            <th class="hidden-480" width="10%">Amount
                                            </th>
                                            <th width="10%">PV
                                            </th>
                                        </tr>
                                    </thead>
                                    <tbody>
                            </HeaderTemplate>
                            <ItemTemplate>
                                <tr>
                                    <td>
                                        <%# Container.ItemIndex+1 %>
                                    </td>
                                    <td>
                                        <asp:Image ID="image1" runat="server" Width="60px" Height="60px" ImageUrl='<%# Eval("imgurl") %>' />
                                    </td>
                                    <td class="hidden-480">
                                        <asp:Label ID="lbl_Rep_ProductDesc" runat="server" Text='<%#Eval("categoryname")  %>'></asp:Label>
                                    </td>
                                    <td class="hidden-480">
                                        <asp:Label ID="lblcname" runat="server" Text='<%#Eval("pname")  %>'></asp:Label>
                                    </td>
                                    <td class="hidden-480">
                                        <asp:Label ID="lblmrp" CssClass="span3 tooltips" Text='<%#Eval("dp","{0:f}")  %>'
                                            runat="server"></asp:Label>
                                    </td>
                                    <td class="hidden-480">
                                        <asp:Label ID="txt_Rep_Quantity" Width="50px" runat="server" Text='<%#Eval("quantity")  %>'></asp:Label>
                                    </td>
                                    <td class="hidden-480">
                                        <asp:Label ID="lblamount" CssClass="span3 tooltips" Text='<%#Eval("totalamount","{0:f}")  %>'
                                            runat="server"></asp:Label>
                                    </td>
                                    <td>
                                        <asp:Label ID="lblbv" runat="server" Text='<%#Eval("bv","{0:f}")  %>'></asp:Label>
                                    </td>
                                </tr>
                            </ItemTemplate>
                            <FooterTemplate>
                                </tbody> </table>
                            </FooterTemplate>
                        </asp:Repeater>
                    </div>
                    <div class="space20">
                    </div>
                    <div class="row-fluid">
                        <div class="col-sm-4 invoice-block pull-right">
                            <ul class="unstyled amounts">
                                <li><strong>Sub - Total amount :</strong>
                                    <%= Session["CurrencySymbol"]%>
                                    <asp:Label ID="lblTotal" runat="server" Text="0.00"></asp:Label>
                                    <strong>
                                        <%= Session["CurrencyCode"]%></strong> </li>

                                <li><strong>Discount :</strong>
                                    <%= Session["CurrencySymbol"]%>
                                    <asp:Label ID="lblDiscount" runat="server" Text="0.00"></asp:Label>
                                    <strong>
                                        <%= Session["CurrencyCode"]%></strong> </li>


                                <li><strong>Total amount :</strong>
                                    <%= Session["CurrencySymbol"]%>
                                    <asp:Label ID="lblsubtotal" runat="server" Text="0.00"></asp:Label>
                                    <strong>
                                        <%= Session["CurrencyCode"]%></strong> </li>
                                <li><strong>Total PV :</strong>

                                    <asp:Label ID="Label5" runat="server" Text="0.00"></asp:Label>
                                </li>
                                <li class="hidden"><strong>Tax :</strong>
                                    <%= Session["CurrencySymbol"]%>
                                    <asp:Label ID="lvlvat" runat="server" Text="0.00"></asp:Label>
                                    <strong>
                                        <%= Session["CurrencyCode"]%></strong> </li>
                                <li><strong>Shipping Charge :</strong>
                                    <%= Session["CurrencySymbol"]%>
                                    <asp:Label ID="lvlship" runat="server" Text="0.00"></asp:Label>
                                    <strong>
                                        <%= Session["CurrencyCode"]%></strong> </li>
                                <li><strong>Grand Total :</strong>
                                    <%= Session["CurrencySymbol"]%>
                                    <asp:Label ID="lbl_Grandtotal" runat="server" Text="0.00"></asp:Label>
                                    <strong>
                                        <%= Session["CurrencyCode"]%></strong> </li>
                            </ul>
                        </div>
                    </div>
                    <div class="space20">
                    </div>
                </div>
            </div>
        </div>
    </div>
    <!-- END Product CONTENT -->




        </div></div></div></div></div></div></div></div>
<script src="d_newdhr/js/jquery-2.1.3.js"></script></asp:Content>
