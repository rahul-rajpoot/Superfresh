<%@ Page Title="" Language="C#" MasterPageFile="~/BOA/adminDynamic.master" AutoEventWireup="true" CodeFile="Productorderinvoice.aspx.cs" Inherits="BOA_Productorderinvoice" %>


<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server">
    <script>
        function callPrint() {
            w = window.open("MemberPrint.htm", "", "location=0,status=1,scrollbars=1,width=1000,height=650");
            w.moveTo(0, 0);
        }
        function TABLE1_onclick() {

        }

        function p_onclick() {

        }
    </script>
    <style type="text/css">
   table  th
    {
        text-align:center;
        padding-right:10px
        
        }
    
    
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">
   
     <div id="main-content">
        <!-- BEGIN PAGE CONTAINER-->
        <div class="container-fluid">
           <div class="row-fluid">
                <div class="span12">
                    <h3 class="page-title">
                       Member Invoice <small>View Member Invoice</small>
                    </h3>
                    <ul class="breadcrumb">
                        <li><a href="Default.aspx"><i class="icon-home"></i></a><span class="divider">&nbsp;</span>
                        </li>
                        <li><a href="#"> Member Invoice</a><span >&nbsp;</span></li>
                       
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
   
    <table id="printT" border="0" style="padding-top: 20px;" cellpadding="0" cellspacing="0"
        width="100%">
        <tr>
            <td style="width: 100%;" align="center" bgcolor="White">
                <table width="100%" cellpadding="0" cellspacing="0">
                    <tbody>
                        <tr>
                            <td align="left" colspan="6" style="padding-top: 10px">
                                <img src="../img/idea-logo.jpg" id="ProfileImg" width="15%" alt="Profile Image Not Set">
                            </td>
                        </tr>
                        <tr>
                            <td align="right" colspan="3" style="padding-right: 40px">
                            </td>
                        </tr>
                        <tr>
                            <td align="left" style="width: 50%; padding-left: 20px">
                            </td>
                            <td style="height: 19px; text-align: right" width="25%;">
                            </td>
                            <td style="height: 19px;" width="25%">
                            </td>
                        </tr>
                        <tr>
                            <td colspan="3">
                                <table width="100%">
                                    <tr>
                                        <td style="padding-left: 5px; width: 60%; text-align: left">
                                            <asp:Label ID="lblcustomername" runat="server"></asp:Label>
                                        </td>
                                        <td style="height: 19px; text-align: right" width="10%">
                                            <span style="font-size: 9pt; padding-left: 5px; font-weight: bold">Order No</span>
                                        </td>
                                        <td style="" width="10%">
                                            <span style="font-size: 9pt; color: #000000; font-family: Tahoma; padding-left: 5px">
                                                <asp:Label ID="lblinvoiceNo" runat="server"></asp:Label>
                                            </span>
                                        </td>
                                        <td style="height: 19px; text-align: right" width="10%">
                                            <span style="font-size: 9pt; padding-left: 5px; font-weight: bold">Order Date</span>
                                        </td>
                                        <td style="" width="10%">
                                            <span style="font-size: 9pt; font-family: Tahoma; padding-left: 5px">
                                                <asp:Label ID="lblinvoicedate" runat="server"></asp:Label></span>
                                        </td>
                                    </tr>
                                </table>
                            </td>
                        </tr>
                        <tr>
                            <td colspan="3" style="padding-left: 20px; text-align: left">
                                <br />
                        &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
                                Thanks you for your order, it will processed shortly
                                <br />
                            </td>
                        </tr>
                        <tr>
                            <td colspan="3" align="center" width="100%" style="font-family: Arial; font-size: 9pt;"
                                valign="top">
                                <br />
                                <asp:GridView ID="GridView1" Width="99%" runat="server" AutoGenerateColumns="false"
                                    OnRowDataBound="GridView1_RowDataBound" ShowFooter="true">
                                    <Columns>
                                        <asp:TemplateField HeaderText=" # &nbsp;  ">
                                            <ItemTemplate>
                                                <asp:Label ID="Se" runat="server" Text='<%# Getno() %>'></asp:Label> &nbsp; &nbsp;
                                            </ItemTemplate>
                                            <ItemStyle HorizontalAlign="Center" />
                                            <HeaderStyle HorizontalAlign="Right" />
                                        </asp:TemplateField>
                                        <asp:TemplateField HeaderText="&nbsp;Company Name" HeaderStyle-HorizontalAlign="Center">
                                            <ItemTemplate>
                                               
                                               &nbsp; &nbsp; <asp:Label ID="Label22" runat="server" Text='<%# Eval("categoryname") %>'></asp:Label>-
                                                <asp:Label ID="lbltotBV11" runat="server" Text='<%#Eval("mrp","{0:f}") %>'></asp:Label></span>&nbsp;
                                            </ItemTemplate>
                                           <ItemStyle HorizontalAlign="Left" />
                                        </asp:TemplateField>
                                        <asp:TemplateField HeaderText="&nbsp;Category Name" HeaderStyle-HorizontalAlign="Center">
                                            <ItemTemplate>
                                                           &nbsp;&nbsp;<asp:Label ID="Label2" runat="server" Text='<%# Eval("catalogname") %>'></asp:Label>
                                                <asp:Label ID="lbltotBV1" Visible="false" runat="server" Text='<%#Eval("mrp","{0:f}") %>'></asp:Label></span>&nbsp;
                                            </ItemTemplate>
                                           <ItemStyle HorizontalAlign="Left" />
                                        </asp:TemplateField>
                                        <asp:TemplateField HeaderText="Denomination">
                                            <ItemTemplate>
                                             &nbsp; &nbsp; &nbsp;   &nbsp; &nbsp;    &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;    &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;<asp:Label ID="lbltotBV" runat="server" Text='<%#Eval("mrp","{0:f}") %>'></asp:Label> 
                                            </ItemTemplate>
                                           <ItemStyle HorizontalAlign="Center" />
                                            <HeaderStyle HorizontalAlign="Right" Width="150px" />
                                        </asp:TemplateField>
                                        <asp:TemplateField HeaderText="&nbsp;Qty">
                                            <ItemTemplate>
                                                &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;
                                                <asp:Label ID="lblqty" runat="server" Text='<%#Eval("quantity","{0:0}") %>'></asp:Label>&nbsp;
                                            </ItemTemplate>
                                            <ItemStyle HorizontalAlign="Center"  Width="80px" />
                                        </asp:TemplateField>
                                        <asp:TemplateField HeaderText="&nbsp;Amount">
                                            <ItemTemplate>
                                                &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;   &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;  &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;  <asp:Label ID="lblDepaosit" runat="server" Text='<%# Eval("ta","{0:f}")%>'></asp:Label>&nbsp;
                                            </ItemTemplate>
                                            <FooterTemplate>
                                                <asp:Label ID="lbltotalamount" Visible="false" runat="server" Text="Total Amount"></asp:Label>&nbsp;
                                            </FooterTemplate>
                                            <ItemStyle CssClass="aline" HorizontalAlign="Center" />
                                            <FooterStyle CssClass="aline2" HorizontalAlign="Right" Font-Size="10pt" />
                                            <ItemStyle  Width="150px" />
                                        </asp:TemplateField>
                                    </Columns>
                                </asp:GridView>
                            </td>
                        </tr>
                        <tr>
                            <td colspan="3" style="text-align: left; padding-top: 10px">
                                <table width="100%" cellpadding="0" cellspacing="0">
                                    <tr>
                                        <td style="text-align: left; padding-left: 15px; vertical-align: top">
                                            <table width="100%" style="font-size: 10pt;" cellpadding="0" cellspacing="0">
                                                <tr id="Tr6" runat="server">
                                                    <td colspan="4" style="height: 15px; text-align: left; padding-left: 27px;">
                                                        <strong>Shipping Dtails</strong>
                                                    </td>
                                                </tr>
                                                <tr id="Tr7" runat="server">
                                                    <td colspan="4" style="height: 15px; text-align: left; padding-left: 10px; padding-right: 10px;
                                                        ">
                                                        <span style="padding-right: 20px"></span>
                                                        <asp:Label ID="lblamecust" runat="server" Font-Size="10pt"></asp:Label>
                                                    </td>
                                                </tr>
                                                <tr id="Tr8" runat="server">
                                                    <td style="height: 15px; text-align: left; padding-right: 10px;">
                                                        <table cellpadding="0" cellspacing="0" style=" width: 250px">
                                                            <tr>
                                                                <td style="width: 10%; padding-left: 10px">
                                                                </td>
                                                                <td style="text-align: left; width: 70%">
                                                                    <asp:Label ID="lbladdress" runat="server" Font-Size="10pt"></asp:Label>
                                                                </td>
                                                            </tr>
                                                            <tr>
                                                                <td>
                                                                </td>
                                                                <td>
                                                                     <span style="padding-right: 20px">
                                                            <asp:Label ID="lblmobileno" runat="server" Font-Size="10pt"></asp:Label>
                                                        </span>
                                                                </td>
                                                            </tr>
                                                        </table>
                                                    </td>
                                                </tr>
                                                <tr id="Tr9" runat="server">
                                                    <td colspan="4" style="height: 15px; text-align: left; padding-right: 10px;">
                                                      
                                                    </td>
                                                </tr>
                                                <tr id="Tr10" runat="server">
                                                    <td colspan="4" style="height: 15px; text-align: left; padding-right: 10px;">
                                                        
                                                    </td>
                                                </tr>
                                            </table>
                                        </td>
                                        <td style="text-align: left; vertical-align: top">
                                            <table width="100%" style="font-size: 10pt;" cellpadding="0" cellspacing="0">
                                                <tr id="Tr2" runat="server">
                                                    <td colspan="4" style="height: 15px; text-align: right; padding-right: 10px;">
                                                        <strong>Payment Summary</strong>
                                                    </td>
                                                </tr>
                                                <tr id="Tr1" runat="server">
                                                    <td colspan="4" style="height: 15px; text-align: right; padding-right: 10px;">
                                                        Total Amount:
                                                        <asp:Label ID="lbltotalpayment" runat="server" Font-Size="10pt"></asp:Label>
                                                    </td>
                                                </tr>
                                                <tr  id="Tr3" runat="server">
                                                    <td colspan="4" style="height: 15px; text-align: right; padding-right: 10px;">
                                                        Shipping:
                                                        <asp:Label ID="lblshipping" runat="server" Font-Size="10pt"></asp:Label>
                                                    </td>
                                                </tr>
                                                <tr id="Tr4" runat="server">
                                                    <td colspan="4" style="height: 15px; text-align: right; padding-right: 10px;">
                                                        VAT @ <asp:Label ID="lbltaxrate" runat="server" Font-Size="10pt"></asp:Label>% :
                                                        <asp:Label ID="lbltaxamount" runat="server" Font-Size="10pt"></asp:Label>
                                                    </td>
                                                </tr>
                                                <tr id="Tr5" runat="server">
                                                    <td colspan="4" style="height: 15px; text-align: right; padding-right: 10px;">
                                                        <strong>Amount Payble:
                                                            <asp:Label ID="lbltotalamount" runat="server" Font-Size="10pt"></asp:Label>
                                                        </strong>
                                                    </td>
                                                </tr>
                                            </table>
                                        </td>
                                    </tr>
                                </table>
                            </td>
                        </tr>
                        <tr>
                            <td colspan="3">
                                <table cellpadding="0" cellspacing="0" width="100%">
                                    <tr>
                                        <td align="left" style="width: 100%; padding-right: 50px; height: 21px;">
                                            <br />
                                            &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; If you have any question
                                            or need further assitance, please email on orders@idearewards.com
                                            <br />
                                        </td>
                                    </tr>
                                </table>
                                <br />
                                <br />
                            </td>
                        </tr>
                        <tr>
                            <td colspan="3" align="left" style="padding-left: 30px">
                                &nbsp;&nbsp;&nbsp;&nbsp;&nbsp; Kind Regards<br />
                                Idea Rewards Team
                                <br />
                                <br />
                                <br />
                                <br />
                            </td>
                        </tr>
                    </tbody>
                </table>
            </td>
        </tr>
    </table>
    <div style="text-align: center">
        <input id="p" class="button" type="button" value="Print" style="width: 75px" onclick="return callPrint()" />
    </div>
    </div>
    </div>
    
</asp:Content>

